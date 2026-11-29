import Std

namespace OpenHorizon.SignedShadow

/-- An odd-step exponent e gives weight 2^(1-e). The real estimate uses just these bounds. -/
structure GapWeight where
  value : Rat
  positive : 0 < value
  atMostOne : value ≤ 1

def step (w : GapWeight) (y : Rat) : Rat :=
  w.value * ((3 / 2 : Rat) * y) + (1 - w.value)

def advance : List GapWeight → Rat → Rat
  | [], y => y
  | w :: ws, y => advance ws (step w y)

def ceiling : Nat → Rat
  | 0 => 1
  | n+1 => (3 / 2 : Rat) * ceiling n

theorem ceilingAtLeastOne (n : Nat) : 1 ≤ ceiling n := by
  induction n with
  | zero => decide
  | succ n ih => simp only [ceiling]; grind

theorem stepBelow {y m : Rat} (hy : y < m) (hm : 1 ≤ m) (w : GapWeight) :
    step w y < (3 / 2 : Rat) * m := by
  have h₁ : 0 < w.value * (m - y) := Rat.mul_pos w.positive (by grind)
  have h₂ : 0 ≤ (1 - w.value) * ((3 / 2 : Rat) * m - 1) :=
    Rat.mul_nonneg (by have := w.atMostOne; grind) (by grind)
  unfold step
  grind

theorem advanceBelow (ws : List GapWeight) (n : Nat) (y : Rat) (hy : y < ceiling n) :
    advance ws y < ceiling (n + ws.length) := by
  induction ws generalizing n y with
  | nil => simpa [advance] using hy
  | cons w ws ih =>
    have h := ih (n+1) (step w y) (stepBelow hy (ceilingAtLeastOne n) w)
    simpa [advance, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using h

/-- From the virtual input -1, written as shifted height zero, no k+1 exponents
can reach shifted height (3/2)^k or any larger proposed terminal value. -/
theorem defectObstruction (first : GapWeight) (rest : List GapWeight) (target : Rat)
    (ht : ceiling rest.length ≤ target) :
    advance (first :: rest) 0 ≠ target := by
  have h₀ : step first 0 < ceiling 0 := by
    have := first.positive
    simp only [step, ceiling]
    grind
  have h := advanceBelow rest 0 (step first 0) h₀
  simp only [Nat.zero_add] at h
  change advance rest (step first 0) ≠ target
  grind

#print axioms OpenHorizon.SignedShadow.ceilingAtLeastOne
#print axioms OpenHorizon.SignedShadow.stepBelow
#print axioms OpenHorizon.SignedShadow.advanceBelow
#print axioms OpenHorizon.SignedShadow.defectObstruction

end OpenHorizon.SignedShadow
