import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Basic.Real.Basic

/-!
Two finite ingredients of ABSOLUTE. The first bounds the affine carry at a
fixed grade. The second handles sums of any fixed number of trajectories
on a common grade clock, with adaptive real cell widths.
-/

namespace Collatz.Absolute

inductive Carry : ℕ → ℕ → ℕ → Prop
  | start : Carry 0 0 0
  | even {s q c : ℕ} (prev : Carry s q c) : Carry (s+1) q c
  | odd {s q c : ℕ} (prev : Carry s q c) :
      Carry (s+1) (q+1) (3*c + 2^s)

theorem carry_bound {s q c : ℕ} (h : Carry s q c) :
    q ≤ s ∧ c + 2^s ≤ 2^(s-q) * 3^q := by
  induction h with
  | start => decide
  | @even s q c _ ih =>
    refine ⟨by omega, ?_⟩
    rw [show s+1-q = (s-q)+1 by omega, pow_succ, pow_succ]
    nlinarith [ih.2]
  | @odd s q c _ ih =>
    refine ⟨by omega, ?_⟩
    rw [show s+1-(q+1) = s-q by omega, pow_succ, pow_succ]
    nlinarith [ih.2]

/-- Subtract the equations of two tuples whose incoming remainder sums
are in a common cell of width w. Here P and Q are the binary and ternary
multipliers. The outgoing cell width is w'. -/
theorem cell_spread {P Q M j w w' R R' K C : ℝ}
    (hP : 0 < P) (hQ : 0 ≤ Q) (hM : 0 < M) (hj : 0 ≤ j)
    (hw : w' ≤ M) (hclock : Q*w = P*w')
    (heq : P*R' + M*K = Q*R + C)
    (hr : |R| ≤ w) (hr' : |R'| ≤ j*M) (hc : |C| ≤ j*P*w') :
    |K| ≤ (1+2*j)*P ∧ (K = 0 → |R'| ≤ (1+j)*w') := by
  have h₁ := mul_le_mul_of_nonneg_left hr hQ
  have h₂ := mul_le_mul_of_nonneg_left hr' hP.le
  have h₃ := mul_le_mul_of_nonneg_left hw hP.le
  have h₄ := mul_le_mul_of_nonneg_left hw (mul_nonneg hj hP.le)
  have h₅ : |Q*R+C| ≤ P*w' + j*P*w' := by
    refine (abs_add_le _ _).trans (add_le_add ?_ hc)
    rw [abs_mul, abs_of_nonneg hQ]
    exact h₁.trans_eq hclock
  constructor
  · apply le_of_mul_le_mul_left _ hM
    calc
      M*|K| = |M*K| := by rw [abs_mul, abs_of_pos hM]
      _ = |(Q*R+C) - P*R'| := by rw [← heq, add_sub_cancel_left]
      _ ≤ |Q*R+C| + |P*R'| := abs_sub _ _
      _ ≤ M*((1+2*j)*P) := by
        rw [abs_mul P,abs_of_pos hP]
        linarith only [h₂,h₃,h₄,h₅]
  · intro hK
    apply le_of_mul_le_mul_left _ hP
    rw [hK, mul_zero, add_zero] at heq
    rw [← heq, abs_mul, abs_of_pos hP] at h₅
    linarith only [h₅]

#print axioms carry_bound
#print axioms cell_spread

end Collatz.Absolute
