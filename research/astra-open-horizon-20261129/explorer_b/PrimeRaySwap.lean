import Std

namespace CollatzHorizon.PrimeRaySwap

def grade : List Bool → Nat
  | [] => 0
  | false :: tail => grade tail
  | true :: tail => grade tail + 1

def intercept : List Bool → Nat
  | [] => 0
  | false :: tail => 2 * intercept tail
  | true :: tail => 3 ^ grade tail + 2 * intercept tail

theorem gradeAppend (u v : List Bool) : grade (u ++ v) = grade u + grade v := by
  induction u with
  | nil => simp [grade]
  | cons b u ih =>
    cases b <;> simp [grade, ih] <;> omega

theorem prefixDifference (u a b : List Bool) (h : grade a = grade b) (d : Nat)
    (hd : intercept a = intercept b + d) :
    intercept (u ++ a) = intercept (u ++ b) + 2 ^ u.length * d := by
  induction u with
  | nil => simpa using hd
  | cons bit u ih =>
    cases bit <;>
      simp only [List.cons_append, intercept, List.length_cons,
        Nat.pow_succ, gradeAppend, h, ih] <;> grind

/-- Moving the one bit from the first to the second position adds
exactly one 2,3-unit to the entire cleared affine intercept. -/
theorem swapDifference (u v : List Bool) :
    intercept (u ++ false :: true :: v) =
    intercept (u ++ true :: false :: v) + 2 ^ u.length * 3 ^ grade v := by
  apply prefixDifference
  · simp [grade]
  · simp only [intercept, grade]
    omega

#print axioms gradeAppend
#print axioms prefixDifference
#print axioms swapDifference

end CollatzHorizon.PrimeRaySwap
