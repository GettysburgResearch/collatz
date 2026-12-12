import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Basic.Real.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Tactic.Linarith

/-!
The finite exchange and contact inequalities in SIMULTANEOUS.
The two bases come from a written application of the Subspace Theorem.
-/

namespace TwoSlices
open Finset
variable {ι : Type*} [DecidableEq ι]

/-- Use B for the binary and ternary weights, and C for the real weight.
The real gain pays for all tiles omitted by B. -/
theorem exchange (B C : Finset ι) (a b h : ι → ℝ) (z W : ℝ)
    (hcard : B.card = C.card)
    (hlow : ∀ i ∈ B \ C, a i ≤ z)
    (hhigh : ∀ i ∈ C \ B, z + (h i + a i - b i) ≤ a i)
    (hbudget : (∑ i ∈ B, h i) + (∑ i ∈ C, a i) - (∑ i ∈ B, b i) ≤ W) :
    (∑ i ∈ B ∪ C, (h i + a i - b i)) ≤ W := by
  have h₁ := sum_le_sum hlow
  have h₂ := sum_le_sum hhigh
  have hc : (B \ C).card = (C \ B).card := by
    rw [card_sdiff, card_sdiff, hcard, inter_comm]
  rw [sum_const, hc] at h₁
  rw [sum_add_distrib, sum_const] at h₂
  have he : (∑ i ∈ C \ B, (h i + a i - b i)) +
      (∑ i ∈ B, a i) ≤ ∑ i ∈ C, a i := by
    have hb := sum_sdiff (f := a) (s₁ := B ∩ C) (s₂ := B) inter_subset_left
    have hd := sum_sdiff (f := a) (s₁ := B ∩ C) (s₂ := C) inter_subset_right
    have ib : B \ (B ∩ C) = B \ C := by ext i; simp
    have ic : C \ (B ∩ C) = C \ B := by
      ext i
      simp [and_comm]
    rw [ib] at hb
    rw [ic] at hd
    linarith
  have hu := sum_sdiff (f := fun i => h i + a i - b i)
    (s₁ := B) (s₂ := B ∪ C) subset_union_left
  have iu : (B ∪ C) \ B = C \ B := by
    ext i
    simp only [mem_sdiff, mem_union]
    tauto
  rw [iu] at hu
  simp only [sum_sub_distrib, sum_add_distrib] at he hu ⊢
  linarith

/-- The real weight difference remains larger than any of the small sides. -/
theorem separation (μ D c w a₁ a₂ s : ℝ) (hd : 0 < D)
    (hm : μ ≤ 1/4) (hs : s ≤ D/100)
    (h₁ : a₁ ≤ w - μ * c + D/100)
    (h₂ : w + D - μ * (c + 3*D) ≤ a₂) :
    a₁ + s < a₂ := by
  nlinarith

/-- Either a maximum uses the final index and pays the penalty,
or it omits that entire term. -/
theorem peak_cost (I : Finset ι) (e p : ι → ℝ) (i j : ι)
    (hi : i ∈ I) (hj : j ∈ I)
    (he : ∀ t ∈ I, 0 ≤ e t) (hp : ∀ t ∈ I, 0 ≤ p t) :
    e i - p i + min (e j) (p j) ≤ ∑ t ∈ I, e t := by
  by_cases hij : i = j
  · subst i
    linarith [single_le_sum he hj, min_le_right (e j) (p j)]
  · have hsub : {i,j} ⊆ I := by
      intro k hk
      simp at hk
      rcases hk with rfl|rfl
      · exact hi
      · exact hj
    have h := sum_le_sum_of_subset_of_nonneg hsub (fun t ht _ => he t ht)
    rw [sum_pair hij] at h
    linarith [hp i hi, min_le_left (e j) (p j)]

#print axioms exchange
#print axioms separation
#print axioms peak_cost
end TwoSlices
