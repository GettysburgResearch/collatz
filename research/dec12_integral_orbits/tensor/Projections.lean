import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Int.ModEq
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Rat
import Mathlib.Algebra.Order.Ring.Abs

/-! Scalar block records and weighted collisions. In the application the
sequence Y is any fixed integral linear projection of the folded odd states,
and F is the corresponding projection of the forces. -/
namespace Collatz.IntegerProjection

def record (B : ℕ → ℕ) (F : ℕ → ℤ) (n : ℕ) : ℤ :=
  ∑ i ∈ Finset.range n, (3:ℤ) ^ (n - 1 - i) * 2 ^ B i * F i

theorem unfold_block (B : ℕ → ℕ) (Y F : ℕ → ℤ) (n : ℕ)
    (base : B 0 = 0)
    (step : ∀ i < n, (2:ℤ) ^ B (i+1) * Y (i+1) =
      2 ^ B i * (3 * Y i + F i)) :
    (2:ℤ) ^ B n * Y n = 3 ^ n * Y 0 + record B F n := by
  induction n with
  | zero => simp [base, record]
  | succ n ih =>
    have hrec : record B F (n+1) = 3 * record B F n + 2 ^ B n * F n := by
      unfold record
      rw [Finset.sum_range_succ, Finset.mul_sum]
      congr 1
      · apply Finset.sum_congr rfl
        intro i hi
        have hi' := Finset.mem_range.mp hi
        rw [show n+1-1-i = n-1-i+1 by omega, pow_succ]
        ring
      · simp
    rw [hrec, step n (by omega), pow_succ]
    have h := ih fun i hi => step i (by omega)
    linarith only [h]

theorem record_bound (B : ℕ → ℕ) (F : ℕ → ℤ) (n : ℕ) (C T : ℤ)
    (hC : 0 ≤ C) (bound : ∀ i < n, |F i| ≤ C)
    (scale : ∀ i < n, (3:ℤ) ^ (n-1-i) * 2 ^ B i ≤ T) :
    |record B F n| ≤ n * (T*C) := by
  unfold record
  calc
    _ ≤ _ := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ _ ∈ Finset.range n, T * C := by
      apply Finset.sum_le_sum
      intro i hi
      have hi' := Finset.mem_range.mp hi
      have hp : (0:ℤ) ≤ 3 ^ (n-1-i) * 2 ^ B i :=
        mul_nonneg (pow_nonneg (by decide) _) (pow_nonneg (by decide) _)
      rw [abs_mul, abs_of_nonneg hp]
      exact (mul_le_mul_of_nonneg_left (bound i hi') hp).trans
        (mul_le_mul_of_nonneg_right (scale i hi') hC)
    _ = _ := by simp

theorem terminal_congruence (n k : ℕ) (x y z : ℤ)
    (h : (2:ℤ) ^ k * (x-y) = 3 ^ n * z) :
    (3:ℤ) ^ n ∣ x-y := by
  have hmod : (2:ℤ) ^ k * y ≡ 2 ^ k * x [ZMOD (3:ℤ) ^ n] := by
    rw [Int.modEq_iff_dvd, ← mul_sub]
    exact ⟨z,h⟩
  have hcop : ((3:ℤ) ^ n).gcd (2 ^ k) = 1 := by
    rw [Int.gcd_eq_natAbs_gcd_natAbs, Int.natAbs_pow, Int.natAbs_pow]
    exact ((by decide : Nat.Coprime 3 2).pow_left n).pow_right k
  have hm := Int.ModEq.cancel_left_div_gcd
    (pow_pos (by decide : (0:ℤ) < 3) n) hmod
  rw [hcop, Nat.cast_one, Int.ediv_one, Int.modEq_iff_dvd] at hm
  exact hm

/-- p is the joint weight table of two finite records. This works with
unscaled counts or arbitrary nonnegative rational weights. -/
theorem compare_collision {ι κ : Type} (s : Finset ι) (t : Finset κ)
    (p : ι → κ → ℚ) (M : ℕ)
    (hn : ∀ i ∈ s, ∀ j ∈ t, 0 ≤ p i j)
    (hc : ∀ i ∈ s, (t.filter fun j => p i j ≠ 0).card ≤ M) :
    (∑ i ∈ s, (∑ j ∈ t, p i j)^2) ≤
      (M:ℚ) * ∑ j ∈ t, (∑ i ∈ s, p i j)^2 := by
  calc
    _ ≤ ∑ i ∈ s, (M:ℚ) * ∑ j ∈ t, p i j ^ 2 := by
      apply Finset.sum_le_sum
      intro i hi
      let u := t.filter fun j => p i j ≠ 0
      have hsum : ∑ j ∈ u, p i j = ∑ j ∈ t, p i j := by
        unfold u
        rw [Finset.sum_filter]
        apply Finset.sum_congr rfl
        intro j _
        by_cases hz : p i j = 0 <;> simp [hz]
      have hsq : ∑ j ∈ u, p i j ^ 2 = ∑ j ∈ t, p i j ^ 2 := by
        unfold u
        rw [Finset.sum_filter]
        apply Finset.sum_congr rfl
        intro j _
        by_cases hz : p i j = 0 <;> simp [hz]
      have h := Finset.sum_mul_sq_le_sq_mul_sq u (fun _ => (1:ℚ)) (p i)
      simp only [one_mul, one_pow, Finset.sum_const, nsmul_eq_mul, mul_one,
        hsum, hsq] at h
      exact h.trans <| mul_le_mul_of_nonneg_right
        (Nat.cast_le.mpr (hc i hi)) (Finset.sum_nonneg fun _ _ => sq_nonneg _)
    _ ≤ _ := by
      rw [← Finset.mul_sum, Finset.sum_comm]
      apply mul_le_mul_of_nonneg_left _ (Nat.cast_nonneg _)
      exact Finset.sum_le_sum fun j hj =>
        Finset.sum_sq_le_sq_sum_of_nonneg fun i hi => hn i hi j hj

#print axioms unfold_block
#print axioms record_bound
#print axioms terminal_congruence
#print axioms compare_collision
end Collatz.IntegerProjection
