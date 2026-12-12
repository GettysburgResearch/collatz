import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! Core arithmetic and information estimates in HalfEntropy.md. -/
namespace HalfEntropy
open Finset

/-- The signed triangle difference identifies both originals when nonzero. -/
theorem triangle (u v x y : ℤ)
    (hu : u = 0 ∨ u = 2 ∨ u = 5) (hv : v = 0 ∨ v = 2 ∨ v = 5)
    (hx : x = 0 ∨ x = 2 ∨ x = 5) (hy : y = 0 ∨ y = 2 ∨ y = 5)
    (hne : u ≠ v) (h : u-v = x-y) : u = x ∧ v = y := by
  rcases hu with hu|hu|hu <;> rcases hv with hv|hv|hv <;> omega

theorem backwards {m x y d e z : ℤ}
    (hm : m = 1 ∨ m = 2)
    (hx : z = 3*x + m*d) (hy : z = 3*y + m*e)
    (hd : -1 ≤ d ∧ d ≤ 1) (he : -1 ≤ e ∧ e ≤ 1) :
    x = y ∧ d = e := by
  rcases hm with rfl|rfl <;> omega

/-- Integer norm separation for a nonsquare ratio a/b. -/
theorem recover {a b Q x y : ℤ}
    (nonsquare : ∀ i j : ℤ, b * j^2 = a * i^2 → i = 0 ∧ j = 0)
    (hx : Q ∣ x) (hy : Q ∣ y) (small : |b*y^2-a*x^2| < Q^2) :
    x = 0 ∧ y = 0 := by
  obtain ⟨i,rfl⟩ := hx
  obtain ⟨j,rfl⟩ := hy
  have h : b * j^2 = a * i^2 := by
    by_contra he
    have hu := Int.one_le_abs (sub_ne_zero.mpr he)
    rw [show b*(Q*j)^2-a*(Q*i)^2=Q^2*(b*j^2-a*i^2) by ring,
      abs_mul,abs_of_nonneg (sq_nonneg Q)] at small
    exact (not_le_of_gt small) (le_mul_of_one_le_right (sq_nonneg Q) hu)
  obtain ⟨hi,hj⟩ := nonsquare i j h
  simp [hi,hj]

