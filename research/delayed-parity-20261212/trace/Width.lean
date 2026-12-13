import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
Finite identities used by RECOVERY (9)–(11).
The affine width W starts at the length of the original interval.
The address error is a sum of reciprocals of the widths.
-/

namespace CriticalWidth

open Finset

def bit (x : ℕ) := x % 2

def T (x : ℕ) := (3 ^ bit x * x + bit x) / 2

def state (x : ℕ) : ℕ → ℕ
  | 0 => x
  | n+1 => T (state x n)

def grade (x : ℕ) : ℕ → ℕ
  | 0 => 0
  | n+1 => grade x n + bit (state x n)

noncomputable def W (N : ℝ) (x n : ℕ) :=
  N * 3 ^ grade x n / 2 ^ n

theorem bit_le (x : ℕ) : bit x ≤ 1 := by
  unfold bit
  omega

theorem step (x : ℕ) :
    2 * (T x : ℝ) = 3 ^ bit x * (x : ℝ) + bit x := by
  have hin : bit x = 0 ∨ bit x = 1 := by have := bit_le x; omega
  suffices hi : 2 * T x = 3 ^ bit x * x + bit x by exact_mod_cast hi
  unfold T
  rcases hin with h | h <;> rw [h] <;> norm_num <;> unfold bit at h <;> omega

variable {N : ℝ} (hN : 0 < N) (x : ℕ)

include hN in
theorem positive (n : ℕ) : 0 < W N x n := by
  unfold W
  exact div_pos (mul_pos hN (pow_pos (by norm_num) _)) (pow_pos (by norm_num) _)

theorem width_step (n : ℕ) :
    W N x (n+1) = W N x n * 3 ^ bit (state x n) / 2 := by
  simp only [W, grade, pow_succ, pow_add]
  ring

