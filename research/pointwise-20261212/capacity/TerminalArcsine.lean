import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
Two finite ingredients of TERMINAL_ARCSINE.md.
The first uses only the exact transfer identity on real-valued tests.
The second controls signed representatives along a multiplicative orbit.
-/

namespace TerminalArcsine

open Finset

lemma pascal (g : ℕ → ℝ) (k : ℕ) :
    ∑ r ∈ range (k+2), ((k+1).choose r : ℝ) * g r =
      (∑ r ∈ range (k+1), (k.choose r : ℝ) * g r) +
       ∑ r ∈ range (k+1), (k.choose r : ℝ) * g (r+1) := by
  conv_lhs => rw [sum_range_succ']
  simp only [Nat.choose_succ_succ, Nat.cast_add, add_mul, sum_add_distrib,
    Nat.choose_zero_right, Nat.cast_one, one_mul]
  rw [sum_range_succ (fun r => (k.choose (r+1):ℝ) * g (r+1)) k]
  rw [Nat.choose_eq_zero_of_lt (show k < k+1 by omega), Nat.cast_zero, zero_mul]
  rw [sum_range_succ' (fun r => (k.choose r:ℝ) * g r) k]
  rw [Nat.choose_zero_right, Nat.cast_one, one_mul]
  ring

/-- Apply the doubling–tripling relation k times to any test. -/
theorem transfer {X : Type*} (D P : X → X) (c : Function.Commute D P)
    (A : ℕ → (X → ℝ) → ℝ)
    (step : ∀ t f, 2 * A (t+1) (fun x => f (D x)) =
       A t f + A t (fun x => f (P x))) (n k : ℕ) (f : X → ℝ) :
    (2:ℝ)^k * A (n+k) (fun x => f (D^[k] x)) =
      ∑ r ∈ range (k+1), (k.choose r : ℝ) * A n (fun x => f (P^[r] x)) := by
  induction k generalizing f with
  | zero => simp
  | succ k ih =>
    have re (x : X) : D^[k] (P x) = P (D^[k] x) := c.iterate_left k x
    simp only [Function.iterate_succ_apply D, pow_succ, mul_assoc, ← Nat.add_assoc]
    rw [step (n+k) (fun x => f (D^[k] x)), mul_add, ih f]
    simp_rw [re]
    rw [ih (fun x => f (P x))]
    have u := pascal (fun r => A n (fun x => f (P^[r] x))) k
    simp only [Function.iterate_succ_apply' P] at u
    exact u.symm

/-- Once a signed representative is sufficiently small for the whole
remaining length, every subsequent step is an exact real multiplication. -/
theorem no_wrap (x : ℕ → ℝ) (b : ℝ) (hb : 1 ≤ b)
    (bound : ∀ j, |x j| ≤ 1/2)
    (step : ∀ j, ∃ m : ℤ, x (j+1) = b*x j - m)
    (i L : ℕ) (small : b^L * |x i| < 1/2) :
    ∀ j ≤ L, x (i+j) = b^j * x i := by
  intro j
  induction j with
  | zero => simp
  | succ j ih =>
    intro hj
    obtain ⟨m, hm⟩ := step (i+j)
    rw [ih (by omega), ← mul_assoc, ← pow_succ'] at hm
    have h : |b^(j+1) * x i| < 1/2 := by
      rw [abs_mul, abs_of_nonneg (pow_nonneg (by linarith : 0 ≤ b) _)]
      exact lt_of_le_of_lt (mul_le_mul_of_nonneg_right
        (pow_le_pow_right₀ hb hj) (abs_nonneg _)) small
    obtain ⟨h1,h2⟩ := abs_lt.mp h
    obtain ⟨h3,h4⟩ := abs_le.mp (bound (i+j+1))
    have hlo : ((-1:ℤ):ℝ) < m := by push_cast; linarith
    have hhi : (m:ℝ) < ((1:ℤ):ℝ) := by push_cast; linarith
    have he : m = 0 := by
      have := Int.cast_lt.mp hlo
      have := Int.cast_lt.mp hhi
      omega
    rw [← Nat.add_assoc, hm, he, Int.cast_zero, sub_zero]

#print axioms transfer
#print axioms no_wrap

end TerminalArcsine
