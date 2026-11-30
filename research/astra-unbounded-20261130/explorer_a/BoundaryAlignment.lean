import Std

namespace BoundaryAlignment

/-- A raw trajectory recorded outward from its terminal vertex. -/
def BackPath {α : Type} (T : α → α) (y : Nat → α) : Prop :=
  ∀ t, T (y (t + 1)) = y t

/-- Equal outward vertices force equality at every lower raw date. -/
theorem inwardEquality {α : Type} {T : α → α} {y z : Nat → α}
    (hy : BackPath T y) (hz : BackPath T z) {low : Nat} (gap : Nat)
    (meet : y (low + gap) = z (low + gap)) : y low = z low := by
  induction gap with
  | zero => simpa using meet
  | succ gap ih =>
    apply ih
    have image := congrArg T meet
    change T (y ((low + gap) + 1)) = T (z ((low + gap) + 1)) at image
    rw [hy (low + gap), hz (low + gap)] at image
    exact image

/-- The calibration of a pair of already-aligned count histories. -/
theorem leadAfterSuffix (qa qb qa' qb' shift : Int) :
    (qa - qb + shift) + (qb - qb') - (qa - qa') = qa' - qb' + shift := by
  omega

/-- For an ordinary-clock phase shift, the dyadic and ternary exponent
agree; compatibility forces both exponents to vanish. -/
theorem ordinaryPhaseHasNoLap (raw odds : Nat)
    (equal : (odds : Int) + (raw : Int) = 0) : raw = 0 ∧ odds = 0 := by
  omega

/-- The only shortcut-phase calibration at zero time has zero grade. -/
theorem shortcutPhaseAtRoot (v : Int) (equal : (0 : Int) + v = 0) : v = 0 := by
  simpa using equal

#print axioms inwardEquality
#print axioms leadAfterSuffix
#print axioms ordinaryPhaseHasNoLap
#print axioms shortcutPhaseAtRoot

end BoundaryAlignment
