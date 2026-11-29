import Std

namespace OpenHorizon.SurvivalSpectrum

/-- A positive radix power and a residual prime to the radix are unique. -/
theorem powerUnitUnique (p : Nat) (hp : 0 < p) (i k x y : Nat)
    (hx : x % p ≠ 0) (hy : y % p ≠ 0) (h : p^i * x = p^k * y) :
    i = k ∧ x = y := by
  induction i generalizing k with
  | zero =>
    cases k with
    | zero => simpa using h
    | succ k =>
      have ha : x = p * (p^k * y) := by
        simpa [Nat.pow_succ', Nat.mul_assoc] using h
      exact False.elim (hx (by rw [ha]; simp))
  | succ i ih =>
    cases k with
    | zero =>
      have ha : y = p * (p^i * x) := by
        simpa [Nat.pow_succ', Nat.mul_assoc] using h.symm
      exact False.elim (hy (by rw [ha]; simp))
    | succ k =>
      have ha : p * (p^i * x) = p * (p^k * y) := by
        simpa [Nat.pow_succ', Nat.mul_assoc] using h
      obtain ⟨hi, hxy⟩ := ih k (Nat.mul_left_cancel hp ha)
      exact ⟨congrArg Nat.succ hi, hxy⟩

theorem triplePowerTimesOdd (k x : Nat) (hx : x % 2 = 1) :
    (3^k * x) % 2 = 1 := by
  induction k with
  | zero => simpa using hx
  | succ k ih =>
    rw [Nat.pow_succ', Nat.mul_assoc, Nat.mul_mod 3, ih]

/-- Clearing the two S-unit factors preserves and recovers each literal unit. -/
theorem twoThreeCoordinatesUnique (i k a b x y : Nat)
    (hx2 : x % 2 = 1) (hy2 : y % 2 = 1) (hx3 : x % 3 ≠ 0) (hy3 : y % 3 ≠ 0)
    (h : 2^i * (3^a * x) = 2^k * (3^b * y)) : i = k ∧ a = b ∧ x = y := by
  obtain ⟨hik, hab⟩ := powerUnitUnique 2 (by decide) i k (3^a*x) (3^b*y)
    (by rw [triplePowerTimesOdd a x hx2]; decide)
    (by rw [triplePowerTimesOdd b y hy2]; decide) h
  exact ⟨hik, powerUnitUnique 3 (by decide) a b x y hx3 hy3 hab⟩

/-- The relative geometric gap has denominator 2^e y = 3x+1. -/
theorem childGapCleared (x y e : Nat) (h : 3*x+1 = 2^e*y) :
    2^e*y - 3*x = 1 := by omega

/-- The real-gap reciprocal identifies the unique odd label. -/
theorem germLabelUnique (e d y z : Nat) (hy : y % 2 = 1) (hz : z % 2 = 1)
    (h : 2^e*y = 2^d*z) : y = z :=
  (powerUnitUnique 2 (by decide) e d y z (by omega) (by omega) h).2

#print axioms OpenHorizon.SurvivalSpectrum.powerUnitUnique
#print axioms OpenHorizon.SurvivalSpectrum.triplePowerTimesOdd
#print axioms OpenHorizon.SurvivalSpectrum.twoThreeCoordinatesUnique
#print axioms OpenHorizon.SurvivalSpectrum.childGapCleared
#print axioms OpenHorizon.SurvivalSpectrum.germLabelUnique

end OpenHorizon.SurvivalSpectrum
