import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Data.Finset.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
Finite estimates used in BINS.md. The signed block estimate is conditional on
the frozen weight estimates. No analytic mixing or asymptotic claim is imported.
-/
namespace CorrectionSampling

open Finset

def T (x : ℕ) : ℕ := (3^(x%2)*x+x%2)/2

def state (x : ℕ) : ℕ → ℕ
  | 0 => x
  | t+1 => T (state x t)

def grade (x : ℕ) : ℕ → ℕ
  | 0 => 0
  | t+1 => grade x t + state x t % 2

def carry (x : ℕ) : ℕ → ℕ
  | 0 => 0
  | t+1 => 3^(state x t%2)*carry x t+2^t*(state x t%2)

def endpoint (r x : ℕ) := (grade x r, state x r)

theorem step (x : ℕ) : 2*T x = 3^(x%2)*x+x%2 := by
  unfold T
  have h : x%2 = 0 ∨ x%2 = 1 := by omega
  rcases h with h|h <;> rw [h] <;> norm_num <;> omega

theorem unfoldState (x t : ℕ) :
    2^t * state x t = 3^grade x t * x + carry x t := by
  induction t with
  | zero => simp [state, grade, carry]
  | succ t ih =>
    rw [state, pow_succ, mul_assoc, step, grade, carry, pow_add]
    calc
      _ = 3^(state x t % 2) * (2^t * state x t) + 2^t * (state x t % 2) := by ring
      _ = _ := by rw [ih]; ring

theorem carryBound (x t : ℕ) : carry x t + 2^t ≤ 3^t := by
  induction t with
  | zero => simp [carry]
  | succ t ih =>
    rw [carry, pow_succ, pow_succ (3:ℕ) t]
    have h : state x t % 2 = 0 ∨ state x t % 2 = 1 := by omega
    rcases h with h|h <;> rw [h] <;> norm_num <;> omega

private def base (a r q : ℕ) := 3^q * a / 2^r

theorem endpointWindow {a x N K r : ℕ} (hx : a ≤ x) (hN : x ≤ a + N)
    (hq : grade x r ≤ K) :
    base a r (grade x r) ≤ state x r ∧
    state x r ≤ base a r (grade x r) + (3^K * N + 3^r) / 2^r + 1 := by
  have hp : 0 < (2:ℕ)^r := Nat.pow_pos (by decide)
  have hd := Nat.mul_div_le (3^grade x r * a) (2^r)
  have hx' := Nat.mul_le_mul_left (3^grade x r) hx
  have hN' := Nat.mul_le_mul_left (3^grade x r) hN
  rw [mul_add] at hN'
  have hq' := Nat.mul_le_mul_right N
    (Nat.pow_le_pow_right (by decide : 0 < (3:ℕ)) hq)
  have ha := Nat.lt_mul_div_succ (3^grade x r * a) hp
  have hb := Nat.lt_mul_div_succ (3^K * N + 3^r) hp
  rw [mul_add, mul_one] at ha hb
  have hc := carryBound x r
  have he := unfoldState x r
  unfold base
  constructor
  · apply Nat.le_of_mul_le_mul_left _ hp
    omega
  · suffices state x r < 3^grade x r * a / 2^r + (3^K*N+3^r)/2^r+1+1 by omega
    apply Nat.lt_of_mul_lt_mul_left (a := (2:ℕ)^r)
    rw [mul_add, mul_add, mul_add, mul_one]
    omega

