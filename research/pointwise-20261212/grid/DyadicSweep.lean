import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
Finite arguments in DYADIC_DENSITY.md.
The one-step cost bound and the Brownian argument are separate written inputs.
-/
namespace DyadicSweep
open Finset

/-- When different tests apply to overlapping flags, choose a test
at each point. Each selected set may be enlarged to the entire child
cell before applying the next estimate. -/
theorem sweep {Node Edge Point : Type*} [DecidableEq Edge]
    (height : Node → ℕ) (domain : Node → Finset Point) (width : Node → ℝ)
    (edges : Node → Finset Edge) (dest : Node → Edge → Node)
    (pick : Node → Point → Edge) (price : Node → Edge → ℝ)
    (cost : Node → Point → ℝ) (C : ℝ) (hc : 0 ≤ C)
    (nonneg : ∀ v p, 0 ≤ cost v p)
    (leaf : ∀ v, height v = 0 → ∑ p ∈ domain v, cost v p ≤ C * width v)
    (selected : ∀ v, 0 < height v → ∀ p ∈ domain v,
      pick v p ∈ edges v ∧ p ∈ domain (dest v (pick v p)) ∧
        cost v p ≤ price v (pick v p) * cost (dest v (pick v p)) p)
    (step : ∀ v, 0 < height v → ∀ e ∈ edges v,
       height (dest v e) < height v ∧ 0 ≤ price v e)
    (budget : ∀ v, 0 < height v →
       ∑ e ∈ edges v, price v e * width (dest v e) ≤ width v) :
    ∀ v, ∑ p ∈ domain v, cost v p ≤ C * width v := by
  suffices ∀ h, ∀ v, height v = h → ∑ p ∈ domain v, cost v p ≤ C * width v from
    fun v => this _ v rfl
  intro h
  induction h using Nat.strong_induction_on with
  | ind h ih =>
    intro v hv
    by_cases h0 : height v = 0
    · exact leaf v h0
    have hp := Nat.pos_of_ne_zero h0
    have hm : ∀ p ∈ domain v, pick v p ∈ edges v := fun p h => (selected v hp p h).1
    rw [← sum_fiberwise_of_maps_to hm]
    refine le_trans ?_ (mul_le_mul_of_nonneg_left (budget v hp) hc)
    rw [mul_sum]
    refine sum_le_sum fun e he => ?_
    have hd := step v hp e he
    have hi := ih _ (hd.1.trans_eq hv) (dest v e) rfl
    have hs : {p ∈ domain v | pick v p = e} ⊆ domain (dest v e) := by
      intro p ht
      obtain ⟨ha,hb⟩ := mem_filter.mp ht
      exact hb ▸ (selected v hp p ha).2.1
    rw [mul_left_comm]
    refine le_trans ?_ (mul_le_mul_of_nonneg_left hi hd.2)
    rw [mul_sum]
    refine le_trans ?_ (sum_le_sum_of_subset_of_nonneg hs
      (fun p _ _ => mul_nonneg hd.2 (nonneg _ p)))
    refine sum_le_sum fun p ht => ?_
    obtain ⟨ha,hb⟩ := mem_filter.mp ht
    exact hb ▸ (selected v hp p ha).2.2

/-- The record argument for labels i + k_i. An arbitrary drop is
allowed on any date, while every upward jump is at most six. -/
theorem records (y : ℕ → ℕ) (R : ℕ)
    (jump : ∀ i, i < R → y (i+1) ≤ y i + 6)
    (gain : y 0 + R ≤ y R) :
    R ≤ ((range (R+1)).image y).card * 6 := by
  let S := (range (R+1)).image y
  let J := fun v : ℕ => (range 6).image fun t => v - t
  have cover : (range R).image (fun i => y 0 + (i+1)) ⊆ S.biUnion J := by
    intro a ha
    obtain ⟨i,hi,rfl⟩ := mem_image.mp ha
    have hi' := mem_range.mp hi
    have hex : ∃ j, j ≤ R ∧ y 0 + (i+1) ≤ y j := ⟨R,by omega⟩
    have hf := Nat.find_spec hex
    have hn : Nat.find hex ≠ 0 := by
      intro hz
      rw [hz] at hf
      omega
    obtain ⟨m,hm⟩ := Nat.exists_eq_succ_of_ne_zero hn
    have hf' : m < Nat.find hex := by omega
    have hmin := Nat.find_min hex hf'
    rw [hm] at hf
    change m+1 ≤ R ∧ y 0 + (i+1) ≤ y (m+1) at hf
    have hs := jump m (by omega)
    apply mem_biUnion.mpr
    refine ⟨y (m+1),mem_image.mpr ⟨m+1, mem_range.mpr (by omega),rfl⟩,?_⟩
    exact mem_image.mpr ⟨y (m+1) - (y 0 + (i+1)),mem_range.mpr (by omega), Nat.sub_sub_self hf.2⟩
  have hcard := (card_le_card cover).trans card_biUnion_le
  rw [card_image_of_injective _ (by intro a b he; dsimp at he; omega), card_range] at hcard
  have hj : ∀ v ∈ S, (J v).card ≤ 6 := by
    intro v _
    exact card_image_le.trans_eq (card_range 6)
  exact hcard.trans ((sum_le_sum hj).trans_eq (by simp [S]))

/-- Tile intervals contribute drift only when the difference is zero.
After multiplying out 2r², this is the Gaussian drift comparison for
a difference with variance rate 1-a. -/
theorem heat_step (d a r p : ℝ) (ha : 0 ≤ a) (ha' : a ≤ 1)
    (hr : p ≤ r) (hp : 0 < p) :
    p * ((r-d^2) + (1-a)*(d^2-r)) ≤ r^2 := by
  calc
    _ = p * (a*r-a*d^2) := by ring
    _ ≤ p * r := by
      exact mul_le_mul_of_nonneg_left
        (by nlinarith [mul_nonneg ha (sq_nonneg d)]) hp.le
    _ ≤ _ := by nlinarith

#print axioms sweep
#print axioms records
#print axioms heat_step
end DyadicSweep
