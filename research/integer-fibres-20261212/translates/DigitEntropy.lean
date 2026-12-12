import Mathlib.Algebra.Field.GeomSum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
The finite product estimate behind the conditional entropy bound.
w i is periodic at precision b (i+1), with conditional mean zero at b i.
-/

namespace Boreal.DigitEntropy

open Finset

variable {K : Type*} [Field K]

lemma sum_blocks (m n : ℕ) (f : ℕ → K) :
    (∑ x ∈ range (m*n), f x)
      = ∑ r ∈ range m, ∑ t ∈ range n, f (r + m*t) := by
  rw [sum_comm (s:=range m)]
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.mul_succ, sum_range_add, ih, sum_range_succ]
    congr 1
    exact sum_congr rfl (fun x _ => by rw [Nat.add_comm])

lemma phase_sum {p b c : ℕ} (h : b ≤ c) (z : K)
    (hc : z^(p^c) = 1) (hb : z^(p^b) ≠ 1) (x : ℕ) :
    (∑ t ∈ range (p^(c-b)), z^(x+p^b*t)) = 0 := by
  simp_rw [pow_add, pow_mul]
  rw [← mul_sum, geom_sum_eq hb, ← pow_mul,
      ← pow_add, Nat.add_sub_of_le h, hc, sub_self, zero_div, mul_zero]

theorem product_average (p : ℕ) (b : ℕ → ℕ) (hb : StrictMono b)
    (w : ℕ → ℕ → K)
    (period : ∀ i x t, w i (x + p^(b (i+1))*t) = w i x)
    (cancel : ∀ i x, (∑ t ∈ range (p^(b (i+1)-b i)), w i (x+p^(b i)*t)) = 0)
    (z : K) (a n : ℕ) :
    (∑ r ∈ range (p^(b n-b 0)),
      ∏ j ∈ range n, (1 + z * w j (a+p^(b 0)*r))) =
         (p:K)^(b n-b 0) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have h0 : b 0 ≤ b n := hb.monotone (Nat.zero_le _)
    have hn : b n ≤ b (n+1) := hb.monotone (Nat.le_succ _)
    have hs : b (n+1) - b 0 = b n - b 0 + (b (n+1) - b n) := by omega
    rw [hs, pow_add, sum_blocks, pow_add, ← ih, sum_mul]
    apply sum_congr rfl
    intro r _
    have step (t : ℕ) : a + p^(b 0)*(r + p^(b n-b 0)*t)
        = a + p^(b 0)*r + p^(b n)*t := by
      rw [Nat.left_distrib, ← mul_assoc (p^(b 0)) (p^(b n-b 0)),
          ← pow_add, Nat.add_sub_of_le h0, ← add_assoc]
    have pp (t : ℕ) :
        (∏ j ∈ range n, (1 + z * w j (a+p^(b 0)*r+p^(b n)*t))) =
        (∏ j ∈ range n, (1 + z * w j (a+p^(b 0)*r))) := by
      apply prod_congr rfl
      intro j hj
      have h : b (j+1) ≤ b n := hb.monotone (mem_range.mp hj)
      have hp : p^(b n)*t = p^(b (j+1))*(p^(b n-b (j+1))*t) := by
        rw [← mul_assoc, ← pow_add, Nat.add_sub_of_le h]
      rw [hp, period]
    simp_rw [step, prod_range_succ, pp]
    rw [← mul_sum, sum_add_distrib, ← mul_sum, cancel, mul_zero, add_zero,
      sum_const, card_range, nsmul_eq_mul, mul_one, Nat.cast_pow]

end Boreal.DigitEntropy
