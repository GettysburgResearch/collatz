import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Basic.Real.Basic

/-! Arithmetic and correction identities in DEVIATION.md. -/
namespace RankDeviation

/-- Allow an upper height exponent 3 plus an arbitrarily small fixed error.
Here w is the exponent of k*s/Q, and the displayed room is uniform. -/
theorem powers {θ β z w : ℚ}
    (ht : 0 ≤ θ) (hu : θ ≤ 213/1000)
    (hb : β = 1636/10000 + (2454/1000)*θ)
    (hz : z = 508/10000 - (238/1000)*θ)
    (hl : 253/100 - β ≤ w) (hw : w ≤ 3 + 1/100000 - θ) :
    0 < z ∧ θ < β ∧ β < 687/1000 ∧
    z < β*(1 - 68933/100000) - θ ∧
    z + β*(12597/100000) < (4-w)/14 ∧
    z + β*(12597/100000) < 1/4 - (4-w)/14 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith

/-- The two rows of the derivative calculation are the exponents on the
normalized sum and on the reciprocal increment terms. -/
theorem vdc_powers (lam : ℚ) :
    let u := -lam/7;
    let v := -(lam+u)/3;
    -u/2 = lam/14 ∧
    (lam+u)/12 = lam/14 ∧
    -1/4 - (lam+u)/12 = -1/4 - lam/14 ∧
    (lam+u+v)/4 = (lam+u)/6 ∧ -v/2 = (lam+u)/6 := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> ring

/-- A telescoping test for an arbitrary fitted trend. In the application
x is the normalized rank array reindexed in time and u the normalized tags. -/
theorem increments (x u F : ℕ → ℝ) (ρ : ℝ)
    (h : ∀ t, ρ * x (t+1) = 3 * x t + u t)
    (a n : ℕ) :
    ∑ i ∈ Finset.range n, (u (a+i) - (ρ-3)*x (a+i+1) -
      3*(F (a+i+1)-F (a+i))) =
      3*((x (a+n)-F (a+n))-(x a-F a)) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, ih, ← Nat.add_assoc]
    linarith [h (a+n)]

/-- If each radius-H interval holds ≤B samples, at most B ordered
partners for each launch have absolute corrected increment ≤3H. -/
theorem small_partners (x : ℕ → ℝ) (v : ℕ → ℕ → ℝ) (H : ℝ)
    (M B : ℕ) (hv : ∀ i j, v i j = 3*(x j-x i))
    (h : ∀ r, ((Finset.range M).filter fun j => |x j-r| ≤ H).card ≤ B) :
    ∑ i ∈ Finset.range M,
      ((Finset.range M).filter fun j => |v i j| ≤ 3*H).card ≤ M*B := by
  calc
    _ ≤ ∑ _i ∈ Finset.range M, B := by
      apply Finset.sum_le_sum
      intro i _
      refine le_trans (Finset.card_le_card ?_) (h (x i))
      intro j hj
      simp only [Finset.mem_filter] at hj ⊢
      refine ⟨hj.1, ?_⟩
      have h1 := hj.2
      rw [hv, abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 3)] at h1
      linarith
    _ = _ := by simp

end RankDeviation
