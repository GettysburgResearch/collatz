import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Finite end of the rank-two argument of HILBERT.md. The analytic input
is already squared to avoid extraction of roots. The variables describe
limiting weights, with the last date scaled to one. The hypotheses
do not assert the required height or independence estimates.
-/

namespace Collatz.JetBounds

set_option maxHeartbeats 1000000

theorem firstPower (L K m : ℝ) (hk : 0 < K) (lo : K ≤ L)
    (hi : L ≤ 1585 / 1000 * K) (hs : 0 ≤ 2 * L - m)
    (jets : 8 * K * L ≤ 1585 / 1000 * (2 * L - m)^2) :
    1243 / 1000 * K ≤ L - m := by
  by_contra! h
  have u : 2 * L - m < L + 1243 / 1000 * K := by linarith
  have v : (2 * L - m)^2 < (L + 1243 / 1000 * K)^2 := by
    nlinarith only [mul_pos (sub_pos.mpr u) (show 0 < (L + 1243 / 1000 * K) +
      (2 * L - m) by linarith)]
  nlinarith only [jets,v, mul_nonneg (sub_nonneg.mpr lo) (sub_nonneg.mpr hi),
    mul_nonneg hk.le (sub_nonneg.mpr hi), sq_nonneg K]

theorem ratio (P L K m : ℝ) (hk : 0 < K) (lo : K ≤ L)
    (hi : L ≤ 1585 / 1000 * K) (hs : 0 ≤ 2 * L - m)
    (jets : 8 * K * L ≤ 1585 / 1000 * (2 * L - m)^2)
    (gap : L - K - (37 / 100) * (L - P) ≤ m) :
    P ≤ 587 / 1000 * L := by
  linarith [firstPower L K m hk lo hi hs jets]

/-- The two last orders and the sum of all earlier orders at one prime. -/
theorem charge (a b c : ℕ) :
    b+c ≤ a + 2*(b+c-1) + (if a+b+c = 1 then 1 else 0) := by
  split <;> omega

def earlierSum (L : ℕ → ℝ) : ℕ → ℝ
  | 0 => 0
  | n+1 => earlierSum L n + L n

theorem geometric (L : ℕ → ℝ) (n : ℕ) (h₀ : 0 ≤ L 0)
    (h : ∀ i < n, L i ≤ 587 / 1000 * L (i+1)) :
    413 * earlierSum L n ≤ 587 * L n := by
  induction n with
  | zero => rw [earlierSum]; linarith
  | succ n ih =>
    rw [earlierSum]
    linarith only [ih (fun i hi => h i (Nat.lt_succ_of_lt hi)), h n (Nat.lt_succ_self _)]

/-- Any length n+2 is allowed. E bounds the excess at the final two dates,
    and e the normalized total weight of primes of multiplicity one. -/
theorem exclusion (L K m : ℕ → ℝ) (n : ℕ) (E e : ℝ) (h₀ : 0 ≤ L 0)
    (last : L (n+1) = 1) (he : E ≤ 37 / 100) (herr : e ≤ 1 / 100)
    (cover : L n + L (n+1) ≤ earlierSum L n + 2 * E + e)
    (clocks : ∀ i ≤ n, 0 < K i ∧ K i ≤ L (i+1) ∧
       L (i+1) ≤ 1585 / 1000 * K i ∧ 0 ≤ 2 * L (i+1) - m i ∧
       8 * K i * L (i+1) ≤ 1585 / 1000 * (2 * L (i+1) - m i)^2 ∧
       L (i+1) - K i - (37 / 100)*(L (i+1) - L i) ≤ m i) : False := by
  have h : ∀ i ≤ n, L i ≤ 587 / 1000 * L (i+1) := by
    intro i hi
    obtain ⟨a,b,c,d,f,g⟩ := clocks i hi
    exact ratio _ _ _ _ a b c d f g
  linarith only [last, he, herr, cover, h n le_rfl,
    geometric L n h₀ (fun i hi => h i (Nat.le_of_lt hi))]

#print axioms charge
#print axioms exclusion
end Collatz.JetBounds
