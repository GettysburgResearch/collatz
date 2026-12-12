import Hardy
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# Recovering positivity of the logarithmic input by a finite telescoping inequality

No prescribed value of a density or clock is needed. A nonempty invariant
class of positive lower density has positive signed mass as soon as the
finite high-source tail is uniformly small. The two assumptions are kept
as parameters.
-/

noncomputable section
namespace OrdinaryCharge
open Finset OrdinaryHardy OrdinaryWindow
open scoped Classical

def total (f : ℕ → ℝ) (n : ℕ) := ∑ x ∈ Icc 1 n, f x

lemma more (f : ℕ → ℝ) (n : ℕ) :
    total f (n+1) = total f n + f (n+1) := by
  have he : Icc 1 (n+1) = insert (n+1) (Icc 1 n) := by
    ext x
    simp
    omega
  unfold total
  rw [he, sum_insert (by simp), add_comm]

lemma compare {f g : ℕ → ℝ} {l r : ℕ} {w : ℝ} (hl : l ≤ r)
    (h : ∀ i, l < i → i ≤ r → f i ≤ g i * w) :
    total f r - total f l ≤ (total g r - total g l) * w := by
  induction r, hl using Nat.le_induction with
  | base => simp
  | succ r hr ih =>
    rw [more, more g]
    have ha := ih (fun i hi hi' => h i hi (by omega))
    have hb := h (r+1) (by omega) le_rfl
    linarith

variable (C : Set ℕ)

def unit (i : ℕ) : ℝ := if i ∈ C then 1 else 0
def wt (i : ℕ) : ℝ := if i ∈ C then 1 / (i : ℝ) else 0
def sig (i : ℕ) : ℝ := if i ∈ C then b i else 0

abbrev H (n : ℕ) := total (wt C) n
abbrev count (n : ℕ) := total (unit C) n
abbrev B (n : ℕ) := total (sig C) n

def span (n : ℕ) := H C (2*n) - H C n
def reserve (n : ℕ) := span C (3*n) + span C (4*n) + span C (5*n)

lemma hmono {l r : ℕ} (h : l ≤ r) : H C l ≤ H C r := by
  induction r, h using Nat.le_induction with
  | base => exact le_rfl
  | succ r _ ih =>
    unfold H at *
    rw [more]
    refine ih.trans (le_add_of_nonneg_right ?_)
    unfold wt
    split <;> positivity

lemma count_le (n : ℕ) : count C n ≤ n := by
  induction n with
  | zero => simp [count,total]
  | succ n ih =>
    unfold count at *
    rw [more]
    push_cast
    have h : unit C (n+1) ≤ 1 := by unfold unit; split <;> norm_num
    linarith

lemma span_le (n : ℕ) (hn : 0 < n) : span C n ≤ 1 := by
  have e := compare (f := wt C) (g := fun _ => 1) (w := 1/(n : ℝ))
    (l := n) (r := 2*n) (by omega) (by
      intro i hi _
      rw [one_mul]
      unfold wt
      split
      · exact one_div_le_one_div_of_le (by positivity) (by exact_mod_cast hi.le)
      · positivity)
  have h : ∀ m : ℕ, total (fun _ => 1) m = m := by
    intro m
    simp [total]
  rw [h, h] at e
  refine e.trans_eq ?_
  push_cast
  field_simp
  ring

lemma inc (n : ℕ) (hn : 0 < n) :
    (count C (2*n) - count C n) / (2*(n : ℝ)) ≤ span C n := by
  have e := compare (f := unit C) (g := wt C) (w := 2*(n : ℝ))
    (l := n) (r := 2*n) (by omega) (by
      intro i hi hu
      unfold unit wt
      split
      · have hp : 0 < (i:ℝ) := by exact_mod_cast (show 0 < i by omega)
        have : (i:ℝ) ≤ 2*n := by exact_mod_cast hu
        field_simp
        linarith
      · simp)
  exact (div_le_iff₀ (by positivity : 0 < 2*(n:ℝ))).mpr e

def invariant : Prop := ∀ x, 0 < x → (x ∈ C ↔ step x ∈ C)

theorem flux (hc : invariant C) (n : ℕ) :
    2 * B C (3*n) = 2 * H C (2*n) - H C n - H C (3*n) := by
  induction n with
  | zero => simp [B,H,total]
  | succ n ih =>
    have m : (2*n+1 ∈ C) ↔ (3*n+2 ∈ C) := by
      simpa [show step (2*n+1) = 3*n+2 by unfold step; split <;> omega] using
        hc (2*n+1) (by omega)
    have e : (2*n+2 ∈ C) ↔ (n+1 ∈ C) := by
      simpa [show step (2*n+2) = n+1 by unfold step; split <;> omega] using
        hc (2*n+2) (by omega)
    have he : 2 * wt C (2*n+2) = wt C (n+1) := by
      unfold wt
      rw [e]
      split
      · push_cast
        rw [show (2:ℝ)*n+2 = 2*(n+1) by ring]
        field_simp
      · ring
    have hs : ∀ i, i % 3 ≠ 2 → 2 * sig C i = -wt C i := by
      intro i hi
      simp only [sig, wt, b, ite_eq_right hi]
      split <;> ring
    have h2 : 2 * sig C (3*n+2) = 2 * wt C (2*n+1) - wt C (3*n+2) := by
      simp only [sig, wt, b, m, ite_eq_left (show (3*n+2)%3 = 2 by omega)]
      split
      · push_cast
        rw [show (2:ℝ) * (3*n+2)-1 = 3*(2*n+1) by ring]
        field_simp
      · ring
    have h1 := hs (3*n+1) (by omega)
    have h3 := hs (3*n+3) (by omega)
    unfold H B at *
    rw [show 3*(n+1) = 3*n+3 by omega, show 2*(n+1)=2*n+2 by omega]
    simp only [show 3*n+3 = (3*n+2)+1 by rfl, show 3*n+2 = (3*n+1)+1 by rfl,
               show 2*n+2 = (2*n+1)+1 by rfl, more]
    linarith


lemma slice (hc : invariant C) (n : ℕ) :
    H C (4*n) - H C (3*n) = span C (2*n) - span C n + 2 * B C (3*n) := by
  rw [flux C hc]
  unfold span
  rw [show 2*(2*n) = 4*n by omega]
  ring

theorem three_slices (hc : invariant C) (x : ℕ) :
    span C (9*x) ≤ reserve C (2*x) - reserve C x +
      2 * (B C (9*x) + B C (12*x) + B C (15*x)) := by
  have h₁ := slice C hc (3*x)
  have h₂ := slice C hc (4*x)
  have h₃ := slice C hc (5*x)
  have m₁ := hmono C (show 15*x ≤ 16*x by omega)
  have m₂ := hmono C (show 18*x ≤ 20*x by omega)
  unfold reserve
  rw [show span C (9*x) = H C (18*x) - H C (9*x) by unfold span; ring_nf]
  simp only [← Nat.mul_assoc] at *
  norm_num at h₁ h₂ h₃ ⊢
  linarith only [h₁,h₂,h₃,m₁,m₂]

def pot (x : ℕ) := count C (9*x) / (9*x : ℕ) - reserve C x

lemma pot_lower (x : ℕ) (hx : 0 < x) : -3 ≤ pot C x := by
  have hl : 0 ≤ count C (9*x) / (9*x:ℕ) := by
    apply div_nonneg _ (by positivity)
    apply sum_nonneg
    intro i _
    unfold unit
    split <;> norm_num
  unfold pot reserve
  linarith only [hl, span_le C (3*x) (by omega), span_le C (4*x) (by omega),
                span_le C (5*x) (by omega)]

theorem drift (hc : invariant C) {x : ℕ} (hx : 0 < x) {d : ℝ}
    (hd : d * (9*x:ℕ) ≤ count C (9*x))
    (h : ∀ i, x ≤ i → B C i ≤ d/24) :
    pot C (2*x) ≤ pot C x - d/4 := by
  have hv := three_slices C hc x
  have hn := inc C (9*x) (by omega)
  have hp : 0 < ((9*x:ℕ):ℝ) := by positivity
  have hne : ((9*x:ℕ):ℝ) ≠ 0 := hp.ne'
  have he : count C (2*(9*x)) / (2*((9*x:ℕ):ℝ)) - count C (9*x) / (9*x:ℕ) + d/2
             ≤ span C (9*x) := by
    refine le_trans ?_ hn
    field_simp
    linarith only [hd]
  unfold pot
  rw [show 9*(2*x) = 2*(9*x) by omega, Nat.cast_mul (α := ℝ) 2, Nat.cast_ofNat]
  linarith only [he, hv, h (9*x) (by omega), h (12*x) (by omega), h (15*x) (by omega)]


def positiveDensity : Prop := ∃ d : ℝ, 0 < d ∧ ∃ K : ℕ, ∀ m : ℕ, K ≤ m →
    d * m ≤ count C m

theorem positive_limsup (hc : invariant C) (hd : positiveDensity C) :
    ∃ d : ℝ, 0 < d ∧ ∀ K : ℕ, ∃ n ≥ K, d < B C n := by
  obtain ⟨d,hd,L,hl⟩ := hd
  refine ⟨d/24, by positivity, ?_⟩
  intro K
  by_contra! h
  let z := L+K+1
  have h1 : ∀ n : ℕ, z ≤ 2^n*z := fun n =>
    Nat.le_mul_of_pos_left z (by positivity)
  have hv (n : ℕ) : pot C (2^n*z) ≤ pot C z - n * (d/4) := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [pow_succ', mul_assoc]
      have he := h1 n
      unfold z at he
      apply (drift C hc (x := 2^n*z) (by unfold z; omega)
        (hl _ (by unfold z; omega))
        (fun i hi => h i (by unfold z at hi; omega))).trans
      push_cast
      linarith
  obtain ⟨n,hn⟩ := exists_nat_gt ((pot C z + 3)/(d/4))
  have hj := (div_lt_iff₀ (by positivity : 0 < d/4)).mp hn
  have hz : 0 < z := by unfold z; omega
  linarith only [hj, hv n, pot_lower C (2^n*z) (by positivity)]

lemma restrict_class (hc : invariant C) (n x : ℕ) (hx : 0 < x) :
    x ∈ C ↔ run n x ∈ C := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
    exact (hc x hx).trans (ih (step x) (by unfold step; split <;> omega))

lemma finite_mass (hc : invariant C) (X n : ℕ) (h : X ≤ 8^n) :
    mass X n ((Icc 1 (8^n)).image (run n) ∩
               ((Icc 1 (8^n)).image (run n)).filter (fun y => y ∈ C)) = B C X := by
  unfold mass B total sig
  apply sum_congr rfl
  intro i hi
  have hx := mem_Icc.mp hi
  have hi' : run n i ∈ (Icc 1 (8^n)).image (run n) :=
    mem_image.mpr ⟨i, mem_Icc.mpr ⟨hx.1,hx.2.trans h⟩,rfl⟩
  simp [hi', restrict_class C hc n i hx.1]

theorem lower (hc : invariant C) (hd : positiveDensity C) (ta : Tail) :
    ∃ d : ℝ, 0 < d ∧ ∃ K : ℕ, ∀ X : ℕ, K ≤ X → d ≤ B C X := by
  obtain ⟨d,hp,hh⟩ := positive_limsup C hc hd
  obtain ⟨K,hK⟩ := ta (d/4) (by positivity)
  obtain ⟨Y,hy,hb⟩ := hh K
  refine ⟨d/2, by positivity, K, ?_⟩
  intro X hx
  let n := X+Y
  have hX := (powbound X n (by unfold n; omega)).1
  have hY := (powbound Y n (by unfold n; omega)).1
  let S := (Icc 1 (8^n)).image (run n)
  let E := S ∩ S.filter (fun y => y ∈ C)
  have hu := hK X n hx hX E
  have hv := hK Y n hy hY E
  unfold E S at hu hv
  rw [finite_mass C hc _ _ le_rfl, finite_mass C hc X n hX] at hu
  rw [finite_mass C hc _ _ le_rfl, finite_mass C hc Y n hY] at hv
  linarith only [(abs_le.mp hu).2,(abs_le.mp hv).1,hb]

def DensityInput : Prop := ∀ A : Set ℕ, (∃ x ∈ A, 0 < x) →
    invariant A → positiveDensity A

theorem charge (ta : Tail) (src : DensityInput) : Charge := by
  intro A hA hc
  exact lower A hc (src A hA hc) ta

theorem equivalence (ta : Tail) (src : DensityInput) : Converges ↔ Criterion :=
  OrdinaryHardy.equivalence ta (charge ta src)

end OrdinaryCharge
#print axioms OrdinaryCharge.flux
#print axioms OrdinaryCharge.three_slices
#print axioms OrdinaryCharge.drift
#print axioms OrdinaryCharge.positive_limsup
#print axioms OrdinaryCharge.charge
#print axioms OrdinaryCharge.equivalence

