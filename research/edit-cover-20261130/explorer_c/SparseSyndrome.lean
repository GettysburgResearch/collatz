import Std

/-
  Finite algebraic kernels for the sparse ordinary edit syndrome. The values
  below are integers. Positivity, parity replay, edit search and complexity
  are separate written/computational arguments in the accompanying note.
-/
namespace SparseSyndrome

/-- Length and grade powers, together with the accumulated signed defect. -/
structure Totals where
  lengthPower : Int
  gradePower : Int
  defect : Int

/-- The comparator scales for a new column and its native-height defect. -/
structure Column where
  lengthFactor : Int
  gradeFactor : Int
  defect : Int

def append (t : Totals) (c : Column) : Totals :=
  ⟨t.lengthPower * c.lengthFactor,
   c.gradeFactor * t.gradePower,
   c.gradeFactor * t.defect + t.lengthPower * c.defect⟩

/-- Telescoping one more column without dividing or losing an edit term. -/
theorem append_identity (t : Totals) (c : Column) (start prev next : Int)
    (past : t.lengthPower * prev = t.gradePower * start - t.defect)
    (current : c.lengthFactor * next = c.gradeFactor * prev - c.defect) :
    (append t c).lengthPower * next =
      (append t c).gradePower * start - (append t c).defect := by
  change (t.lengthPower * c.lengthFactor) * next =
    (c.gradeFactor * t.gradePower) * start -
      (c.gradeFactor * t.defect + t.lengthPower * c.defect)
  calc
    _ = t.lengthPower * (c.lengthFactor * next) := Int.mul_assoc _ _ _
    _ = t.lengthPower * (c.gradeFactor * prev - c.defect) := by rw [current]
    _ = c.gradeFactor * (t.lengthPower * prev) - t.lengthPower * c.defect := by
      rw [Int.mul_sub]
      simp only [Int.mul_left_comm]
    _ = c.gradeFactor * (t.gradePower * start - t.defect) - t.lengthPower * c.defect := by rw [past]
    _ = _ := by
      rw [Int.mul_sub, Int.mul_assoc]
      omega

/-- An entire list of columns with recorded comparator/native differences. -/
inductive Follows : Int → List (Column × Int) → Int → Prop where
  | nil (d : Int) : Follows d [] d
  | cons {d d' finish : Int} {c : Column} {rest : List (Column × Int)}
      (head : c.lengthFactor * d' = c.gradeFactor * d - c.defect)
      (tail : Follows d' rest finish) : Follows d ((c, d') :: rest) finish

def accumulate (t : Totals) : List (Column × Int) → Totals
  | [] => t
  | (c, _) :: rest => accumulate (append t c) rest

theorem list_identity {t : Totals} {start first finish : Int} {steps : List (Column × Int)}
    (route : Follows first steps finish)
    (initial : t.lengthPower * first = t.gradePower * start - t.defect) :
    (accumulate t steps).lengthPower * finish =
      (accumulate t steps).gradePower * start - (accumulate t steps).defect := by
  induction route generalizing t with
  | nil => exact initial
  | cons h _ ih => exact ih (append_identity _ _ _ _ _ initial h)

end SparseSyndrome
