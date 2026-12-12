import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.LinearCombination

/-!
The real range estimate in INTERIOR §3. Differences of remainders, k and
affine carries are represented by real numbers. The letters A,B are the
binary multipliers on the current run and the known suffix, C,E the
corresponding ternary multipliers. The terminal cell has width M/T.
-/

namespace Collatz.Interior

theorem reverse_spread
    {A B C E M D T u v w k r s : ℝ}
    (hA : 0 ≤ A) (hB : 1 ≤ B) (hC : 1 ≤ C) (hE : 0 < E)
    (hM : 0 < M) (hD : 0 ≤ D)
    (hstep : A * v + M * k = C * u + D * r)
    (hsuffix : E * v = B * w - D * s)
    (hu : |u| ≤ M) (hw : T * |w| ≤ M)
    (hr : |r| ≤ A * C) (hs : |s| ≤ B * E)
    (hdraw : A * B ≤ C * E * T)
    (hsmall : 2 * D * A * B ≤ M) :
    |k| ≤ 3 * C := by
  have b : 0 ≤ B := by linarith
  have c : 0 ≤ C := by linarith
  have e : 0 ≤ E := hE.le
  have h₁ : E * C * |u| ≤ E * C * M := by gcongr
  have h₂ : E * D * |r| ≤ E * D * (A * C) := by gcongr
  have h₃ : A * B * |w| ≤ C * E * M := by
    calc
      A * B * |w| ≤ C * E * T * |w| := by gcongr
      _ = C * E * (T * |w|) := by ring
      _ ≤ _ := by gcongr
  have h₄ : A * D * |s| ≤ A * D * (B * E) := by gcongr
  have h₅ : E * D * (A * C) ≤ E * D * (A * C) * B := by
    exact le_mul_of_one_le_right (by positivity) hB
  have h₆ : A * D * (B * E) ≤ A * D * (B * E) * C := by
    exact le_mul_of_one_le_right (by positivity) hC
  have h₇ := mul_le_mul_of_nonneg_left hsmall (mul_nonneg e c)
  have iden : E * M * k = E * C * u + E * D * r + (-(A * B * w)) + A * D * s := by
    linear_combination E * hstep - A * hsuffix
  apply le_of_mul_le_mul_left _ (mul_pos hE hM)
  calc
    E * M * |k| = |E * M * k| := by
      rw [abs_mul, abs_of_pos (mul_pos hE hM)]
    _ ≤ |E * C * u| + |E * D * r| + |-(A * B * w)| + |A * D * s| := by
      rw [iden]
      refine (abs_add_le _ _).trans (add_le_add_left ?_ _)
      refine (abs_add_le _ _).trans (add_le_add_left ?_ _)
      exact abs_add_le _ _
    _ ≤ E * M * (3 * C) := by
      simp only [abs_neg, abs_mul, abs_of_nonneg e, abs_of_nonneg c, abs_of_nonneg hA,
        abs_of_nonneg b, abs_of_nonneg hD]
      linarith only [h₁, h₂, h₃, h₄, h₅, h₆, h₇]

#print axioms reverse_spread

end Collatz.Interior
