import Mathlib.Data.Finset.Max
import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! Finite minimum search and error transport for TREND.md. -/
namespace ClockTrend
open Finset

/-- If every record has a drop after m steps, there are arbitrarily
many successive record drops, up to the available horizon. -/
theorem find_record {x : ℕ → ℝ} {c : ℝ} {m K : ℕ} (hc : 0 ≤ c)
    (h : ∀ i ≤ K*m, c^K*x 0 < x i) :
    ∃ j ≤ K*m, (∀ i ≤ j, x j ≤ x i) ∧ c*x j < x (j+m) := by
  by_contra hex
  have step : ∀ j ≤ K*m, (∀ i ≤ j, x j ≤ x i) → x (j+m) ≤ c*x j := by
    intro j hj hm
    exact le_of_not_gt (fun hh => hex ⟨j,hj,hm,hh⟩)
  have descend (k : ℕ) (hk : k ≤ K) :
      ∃ j ≤ k*m, (∀ i ≤ j, x j ≤ x i) ∧ x j ≤ c^k*x 0 := by
    induction k with
    | zero => exact ⟨0,by simp,by intro i hi; simp [show i = 0 by omega],by simp⟩
    | succ k ih =>
      obtain ⟨j,hj,hmin,hx⟩ := ih (by omega)
      have hdrop := step j (le_trans hj (Nat.mul_le_mul_right m (by omega))) hmin
      obtain ⟨l,hl,hbest⟩ := exists_min_image (range (j+m+1)) x
          ⟨0,by simp⟩
      rw [mem_range] at hl
      refine ⟨l,?_,?_,?_⟩
      · rw [Nat.succ_mul]; omega
      · intro i hi
        exact hbest i (by rw [mem_range]; omega)
      · calc
          x l ≤ x (j+m) := hbest (j+m) (by simp)
          _ ≤ c * x j := hdrop
          _ ≤ c * (c^k * x 0) := mul_le_mul_of_nonneg_left hx hc
          _ = _ := by rw [pow_succ]; ring
  obtain ⟨j,hj,_,hlt⟩ := descend K le_rfl
  exact (not_le.mpr (h j hj)) hlt

/-- Nonnegative errors priced relative to the actual incoming value.
The ideal path y shares the multiplier, with no added term. -/
theorem forward {x y a e : ℕ → ℝ} {j : ℕ}
    (hx : ∀ t ≤ j, 0 < x t)
    (ha : ∀ t < j, 0 ≤ a t)
    (he : ∀ t < j, 0 ≤ e t ∧ e t ≤ 1)
    (h : ∀ t < j, x (t+1) = a t*x t + e t)
    (hy : ∀ t < j, y (t+1) = a t*y t)
    (hm : ∀ t ≤ j, x j ≤ x t) :
    |x j - y j| ≤ |x 0-y 0| + j := by
  have hj := hx j le_rfl
  have bounds (t : ℕ) (ht : t ≤ j) :
      |x t-y t| *x j ≤ (|x 0-y 0|+(t:ℝ))*x t := by
    induction t with
    | zero =>
      simp only [Nat.cast_zero, add_zero]
      exact mul_le_mul_of_nonneg_left (hm 0 (by omega)) (abs_nonneg _)
    | succ t ih =>
      have htt : t < j := by omega
      have hh := mul_le_mul_of_nonneg_left (ih htt.le) (ha t htt)
      have hnorm : |x (t+1) - y (t+1)| ≤ a t*|x t-y t|+1 := by
        rw [h t htt, hy t htt, show a t*x t + e t - a t*y t =
            a t*(x t-y t)+e t by ring]
        apply le_trans (abs_add_le _ _)
        rw [abs_mul, abs_of_nonneg (ha t htt), abs_of_nonneg (he t htt).1]
        exact add_le_add le_rfl (he t htt).2
      have hmul := mul_le_mul_of_nonneg_right hnorm hj.le
      have hstep : a t*x t ≤ x (t+1) := by
        rw [h t htt]; exact le_add_of_nonneg_right (he t htt).1
      have hmul' := mul_le_mul_of_nonneg_left hstep
          (show 0 ≤ |x 0-y 0|+(t:ℝ) by positivity)
      rw [Nat.cast_succ]
      linarith [hm (t+1) ht]
  exact le_of_mul_le_mul_right (bounds j le_rfl) hj

/-- An exponential upper bound for the high odd-count binomial tail.
Each allowed word of length five times n has weight at least
(3/2)^(3*n), whereas all binary words have total weight (5/2)^(5*n). -/
theorem binomial_margin :
    ((5:ℚ)/2)^5 / ((3:ℚ)/2)^3 < 29 ∧ (29:ℚ)^10 < 2^49 := by
  norm_num

end ClockTrend
