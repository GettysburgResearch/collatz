import Std

namespace CollatzOpenRange.CriticalWordTrace

/-- A raw shortcut trajectory over signed integers. Each integral branch
    equation enforces the parity of its source. -/
inductive Trace : List Bool → Int → Int → Prop where
  | nil (x : Int) : Trace [] x x
  | even {w x m y} (step : 2 * m = x) (tail : Trace w m y) : Trace (false :: w) x y
  | odd {w x m y} (step : 2 * m = 3 * x + 1) (tail : Trace w m y) : Trace (true :: w) x y

def grade : List Bool → Nat
  | [] => 0
  | false :: w => grade w
  | true :: w => grade w + 1

/-- All integral lifts have the same word and their ternary outputs are
    separated by its odd count. -/
theorem lift {w x y} (h : Trace w x y) (b : Int) :
    Trace w (x + 2^w.length * b) (y + 3^(grade w) * b) := by
  induction h generalizing b with
  | nil x => simpa [grade] using Trace.nil (x + b)
  | @even w x m y step tail ih =>
    simp only [List.length_cons, Int.pow_succ, grade]
    apply Trace.even (m := m + 2^w.length * b) _ (ih b)
    grind
  | @odd w x m y step tail ih =>
    simp only [List.length_cons, Int.pow_succ, grade]
    have shifted := ih (3 * b)
    apply Trace.odd (m := m + 2^w.length * (3*b))
    · grind
    · simpa [Int.mul_assoc] using shifted

theorem preservesPositive {w x y} (h : Trace w x y) (hx : 0 < x) : 0 < y := by
  induction h with
  | nil => assumption
  | even step _ ih => apply ih; omega
  | odd step _ ih => apply ih; omega

theorem preservesNonpositive {w x y} (h : Trace w x y) (hx : x ≤ 0) : y ≤ 0 := by
  induction h with
  | nil => assumption
  | even step _ ih => apply ih; omega
  | odd step _ ih => apply ih; omega

/-- The smallest positive binary representative maps to the smallest
    positive representative of the output congruence class. -/
theorem noWrap {w x y} (h : Trace w x y) (hx : 0 < x) (upper : x ≤ 2^w.length) :
    0 < y ∧ y ≤ 3^(grade w) := by
  have shifted := lift h (-1)
  have hs : x + 2^w.length * (-1) ≤ 0 := by omega
  have hv := preservesNonpositive shifted hs
  exact ⟨preservesPositive h hx, by omega⟩

#print axioms lift
#print axioms preservesPositive
#print axioms preservesNonpositive
#print axioms noWrap

end CollatzOpenRange.CriticalWordTrace
