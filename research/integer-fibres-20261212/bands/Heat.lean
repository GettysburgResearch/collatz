import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Basic.Real.Basic

/-!
Finite estimates for HEAT.md. The gradient estimate uses the variance
recursion directly, without a local central limit theorem or Stirling.
-/

namespace Collatz.Heat

noncomputable def walk : ℕ → (ℕ → ℝ) → ℕ → ℝ
  | 0, f, j => f j
  | n+1, f, j => (walk n f j + walk n f (j+1))/2

noncomputable def grad (n : ℕ) (f : ℕ → ℝ) (j : ℕ) : ℝ :=
  walk n f (j+1) - walk n f j

noncomputable def spread (n : ℕ) (f : ℕ → ℝ) (j : ℕ) : ℝ :=
  walk n (fun i => (f i)^2) j - (walk n f j)^2

theorem step (n : ℕ) (f : ℕ → ℝ) (j : ℕ) :
    4 * spread (n+1) f j =
      2 * (spread n f j + spread n f (j+1)) + (grad n f j)^2 := by
  simp only [grad, spread, walk]
  ring

theorem grad_step (n : ℕ) (f : ℕ → ℝ) (j : ℕ) :
    2 * (grad (n+1) f j)^2 ≤ (grad n f j)^2 + (grad n f (j+1))^2 := by
  have h : grad (n+1) f j = (grad n f j + grad n f (j+1))/2 := by
    simp only [grad, walk]
    ring
  rw [h]
  nlinarith only [sq_nonneg (grad n f j - grad n f (j+1))]

theorem walk_smoothing (n : ℕ) (f : ℕ → ℝ) (j : ℕ) :
    (n + 1 : ℝ) * (grad n f j)^2 ≤ 4 * spread (n+1) f j := by
  induction n generalizing j with
  | zero => rw [step]; simp only [spread, walk, Nat.cast_zero]; linarith
  | succ n ih =>
    rw [step, Nat.cast_succ]
    have h := mul_le_mul_of_nonneg_left (grad_step n f j)
      (show (0 : ℝ) ≤ n + 1 by positivity)
    linarith only [ih j, ih (j+1), h]

lemma walk_sq (f : ℕ → ℝ) (h : ∀ i, (f i)^2 ≤ f i) (n j : ℕ) :
    walk n (fun i => (f i)^2) j ≤ walk n f j := by
  induction n generalizing j with
  | zero => exact h j
  | succ n ih =>
    simp only [walk]
    linarith only [ih j, ih (j+1)]

/-- Sharp up to an absolute factor. Range [0,1] for the initial data. -/
theorem sharp_gradient (f : ℕ → ℝ) (h : ∀ i, 0 ≤ f i ∧ f i ≤ 1) (n j : ℕ) :
    (n + 1 : ℝ) * (grad n f j)^2 ≤ 1 := by
  apply (walk_smoothing n f j).trans
  unfold spread
  have hsq : ∀ i, (f i)^2 ≤ f i := fun i => by
    nlinarith only [mul_nonneg (h i).1 (sub_nonneg.mpr (h i).2)]
  linarith only [walk_sq f hsq (n+1) j, sq_nonneg (2*walk (n+1) f j - 1)]

/-- For g the affine slope and beta the offset, R = g + beta starts at
one. A fresh fair parity increases the conditional mean by 1/4. -/
theorem load_step (R : ℝ) :
    (R/2 + (3*R+1)/2)/2 = R + 1/4 := by ring

/-- N different integer inputs in increasing order span at least N-1.
This is the resulting spread bound at fixed output and fixed slope. -/
theorem load_count {g B x₁ x₂ c₁ c₂ y N : ℝ} (hg : 0 < g)
    (hg' : g ≤ B) (h₁ : g*x₁ + c₁ = y) (h₂ : g*x₂ + c₂ = y)
    (hc₁ : c₁ ≤ B) (hc₂ : 0 ≤ c₂) (hN : N-1 ≤ x₂-x₁) :
    g*N ≤ 2*B := by
  have := mul_le_mul_of_nonneg_left hN hg.le
  linarith

/-- A concentration estimate from the possible defects at these outputs.
Here d is a density cap, X the cutoff, A the count of defective outputs. -/
theorem load_defects {g B N A d X : ℝ} (hN : g*N ≤ 2*B)
    (hA : A ≤ 2*d*g*X) (hN' : 0 ≤ N) (hd : 0 ≤ d) (hX : 0 ≤ X) :
    A*N ≤ 4*d*B*X := by
  have h := mul_le_mul_of_nonneg_left hN (mul_nonneg hd hX)
  linarith only [h, mul_le_mul_of_nonneg_right hA hN']

#print axioms walk_smoothing
#print axioms sharp_gradient
#print axioms load_step
#print axioms load_count
#print axioms load_defects

end Collatz.Heat
