import Std

namespace CollatzEditCover.SignedClockFrontier

/-- The weight of the signed three-step cycle controls the power ratio
when a competitor uses at most the native odd count. -/
private theorem no_extra {s t q r : Nat}
    (weight : 2*t + 3*r ≤ 2*s + 3*q) (hr : r ≤ q) :
    2^t * 3^r ≤ 2^s * 3^q := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hr
  have exponents : t*2 ≤ s*2 + 3*d := by omega
  have squares : (2^t)^2 ≤ (2^s * 3^d)^2 := by
    calc
      (2^t)^2 = 2^(t*2) := (Nat.pow_mul 2 t 2).symm
      _ ≤ 2^(s*2 + 3*d) := Nat.pow_le_pow_right (by decide) exponents
      _ = (2^s)^2 * (2^3)^d := by rw [Nat.pow_add, Nat.pow_mul, Nat.pow_mul]
      _ ≤ (2^s)^2 * (3^2)^d :=
        Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by decide) d)
      _ = (2^s * 3^d)^2 := by
        rw [Nat.mul_pow, ← Nat.pow_mul 3 2 d, ← Nat.pow_mul 3 d 2, Nat.mul_comm 2 d]
  have smaller : 2^t ≤ 2^s * 3^d := by
    by_cases h : 2^t ≤ 2^s * 3^d
    · exact h
    · have bad := Nat.pow_lt_pow_left (Nat.not_le.mp h) (by decide : 2 ≠ 0)
      omega
  calc
    2^t * 3^r ≤ (2^s * 3^d) * 3^r := Nat.mul_le_mul_right _ smaller
    _ = 2^s * 3^(r+d) := by rw [Nat.pow_add]; ac_rfl

theorem inverse_clock_bound {s t q r : Nat}
    (weight : 2*t + 3*r ≤ 2*s + 3*q) (extra : r ≤ q+1) :
    2^t * 3^r ≤ 2^s * 3^q := by
  by_cases hr : r ≤ q
  · exact no_extra weight hr
  · have er : r = q+1 := by omega
    have et : t+2 ≤ s := by omega
    calc
      2^t * 3^r = (2^t * 3) * 3^q := by rw [er, Nat.pow_succ]; ac_rfl
      _ ≤ (2^t * 4) * 3^q := Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ (by decide))
      _ = 2^(t+2) * 3^q := by rw [Nat.pow_add]
      _ ≤ 2^s * 3^q := Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by decide) et)

/-- Once a positive input prefix is fixed, the extra input trit leaves an
integer when the endpoint displacement is pulled through one extra odd. -/
theorem extra_trit_divisibility {d q r : Nat} (h : 3^(q+1) ∣ d) (hr : r ≤ q+1) :
    3^r ∣ d := Nat.dvd_trans (Nat.pow_dvd_pow 3 hr) h

#print axioms inverse_clock_bound
#print axioms extra_trit_divisibility

end CollatzEditCover.SignedClockFrontier
