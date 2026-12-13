import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Rat.Lemmas
import Mathlib.Algebra.Order.Ring.Abs

/-! Recovering a scalar from residues along a short geometric progression.
The integer sequence encodes the differences of two data sets with
the same observed low bits, divided by the common modulus. -/
namespace Geometric

def diff (z : ℕ → ℤ) : ℕ → ℕ → ℤ
  | 0, j => z j
  | r+1, j => diff z r (j+1) - diff z r j

variable {k r j : ℕ} {z : ℕ → ℤ} {Q d u E : ℚ}

/-- Pointwise errors amplify by at most two per forward difference. -/
lemma approximate
    (data : ∀ j ≤ k, |Q * (z j : ℚ) - d*u^j| ≤ E) (endpt : j+r ≤ k) :
    |Q * (diff z r j : ℚ) - d*u^j*(u-1)^r| ≤ 2^r*E := by
  induction r generalizing j with
  | zero => simpa [diff] using data j (by omega)
  | succ r ih =>
    have h := abs_sub_le
      (Q * (diff z r (j+1) : ℚ) - d*u^(j+1)*(u-1)^r) 0
      (Q * (diff z r j : ℚ) - d*u^j*(u-1)^r)
    rw [sub_zero, zero_sub, abs_neg] at h
    have a := h.trans (add_le_add (ih (j:=j+1) (by omega)) (ih (j:=j) (by omega)))
    rw [diff, Int.cast_sub, show (2:ℚ)^(r+1)*E = 2^r*E+2^r*E by ring]
    convert a using 2
    ring

lemma small {n : ℤ} {x e : ℚ} (pos : 0 < Q)
    (approx : |Q*(n:ℚ)-x| ≤ e) (tight : 2*e < Q) (h : 2*|x| ≤ Q) :
    n = 0 := by
  by_contra hne
  have l : (1:ℚ) ≤ |(n:ℚ)| := by exact_mod_cast Int.one_le_abs hne
  have t := (abs_sub_abs_le_abs_sub _ _).trans approx
  rw [abs_mul, abs_of_pos pos] at t
  nlinarith [mul_le_mul_of_nonneg_left l pos.le]

/-- When a high difference is forced to vanish, so are all lower ones.
In particular the launch error is at most E. -/
theorem decode (pos : 0 < Q) (nonneg : 0 ≤ E) (lo : 0 < |u-1|) (hi : |u-1| ≤ 1)
    (data : ∀ j ≤ k, |Q * (z j : ℚ) - d*u^j| ≤ E)
    (tight : 2*(2^k*E) < Q*|u-1|)
    (last : 2*|d*(u-1)^k| ≤ Q) :
    z 0 = 0 ∧ |d| ≤ E := by
  have steps : ∀ r ≤ k, 2*|d*(u-1)^r| ≤ Q := by
    intro r hr
    induction hr using Nat.decreasingInduction with
    | self => exact last
    | of_succ r hr ih =>
      have a := approximate data (show 0+(r+1) ≤ k by omega)
      rw [pow_zero, mul_one] at a
      have b := mul_le_mul_of_nonneg_right
        (pow_le_pow_right₀ (show (1:ℚ) ≤ 2 by decide) (show r+1 ≤ k by omega)) nonneg
      have c : 2*(2^(r+1)*E) < Q*|u-1| := by linarith
      have e : 2*(2^(r+1)*E) < Q := by nlinarith
      have zero := small pos a e ih
      rw [zero, Int.cast_zero, mul_zero, zero_sub, abs_neg, pow_succ,
          ← mul_assoc, abs_mul] at a
      apply le_of_mul_le_mul_right _ lo
      linarith
  have f := steps 0 (by omega)
  rw [pow_zero, mul_one] at f
  have g : 2*E < Q := by
    have b := mul_le_mul_of_nonneg_right
      (one_le_pow₀ (show (1:ℚ) ≤ 2 by decide) (n:=k)) nonneg
    nlinarith
  have a := data 0 (by omega)
  rw [pow_zero, mul_one] at a
  have z0 := small pos a g f
  rw [z0, Int.cast_zero, mul_zero, zero_sub, abs_neg] at a
  exact ⟨z0,a⟩

/-- If the initial observation is unrounded, the launches coincide. -/
theorem exact_launch (pos : 0 < Q) (nonneg : 0 ≤ E)
    (lo : 0 < |u-1|) (hi : |u-1| ≤ 1)
    (data : ∀ j ≤ k, |Q * (z j : ℚ) - d*u^j| ≤ E)
    (tight : 2*(2^k*E) < Q*|u-1|)
    (last : 2*|d*(u-1)^k| ≤ Q) (first : Q * (z 0 : ℚ) = d) :
    d = 0 := by
  have h := (decode pos nonneg lo hi data tight last).1
  rw [h, Int.cast_zero, mul_zero] at first
  exact first.symm

#print axioms Geometric.decode
#print axioms Geometric.exact_launch
end Geometric
