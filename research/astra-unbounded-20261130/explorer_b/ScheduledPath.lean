import Std

namespace ScheduledPath

/-- A finite list stores one schedule value and the difference of two binary bits. -/
def weighted : List (Int × Int) → Int
  | [] => 0
  | (w, d) :: tail => w * d + weighted tail

def discrepancy : List (Int × Int) → Int
  | [] => 0
  | (_, d) :: tail => d + discrepancy tail

def translated (c : Int) : List (Int × Int) → List (Int × Int)
  | [] => []
  | (w, d) :: tail => (w - c, d) :: translated c tail

theorem subtractFrozen (rows : List (Int × Int)) (c : Int) :
    weighted (translated c rows) = weighted rows - c * discrepancy rows := by
  induction rows with
  | nil => simp [weighted, translated, discrepancy]
  | cons row tail ih =>
    obtain ⟨w, d⟩ := row
    simp only [translated, weighted, discrepancy, ih, Int.sub_mul, Int.mul_add]
    omega

theorem equalGrade (rows : List (Int × Int)) (c : Int) (h : discrepancy rows = 0) :
    weighted (translated c rows) = weighted rows := by
  simp [subtractFrozen, h]

/-- Signed doubled count of a binary word. -/
def centered : List Bool → Int
  | [] => 0
  | bit :: tail => (if bit then 1 else -1) + centered tail

theorem centeredAppend (a b : List Bool) :
    centered (a ++ b) = centered a + centered b := by
  induction a with
  | nil => simp [centered]
  | cons h t ih => simp [centered, ih, Int.add_assoc]

#print axioms subtractFrozen
#print axioms equalGrade
#print axioms centeredAppend
end ScheduledPath