/-- The joint image of a translated interval is controlled by low-grade
windows plus the actual number of high-grade starts. -/
theorem endpointCard (I : Finset ℕ) (a N K r : ℕ)
    (hI : ∀ x ∈ I, a ≤ x ∧ x ≤ a+N) :
    (I.image (endpoint r)).card ≤
      (K+1) * ((3^K*N+3^r)/2^r+2) + (I.filter fun x => K < grade x r).card := by
  let low := I.filter (fun x => grade x r ≤ K)
  let high := I.filter (fun x => K < grade x r)
  let width := (3^K*N+3^r)/2^r+2
  let encode := fun p : ℕ × ℕ => (p.1, p.2 - base a r p.1)
  have he (p : ℕ × ℕ) (hp : p ∈ low.image (endpoint r)) :
      p.1 < K + 1 ∧ base a r p.1 ≤ p.2 ∧ p.2 - base a r p.1 < width := by
    obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp hp
    obtain ⟨hx',hq⟩ := Finset.mem_filter.mp hx
    obtain ⟨h1,h2⟩ := hI x hx'
    have hw := endpointWindow h1 h2 hq
    simp only [endpoint, width]
    omega
  have hlow : (low.image (endpoint r)).card ≤
      (Finset.range (K+1) ×ˢ Finset.range width).card := by
    apply Finset.card_le_card_of_injOn encode
    · intro p hp
      have hi := he p hp
      exact Finset.mem_product.mpr ⟨mem_range.mpr hi.1, mem_range.mpr hi.2.2⟩
    · intro p hp q hq heq
      have h1 := (he p hp).2.1
      have h2 := (he q hq).2.1
      have hu := congrArg Prod.fst heq
      change p.1 = q.1 at hu
      have hv : p.2 - base a r p.1 = q.2 - base a r q.1 := congrArg Prod.snd heq
      rw [hu] at h1 hv
      exact Prod.ext hu (by omega)
  rw [Finset.card_product, Finset.card_range, Finset.card_range] at hlow
  have hi : low ∪ high = I := by
    ext x
    simp only [low, high, mem_union, mem_filter, ← and_or_left]
    simp [le_or_gt (grade x r) K]
  calc
    _ = ((low.image (endpoint r)) ∪ (high.image (endpoint r))).card := by
      rw [← Finset.image_union, hi]
    _ ≤ _ := (Finset.card_union_le _ _).trans (Nat.add_le_add hlow Finset.card_image_le)

/-- A cocycle valid at every departure before time r determines its initial
value from the endpoint pair alone. In LOCAL the value is x/U(x). -/
theorem cocycle (H : ℕ → ℝ) (x r : ℕ)
    (h : ∀ t < r, (3:ℝ)^(state x t % 2)*H (state x t) = 2*H (state x (t+1))) :
    (3:ℝ)^grade x r * H x = 2^r * H (state x r) := by
  induction r with
  | zero => simp [state, grade]
  | succ r ih =>
    have hi := ih (fun t ht => h t (by omega))
    rw [grade, pow_add, pow_succ]
    calc
      _ = 3^(state x r%2) * (3^grade x r * H x) := by ring
      _ = 2^r * (3^(state x r%2) * H (state x r)) := by rw [hi]; ring
      _ = _ := by rw [h r (by omega)]; ring

