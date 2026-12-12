import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! Finite pressure estimate for POSITIVE_SPECTRUM, §§3-4. -/
namespace CriticalSum
open Finset
noncomputable section
variable {ι : Type*}

/-- The sum of live expectations through at most n dates, starting at x. -/
def live (A : Finset ι) (p Y : ι → ℝ) (R : ℝ) : ℕ → ℝ → ℝ
  | 0, _ => 0
  | n+1, x => if x ≤ R then x + ∑ i ∈ A, p i * live A p Y R n (x * Y i) else 0

/-- Stopping by an upper barrier costs a constant independent of the horizon.
Sub-probability kernels allow finite truncations of countable alphabets. -/
theorem budget (A : Finset ι) (p Y : ι → ℝ) (B R M : ℝ)
    (hp : ∀ i ∈ A, 0 ≤ p i) (hs : ∑ i ∈ A, p i ≤ 1)
    (hb : ∀ i ∈ A, 0 ≤ Y i ∧ Y i ≤ B) (hr : 0 ≤ R)
    (hm : M ≤ ∑ i ∈ A, p i * Y i)
    (n : ℕ) (x : ℝ) (hx : 0 ≤ x) (h : x ≤ B*R) :
    (M-1) * live A p Y R n x ≤ B*R - x := by
  induction n generalizing x with
  | zero => simp only [live, mul_zero]; linarith
  | succ n ih =>
    rw [live]
    split
    next hxr =>
      have hbr : 0 ≤ B*R := hx.trans h
      have step :
          (M-1)*(∑ i ∈ A, p i * live A p Y R n (x*Y i))
          ≤ ∑ i ∈ A, p i * (B*R - x*Y i) := by
        rw [Finset.mul_sum]
        apply sum_le_sum
        intro i hi
        obtain ⟨hyi,hyb⟩ := hb i hi
        have hb' : x*Y i ≤ B*R := by
          rw [mul_comm B]
          exact mul_le_mul hxr hyb hyi hr
        rw [mul_left_comm (M-1) (p i)]
        exact mul_le_mul_of_nonneg_left (ih _ (mul_nonneg hx hyi) hb') (hp i hi)
      simp_rw [mul_sub (p _) (B*R), mul_left_comm (p _) x] at step
      rw [sum_sub_distrib, ← Finset.sum_mul, ← Finset.mul_sum] at step
      linarith [mul_le_mul_of_nonneg_right hs hbr, mul_le_mul_of_nonneg_left hm hx]
    next => rw [mul_zero]; linarith

theorem horizon (A : Finset ι) (p Y : ι → ℝ) (B R M : ℝ)
    (hp : ∀ i ∈ A, 0 ≤ p i) (hs : ∑ i ∈ A, p i ≤ 1)
    (hb : ∀ i ∈ A, 0 ≤ Y i ∧ Y i ≤ B) (hr : 0 ≤ R)
    (h1 : 1 ≤ B*R) (hm : M ≤ ∑ i ∈ A, p i * Y i) (hM : 1 < M)
    (n : ℕ) : live A p Y R n 1 ≤ (B*R-1)/(M-1) := by
  apply (le_div_iff₀ (sub_pos.mpr hM)).mpr
  rw [mul_comm]
  exact budget A p Y B R M hp hs hb hr hm n 1 (by norm_num) h1

/-- The exponent in the stopped bound converts the rival probability
back to precisely its share in the synchronous overlap. -/
theorem balance (B r t a m : ℝ) (hb : 0 < B) (hr : 0 < r) (ht : t*a = 1) :
    m*r * (B * r^(-t))^(a-1) = B^(a-1) * (m*r^t) := by
  rw [Real.mul_rpow hb.le (Real.rpow_pos_of_pos hr _).le,
    ← Real.rpow_mul hr.le, show -t * (a-1) = t-1 by linarith,
    Real.rpow_sub hr, Real.rpow_one]
  field_simp

#print axioms budget
#print axioms horizon
#print axioms balance
end
end CriticalSum
