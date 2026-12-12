import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Scalar rank inequalities from INTRINSIC_WINDOW.md. R is the actual
degree-d digit rank, S is the degree-(d-1) rank. E is the extra rank
after adjoining the state times the degree-(d-1) space.
-/

namespace Collatz.IntrinsicWindow

section
variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Remove the number P of selected state rows from the estimate.
m counts digit factors. -/
theorem intrinsic {R S E P m h d t : K}
    (state : E ≤ P) (scale : d ≤ h)
    (pure : d * (R + E - P - S) ≤ m)
    (det : h * P + m ≤ (R + E) * t) :
    (h - t) * E ≤ (t - d) * R + d * S := by
  have short := mul_nonneg (sub_nonneg.mpr scale) (sub_nonneg.mpr state)
  linarith only [short, pure, det]

/-- If m endpoint estimates use the same preceding digit space and
satisfy the given bounds, their dimension losses can be added while
leaving room in that space. The coefficient m is absorbed into E,
d and t before using this lemma, as specified in the note. -/
theorem remaining {R S E h d t : K}
    (R0 : 0 ≤ R) (S0 : R ≤ 129 * S)
    (h0 : 0 < h) (t0 : 0 ≤ t) (th : t < h) (scale : d + t ≤ h)
    (margin : 100 * (130 * t - 128 * d) ≤ 93 * h)
    (cost : (h - t) * E ≤ (t - d) * R + d * S) :
    R ≤ 2000 * (S - E) := by
  have a := mul_nonneg (sub_nonneg.mpr scale) (sub_nonneg.mpr S0)
  have b := mul_nonneg (sub_nonneg.mpr margin) R0

  have gap : (h - t) * (S - E) ≥ h * R / 2000 := by
    have p := mul_nonneg h0.le R0
    linarith only [a, b, cost, p]
  have se : 0 ≤ S - E := by
    by_contra! bad
    have pos : 0 < h - t := by linarith
    have neg := mul_neg_of_pos_of_neg pos bad
    have p := mul_nonneg h0.le R0
    linarith
  apply le_of_mul_le_mul_left _ h0
  linarith [mul_nonneg t0 se]

end

/-- Numerical comparisons for the entropy input and tensor loss. -/
theorem rates :
    100 * 52640 < 93 * 57024 ∧
    2000 ^ 2 < 5000000 := by
  decide

#print axioms intrinsic
#print axioms remaining
#print axioms rates

end Collatz.IntrinsicWindow