include hN in
theorem increment (n : ℕ) :
    (state x (n+1) : ℝ) / W N x (n+1) - (state x n : ℝ) / W N x n =
      (bit (state x n) : ℝ) / (2 * W N x (n+1)) := by
  have hp := positive hN x n
  rw [state, width_step]
  rw [sub_eq_iff_eq_add]
  have hp2 := positive hN x (n+1)
  rw [width_step] at hp2
  rw [div_eq_iff hp2.ne', add_mul, div_mul_eq_div_div, div_mul_cancel₀ _ hp2.ne',
    ← mul_div_assoc, ← mul_assoc, div_mul_cancel₀ _ hp.ne']
  nlinarith [step (state x n)]

include hN in
theorem telescope (n : ℕ) :
    (state x n : ℝ) / W N x n - (x : ℝ) / N =
      ∑ i ∈ range n, (bit (state x i) : ℝ) / (2 * W N x (i+1)) := by
  induction n with
  | zero => simp [W, state, grade]
  | succ n ih =>
    rw [sum_range_succ, ← ih, ← increment hN x n]
    ring

include hN in
theorem wide (n : ℕ) {R : ℝ} (hr : 0 < R)
    (h : ∀ i < n, R ≤ W N x (i+1)) :
    (x : ℝ) / N ≤ (state x n : ℝ) / W N x n ∧
    (state x n : ℝ) / W N x n ≤ (x : ℝ) / N + (n : ℝ) / (2 * R) := by
  have hn : 0 ≤ ∑ i ∈ range n, (bit (state x i) : ℝ) / (2 * W N x (i+1)) := by
    apply sum_nonneg
    intro i _
    have := positive hN x (i+1)
    exact div_nonneg (Nat.cast_nonneg _) (mul_pos (by norm_num) this).le
  have hbound : ∑ i ∈ range n, (bit (state x i) : ℝ) / (2 * W N x (i+1))
        ≤ ∑ _i ∈ range n, 1 / (2 * R) := by
    refine sum_le_sum (fun i hi => ?_)
    have hb : (bit (state x i) : ℝ) ≤ 1 := by exact_mod_cast bit_le (state x i)
    exact div_le_div₀ (by norm_num) hb (mul_pos (by norm_num) hr)
        (mul_le_mul_of_nonneg_left (h i (mem_range.mp hi)) (by norm_num))
  rw [sum_const, card_range, nsmul_eq_mul] at hbound
  rw [← telescope hN x n] at hn hbound
  constructor
  · linarith
  · rw [mul_one_div] at hbound
    linarith

include hN in
theorem decode (n : ℕ) {R A b j : ℝ} (hr : 0 < R) (hb : 0 < b)
    (h : ∀ i < n, R ≤ W N x (i+1))
    (hl : j ≤ b * ((x : ℝ) / N - A / N))
    (hu : b * ((x : ℝ) / N - A / N + (n : ℝ) / (2 * R)) < j+1) :
    j ≤ b * ((state x n : ℝ) / W N x n - A / N) ∧
    b * ((state x n : ℝ) / W N x n - A / N) < j+1 := by
  obtain ⟨h₀, h₁⟩ := wide hN x n hr h
  constructor
  · exact hl.trans (mul_le_mul_of_nonneg_left (sub_le_sub h₀ le_rfl) hb.le)
  · refine lt_of_le_of_lt (mul_le_mul_of_nonneg_left ?_ hb.le) hu
    linarith

include hN in
theorem half_step (n : ℕ) : W N x n / 2 ≤ W N x (n+1) := by
  rw [width_step]
  have h : (1 : ℝ) ≤ 3 ^ bit (state x n) := one_le_pow₀ (by norm_num)
  have hn := mul_le_mul_of_nonneg_left h (positive hN x n).le
  linarith

include hN in
theorem exit_range (n : ℕ) {A R : ℝ} (hr : 0 < R)
    (before : ∀ i < n, R ≤ W N x i)
    (last : W N x n ≤ R)
    (lo : A ≤ (x : ℝ)) (hi : (x : ℝ) ≤ A + N) :
    A / N * W N x n ≤ (state x n : ℝ) ∧
    (state x n : ℝ) ≤ A / N * W N x n + (R + n) := by
  have hhalf : ∀ i < n, R/2 ≤ W N x (i+1) := by
    intro i h
    exact le_trans (by linarith [before i h] : R/2 ≤ W N x i / 2) (half_step hN x i)
  obtain ⟨lower, upper⟩ := wide hN x n (half_pos hr) hhalf
  have pos := positive hN x n
  constructor
  · exact (le_div_iff₀ pos).mp ((div_le_div_of_nonneg_right lo hN.le).trans lower)
  · have h1 : (x : ℝ) / N ≤ A / N + 1 := by
      rw [div_le_iff₀ hN, add_mul, div_mul_cancel₀ _ hN.ne', one_mul]
      exact hi
    rw [show 2 * (R / 2) = R by ring] at upper
    have h2 := (div_le_iff₀ pos).mp (upper.trans (add_le_add h1 le_rfl))
    have h3 : (n : ℝ) / R * W N x n ≤ n := by
      have ha := mul_le_mul_of_nonneg_left last (div_nonneg (Nat.cast_nonneg n) hr.le)
      rwa [div_mul_cancel₀ _ hr.ne'] at ha
    linarith

include hN in
theorem exit_diameter (n y : ℕ) {A R : ℝ} (hr : 0 < R)
    (bx : ∀ i < n, R ≤ W N x i) (by' : ∀ i < n, R ≤ W N y i)
    (last : W N x n ≤ R) (same : grade x n = grade y n)
    (lx : A ≤ (x : ℝ)) (ux : (x : ℝ) ≤ A + N)
    (ly : A ≤ (y : ℝ)) (uy : (y : ℝ) ≤ A + N) :
    |(state x n : ℝ) - state y n| ≤ R + n := by
  have hw : W N x n = W N y n := by simp only [W, same]
  have hx := exit_range hN x n hr bx last lx ux
  rw [hw] at hx last
  have hy := exit_range hN y n hr by' last ly uy
  exact abs_le.mpr ⟨by linarith, by linarith⟩

#print axioms telescope
#print axioms wide
#print axioms decode
#print axioms exit_diameter

end CriticalWidth
