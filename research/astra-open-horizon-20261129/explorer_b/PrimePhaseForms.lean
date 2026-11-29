import Std

namespace CollatzHorizon.PrimePhaseForms

/-- An affine lift through a block whose denominator, numerator and
positive intercept are D, A and C. -/
theorem phaseLift (u D A a b C t : Nat) (edge : D*b = A*a+C) :
    D*(b+u*A*t) = A*(a+u*D*t)+C := by
  rw [Nat.mul_add, Nat.mul_add, edge]
  grind

/-- All prime factors in the pairwise determinant come from the
common slope factor u and the positive local block numerator C. -/
theorem determinant (u D A a b C : Nat) (edge : D*b = A*a+C) :
    (u*D)*b = (u*A)*a + u*C := by
  rw [Nat.mul_assoc, edge, Nat.mul_add, Nat.mul_assoc]

/-- Two high phases with a positive cleared local intercept cannot
coincide. This uses the original positive integer x. -/
theorem differentAboveIntercept (D A C x y : Nat)
    (positive : 0 < C) (edge : D*y = A*x+C) (large : C < x) : x ≠ y := by
  intro same
  subst y
  by_cases order : D ≤ A
  · have bound := Nat.mul_le_mul_right x order
    omega
  · have bound := Nat.mul_le_mul_right x (show A+1 ≤ D by omega)
    rw [Nat.add_mul, Nat.one_mul] at bound
    omega

#print axioms phaseLift
#print axioms determinant
#print axioms differentAboveIntercept

end CollatzHorizon.PrimePhaseForms
