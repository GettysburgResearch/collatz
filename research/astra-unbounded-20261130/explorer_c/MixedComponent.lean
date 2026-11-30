import Std

namespace MixedComponent

/-- The next affine constant for a chronological word whose current
denominator is d.  The constant in the numerator of its odd extension
is 3*C+d, so the endpoint congruence reduces to the final trit. -/
theorem lastOddLedger (d c y : Int) :
    2*d*y-(3*c+d) = d*(2*y-1)-3*c := by grind

/-- The exact affine difference survives inverse transport independently
of the intercept, including an inverse on a nonordinary coordinate. -/
theorem oddInverseDifference (y h : Rat) :
    (2*(y+h)-1)/3 - (2*y-1)/3 = 2*h/3 := by grind

theorem evenInverseDifference (y h : Rat) :
    2*(y+h)-2*y=2*h := by grind

/-- One free choice at each successive inverse edge. Lists retain
multiplicity when products from different words have equal value. -/
def wordWeights (even odd : Rat) : Nat → List Rat
  | 0 => [1]
  | n+1 =>
    let prior := wordWeights even odd n
    prior.map (even * ·) ++ prior.map (odd * ·)

private theorem sumScale (a : Rat) (xs : List Rat) :
    (xs.map (a * ·)).sum = a*xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Rat.mul_add]

theorem distinctWordWeightSum (even odd : Rat) (n : Nat) :
    (wordWeights even odd n).sum = (even+odd)^n := by
  induction n with
  | zero => simp [wordWeights, Rat.add_zero]
  | succ n ih =>
    simp [wordWeights, List.sum_append, sumScale, ih, Rat.pow_succ]
    grind

theorem lastOddFirstEntryWeight (even odd tail : Rat) (n : Nat) :
    ((wordWeights even odd n).map ((tail*odd) * ·)).sum =
      (tail*odd)*(even+odd)^n := by
  rw [sumScale, distinctWordWeightSum]

#print axioms lastOddLedger
#print axioms oddInverseDifference
#print axioms evenInverseDifference
#print axioms distinctWordWeightSum
#print axioms lastOddFirstEntryWeight

end MixedComponent
