import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Finite algebra for the consecutive binary windows in RECORDS.md.
The entropy and derivative estimates in that note remain written.
-/

namespace IntegralOrbits.Records

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- A window can be paid for by the binary entropy estimate or
by the local estimate followed by the next window. -/
theorem one_step (A D z d d' f g y y' : K)
    (hz : 0 ≤ z) (hz' : z ≤ 1)
    (localCost : f + y' ≤ y) (windowCost : g ≤ y)
    (minorant : A*d-D*(d-d') ≤ (1-z)*g+z*f) :
    (A-D)*d + D*d' + z*y' ≤ y := by
  linarith only [mul_le_mul_of_nonneg_left localCost hz,
    mul_le_mul_of_nonneg_left windowCost (sub_nonneg.mpr hz'), minorant]

/-- The potential has been multiplied by the positive denominator
z(1-z+zL), so no division is needed. -/
def residual (A D z L rem d y : K) :=
  z*(1-z+z*L)*y - (z*A+(1-z)*D)*L*rem + D*(1-z+z*L)*d

theorem decrease (A D z L rem d d' y y' : K)
    (ha : 0 ≤ A) (hd : 0 ≤ D) (hl : 0 ≤ L)
    (hz : 0 ≤ z) (hz' : z ≤ 1)
    (strict : L*rem ≤ d)
    (step : (A-D)*d + D*d' + z*y' ≤ y) :
    z * residual A D z L (rem-d) d' y' ≤ residual A D z L rem d y := by
  have h1 := sub_nonneg.mpr hz'
  have h2 := add_nonneg h1 (mul_nonneg hz hl)
  have h3 := add_nonneg (mul_nonneg hz ha) (mul_nonneg h1 hd)
  have h4 := mul_le_mul_of_nonneg_left step (mul_nonneg hz h2)
  have h5 := mul_le_mul_of_nonneg_left strict (mul_nonneg h1 h3)
  unfold residual
  linarith only [h4, h5]

/-- At stage 0 the remaining time is 1 and the remaining resource L.
The last residual is multiplied by z^n. -/
theorem iteration (A D z L : K) (rem d y : ℕ → K)
    (ha : 0 ≤ A) (hd : 0 ≤ D) (hl : 0 ≤ L)
    (hz : 0 ≤ z) (hz' : z ≤ 1)
    (start : rem 0 = 1) (total : d 0 = L)
    (strict : ∀ j, L*rem j ≤ d j)
    (move : ∀ j, rem (j+1) = rem j-d j)
    (step : ∀ j, (A-D)*d j + D*d (j+1) + z*y (j+1) ≤ y j)
    (n : ℕ) :
    z^n * residual A D z L (rem n) (d n) (y n)
      ≤ z * ((1-z+z*L)*y 0 - L*(A-D*L)) := by
  induction n with
  | zero =>
    rw [start, total]
    unfold residual
    exact le_of_eq (by ring)
  | succ n ih =>
    rw [move, pow_succ, mul_assoc]
    exact le_trans (mul_le_mul_of_nonneg_left
      (decrease A D z L (rem n) (d n) (d (n+1)) (y n) (y (n+1))
        ha hd hl hz hz' (strict n) (step n)) (pow_nonneg hz n)) ih

#print axioms one_step
#print axioms decrease
#print axioms iteration

end IntegralOrbits.Records