theorem fixedMarkCard (H : ℕ → ℝ) (I : Finset ℕ) (r : ℕ) (u : ℝ)
    (h : ∀ x ∈ I, ∀ t < r,
      (3:ℝ)^(state x t % 2)*H (state x t) = 2*H (state x (t+1)))
    (hm : ∀ x ∈ I, (x:ℝ) = u * H x) :
    I.card = (I.image (endpoint r)).card := by
  symm
  apply Finset.card_image_of_injOn
  intro x hx y hy he
  have hx' := cocycle H x r (h x hx)
  have hy' := cocycle H y r (h y hy)
  have eqs : grade x r = grade y r ∧ state x r = state y r :=
    Prod.mk.inj he
  rw [eqs.1, eqs.2, ← hy'] at hx'
  have hh : H x = H y :=
    mul_left_cancel₀ (pow_ne_zero _ (by norm_num : (3:ℝ) ≠ 0)) hx'
  apply Nat.cast_injective (R := ℝ)
  rw [hm x hx, hm y hy, hh]

section SignedBlocks

variable {ι E B : Type*} [DecidableEq E] [DecidableEq B]

/-- The finite error for replacing an endpoint-specific test by its block values.
For each endpoint the block oscillations sum to at most one. -/
theorem adaptiveTest
    (I : Finset ι) (blocks : Finset B) (e : ι → E) (b : ι → B)
    (D F : ι → ℝ) (W osc : E → B → ℝ) (L : ℕ) (K : ℝ)
    (cover : ∀ x ∈ I, b x ∈ blocks)
    (sizes : ∀ j ∈ blocks, (I.filter fun x => b x = j).card ≤ L)
    (bounded : ∀ x ∈ I, |D x| ≤ 2)
    (osc_nonneg : ∀ p ∈ I.image e, ∀ j ∈ blocks, 0 ≤ osc p j)
    (osc_sum : ∀ p ∈ I.image e, ∑ j ∈ blocks, osc p j ≤ 1)
    (osc_bound : ∀ x ∈ I, |F x - W (e x) (b x)| ≤ osc (e x) (b x))
    (frozen : ∀ j ∈ blocks, |∑ x ∈ I with b x = j, D x * W (e x) j| ≤ K) :
    |∑ x ∈ I, D x * F x| ≤ (blocks.card : ℝ) * K + 2 * (L:ℝ) * (I.image e).card := by
  let err := fun x => D x * (F x - W (e x) (b x))
  let main := fun x => D x * W (e x) (b x)
  have mainBound : |∑ x ∈ I, main x| ≤ (blocks.card : ℝ) * K := by
    rw [← Finset.sum_fiberwise_of_maps_to cover main]
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    rw [← nsmul_eq_mul]
    apply Finset.sum_le_card_nsmul
    intro j hj
    have hsame : ∑ x ∈ I with b x = j, main x =
        ∑ x ∈ I with b x = j, D x * W (e x) j := by
      apply Finset.sum_congr rfl
      intro x hx
      simp only [main, (Finset.mem_filter.mp hx).2]
    rw [hsame]
    exact frozen j hj
  have errBound : |∑ x ∈ I, err x| ≤ 2 * (L:ℝ) * (I.image e).card := by
    rw [← Finset.sum_fiberwise_of_maps_to cover err]
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    calc
      _ ≤ ∑ j ∈ blocks, (2 * (L:ℝ)) * ∑ p ∈ I.image e, osc p j := by
        apply Finset.sum_le_sum
        intro j hj
        refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
        let M := ∑ p ∈ I.image e, osc p j
        have hM : 0 ≤ M := Finset.sum_nonneg (fun p hp => osc_nonneg p hp j hj)
        calc
          _ ≤ (I.filter fun x => b x = j).card • (2 * M) := by
            apply Finset.sum_le_card_nsmul
            intro x hx
            obtain ⟨hx', hbj⟩ := Finset.mem_filter.mp hx
            have hh := osc_bound x hx'
            rw [hbj] at hh
            have hs : osc (e x) j ≤ M :=
              Finset.single_le_sum (fun p hp => osc_nonneg p hp j hj)
                (Finset.mem_image_of_mem e hx')
            unfold err
            rw [abs_mul, hbj]
            exact mul_le_mul (bounded x hx') (hh.trans hs) (abs_nonneg _) (by norm_num)
          _ ≤ _ := by
            rw [nsmul_eq_mul]
            have hcard : (((I.filter fun x => b x = j).card):ℝ) ≤ L :=
              Nat.cast_le.mpr (sizes j hj)
            calc
              _ ≤ (L:ℝ) * (2*M) := mul_le_mul_of_nonneg_right hcard
                (mul_nonneg (by norm_num) hM)
              _ = 2 * (L:ℝ) * M := by ring
      _ ≤ _ := by
        rw [← Finset.mul_sum, Finset.sum_comm]
        apply mul_le_mul_of_nonneg_left _ (mul_nonneg (by norm_num) (Nat.cast_nonneg _))
        simpa using (Finset.sum_le_card_nsmul (I.image e)
          (fun p => ∑ j ∈ blocks, osc p j) 1 osc_sum)
  have hdecomp : ∑ x ∈ I, D x * F x = ∑ x ∈ I, main x + ∑ x ∈ I, err x := by
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro x _
    unfold main err
    ring
  rw [hdecomp]
  exact (abs_add_le _ _).trans (add_le_add mainBound errBound)

end SignedBlocks

end CorrectionSampling
