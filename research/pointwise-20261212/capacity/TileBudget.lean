import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
Interlacing coordinate pivots in TILE_BUDGET.md and the exponent
in the first-tile recurrence for the integral over rays.
-/

namespace TileBudget
open Finset

variable {n d : ℕ}

/-- U can be any family of vectors detected only by at least d coordinates.
The two implications for vanishing are the greedy pivot hypotheses.
A singleton support would be the only obstruction to strict interlacing. -/
theorem interlace (U : Set (Fin n → ℚ)) (l r : Fin d → Fin n)
    (detect : ∀ S : Finset (Fin n),
      (∀ x ∈ U, (∀ i ∈ S, x i = 0) → x = 0) → d ≤ S.card)
    (ns : ∀ x ∈ U, ∀ i, (∀ j, j ≠ i → x j = 0) → x = 0)
    (left : ∀ x ∈ U, ∀ k, (∀ t, t < k → x (l t) = 0) →
      ∀ i, i < l k → x i = 0)
    (right : ∀ x ∈ U, ∀ k, (∀ t, k < t → x (r t) = 0) →
      ∀ i, r k < i → x i = 0) :
    ∀ k, l k < r k := by
  intro k
  by_contra! h
  let p (t : Fin d) := if t < k then l t else r t
  have hc : ((univ.erase k).image p).card < d := by
    have hu := card_erase_add_one (mem_univ k)
    rw [card_univ, Fintype.card_fin] at hu
    exact lt_of_le_of_lt card_image_le (by omega)
  refine (not_le.mpr hc) (detect _ ?_)
  intro x hx hz
  have hl : ∀ t, t < k → x (l t) = 0 := by
    intro t ht
    apply hz
    exact mem_image.mpr ⟨t, mem_erase.mpr ⟨ht.ne,mem_univ _⟩, ite_eq_left ht⟩
  have hr : ∀ t, k < t → x (r t) = 0 := by
    intro t ht
    apply hz
    exact mem_image.mpr ⟨t, mem_erase.mpr ⟨ht.ne',mem_univ _⟩, ite_eq_right ht.asymm⟩
  refine ns x hx (l k) ?_
  intro j hj
  rcases lt_or_gt_of_ne hj with hj|hj
  · exact left x hx k hl j hj
  · exact right x hx k hr j (h.trans_lt hj)

theorem pivot_budget (a b : Fin n → ℝ) (h : ℝ) (l r : Fin d → Fin n)
    (ordered : ∀ i j, i < j → h + a i ≤ b j)
    (strict : ∀ k, l k < r k) :
    (∑ _ : Fin d, h) + (∑ k, a (l k)) - (∑ k, b (r k)) ≤ 0 := by
  rw [← sum_add_distrib, ← sum_sub_distrib]
  exact sum_nonpos fun k _ => sub_nonpos.mpr (ordered _ _ (strict k))

set_option maxRecDepth 4000 in
theorem mu_bounds :
    1/5 < 1 - Real.log 3 / Real.log 2 / 2 ∧
    1 - Real.log 3 / Real.log 2 / 2 < 17/81 := by
  have h2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have lo := Real.log_lt_log (show (0 : ℝ) < 2^128 by positivity)
    (show (2:ℝ)^128 < 3^81 by norm_num)
  have hi := Real.log_lt_log (show (0 : ℝ) < 3^5 by positivity)
    (show (3:ℝ)^5 < 2^8 by norm_num)
  rw [Real.log_pow, Real.log_pow] at lo hi
  push_cast at lo hi
  have ha : 128/81 < Real.log 3 / Real.log 2 :=
    (lt_div_iff₀ h2).mpr (by linarith)
  have hb : Real.log 3 / Real.log 2 < 8/5 :=
    (div_lt_iff₀ h2).mpr (by linarith)
  constructor <;> linarith

/-- A direct ray peak bound including the allowance for partial tiles. -/
theorem peak (u r : ℝ) (hu : u < 17/81) (hr : 0 ≤ r) (hr' : r ≤ 1) :
    Real.sqrt (1/(1-u*r)) - 1 ≤ r/8 := by
  have hp : 0 < 1-u*r := by nlinarith
  rw [sub_le_iff_le_add, Real.sqrt_le_iff]
  refine ⟨by linarith, (div_le_iff₀ hp).mpr ?_⟩
  have t : (r/8+1)^2 * u ≤ 1/4 + r/64 := by
    have le1 : (r/8+1)^2 * u ≤ (r/8+1)^2*(17/81) :=
      mul_le_mul_of_nonneg_left hu.le (sq_nonneg _)
    nlinarith [mul_nonneg hr (sub_nonneg.mpr hr')]
  nlinarith [mul_le_mul_of_nonneg_left t hr]

theorem ray_step (s a p mass : ℝ) (ha : 0 < a)
    (hp : 0 ≤ p) (hpeak : p ≤ s/a/8) (hmass : mass ≤ 15/2*a) :
    s + p*16*mass ≤ 16*s := by
  have h1 : p*8*a ≤ s := (le_div_iff₀ ha).mp
    ((le_div_iff₀ (by norm_num : (0:ℝ) < 8)).mp hpeak)
  nlinarith [mul_le_mul_of_nonneg_left hmass hp]

#print axioms interlace
#print axioms pivot_budget
#print axioms mu_bounds
#print axioms peak
#print axioms ray_step
end TileBudget
