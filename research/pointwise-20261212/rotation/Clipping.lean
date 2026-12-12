import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith

/-! Average error for shifts in the presence of small states. -/

namespace OddRotation
open Finset

/-- A rotation followed for d steps has phase error at most the sum of
the single-step errors. Even the worst single step costs only one. -/
theorem clipped_sum {ι : Type} (s : Finset ι) (f : ι → ℝ)
    (h : ∀ i, 0 ≤ f i) :
    min 1 (∑ i ∈ s, f i) ≤ ∑ i ∈ s, min 1 (f i) := by
  classical
  by_cases h1 : ∀ i ∈ s, f i ≤ 1
  · rw [sum_congr rfl (fun i hi => min_eq_right (h1 i hi))]
    exact min_le_right _ _
  · push Not at h1
    obtain ⟨j,hj,ht⟩ := h1
    apply (min_le_left _ _).trans
    have one : min 1 (f j) = 1 := min_eq_left ht.le
    calc
      (1:ℝ) = min 1 (f j) := one.symm
      _ ≤ ∑ i ∈ s, min 1 (f i) := single_le_sum (f := fun i => min 1 (f i))
        (fun i _ => le_min zero_le_one (h i)) hj

/-- No wraparound is needed. Terminal rows not included here are paid
for separately in the shift bound. -/
theorem all_shifts (N d : ℕ) (f : ℕ → ℝ) (h : ∀ i, 0 ≤ f i) :
    ∑ i ∈ range (N-d), min 1 (∑ j ∈ range d, f (i+j)) ≤
      d * ∑ i ∈ range N, min 1 (f i) := by
  calc
    _ ≤ ∑ i ∈ range (N-d), ∑ j ∈ range d, min 1 (f (i+j)) :=
      sum_le_sum (fun i _ => clipped_sum _ _ fun j => h (i+j))
    _ = ∑ j ∈ range d, ∑ i ∈ range (N-d), min 1 (f (i+j)) := sum_comm
    _ ≤ ∑ _j ∈ range d, ∑ i ∈ range N, min 1 (f i) := by
      apply sum_le_sum
      intro j hj
      have hj' := mem_range.mp hj
      let g := fun i => min 1 (f i)
      have hsub : (range (N-d)).image (fun i => i+j) ⊆ range N := by
        intro y hy
        obtain ⟨i,hi,rfl⟩ := mem_image.mp hy
        have hi' := mem_range.mp hi
        exact mem_range.mpr (by omega)
      have hs := sum_le_sum_of_subset_of_nonneg hsub
        (f := g) (fun i _ _ => le_min zero_le_one (h i))
      rw [sum_image (by exact fun a _ b _ e => Nat.add_right_cancel e)] at hs
      exact hs
    _ = _ := by simp

/-- Split the errors into shells labelled by a natural number.
The budget is the sum of the shell population bounds times the
corresponding individual cost bounds. -/
theorem shells (N K : ℕ) (f : ℕ → ℝ) (level : ℕ → ℕ) (cost cap : ℕ → ℝ)
    (cost0 : ∀ j, 0 ≤ cost j)
    (inside : ∀ i < N, level i < K)
    (point : ∀ i < N, min 1 (f i) ≤ cost (level i))
    (counts : ∀ j < K, (((range N).filter (fun i => level i = j)).card : ℝ) ≤ cap j) :
    ∑ i ∈ range N, min 1 (f i) ≤ ∑ j ∈ range K, cap j * cost j := by
  calc
    _ ≤ ∑ i ∈ range N, cost (level i) :=
      sum_le_sum (fun i hi => point i (mem_range.mp hi))
    _ = ∑ i ∈ range N, ∑ j ∈ range K, if level i = j then cost j else 0 := by
      apply sum_congr rfl
      intro i hi
      simp [inside i (mem_range.mp hi)]
    _ = ∑ j ∈ range K, ∑ i ∈ range N, if level i = j then cost j else 0 := sum_comm
    _ ≤ ∑ j ∈ range K, cap j * cost j := by
      refine sum_le_sum fun j hj => ?_
      rw [← sum_filter, sum_const, nsmul_eq_mul]
      exact mul_le_mul_of_nonneg_right (counts j (mem_range.mp hj)) (cost0 j)
end OddRotation

#print axioms OddRotation.clipped_sum
#print axioms OddRotation.all_shifts
#print axioms OddRotation.shells
