import Std

namespace CollatzHorizon.ProductLapClock

/-- Integer raw and odd clock matching at a fixed lap and phase. -/
theorem lapEquation (dt dk u k r kr h l : Int) :
    (dt + u*h + r = 2*l ∧ dk + k*h + kr = l) ↔
      ((2*k-u)*h = dt - 2*dk + r - 2*kr ∧ l = dk + k*h + kr) := by
  rw [Int.sub_mul, Int.mul_assoc]
  omega

/-- The ordinary standard cycle has zero displacement of twice the odd
count minus the raw count, regardless of how many complete laps passed. -/
theorem standardPhaseGate (dt dk r kr h l : Int)
    (ht : dt + 2*h + r = 2*l) (hk : dk + h + kr = l) :
    dt - 2*dk = 2*kr-r := by omega

/-- A nearest-neighbor walk initially below an integral target and finally
at or above it hits that target. This applies to 2 K_r - r within a lap. -/
theorem hitsBetween (w : Nat → Int) (n : Nat)
    (hstep : ∀ j < n, w (j+1) ≤ w j + 1) (z : Int)
    (h0 : w 0 ≤ z) (hn : z ≤ w n) : ∃ j ≤ n, w j = z := by
  induction n with
  | zero =>
    exact ⟨0, Nat.le_refl _, by omega⟩
  | succ n ih =>
    by_cases hl : z ≤ w n
    · obtain ⟨j, hj, he⟩ := ih (fun j hj => hstep j (by omega)) hl
      exact ⟨j, by omega, he⟩
    · have hs := hstep n (by omega)
      exact ⟨n+1, by omega, by omega⟩

end CollatzHorizon.ProductLapClock

#print axioms CollatzHorizon.ProductLapClock.lapEquation
#print axioms CollatzHorizon.ProductLapClock.standardPhaseGate
#print axioms CollatzHorizon.ProductLapClock.hitsBetween
