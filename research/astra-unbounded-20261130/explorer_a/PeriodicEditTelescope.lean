import Std

namespace Collatz.Unbounded.PeriodicEdit

/-- One ordinary advance or hold, measured relative to prescribed scaled phases. -/
theorem columnDifference (two three den y y' phase phase' z : Int)
    (step : two * y' = three * y + z) :
    two * (den * y' - phase') =
      three * (den * y - phase) + (three * phase + den * z - two * phase') := by
  have h := congrArg (fun v : Int => den * v) step
  grind

/-- Concatenating affine blocks places the earlier error at the later 3-slope
and the later error at the earlier power of two. -/
theorem composeDifferences (two₁ two₂ three₁ three₂ d₀ d₁ d₂ c₁ c₂ : Int)
    (first : two₁ * d₁ = three₁ * d₀ + c₁)
    (next : two₂ * d₂ = three₂ * d₁ + c₂) :
    (two₁ * two₂) * d₂ =
      (three₂ * three₁) * d₀ + three₂ * c₁ + two₁ * c₂ := by
  have h₁ := congrArg (fun z : Int => three₂ * z) first
  have h₂ := congrArg (fun z : Int => two₁ * z) next
  grind

structure Block where
  two : Int
  three : Int
  defect : Int

def scales : List Block → Int × Int
  | [] => (1, 1)
  | b :: tail => (b.two * (scales tail).1, b.three * (scales tail).2)

def defectSum : List Block → Int
  | [] => 0
  | b :: tail => b.defect * (scales tail).2 + b.two * defectSum tail

inductive Connects : List Block → Int → Int → Prop
  | nil (d : Int) : Connects [] d d
  | cons {b : Block} {tail : List Block} {d m e : Int}
      (step : b.two * m = b.three * d + b.defect)
      (rest : Connects tail m e) : Connects (b :: tail) d e

/-- The cleared endpoint telescope on a whole list of arbitrary affine blocks. -/
theorem fullTelescope {blocks : List Block} {d e : Int} (path : Connects blocks d e) :
    (scales blocks).1 * e = (scales blocks).2 * d + defectSum blocks := by
  induction path with
  | nil => simp [scales, defectSum]
  | @cons b tail d m e step rest ih =>
    simp only [scales, defectSum]
    have h := composeDifferences b.two (scales tail).1 b.three (scales tail).2
      d m e b.defect (defectSum tail) step ih
    grind

#print axioms columnDifference
#print axioms composeDifferences
#print axioms fullTelescope

end Collatz.Unbounded.PeriodicEdit
