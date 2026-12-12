import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Finite forms of the second use of the word counts in SPECTRAL_GRID
and the averaging step in MOVING_GRID.
-/
namespace Collatz.SpectralGrid
open Finset

private theorem mass {Y : Type*} [Fintype Y] (R : Y → ℝ) :
    (∑ y, R y)^2 ≤ (Fintype.card Y:ℝ) * ∑ y, (R y)^2 := by
  have h : (∑ x : Y, ∑ y : Y, 2 * (R x * R y)) ≤
      ∑ x : Y, ∑ y : Y, ((R x)^2 + (R y)^2) := by
    exact sum_le_sum fun x _ => sum_le_sum fun y _ => by nlinarith [sq_nonneg (R x - R y)]
  have p : (∑ x : Y, ∑ y : Y, 2 * (R x * R y)) =
      2 * (∑ y : Y, R y)^2 := by
    rw [pow_two, sum_mul_sum]
    simp only [mul_sum]
  have q : (∑ x : Y, ∑ y : Y, ((R x)^2 + (R y)^2)) =
      2 * ((Fintype.card Y:ℝ) * ∑ y, (R y)^2) := by
    simp only [sum_add_distrib, sum_const, nsmul_eq_mul, card_univ]
    rw [← mul_sum]
    ring
  linarith only [p,q,h]

/-- A transport p from labels i and covered outputs y to reference
points z. The hypothesis on the z marginal is imposed for each
label before summing over the labels. -/
theorem coverage {I Y Z : Type*} [Fintype I] [Fintype Y] [Fintype Z]
    (p : I → Y → Z → ℝ) (R : Y → ℝ) (f : Z → ℝ) (q : I → Z → ℝ)
    (A B C E : ℝ)
    (ha : 0 ≤ A) (hb : 0 ≤ B) (hc : 0 ≤ C)
    (hp : ∀ i y z, 0 ≤ p i y z) (hf : ∀ z, 0 ≤ f z)
    (rows : ∀ y, ∑ i, ∑ z, p i y z = R y)
    (localBound : ∀ i y z, p i y z ≠ 0 → A * R y ≤ B * f z)
    (count : ∀ i z, ∑ y, p i y z ≤ C * q i z)
    (energy : (∑ i, ∑ z, q i z * f z) ≤ E) :
    A * (∑ y, R y)^2 ≤ (Fintype.card Y:ℝ) * (B * (C * E)) := by
  have step (i : I) (y : Y) (z : Z) :
      A * R y * p i y z ≤ B * f z * p i y z := by
    by_cases h : p i y z = 0
    · simp [h]
    exact mul_le_mul_of_nonneg_right (localBound i y z h) (hp i y z)
  have row (y : Y) : A * (R y)^2 =
      ∑ i, ∑ z, A * R y * p i y z := by
    simp only [← mul_sum, rows, pow_two, mul_assoc]
  have col (i : I) (z : Z) :
      (∑ y, B * f z * p i y z) ≤ B * (C * (q i z * f z)) := by
    rw [← mul_sum]
    apply le_trans (mul_le_mul_of_nonneg_left (count i z) (mul_nonneg hb (hf z)))
    exact le_of_eq (by ring)
  have h : A * (∑ y, (R y)^2) ≤ B * (C * E) := by
    calc
      _ = ∑ y, ∑ i, ∑ z, A * R y * p i y z := by rw [mul_sum]; simp only [row]
      _ ≤ ∑ y, ∑ i, ∑ z, B * f z * p i y z :=
        sum_le_sum fun y _ => sum_le_sum fun i _ => sum_le_sum fun z _ => step i y z
      _ = ∑ i, ∑ z, ∑ y, B * f z * p i y z := by
        rw [sum_comm]
        exact sum_congr rfl fun i _ => sum_comm
      _ ≤ B * (C * (∑ i, ∑ z, q i z * f z)) := by
        simp only [mul_sum]
        exact sum_le_sum fun i _ => sum_le_sum fun z _ => col i z
      _ ≤ _ := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left energy hc) hb
  calc
    _ ≤ A * ((Fintype.card Y:ℝ) * ∑ y, (R y)^2) :=
      mul_le_mul_of_nonneg_left (mass R) ha
    _ = (Fintype.card Y:ℝ) * (A * ∑ y, (R y)^2) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left h (by positivity)

/-- A symmetric interval kernel admits the energy comparison when
the overlap of two nearby intervals has a uniform lower bound. -/
theorem overlap {X Z : Type*} [Fintype X] [Fintype Z]
    (w : X → ℝ) (k : X → Z → ℝ) (d : X → X → ℝ)
    (hw : ∀ x, 0 ≤ w x)
    (cover : ∀ x y, d x y ≤ ∑ z, k x z * k y z) :
    (∑ x, ∑ y, w x * w y * d x y) ≤
         ∑ z, (∑ x, w x * k x z)^2 := by
  calc
    _ ≤ ∑ x, ∑ y, w x * w y * (∑ z, k x z * k y z) :=
      sum_le_sum fun x _ => sum_le_sum fun y _ =>
        mul_le_mul_of_nonneg_left (cover x y) (mul_nonneg (hw x) (hw y))
    _ = ∑ z, ∑ x, ∑ y, (w x * k x z) * (w y * k y z) := by
      simp only [mul_sum]
      rw [sum_comm (s := (univ : Finset Z))]
      apply sum_congr rfl
      intro x _
      rw [sum_comm]
      exact sum_congr rfl fun z _ => sum_congr rfl fun y _ => by ring
    _ = _ := by simp only [pow_two, sum_mul_sum]

/-- Moving the denominator by a date shift. A bounded upward
jump and sufficient net increase give many distinct shifts. -/
theorem record_count (p : ℕ → ℕ) (n d : ℕ)
    (h : ∀ i, i < n → p (i+1) ≤ p i + d) :
    p n ≤ p 0 + d * ((range (n+1)).image p).card := by
  have aux : ∀ j, j ≤ n → ∀ i, i ≤ j →
      p i ≤ p 0 + d * ((range (j+1)).image p).card := by
    intro j
    induction j with
    | zero =>
      intro _ i hi
      have : i = 0 := by omega
      simp [this]
    | succ j ih =>
      intro hj i hi
      have mono : ((range (j+1)).image p).card ≤ ((range (j+2)).image p).card :=
        card_le_card (image_mono p (range_mono (by omega)))
      by_cases hold : p i ∈ (range (j+1)).image p
      · obtain ⟨l, hl, he⟩ := mem_image.mp hold
        rw [← he]
        exact (ih (by omega) l (by simpa [Nat.lt_succ_iff] using mem_range.mp hl)).trans
          (Nat.add_le_add_left (Nat.mul_le_mul_left d mono) _)
      · have eq : i = j+1 := by
          by_contra ho
          exact hold (mem_image_of_mem p (mem_range.mpr (by omega)))
        subst i
        rw [range_add_one, image_insert, card_insert_of_notMem hold, Nat.mul_add, Nat.mul_one]
        have u := ih (by omega) j (by omega)
        have a := h j (by omega)
        omega
  exact aux n le_rfl n le_rfl

end Collatz.SpectralGrid

#print axioms Collatz.SpectralGrid.coverage
#print axioms Collatz.SpectralGrid.overlap
#print axioms Collatz.SpectralGrid.record_count
