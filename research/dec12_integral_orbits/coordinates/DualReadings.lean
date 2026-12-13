import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

/-!
Finite arithmetic in DUAL_READINGS.md. The positions p are in
increasing order, starting with the least significant read in P.
-/
namespace Collatz.DualReadings
open Finset

def poly (J : ℕ) (p q : ℕ → ℕ) (a : ℕ → ℤ) : ℤ :=
  ∑ i ∈ range J, (2:ℤ)^(p i) * 3^(q i) * a i

/-- Detect the least significant nonzero digit even with varying
odd factors and signed coefficients. -/
theorem peel (p q b : ℕ) (a : ℤ) (ha : |a| < 2^b)
    (div : (2:ℤ)^(p+b) ∣ (2:ℤ)^p * 3^q * a) : a = 0 := by
  rw [pow_add, mul_assoc, mul_dvd_mul_iff_left
    (pow_ne_zero p (by decide : (2:ℤ) ≠ 0))] at div
  rw [← Int.natAbs_dvd_natAbs, Int.natAbs_mul,
    Int.natAbs_pow, Int.natAbs_pow] at div
  have cop : ((2:ℤ).natAbs^b).Coprime ((3:ℤ).natAbs^q) :=
    Nat.Coprime.pow b q (by decide)
  have d := cop.dvd_of_dvd_mul_left div
  rw [← Int.natAbs_pow, Int.natAbs_dvd_natAbs] at d
  apply Int.eq_zero_of_dvd_of_natAbs_lt_natAbs d
  have e : (0:ℤ) ≤ 2^b := pow_nonneg (by decide) _
  rw [← Int.ofNat_lt, Int.natCast_natAbs, Int.natCast_natAbs, abs_of_nonneg e]
  exact ha

theorem detect (J : ℕ) (p q b : ℕ → ℕ) (a : ℕ → ℤ)
    (order : ∀ i j, i < j → j < J → p i + b i ≤ p j)
    (digits : ∀ i < J, |a i| < 2^(b i))
    (zero : poly J p q a = 0) : ∀ i < J, a i = 0 := by
  induction J generalizing p q b a with
  | zero => simp
  | succ J ih =>
    unfold poly at zero
    rw [sum_range_succ'] at zero
    have div : (2:ℤ)^(p 0 + b 0) ∣
        ∑ i ∈ range J, (2:ℤ)^(p (i+1)) * 3^(q (i+1)) * a (i+1) := by
      apply dvd_sum
      intro i hi
      apply dvd_mul_of_dvd_left
      apply dvd_mul_of_dvd_left
      exact pow_dvd_pow _ (order 0 (i+1) (by omega)
        (Nat.succ_lt_succ (mem_range.mp hi)))
    have h : a 0 = 0 := by
      apply peel (p 0) (q 0) (b 0) _ (digits 0 (by omega))
      rw [← neg_eq_iff_add_eq_zero.mpr zero]
      exact dvd_neg.mpr div
    rw [h,mul_zero,add_zero] at zero
    intro i hi
    cases i with
    | zero => exact h
    | succ i =>
      exact ih (fun j => p (j+1)) (fun j => q (j+1))
        (fun j => b (j+1)) (fun j => a (j+1))
        (fun j k hj hk => order _ _ (Nat.succ_lt_succ hj) (Nat.succ_lt_succ hk))
        (fun j hj => digits _ (Nat.succ_lt_succ hj)) zero i
        (Nat.lt_of_succ_lt_succ hi)

theorem injective (J : ℕ) (p q b : ℕ → ℕ) (a a' : ℕ → ℤ)
    (order : ∀ i j, i < j → j < J → p i + b i ≤ p j)
    (digits : ∀ i < J, 0 ≤ a i ∧ a i < 2^(b i))
    (digits' : ∀ i < J, 0 ≤ a' i ∧ a' i < 2^(b i))
    (eq : poly J p q a = poly J p q a') : ∀ i < J, a i = a' i := by
  have e : poly J p q (fun i => a i - a' i) = 0 := by
    unfold poly at *
    simp only [mul_sub, sum_sub_distrib, eq, sub_self]
  intro i hi
  exact sub_eq_zero.mp (detect J p q b (fun j => a j - a' j) order
    (fun j hj => by have := digits j hj; have := digits' j hj; rw [abs_lt]; omega) e i hi)

/-- Clear the power-of-two denominators in (5) by M and apply
the relation at the two extreme starts. -/
theorem cancellation (J : ℕ) (p q : ℕ → ℕ) (c w : ℕ → ℤ)
    (M D U : ℤ) (rel : ∑ i ∈ range J, c i * w i = 0)
    (error : ∀ i < J,
      |c i * ((2:ℤ)^(p i) * 3^(q i) * D - M * w i)| ≤ U) :
    |poly J p q c * D| ≤ (J:ℤ) * U := by
  have e : poly J p q c * D =
      ∑ i ∈ range J, c i * ((2:ℤ)^(p i) * 3^(q i) * D - M * w i) := by
    unfold poly
    have h : M * (∑ i ∈ range J, c i * w i) = 0 := by rw [rel,mul_zero]
    rw [← sub_zero ((∑ i ∈ range J, (2:ℤ)^(p i)*3^(q i)*c i) * D), ← h,
      Finset.sum_mul, Finset.mul_sum, ← sum_sub_distrib]
    apply sum_congr rfl
    intro i _
    ring
  rw [e]
  apply (abs_sum_le_sum_abs _ _).trans
  have sumU : (∑ _i ∈ range J, U) = (J:ℤ) * U := by simp
  rw [← sumU]
  exact sum_le_sum fun i hi => error i (mem_range.mp hi)

#print axioms injective
#print axioms cancellation
end Collatz.DualReadings
