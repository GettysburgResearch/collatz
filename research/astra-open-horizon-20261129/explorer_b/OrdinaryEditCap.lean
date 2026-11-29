import Std

namespace CollatzHorizon.OrdinaryEditCap

/-- A rational cap a/b on a signed comparator, represented with denominator d,
transports backwards on a matched native odd step. -/
theorem matchedOddBack (a b d u u' v v' : Nat) (hba : b ≤ a)
    (hu : 2*u' = 3*u+1) (hv : 3*v ≤ 2*v'+d)
    (hcap : b*v' ≤ a*d*u') :
    3*b*v ≤ a*d*(3*u+2) := by
  have h1 := Nat.mul_le_mul_left b hv
  have h2 := Nat.mul_le_mul_left 2 hcap
  have h3 := congrArg (fun z => a*d*z) hu
  have h4 := Nat.mul_le_mul_right d hba
  grind

/-- The same denominator-cleared cap on a held or halved coordinate. -/
theorem editedBack (a b d u u' v v' : Nat) (hba : b ≤ a) (hu' : 1 ≤ u')
    (hu : u' ≤ 2*u) (hcap : b*v' ≤ a*d*u')
    (hv : v ≤ 2*v' ∨ 3*v ≤ 2*v'+d) :
    b*v ≤ 4*a*d*u := by
  have h1 := Nat.mul_le_mul_left (a*d) hu
  have h2 := Nat.mul_le_mul_right d hba
  have h3 := Nat.mul_le_mul_left (a*d) hu'
  have h4 := Nat.mul_le_mul_left 2 hcap
  rcases hv with he | ho
  · have h := Nat.mul_le_mul_left b he
    grind
  · have h := Nat.mul_le_mul_left b ho
    grind

#print axioms matchedOddBack
#print axioms editedBack

end CollatzHorizon.OrdinaryEditCap
