import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Data.Fintype.BigOperators

/-!
An alternative to the Shannon entropy calculation. A code can specify
either endpoint of a path. Select one of four estimates on each path,
apply the correct code, then sum along the corresponding fibers.
-/
open Finset Real
namespace ClockMass

variable {Ω E : Type} [Fintype Ω] [Fintype E] [DecidableEq E]

/-- A weighted upper bound on a fiber, summed against a subprobability. -/
theorem by_endpoint (endpt : Ω → E) (pay : Ω → ℝ) (p : E → ℝ)
    (K : ℝ) (pos : 0 ≤ K) (prior : ∀ y, 0 ≤ p y)
    (mass : ∑ y, p y ≤ 1)
    (estimate : ∀ y, ∑ w with endpt w = y, pay w ≤ K) :
    ∑ w, p (endpt w) * pay w ≤ K := by
  rw [← sum_fiberwise univ endpt]
  calc
    _ ≤ ∑ y, p y * K := by
      apply sum_le_sum
      intro y _
      have e : (∑ w with endpt w = y, p (endpt w) * pay w) =
          p y * (∑ w with endpt w = y, pay w) := by
        rw [mul_sum]
        apply sum_congr rfl
        intro w hw
        rw [(mem_filter.mp hw).2]
      rw [e]
      exact mul_le_mul_of_nonneg_left (estimate y) (prior y)
    _ ≤ K := by
      rw [← sum_mul]
      simpa using mul_le_mul_of_nonneg_right mass pos

/-- One endpoint pays for each path. The choice is allowed to depend
    on the entire path, and the endpoints need not be independent. -/
theorem covering {I : Type} [Fintype I]
    (e : I → Ω → E) (pay : I → Ω → ℝ) (p : I → E → ℝ)
    (wt : Ω → ℝ) (K : I → ℝ) (Z : ℝ)
    (Kpos : ∀ i, 0 ≤ K i) (paypos : ∀ i w, 0 ≤ pay i w)
    (prior : ∀ i y, 0 ≤ p i y) (mass : ∀ i, ∑ y, p i y ≤ 1)
    (estimate : ∀ i y, ∑ w with e i w = y, pay i w ≤ K i)
    (choice : ∀ w, ∃ i, Z * wt w ≤ p i (e i w) * pay i w) :
    Z * ∑ w, wt w ≤ ∑ i, K i := by
  classical
  rw [mul_sum]
  calc
    _ ≤ ∑ w, ∑ i, p i (e i w) * pay i w := by
      apply sum_le_sum
      intro w _
      obtain ⟨i, hi⟩ := choice w
      refine hi.trans ?_
      exact single_le_sum (f:=fun j => p j (e j w) * pay j w)
        (fun j _ => mul_nonneg (prior j _) (paypos j _)) (mem_univ i)
    _ ≤ _ := by
      rw [sum_comm]
      exact sum_le_sum fun i _ =>
        by_endpoint (e i) (pay i) (p i) (K i) (Kpos i)
          (prior i) (mass i) (estimate i)

/-- The four discounted estimates control the total cost. The actual
    Fourier weight (including path probability) is bounded by each
    reference weight before the exponential tilt. -/
theorem pay_one {h a b c s l z r : ℝ}
    (hs : 0 < s) (hl : 0 < l)
    (enough : (s + 6*l)*r ≤ l*s*(h+a+b+c))
    (hr : z ≤ r) :
    z ≤ l*h ∨ z ≤ s*a-l*h ∨ z ≤ s*b-l*h ∨ z ≤ s*c-l*h := by
  by_contra! bad
  have e₁ : s*(l*h) < s*r := mul_lt_mul_of_pos_left (bad.1.trans_le hr) hs
  have e₂ : l*(s*a-l*h) < l*r := mul_lt_mul_of_pos_left (bad.2.1.trans_le hr) hl
  have e₃ : l*(s*b-l*h) < l*r := mul_lt_mul_of_pos_left (bad.2.2.1.trans_le hr) hl
  have e₄ : l*(s*c-l*h) < l*r := mul_lt_mul_of_pos_left (bad.2.2.2.trans_le hr) hl
  have e₅ : l*(l*h) < l*r := mul_lt_mul_of_pos_left (bad.1.trans_le hr) hl
  have : False := by linarith only [e₁, e₂, e₃, e₄, e₅, enough]
  exact this


