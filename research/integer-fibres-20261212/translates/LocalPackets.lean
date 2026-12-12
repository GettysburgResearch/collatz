import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Ring

/-!
A finite positivity identity for the local angular estimates. For arbitrary
sample vectors `z`, the Gram matrix on pairs of samples occurring on the
right of `exchange` has nonnegative entries. This removes oscillating
sample weights without a pointwise estimate on each frequency difference.
-/

namespace Boreal.LocalPackets
open Finset Complex
open scoped ComplexConjugate

variable {ι κ : Type*}

lemma exchange_aux (s : Finset ι) (t : Finset κ) (w : ι → ℂ) (z : ι → κ → ℂ) :
    (∑ j ∈ t, ∑ k ∈ t,
       (∑ i ∈ s, w i * (z i j * conj (z i k))) *
       conj (∑ i ∈ s, w i * (z i j * conj (z i k)))) =
    ∑ i ∈ s, ∑ l ∈ s, (w i * conj (w l)) *
       ((∑ j ∈ t, z i j * conj (z l j)) *
         conj (∑ j ∈ t, z i j * conj (z l j))) := by
  simp only [map_sum, sum_mul, mul_sum, map_mul, starRingEnd_self_apply]
  simp only [← sum_product' ]
  let f : κ × κ × ι × ι → ι × ι × κ × κ :=
    fun x => (x.2.2.2, x.2.2.1, x.2.1, x.1)
  let g : ι × ι × κ × κ → κ × κ × ι × ι :=
    fun x => (x.2.2.2, x.2.2.1, x.2.1, x.1)
  refine sum_bij' (fun x _ => f x) (fun y _ => g y) ?_ ?_ ?_ ?_ ?_
  · intro x hx
    simp only [mem_product] at hx
    exact mem_product.mpr ⟨hx.2.2.2, mem_product.mpr ⟨hx.2.2.1,
      mem_product.mpr ⟨hx.2.1, hx.1⟩⟩⟩
  · intro y hy
    simp only [mem_product] at hy
    exact mem_product.mpr ⟨hy.2.2.2, mem_product.mpr ⟨hy.2.2.1,
      mem_product.mpr ⟨hy.2.1, hy.1⟩⟩⟩
  · intro x _; rfl
  · intro y _; rfl
  · intro x _
    dsimp only [f]
    ring

theorem exchange (s : Finset ι) (t : Finset κ) (w : ι → ℂ) (z : ι → κ → ℂ) :
    (∑ j ∈ t, ∑ k ∈ t, ‖∑ i ∈ s, w i * (z i j * conj (z i k))‖ ^ 2) =
    ∑ i ∈ s, ∑ l ∈ s, (w i * conj (w l)).re *
        ‖∑ j ∈ t, z i j * conj (z l j)‖ ^ 2 := by
  have h := congrArg Complex.re (exchange_aux s t w z)
  simp only [mul_conj, normSq_eq_norm_sq, re_sum, mul_re, ofReal_re, ofReal_im,
      mul_zero, sub_zero] at h
  exact h

theorem remove_phase (s : Finset ι) (t : Finset κ) (w : ι → ℂ) (z : ι → κ → ℂ) :
    (∑ j ∈ t, ∑ k ∈ t, ‖∑ i ∈ s, w i * (z i j * conj (z i k))‖ ^ 2) ≤
    ∑ j ∈ t, ∑ k ∈ t, ‖∑ i ∈ s, (↑‖w i‖ : ℂ) * (z i j * conj (z i k))‖ ^ 2 := by
  rw [exchange, exchange]
  apply sum_le_sum
  intro i _
  apply sum_le_sum
  intro l _
  apply mul_le_mul_of_nonneg_right _ (sq_nonneg _)
  rw [conj_ofReal, ← ofReal_mul, ofReal_re]
  exact (re_le_norm _).trans_eq (by rw [norm_mul, norm_conj])

#print axioms exchange
#print axioms remove_phase
end Boreal.LocalPackets
