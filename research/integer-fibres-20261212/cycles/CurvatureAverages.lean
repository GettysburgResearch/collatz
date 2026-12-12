import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
The finite uniform estimate of CurvatureAverages.md.
The curvature hypothesis and the cycle-to-array reduction are separate.
-/
namespace CycleCurvature
open Finset

theorem increment (v : ℕ → ℝ) (D : ℝ) (h : ∀ t, |v (t+1) - v t| ≤ D) (n : ℕ) :
    |v n - v 0| ≤ (n : ℝ)*D := by
  induction n with
  | zero => simp
  | succ n ih =>
    calc
      _ ≤ |v (n+1) - v n| + |v n - v 0| := abs_sub_le _ _ _
      _ ≤ D + (n : ℝ)*D := add_le_add (h n) ih
      _ = _ := by rw [Nat.cast_succ]; ring

theorem localAverage (v : ℕ → ℝ) (D : ℝ) (h : ∀ t, |v (t+1) - v t| ≤ D) (n : ℕ) :
    |(∑ t ∈ range n, v t) - (n : ℝ)*v 0| ≤ (n : ℝ)*((n:ℝ)-1)*D/2 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ, Nat.cast_succ]
    calc
      _ = |((∑ t ∈ range n, v t) - (n : ℝ)*v 0) + (v n - v 0)| :=
        congrArg abs (by ring)
      _ ≤ _ := abs_add_le _ _
      _ ≤ (n : ℝ)*((n:ℝ)-1)*D/2 + (n : ℝ)*D :=
        add_le_add ih (increment v D h n)
      _ = _ := by ring

theorem interpolate (v : ℕ → ℝ) (B D : ℝ) (hb : ∀ i, |v i| ≤ B)
    (hd : ∀ i, |v (i+2) - 2*v (i+1) + v i| ≤ D) (k : ℕ) :
    (k:ℝ) * |v 1 - v 0| ≤ 2*B + (k:ℝ)*((k:ℝ)-1)*D/2 := by
  have h := localAverage (fun i => v (i+1) - v i) D (by
    intro i
    convert hd i using 2
    ring) k
  simp only [sum_range_sub, Nat.zero_add] at h
  calc
    _ = |(k:ℝ) * (v 1 - v 0)| := by rw [abs_mul]; congr 1; exact (abs_of_nonneg (Nat.cast_nonneg k)).symm
    _ ≤ |(k:ℝ)*(v 1 - v 0) - (v k - v 0)| + |(v k - v 0) - 0| := by
      simpa only [sub_zero] using abs_sub_le ((k:ℝ)*(v 1 - v 0)) (v k - v 0) 0
    _ ≤ (k:ℝ)*((k:ℝ)-1)*D/2 + (B+B) := by
      rw [abs_sub_comm ((k:ℝ)*(v 1 - v 0)), sub_zero]
      apply add_le_add h
      simpa only [sub_zero, zero_sub, abs_neg] using
        (abs_sub_le (v k) 0 (v 0)).trans (by
          simpa only [sub_zero, zero_sub, abs_neg] using add_le_add (hb k) (hb 0))
    _ = _ := by ring

theorem timeTelescope (h d : ℕ → ℝ) (ρ : ℝ)
    (eqn : ∀ t, d t = ρ * h (t+1) - 3 * h t) (q : ℕ) :
    (∑ t ∈ range q, d t) = ρ * (h q - h 0) + (ρ - 3) * ∑ t ∈ range q, h t := by
  induction q with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ, ih, eqn, sum_range_succ]
    ring

theorem timeEstimate (h d : ℕ → ℝ) (ρ H : ℝ) (q : ℕ)
    (eqn : ∀ t, d t = ρ * h (t+1) - 3 * h t)
    (hb : ∀ t, 0 ≤ h t ∧ h t ≤ H)
    (hp : 3 ≤ ρ) (hρ : ρ + (q:ℝ)*(ρ-3) ≤ 10) :
    |∑ t ∈ range q, d t| ≤ 10*H := by
  have hs : (∑ t ∈ range q, h t) ≤ (q:ℝ)*H := by
    simpa [sum_const, card_range, nsmul_eq_mul] using
      (sum_le_sum (s:=range q) (fun i _ => (hb i).2))
  have hs0 : 0 ≤ ∑ t ∈ range q, h t := sum_nonneg (fun i _ => (hb i).1)
  have hH := (hb 0).1.trans (hb 0).2
  have hp' : 0 ≤ ρ := by linarith
  have hl : 0 ≤ ρ-3 := by linarith
  have ht := mul_le_mul_of_nonneg_right hρ hH
  have hu := mul_le_mul_of_nonneg_left hs hl
  have hz := mul_nonneg hl hs0
  have hq' := mul_le_mul_of_nonneg_left (hb q).2 hp'
  have h0' := mul_le_mul_of_nonneg_left (hb 0).2 hp'
  have hq0 := mul_nonneg hp' (hb q).1
  have h00 := mul_nonneg hp' (hb 0).1
  rw [timeTelescope h d ρ eqn q, abs_le]
  constructor
  · linarith [mul_nonneg (mul_nonneg (Nat.cast_nonneg q : (0:ℝ) ≤ q) hl) hH]
  · linarith


