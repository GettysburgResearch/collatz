import Std

namespace CollatzEditCover.NativeScalarCrossing

/-- G is the positive numerator of minus the first crossing shadow after
clearing the native dyadic denominator. Its size is below one third. -/
theorem two_native_bits_remain {A E translated outer G : Nat}
    (identity : 2^E * translated = 2^A * outer + G)
    (positive : 0 < G) (crossing : 3*G < 2^A) :
    E + 2 ≤ A := by
  cases A with
  | zero => simp at crossing; omega
  | succ a =>
    by_cases enough : E + 2 ≤ a + 1
    · exact enough
    · have le : a ≤ E := by omega
      have left : 2^a ∣ 2^E * translated :=
        Nat.dvd_trans (Nat.pow_dvd_pow 2 le) (Nat.dvd_mul_right _ _)
      have first : 2^a ∣ 2^(a+1) * outer :=
        Nat.dvd_trans (Nat.pow_dvd_pow 2 (by omega)) (Nat.dvd_mul_right _ _)
      rw [identity] at left
      have divides : 2^a ∣ G := (Nat.dvd_add_iff_right first).mpr left
      have lower := Nat.le_of_dvd positive divides
      rw [Nat.pow_succ] at crossing
      omega

/-- The small positive difference recovers the unique truncated candidate
and certifies that it lies strictly below the scalar translate. -/
theorem floor_candidate {translated outer scale gap : Nat}
    (identity : translated = outer * scale + gap)
    (positive : 0 < gap) (small : 3*gap < scale) :
    translated / scale = outer ∧ outer * scale < translated := by
  have lo : outer * scale ≤ translated := by omega
  have hi : translated < (outer+1) * scale := by
    rw [Nat.add_mul, Nat.one_mul]
    omega
  exact ⟨Nat.div_eq_of_lt_le lo hi, by omega⟩

#print axioms two_native_bits_remain
#print axioms floor_candidate

end CollatzEditCover.NativeScalarCrossing
