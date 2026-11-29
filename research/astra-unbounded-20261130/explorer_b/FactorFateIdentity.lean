import Std

namespace NearEqualFactors

/-- The exact indicator in terms of order-one and order-two moments. -/
theorem mismatchIndicator (x y z : Int)
    (hx : x = 0 ∨ x = 1) (hy : y = 0 ∨ y = 1) (hz : z = 0 ∨ z = 1) :
    (if x = y ∧ x ≠ z then (1 : Int) else 0) = x * y + z - x * z - y * z := by
  rcases hx with rfl | rfl <;> rcases hy with rfl | rfl <;>
    rcases hz with rfl | rfl <;> decide

/-- Integer masses with the same one-coordinate and pairwise proportions.
The two mismatch orientations together have the forced numerator B*(D-B). -/
theorem mismatchMass
    (n001 n011 n101 n110 n111 d b : Int)
    (hZ : n001 + n011 + n101 + n111 = d*b)
    (hXY : n110 + n111 = b*b)
    (hXZ : n101 + n111 = b*b)
    (hYZ : n011 + n111 = b*b) :
    n001 + n110 = b*(d-b) := by
  rw [Int.mul_sub, Int.mul_comm b d]
  omega

#print axioms mismatchIndicator
#print axioms mismatchMass
end NearEqualFactors
