import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
Separation on an algebraic piece and the positive kernel estimates from
FEW_SUMS.md. The hypotheses isolate, respectively, a lower bound for
linear forms and a bound on the number of points near each level.
-/
namespace FewSums
open Finset

def slope (α : ℝ) (z : ℤ × ℤ) : ℝ := α * z.1 - z.2

theorem separate (α b R d δ : ℝ) (hd : 2*δ < d) (h1 : d ≤ 1)
    (ht : ∀ p q : ℤ, p ≠ 0 → |(p : ℝ)| ≤ 2*R → d ≤ |α*p-q|)
    (x y : ℤ × ℤ) (hx : |(x.1 : ℝ)| ≤ R) (hy : |(y.1 : ℝ)| ≤ R)
    (ex : |slope α x - b| ≤ δ) (ey : |slope α y - b| ≤ δ) : x = y := by
  have ne : |α * ((x.1-y.1 : ℤ) : ℝ) - ((x.2-y.2 : ℤ) : ℝ)| < d := by
    push_cast
    unfold slope at ex ey
    have e := abs_sub_le (α*x.1-x.2) b (α*y.1-y.2)
    rw [abs_sub_comm b] at e
    rw [show α*((x.1:ℝ)-y.1)-((x.2:ℝ)-y.2) =
        (α*x.1-x.2)-(α*y.1-y.2) by ring]
    linarith
  have eq : x.1-y.1 = 0 := by
    by_contra h
    have hs : |((x.1-y.1 : ℤ):ℝ)| ≤ 2*R := by
      rw [Int.cast_sub]
      linarith [abs_sub (x.1:ℝ) y.1]
    exact (not_le.mpr ne) (ht _ _ h hs)
  apply Prod.ext (sub_eq_zero.mp eq)
  rw [eq,Int.cast_zero,mul_zero,zero_sub,abs_neg,← Int.cast_abs] at ne
  have hl : |x.2 - y.2| < 1 := by exact_mod_cast (ne.trans_le h1)
  rw [abs_lt] at hl
  omega

/-- An antidiagonal count after rounding. -/
theorem image_size {ι J : Type*} [DecidableEq J] (s : Finset ι) (g : ι → J)
    (M : ℕ) (h : ∀ j, #{i ∈ s | g i = j} ≤ M) :
    s.card ≤ (s.image g).card * M := by
  calc
    s.card = ∑ j ∈ s.image g, #{i ∈ s | g i = j} := by
      exact (card_eq_sum_card_fiberwise (f := g) (t := s.image g)
        (fun i hi => mem_image_of_mem g hi))
    _ ≤ ∑ _j ∈ s.image g, M := sum_le_sum fun j _ => h j
    _ = _ := by simp

/-- Nonnegative symmetric kernels with uniformly controlled row masses.
The weight w can already be a product over a tuple of dates. -/
theorem energy {ι : Type*} (s : Finset ι) (w : ι → ℝ) (K : ι → ι → ℝ) (M : ℝ)
    (hsymm : ∀ i j, K i j = K j i) (hpos : ∀ i j, 0 ≤ K i j)
    (hm : ∀ i ∈ s, ∑ j ∈ s, K i j ≤ M) :
    ∑ i ∈ s, ∑ j ∈ s, w i * w j * K i j ≤ M * ∑ i ∈ s, (w i)^2 := by
  have le : ∑ i ∈ s, ∑ j ∈ s, (w i)^2*K i j ≤ M * ∑ i ∈ s, (w i)^2 := by
    rw [mul_sum]
    refine sum_le_sum fun i hi => ?_
    rw [← mul_sum, mul_comm M]
    exact mul_le_mul_of_nonneg_left (hm i hi) (sq_nonneg _)
  have le' : ∑ i ∈ s, ∑ j ∈ s, (w j)^2*K i j ≤ M * ∑ i ∈ s, (w i)^2 := by
    rw [sum_comm]
    simpa only [hsymm] using le
  have h : 2*(∑ i ∈ s, ∑ j ∈ s, w i*w j*K i j) ≤
      (∑ i ∈ s, ∑ j ∈ s, (w i)^2*K i j) +
      (∑ i ∈ s, ∑ j ∈ s, (w j)^2*K i j) := by
    rw [mul_sum,← sum_add_distrib]
    refine sum_le_sum fun i _ => ?_
    rw [mul_sum,← sum_add_distrib]
    refine sum_le_sum fun j _ => ?_
    have h := mul_nonneg (sq_nonneg (w i - w j)) (hpos i j)
    linarith
  linarith
#print axioms separate
#print axioms image_size
#print axioms energy
end FewSums
