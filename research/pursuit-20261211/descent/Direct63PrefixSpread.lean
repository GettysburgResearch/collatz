import Std

/-! Finite local calculations in PREFIX_SPREAD.md. -/
namespace Direct63.PrefixSpread

/-- Count identical letters in two independent uniform draws
    from the same nonempty class, without dividing by its size. -/
theorem agreements (a b c : Nat) :
    (a+b)^2 ≤ 2*(a^2+b^2) ∧ (a+b+c)^2 ≤ 3*(a^2+b^2+c^2) := by
  have aux (x y : Nat) : 2*x*y ≤ x^2+y^2 := by
    rcases Nat.le_total x y with h | h
    · obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le h
      grind
    · obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le h
      grind
  have ab := aux a b
  have ac := aux a c
  have bc := aux b c
  grind

/-- A signed ternary carry decodes the last digit of a difference. -/
theorem digit {u v c d a : Int}
    (ha : a % 3 ≠ 0) (hc : -1 ≤ c ∧ c ≤ 1) (hd : -1 ≤ d ∧ d ≤ 1)
    (h : 3*u + a*c = 3*v + a*d) : c = d ∧ u = v := by
  have cc : c = -1 ∨ c = 0 ∨ c = 1 := by omega
  have dd : d = -1 ∨ d = 0 ∨ d = 1 := by omega
  rcases cc with rfl | rfl | rfl <;>
    rcases dd with rfl | rfl | rfl <;> simp at h <;> omega

set_option exponentiation.threshold 200000 in
set_option maxHeartbeats 5000000 in
theorem margins :
    2^158496 < 3^100000 ∧ 3^100000 < 2^158497 ∧
    100000*(10*41504*158497 + 9*16994*100000) <
      31972*16*158496*100000 ∧
    31972 < 41503 ∧ 3*(31972 + 1360) < 100000 := by
  decide +kernel

end Direct63.PrefixSpread

#print axioms Direct63.PrefixSpread.agreements
#print axioms Direct63.PrefixSpread.digit
#print axioms Direct63.PrefixSpread.margins
