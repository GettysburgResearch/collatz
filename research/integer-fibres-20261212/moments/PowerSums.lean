import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
All-degree algebra for POWER_SUMS.  The coefficients, states,
and shifted moment sums can be real. No entropy results assumed.
-/
namespace Collatz.PowerSums
open Finset

/-- Difference of two powers in the centered variable. The
coefficient of degree n is (n+1)*a^n*w. -/
theorem lower (n : ℕ) (a x w : ℝ) :
    (a*x+w)^(n+1) - a^(n+1)*x^(n+1) =
      (n+1:ℝ)*a^n*w*x^n +
      ∑ j ∈ range n, (a^j*w^(n+1-j)*((n+1).choose j:ℝ))*x^j := by
  rw [add_pow, sum_range_succ, sum_range_succ, Nat.choose_self,
      Nat.choose_succ_self_right, Nat.sub_self, Nat.add_sub_cancel_left,
      Nat.cast_one, Nat.cast_add, Nat.cast_one, mul_pow, mul_pow]
  have he : (∑ j ∈ range n, (a*x)^j*w^(n+1-j)*((n+1).choose j:ℝ)) =
      ∑ j ∈ range n, (a^j*w^(n+1-j)*((n+1).choose j:ℝ))*x^j := by
    apply sum_congr rfl
    intro j _
    rw [mul_pow]
    ring
  rw [he]
  ring

/-- Centered return with an arbitrary offset from the center
at the image. The offset vanishes precisely at a fixed point. -/
theorem return_center (a b x y c w : ℝ) (h : b*y = a*x+w) :
    b*(y-c) = a*(x-c) + (w+(a-b)*c) := by
  rw [mul_sub, h]
  ring

variable {ι : Type*} [Fintype ι]

def moment (x : ι → ℝ) (j : ℕ) := ∑ i, x i ^ j

def shift (x : ι → ℝ) (c : ℝ) : ι → ℝ := fun i => x i + c

theorem recenter (x : ι → ℝ) (c : ℝ) (j : ℕ) :
    moment (shift x c) j =
      ∑ k ∈ range (j+1), moment x k * c^(j-k) * (j.choose k:ℝ) := by
  simp only [moment, shift, add_pow, sum_mul]
  rw [sum_comm]

def row (x y : ι → ℝ) (a b : ℝ) (d j : ℕ) :=
    b^d * moment y j - a^d * moment x j

theorem shift_row (x y : ι → ℝ) (a b c : ℝ) (d j : ℕ) :
    row (shift x c) (shift y c) a b d j =
      ∑ k ∈ range (j+1), row x y a b d k * c^(j-k) * (j.choose k:ℝ) := by
  rw [row, recenter, recenter, mul_sum, mul_sum, ← sum_sub_distrib]
  apply sum_congr rfl
  intro k _
  unfold row
  ring

/-- The return at a fixed point diagonalizes all the centered rows. -/
theorem diagonal (x y : ι → ℝ) (a b c : ℝ) (d j : ℕ)
    (h : ∀ i, b*(y i-c) = a*(x i-c)) (hj : j ≤ d) :
    row (shift x (-c)) (shift y (-c)) a b d j =
      (b^(d-j) - a^(d-j))*a^j * moment (shift x (-c)) j := by
  have hm : b^j * moment (shift y (-c)) j =
      a^j * moment (shift x (-c)) j := by
    rw [moment, moment, mul_sum, mul_sum]
    apply sum_congr rfl
    intro i _
    rw [← mul_pow, ← mul_pow]
    exact congrArg (· ^ j) (h i)
  have hp (z : ℝ) : z^d = z^(d-j)*z^j := by
    rw [← pow_add, Nat.sub_add_cancel hj]
  rw [row, hp b, mul_assoc, hm, hp a]
  ring

theorem zero_top (x y : ι → ℝ) (a b c : ℝ) (d : ℕ)
    (h : ∀ i, b*(y i-c) = a*(x i-c)) :
    row (shift x (-c)) (shift y (-c)) a b d d = 0 := by
  rw [diagonal x y a b c d d h (le_refl _), Nat.sub_self, pow_zero, pow_zero]
  ring

/-- Equal return vectors in the ordinary coordinates imply
equality of every lower power sum, by centering and undoing it. -/
theorem recover (x y u v : ι → ℝ) (a b c : ℝ) (d : ℕ)
    (ha : 0 < a) (hb : 0 < b) (hne : a ≠ b)
    (h : ∀ i, b*(y i-c) = a*(x i-c))
    (h' : ∀ i, b*(v i-c) = a*(u i-c))
    (same : ∀ j < d, row x y a b d j = row u v a b d j) :
    ∀ j < d, moment x j = moment u j := by
  have hcen (j : ℕ) (hj : j < d) :
      moment (shift x (-c)) j = moment (shift u (-c)) j := by
    have hr : row (shift x (-c)) (shift y (-c)) a b d j =
        row (shift u (-c)) (shift v (-c)) a b d j := by
      rw [shift_row, shift_row]
      apply sum_congr rfl
      intro k hk
      rw [same k (lt_of_le_of_lt (Nat.le_of_lt_succ (mem_range.mp hk)) hj)]
    rw [diagonal x y a b c d j h hj.le, diagonal u v a b c d j h' hj.le] at hr
    have hcoef : b^(d-j) ≠ a^(d-j) := by
      have hp := pow_left_strictMonoOn₀ (Nat.sub_ne_zero_of_lt hj) (M₀ := ℝ)
      exact fun he => hne (hp.injOn hb.le ha.le he).symm
    exact mul_left_cancel₀ (mul_ne_zero (sub_ne_zero.mpr hcoef)
      (pow_ne_zero _ ha.ne')) hr
  intro j hj
  have undo (z : ι → ℝ) : shift (shift z (-c)) c = z := by
    funext i
    simp [shift]
  rw [← undo x, ← undo u, recenter, recenter]
  apply sum_congr rfl
  intro k hk
  rw [hcen k (lt_of_le_of_lt (Nat.le_of_lt_succ (mem_range.mp hk)) hj)]

#print axioms lower
#print axioms return_center
#print axioms diagonal
#print axioms zero_top
#print axioms recover
end Collatz.PowerSums