/-- Push a distribution on codes forward to the endpoint. -/
def likelihood {C : Type} [Fintype C] (dec : C → E) (p : C → ℝ)
    (y : E) := ∑ c with dec c = y, p c

theorem code_bound {C : Type} [Fintype C] (dec : C → E) (p : C → ℝ)
    (p0 : ∀ c, 0 ≤ p c) (p1 : ∑ c, p c ≤ 1) :
    (∀ y, 0 ≤ likelihood dec p y) ∧ (∑ y, likelihood dec p y ≤ 1) ∧
      (∀ c, p c ≤ likelihood dec p (dec c)) := by
  classical
  unfold likelihood
  refine ⟨fun y => sum_nonneg (fun i _ => p0 i), ?_, ?_⟩
  · rwa [sum_fiberwise univ dec]
  · intro c
    exact single_le_sum (f:=p) (fun i _ => p0 i) (by simp)

def score (s l h a b c : ℝ) : Fin 4 → ℝ
  | 0 => l*h
  | 1 => s*a-l*h
  | 2 => s*b-l*h
  | 3 => s*c-l*h

/-- A finite estimate on the total Fourier majorant. The four fiber
    bounds are the hot, binary, reverse ternary, and real return bounds.
    For each choice one supplies a code for its conditioning endpoint.
    The numerical budget states how much score remains after paying
    the actual code cost. -/
theorem mass_bound {C : Type} [Fintype C]
    (e : Fin 4 → Ω → E) (dec : Fin 4 → C → E)
    (bits : Fin 4 → C → ℝ) (wt H A B R : Ω → ℝ)
    (s l z : ℝ) (K : Fin 4 → ℝ) (hs : 0 < s) (hl : 0 < l)
    (wt0 : ∀ w, 0 ≤ wt w) (K0 : ∀ i, 0 ≤ K i)
    (kraft : ∀ i, ∑ c, exp (-bits i c) ≤ 1)
    (cover : ∀ i w, ∃ c, dec i c = e i w ∧
      (s + 6*l)*(z + bits i c) ≤ l*s*(H w + A w + B w + R w))
    (moment : ∀ i y, ∑ w with e i w = y,
       exp (score s l (H w) (A w) (B w) (R w) i) * wt w ≤ K i) :
    exp z * ∑ w, wt w ≤ ∑ i, K i := by
  classical
  let p := fun i => likelihood (dec i) (fun c => exp (-bits i c))
  have cert := fun i => code_bound (dec i) (fun c => exp (-bits i c))
    (fun _ => (Real.exp_pos _).le) (kraft i)
  let pay := fun i w => exp (score s l (H w) (A w) (B w) (R w) i) * wt w
  apply covering e pay p wt K (exp z) K0
      (fun _ w => mul_nonneg (Real.exp_pos _).le (wt0 w))
      (fun i => (cert i).1) (fun i => (cert i).2.1) moment
  intro w
  let r := l*s*(H w + A w + B w + R w)/(s + 6*l)
  have den : 0 < s + 6*l := by positivity
  have exactcost : (s + 6*l)*r ≤ l*s*(H w + A w + B w + R w) := by
    unfold r
    rw [mul_div_cancel₀ _ den.ne']
  obtain ⟨i,hi⟩ : ∃ i, r ≤ score s l (H w) (A w) (B w) (R w) i := by
    rcases pay_one hs hl exactcost le_rfl with h|h|h|h
    · exact ⟨0,h⟩
    · exact ⟨1,h⟩
    · exact ⟨2,h⟩
    · exact ⟨3,h⟩
  obtain ⟨c,hc,hb⟩ := cover i w
  have cost : z + bits i c ≤ r := by
    apply (le_div_iff₀ den).mpr
    rwa [mul_comm]
  have lp : exp (-bits i c) ≤ p i (e i w) := by
    rw [← hc]
    exact (cert i).2.2 c
  refine ⟨i,?_⟩
  unfold pay
  rw [← mul_assoc]
  apply mul_le_mul_of_nonneg_right _ (wt0 w)
  refine le_trans ?_ (mul_le_mul_of_nonneg_right lp (Real.exp_pos _).le)
  rw [← Real.exp_add, Real.exp_le_exp]
  linarith

#print axioms mass_bound
end ClockMass
