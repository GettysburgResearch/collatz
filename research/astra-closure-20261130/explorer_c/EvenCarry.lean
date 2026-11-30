import Std

namespace EvenCarry

def grade : List Bool → Nat
  | [] => 0
  | b :: tail => (if b then 1 else 0) + grade tail

def carry : List Bool → Nat
  | [] => 0
  | b :: tail => (if b then 3 ^ grade tail else 0) + 2 * carry tail

theorem appendEvenGrade (w : List Bool) : grade (w ++ [false]) = grade w := by
  induction w with
  | nil => rfl
  | cons b w ih => simp [grade, ih]

theorem appendEvenCarry (w : List Bool) : carry (w ++ [false]) = carry w := by
  induction w with
  | nil => rfl
  | cons b w ih => simp [carry, appendEvenGrade, ih]

theorem evenTotalContinuation (w : List Bool) :
    grade (false :: w) = grade (w ++ [false]) ∧
    carry (false :: w) = carry (w ++ [false]) + carry (w ++ [false]) := by
  simp [grade, carry, appendEvenGrade, appendEvenCarry, Nat.two_mul]

end EvenCarry

#print axioms EvenCarry.appendEvenGrade
#print axioms EvenCarry.appendEvenCarry
#print axioms EvenCarry.evenTotalContinuation