/-- The three-place exponent with two independent coordinates on each
block, even if the joint rational rank d is below four. -/
theorem places {d L k T n : ℕ} (hd : 2 ≤ d) (hd' : d ≤ 4)
    (gap : L ≤ T) (last : n = T+k) :
    2*n+(d-2)*(n-T)+2*n+(d-2)*L =
        d*n+2*(L+k)+(4-d)*(T-L) ∧
    d*n+2*(L+k) ≤ 2*n+(d-2)*(n-T)+2*n+(d-2)*L := by
  have choices : d = 2 ∨ d = 3 ∨ d = 4 := by omega
  rcases choices with rfl|rfl|rfl <;> norm_num <;> omega

section Entropy
variable {ι : Type}

/-- Gibbs' inequality, for natural logarithms. -/
theorem gibbs (s : Finset ι) (p q : ι → ℝ)
    (hp : ∀ i ∈ s, 0 ≤ p i) (hq : ∀ i ∈ s, 0 < q i)
    (sp : ∑ i ∈ s, p i = 1) (sq : ∑ i ∈ s, q i = 1) :
    ∑ i ∈ s, -(p i * Real.log (p i)) ≤
    ∑ i ∈ s, -(p i * Real.log (q i)) := by
  have hi (i : ι) (e : i ∈ s) :
      -(p i * Real.log (p i)) ≤ q i - p i - p i * Real.log (q i) := by
    rcases (hp i e).eq_or_lt with h|h
    · rw [← h]
      simpa using (hq i e).le
    have hh := Real.log_le_sub_one_of_pos (div_pos (hq i e) h)
    rw [Real.log_div (hq i e).ne' h.ne'] at hh
    have he := mul_le_mul_of_nonneg_left hh h.le
    rw [mul_sub, mul_sub, mul_div_cancel₀ _ h.ne'] at he
    linarith
  have h := sum_le_sum hi
  simp only [sum_sub_distrib, sp, sq, sub_self, zero_sub] at h
  simpa only [sum_neg_distrib] using h

variable [DecidableEq ι]

/-- Entropy of the signed letter plus the cost of revealing its
first symbol, with the coefficients of the eight-block estimate. -/
theorem charge (s : Finset ι) (z : ι) (hz : z ∈ s) (p : ι → ℝ)
    (hp : ∀ i ∈ s, 0 ≤ p i) (sp : ∑ i ∈ s, p i = 1)
    (a : ℝ) (ha : 0 < a) (card : ((s.erase z).card : ℝ) = a*(a-1)) :
    (∑ i ∈ s, -(p i * Real.log (p i))) / 8 + p z / 2 * Real.log a ≤
      Real.log a / 2 + Real.log (1+a*(a-1)/a^4) / 8 := by
  let c := 1+a*(a-1)/a^4
  have hc : 0 < c := by
    unfold c
    rw [← card]
    positivity
  let q (i : ι) := (if i=z then 1 else 1/a^4)/c
  have hq (i : ι) (_ : i ∈ s) : 0 < q i := by
    unfold q
    split <;> positivity
  have sq : ∑ i ∈ s, q i = 1 := by
    unfold q
    simp only [div_eq_mul_inv]
    rw [← sum_mul, ← div_eq_mul_inv, ← add_sum_erase _ _ hz, ite_eq_left rfl]
    have e : (∑ i ∈ s.erase z, if i = z then (1:ℝ) else 1*(a^4)⁻¹) =
        ∑ _i ∈ s.erase z, (1:ℝ)/a^4 := by
      apply sum_congr rfl
      intro i hi
      rw [ite_eq_right (mem_erase.mp hi).1, div_eq_mul_inv]
    rw [e, sum_const, nsmul_eq_mul, card, ← mul_div_assoc, mul_one]
    exact div_self hc.ne'
  have h := gibbs s p q hp hq sp sq
  have lq (i : ι) : -(p i * Real.log (q i)) =
      p i * Real.log c + p i * (4 * Real.log a) -
      (if i=z then p i * (4 * Real.log a) else 0) := by
    unfold q
    by_cases e : i=z
    · rw [ite_eq_left e, ite_eq_left e, Real.log_div one_ne_zero hc.ne', Real.log_one]
      ring
    · rw [ite_eq_right e, ite_eq_right e,
        Real.log_div (by positivity) hc.ne', Real.log_div one_ne_zero (by positivity),
        Real.log_one, Real.log_pow]
      norm_num
      ring
  simp_rw [lq] at h
  rw [sum_sub_distrib, sum_add_distrib, ← sum_mul, ← sum_mul, sp,
      sum_ite_eq', ite_eq_left hz] at h
  change _ ≤ _ + Real.log c / 8
  linarith

end Entropy

set_option maxRecDepth 5000 in
theorem margins :
    (3:ℕ)^665 > 2^1054 ∧ (3:ℕ)^306 < 2^485 ∧
    (9:ℕ)^100 < 8^100 * 2^17 ∧
    (29:ℕ)^10000 < 27^10000 * 2^1031 ∧
    (2*(1054/665) - (7/4+2008/1000)*
      ((2*(485/306)-3)+(2-1054/665)*(485/306))
      - (2008/4000)*((2*(485/306)-3)*(17/100)+(2-1054/665)*(1031/10000)) : ℚ)
        > 23/1000 ∧
    (23/5000 : ℚ) > 1/250 ∧
    ((23/1000)/(7/4+2008/1000) : ℚ) > 6/1000 ∧
    (2*(7/4+251/1000) : ℚ) = 4+2/1000 ∧
    (2*(8*(251/1000)) : ℚ) > 4 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  norm_num

#print axioms recover
#print axioms charge
#print axioms places
#print axioms margins
end HalfEntropy
