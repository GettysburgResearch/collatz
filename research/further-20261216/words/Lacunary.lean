import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-!
The two-visit estimate from LACUNARY.md. The degree, loop and derivative
bounds are inputs. The real estimates for the two evaluations and the
height estimate for the parameter denominator are inputs as well.
-/

namespace Collatz.Lacunary

set_option maxHeartbeats 1000000

/-- H is the parameter scale of the first visit, D its increase, V
the two-order, U the negative binary logarithm of the difference of
the parameters, and W the same quantity for the terminal coordinates.
The three errors c, f and g allow constants independent of the dates. -/
theorem twoVisits (b m e q k H D V U W c f g : ℝ)
    (hH : 0 < H) (hD : 0 ≤ D)
    (degree : b = m + e) (loops : 8 * q ≥ b + 1)
    (least : 3 ≤ q) (many : q ≤ e)
    (positive : 1 ≤ k) (deriv : k ≤ e - q + 1)
    (adic : 63 / 100 * H ≤ V)
    (denominator : U ≤ H + D - V + c)
    (realPlace : W ≤ k * U + f)
    (orbit : e * H - (m - 63 / 100 * b) * D - g ≤ W)
    (late : k * c + f + g ≤ H / 40) :
    7 * H < 5 * (H + D) := by
  have hk : 0 ≤ k := by linarith
  have ht : U ≤ D + 37 / 100 * H + c := by linarith
  have hs : (e - 37 / 100 * k) * H ≤
      (m + k - 63 / 100 * b) * D + H / 40 := by
    linarith only [mul_le_mul_of_nonneg_left ht hk, realPlace, orbit, late]
  have hl : q - 37 / 100 ≤ e - 37 / 100 * k := by linarith
  have hu : m + k - 63 / 100 * b ≤ 196 / 100 * q + 63 / 100 := by
    linarith
  have hq : 0 < 196 / 100 * q + 63 / 100 := by linarith
  by_contra! hf
  have hc : D ≤ 2 / 5 * H := by linarith
  have hx : (196 / 100 * q + 63 / 100) * (2 / 5) + 1 / 40 <
      q - 37 / 100 := by linarith
  linarith only [hs, mul_le_mul_of_nonneg_right hl hH.le,
    mul_le_mul_of_nonneg_right hu hD, mul_le_mul_of_nonneg_left hc hq.le,
    mul_lt_mul_of_pos_right hx hH]

/-- A single list cannot give four different dates in a doubling interval. -/
theorem noFour (R a b c d : ℕ) (hR : R ≤ a) (hd : d < 2 * R)
    (ab : 7 * a < 5 * b) (bc : 7 * b < 5 * c)
    (cd : 7 * c < 5 * d) : False := by
  omega

end Collatz.Lacunary

#print axioms Collatz.Lacunary.twoVisits
#print axioms Collatz.Lacunary.noFour
