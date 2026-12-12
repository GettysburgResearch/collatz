import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.GCongr
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Data.Int.ModEq

/-!
Finite inequalities and congruences for RESONANCE.md. On an even run
P is the power of two, a and b are centered signed remainders, and
A and B are their absolute values clipped below by one. At an odd
exception the integer k represents the crossing of a period M.
-/
namespace Collatz.Resonance

theorem even_price {M P a b A B k : ℤ}
    (hm : 0 < M) (hp : 0 < P)
    (hb : |b| ≤ B) (ha' : A ≤ M)
    (hsmall : |a| ≤ P * B)
    (he : M * k = a - P * b) :
    |k| * A ≤ 2 * (P * B) := by
  have step : M * |k| ≤ 2 * (P * B) := by
    rw [← abs_of_pos hm, ← abs_mul, he]
    calc
      _ ≤ |a| + |P * b| := abs_sub _ _
      _ ≤ P * B + P * B := by
        rw [abs_mul, abs_of_pos hp]
        exact add_le_add hsmall (mul_le_mul_of_nonneg_left hb hp.le)
      _ = _ := by ring
  rw [mul_comm]
  exact le_trans (mul_le_mul_of_nonneg_right ha' (abs_nonneg _)) step

theorem even_small {M P a b A B k : ℤ}
    (hp : 1 ≤ P) (hb : |b| ≤ B) (hb1 : 1 ≤ B)
    (ha : A = max 1 |a|) (ha' : 2 * |a| ≤ M)
    (he : M * k = a - P * b) : A ≤ P * B := by
  rw [ha, max_le_iff]
  constructor
  · nlinarith
  have t : |P * b| ≤ P * B := by
    rw [abs_mul, abs_of_pos (show 0 < P by omega)]
    exact mul_le_mul_of_nonneg_left hb (by omega)
  by_cases hk : k = 0
  · rw [hk, mul_zero] at he
    rw [show a = P * b by omega]
    exact t
  have hm : 0 ≤ M := by have := abs_nonneg a; omega
  have hw : M ≤ |M * k| := by
    rw [abs_mul, abs_of_nonneg hm]
    have : 1 ≤ |k| := by have := abs_pos.mpr hk; omega
    nlinarith
  rw [he] at hw
  linarith [abs_sub a (P*b)]

theorem deep_crossing {M D a b k : ℤ} (hm : 0 < M)
    (hd : 0 ≤ D) (h : 8 * D ≤ M)
    (ha : 2 * |a| ≤ M) (hb : 8 * |b| ≤ M)
    (he : 3*a + D = M*k + 2*b) (hk : k ≠ 0) :
    k = 1 ∨ k = -1 := by
  obtain ⟨ha1,ha2⟩ := abs_le.mp (show |a| ≤ |a| from le_rfl)
  obtain ⟨hb1,hb2⟩ := abs_le.mp (show |b| ≤ |b| from le_rfl)
  have low : -2*M < M*k := by omega
  have high : M*k < 2*M := by omega
  have hi : k < 2 := by
    by_contra! bad
    nlinarith
  have lo : -2 < k := by
    by_contra! bad
    nlinarith
  omega

theorem exit_jump {M z r k : ℤ} (hm : 0 < M) (hk : k ≠ 0)
    (hz : 4 * |z| ≤ M) (he : 2*z = M*k + 2*r) :
    M ≤ 4 * |r| := by
  have h : 1 ≤ |k| := by have := abs_pos.mpr hk; omega
  have hw : M ≤ |M*k| := by
    rw [abs_mul, abs_of_pos hm]
    nlinarith
  rw [show M*k = 2*z-2*r by omega] at hw
  have h2 := abs_sub (2*z) (2*r)
  rw [abs_mul,abs_mul, abs_of_pos (show (0:ℤ) < 2 by decide)] at h2
  omega

theorem higher_precision {P Q M a b u : ℤ} (h : ∃ i j : ℤ, i*P + j*Q = 1)
    (he : P * b = Q * a) (hb : b = M * u)
    (ha : M ∣ a) (hm : M ≠ 0) :
    M * P ∣ a := by
  obtain ⟨v,hv⟩ := ha
  rw [hb,hv] at he
  have h1 : M * (P * u) = M * (Q * v) := by
    linear_combination he
  have h2 : P * u = Q * v := mul_left_cancel₀ hm h1
  obtain ⟨i,j,hij⟩ := h
  refine ⟨i*v+j*u,?_⟩
  rw [hv]
  linear_combination -M*v*hij - M*j*h2

theorem count_survivors {c b mass exits lost charge alive : ℝ}
    (hc : 0 < c) (he : 0 ≤ exits)
    (h1 : charge ≤ c * mass - b * exits)
    (h2 : c * lost ≤ b)
    (h3 : mass ≤ alive + lost * exits) :
    charge ≤ c * alive := by
  nlinarith [mul_le_mul_of_nonneg_right h2 he, mul_le_mul_of_nonneg_left h3 hc.le]

#print axioms even_small
#print axioms even_price
#print axioms deep_crossing
#print axioms exit_jump
#print axioms higher_precision
#print axioms count_survivors
end Collatz.Resonance
