import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith

/-! Retain all visits to a height cutoff, including returns from above it. -/
namespace TraceGrid
open Finset

variable {α : Type*} [Fintype α]

def cost (J : Finset α) (m : ℕ) (P : ℕ → Equiv.Perm α) (f : α → ℝ) : ℝ :=
  ∑ i ∈ range m, ∑ x ∈ J, f (P i x)

theorem lower (J : Finset α) (m : ℕ) (P : ℕ → Equiv.Perm α) (f : α → ℝ)
    (hf : ∀ x, 0 ≤ f x) :
    cost J m P f ≤ m * ∑ x, f x := by
  unfold cost
  have h : (∑ i ∈ range m, ∑ x, f (P i x)) = m * ∑ x, f x := by
    simp [Equiv.sum_comp]
  rw [← h]
  exact sum_le_sum fun i _ =>
    sum_le_sum_of_subset_of_nonneg (subset_univ _) (fun x _ _ => hf (P i x))

theorem sandwich (J : Finset α) (m : ℕ) (P : ℕ → Equiv.Perm α) (f g : α → ℝ)
    (hf : ∀ x, 0 ≤ f x) (hfg : ∀ x, f x ≤ g x) :
    cost J m P f ≤ m * ∑ x, f x ∧
    (m * ∑ x, f x) - cost J m P f ≤ (m * ∑ x, g x) - cost J m P g := by
  refine ⟨lower J m P f hf, ?_⟩
  have h := lower J m P (fun x => g x - f x) (fun x => sub_nonneg.mpr (hfg x))
  simp only [cost, sum_sub_distrib] at h ⊢
  linarith

#print axioms sandwich
end TraceGrid
