import scales.Eliminate

/-! The guard on a failed test after its denominator has cleared. -/
namespace SerialGuard

def nextZ (z : ℤ) := if z % 2 = 0 then z / 2 else (3*z+1)/2

def run : ℕ → ℤ → ℤ
  | 0, z => z
  | n+1, z => run n (nextZ z)

def odds : ℕ → ℤ → ℕ
  | 0, _ => 0
  | n+1, z => (if z % 2 = 0 then 0 else 1) + odds n (nextZ z)

theorem cost (n : ℕ) (z : ℤ) (nz : z ≠ 0) :
    run n z ≠ 0 ∧ 2^n * |run n z| ≤ 2^(2*odds n z) * |z| := by
  induction n generalizing z with
  | zero => simp [run,odds,nz]
  | succ n ih =>
    have step : nextZ z ≠ 0 := by unfold nextZ; split <;> omega
    obtain ⟨non,h⟩ := ih _ step
    refine ⟨non,?_⟩
    have one : 2 * |nextZ z| ≤ 2^(2*(if z % 2 = 0 then 0 else 1) : ℕ) * |z| := by
      unfold nextZ
      split <;> simp only [mul_zero,mul_one,pow_zero,one_mul,pow_succ] <;>
        simp only [abs_eq_max_neg] <;> omega
    rw [run,odds,pow_succ',mul_assoc,Nat.mul_add,pow_add,mul_assoc]
    calc
      _ ≤ 2 * (2^(2*odds n (nextZ z)) * |nextZ z|) :=
        mul_le_mul_of_nonneg_left h (by decide)
      _ ≤ _ := by
        rw [mul_left_comm (2:ℤ),mul_left_comm _ (2^(2*odds n (nextZ z)) : ℤ)]
        exact mul_le_mul_of_nonneg_left one (by positivity)

theorem overspend (n B P : ℕ) (z : ℤ) (nz : z ≠ 0) (small : |z| ≤ 2^B)
    (long : B + 2*P < n) : P < odds n z := by
  obtain ⟨non,h⟩ := cost n z nz
  have h1 : (1:ℤ) ≤ |run n z| := by rw [abs_eq_max_neg]; omega
  have bound : (2:ℤ)^n ≤ 2^(2*odds n z+B) := calc
    _ = (2:ℤ)^n * 1 := by simp
    _ ≤ _ := mul_le_mul_of_nonneg_left h1 (by positivity)
    _ ≤ _ := h
    _ ≤ _ := by rw [pow_add]; exact mul_le_mul_of_nonneg_left small (by positivity)
  by_contra! low
  exact (not_lt_of_ge bound) (pow_lt_pow_right₀ (by decide) (by omega))

#print axioms overspend
end SerialGuard