def window (u : ℕ → ℕ → ℝ) (q r : ℕ) : ℝ := ∑ t ∈ range q, u r t

theorem window_bound (u : ℕ → ℕ → ℝ) (q r : ℕ)
    (hu : ∀ i t, |u i t| ≤ 2) : |window u q r| ≤ 2*(q:ℝ) := by
  apply (abs_sum_le_sum_abs _ _).trans
  simpa [sum_const, card_range, nsmul_eq_mul, mul_comm] using
    (sum_le_sum (s:=range q) (fun i _ => hu r i))

theorem removeWeight (x y z ξ q H : ℝ)
    (hξ : 1 ≤ ξ) (hx : |x| ≤ 2*q) (hy : |y| ≤ 2*q)
    (h : |ξ^2*x-2*ξ*y+z| ≤ 10*H) :
    |x-2*y+z| ≤ 10*H + 2*q*(ξ-1)*(ξ+3) := by
  have h1 := mul_le_mul_of_nonneg_left hx (show 0 ≤ ξ^2-1 by nlinarith)
  have h2 := mul_le_mul_of_nonneg_left hy (show 0 ≤ 2*(ξ-1) by linarith)
  have h3 := abs_add_le (ξ^2*x-2*ξ*y+z) (-(ξ^2-1)*x+2*(ξ-1)*y)
  calc
    _ = |(ξ^2*x-2*ξ*y+z)+(-(ξ^2-1)*x+2*(ξ-1)*y)| := congrArg abs (by ring)
    _ ≤ _ := h3
    _ ≤ 10*H + (|-(ξ^2-1)*x| + |2*(ξ-1)*y|) := add_le_add h (abs_add_le _ _)
    _ ≤ _ := by
      rw [abs_mul, abs_neg, abs_of_nonneg (show 0 ≤ ξ^2-1 by nlinarith)]
      rw [abs_mul (2*(ξ-1)) y, abs_of_nonneg (show 0 ≤ 2*(ξ-1) by linarith)]
      linarith

/-- The uniform variation estimate, with both window length q and interpolation
length k left free. The sums on the left have not been divided by q. -/
theorem uniform (u h : ℕ → ℕ → ℝ) (ξ ρ H : ℝ) (q k : ℕ)
    (hu : ∀ i t, |u i t| ≤ 2) (hh : ∀ i t, 0 ≤ h i t ∧ h i t ≤ H)
    (hξ : 1 ≤ ξ) (hp : 3 ≤ ρ) (hρ : ρ + (q:ℝ)*(ρ-3) ≤ 10)
    (eqn : ∀ i t, ξ^2*u (i+2) t-2*ξ*u (i+1) t+u i t =
       ρ*h i (t+1)-3*h i t) :
    (k:ℝ) * |window u q 1 - window u q 0| ≤ 4*(q:ℝ) +
      (k:ℝ)*((k:ℝ)-1)*(10*H + 2*(q:ℝ)*(ξ-1)*(ξ+3))/2 := by
  have hb : ∀ i, |window u q (i+2) - 2*window u q (i+1) + window u q i| ≤
      10*H + 2*(q:ℝ)*(ξ-1)*(ξ+3) := by
    intro i
    apply removeWeight _ _ _ _ _ _ hξ (window_bound u q (i+2) hu) (window_bound u q (i+1) hu)
    unfold window
    rw [mul_sum, mul_sum, ← sum_sub_distrib, ← sum_add_distrib]
    exact timeEstimate (h i) _ ρ H q (eqn i) (hh i) hp hρ
  convert interpolate (window u q) (2*(q:ℝ)) _ (fun r => window_bound u q r hu) hb k using 1
  ring

#print axioms localAverage
#print axioms timeEstimate
#print axioms uniform
end CycleCurvature
