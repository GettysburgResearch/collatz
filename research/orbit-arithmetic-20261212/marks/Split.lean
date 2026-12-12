import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
The finite split inequality of POROSITY.
Inputs U, V, C stand for maximal square root, affinity, and
convolution on each output. The path is an odd shift through
the projection of the binary tree. All error comparisons are
written with positive denominators cleared.
-/

namespace OrbitSplit
open Finset

theorem oneOutput {ι : Type} (S : Finset ι) (U V C : ι → ℝ)
    (mass : ∑ i ∈ S, C i = 1)
    (hd : ∀ i ∈ S, C i ≤ U i * V i)
    (hu : ∀ i ∈ S, 0 ≤ U i)
    (hv : ∀ i ∈ S, V i ≤ 1)
    {j : ι} (hj : j ∈ S) :
    U j * (1 - V j) ≤ (∑ i ∈ S, U i) - 1 := by
  have h : ∀ i ∈ S, 0 ≤ U i - C i := by
    intro i hi
    exact sub_nonneg.mpr ((hd i hi).trans (mul_le_of_le_one_right (hu i hi) (hv i hi)))
  have hs := single_le_sum (f := fun i => U i - C i) h hj
  rw [sum_sub_distrib, mass] at hs
  linarith [hd j hj]

theorem affinity {n E U V d : ℝ} (hn : 0 < n) (hv : V ≤ 1)
    (large : 1 ≤ 8*n*U) (gap : U*(1-V) ≤ E)
    (cost : d^2 ≤ 2*(1-V)) :
    d^2 ≤ 16*n*E := by
  have a := mul_le_mul_of_nonneg_right large (sub_nonneg.mpr hv)
  have b := mul_le_mul_of_nonneg_left gap hn.le
  linarith

theorem through {n E x y z : ℝ}
    (h₀ : (x-y)^2 ≤ 16*n*E) (h₁ : (z-y)^2 ≤ 16*n*E) :
    (x-z)^2 ≤ 64*n*E := by
  linarith [sq_nonneg (x+z-2*y)]

theorem chain (f : ℕ → ℝ) (D : ℝ) (k : ℕ)
    (h : ∀ i < k, (f i - f (i+1))^2 ≤ D) :
    (f 0 - f k)^2 ≤ (k : ℝ)^2 * D := by
  induction k with
  | zero => simp
  | succ k ih =>
    have a := ih (fun i hi => h i (by omega))
    have b := h k (by omega)
    rw [Nat.cast_succ]
    by_cases hk : k = 0
    · subst k
      simpa using b
    apply le_of_mul_le_mul_left _ (show (0:ℝ) < k by positivity)
    have x := mul_le_mul_of_nonneg_left a (show 0 ≤ (k:ℝ)+1 by positivity)
    have y := mul_le_mul_of_nonneg_left b (show 0 ≤ (k:ℝ)*((k:ℝ)+1) by positivity)
    linarith [sq_nonneg (f 0 - f k - (k:ℝ)*(f k - f (k+1)))]

theorem missing {n E : ℝ} (hn : 0 < n) (he : 0 ≤ E)
    (f : ℕ → ℝ) (k : ℕ) (steps : (k:ℝ) ≤ n)
    (start : 1 ≤ n * f 0 ^ 2) (stop : f k = 0)
    (edge : ∀ i < k, (f i - f (i+1))^2 ≤ 64*n*E) :
    1 ≤ 64*n^4*E := by
  have h := chain f _ k edge
  rw [stop, sub_zero] at h
  have s : (k:ℝ)^2 ≤ n^2 := by
    nlinarith [show 0 ≤ (k:ℝ) by positivity]
  have b := mul_le_mul_of_nonneg_right s (show 0 ≤ 64*n*E by positivity)
  exact start.trans ((mul_le_mul_of_nonneg_left (h.trans b) hn.le).trans_eq (by ring))

theorem small {t u : ℝ} (bound : 64*t ≤ 1)
    (hu : 0 ≤ u) (mass : t^2 ≤ 4*u^3) : 2*t ≤ u := by
  have : (2*t)^3 ≤ u^3 := by
    have := mul_le_mul_of_nonneg_left bound (sq_nonneg t)
    linarith [sq_nonneg t]
  by_contra! no
  exact this.not_gt (pow_lt_pow_left₀ no hu (by decide))

theorem saving {θ ε : ℝ} (hθ : 0 < θ) (hε : 0 < ε)
    (he : ε < 1/2) :
    θ < (θ-θ*ε)*(1+2*ε) := by
  linarith [mul_pos (mul_pos hθ hε) (show 0 < 1-2*ε by linarith)]

#print axioms oneOutput
#print axioms affinity
#print axioms through
#print axioms chain
#print axioms missing
#print axioms small
#print axioms saving
end OrbitSplit
