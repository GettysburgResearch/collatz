import Std

namespace ExtremalDates

-- Every positive odd ternary-unit target admits a unit odd inverse in four divisions.
theorem short_unit_inverse (y : Nat) (odd : y % 2 = 1) (unit : y % 3 ≠ 0) :
    ∃ e u : Nat, 1 ≤ e ∧ e ≤ 4 ∧ u % 2 = 1 ∧ u % 3 ≠ 0 ∧ 2^e * y = 3*u+1 := by
  have cases : y % 18 = 1 ∨ y % 18 = 5 ∨ y % 18 = 7 ∨
      y % 18 = 11 ∨ y % 18 = 13 ∨ y % 18 = 17 := by omega
  rcases cases with h | h | h | h | h | h
  · exact ⟨2, 24*(y/18)+1, by decide, by decide, by omega, by omega, by omega⟩
  · exact ⟨3, 48*(y/18)+13, by decide, by decide, by omega, by omega, by omega⟩
  · exact ⟨4, 96*(y/18)+37, by decide, by decide, by omega, by omega, by omega⟩
  · exact ⟨1, 12*(y/18)+7, by decide, by decide, by omega, by omega, by omega⟩
  · exact ⟨2, 24*(y/18)+17, by decide, by decide, by omega, by omega, by omega⟩
  · exact ⟨1, 12*(y/18)+11, by decide, by decide, by omega, by omega, by omega⟩

-- A nonnegative effective exponent gives the exact native numerator.
theorem native_numerator (P x y : Nat) (lo : 3*x < P*y)
    (hi : P*y ≤ 3*x+1) : P*y = 3*x+1 := by omega

-- A negative exponent with denominator 2B yields a strictly internal odd digit.
theorem switch_digit (B x y : Nat) (odd : y % 2 = 1)
    (lo : 3*(2*B)*x < y) (hi : y ≤ 3*(2*B)*x+2*B) :
    ∃ r : Nat, y = 3*(2*B)*x+r ∧ 0 < r ∧ r < 2*B ∧ r%2=1 := by
  let base := 3*(2*B)*x
  have even : base % 2 = 0 := by
    simp [base, Nat.mul_mod]
  exact ⟨y-base, by change y=base+(y-base); omega,
    by change base < y at lo; omega, by change base < y at lo; change y ≤ base+2*B at hi; omega,
    by change base < y at lo; omega⟩

-- The common-height even competitor at a switch.
theorem switch_partner_gap (B P x y z r : Nat)
    (native : P*y=3*x+1) (switched : z=B*(3*x)+r) (bound : r ≤ B) :
    B*P*y=z+(B-r) := by
  rw [Nat.mul_assoc, native, Nat.mul_add, switched, Nat.mul_one]
  omega

#print axioms short_unit_inverse
#print axioms native_numerator
#print axioms switch_digit
#print axioms switch_partner_gap

end ExtremalDates
