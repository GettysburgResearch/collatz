import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Image
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Finite steps in FLATS.md. The list of possible differences comes from
a written application of Habegger's approximation theorem.
-/

namespace IntegralOrbits.DateSet
open Finset

/-- D is symmetric and contains the origin. Retain dates whose
distinct pair differences all miss D. -/
theorem thin (S D : Finset ℤ) (zero : 0 ∈ D)
    (symm : ∀ d ∈ D, -d ∈ D) :
    ∃ T ⊆ S, S.card ≤ T.card * D.card ∧
      ∀ i ∈ T, ∀ j ∈ T, i ≠ j → i - j ∉ D := by
  induction S using Finset.strongInductionOn with
  | _ S ih =>
    by_cases h : S = ∅
    · subst S
      exact ⟨∅, by simp⟩
    obtain ⟨x,hx⟩ := nonempty_of_ne_empty h
    let U := S ∩ D.image (fun d => x+d)
    have xU : x ∈ U :=
      mem_inter.mpr ⟨hx, mem_image.mpr ⟨0,zero, by simp⟩⟩
    have sub : U ⊆ S := inter_subset_left
    obtain ⟨T,hT,bnd,free⟩ := ih (S \ U) (sdiff_ssubset sub ⟨x,xU⟩)
    have xT : x ∉ T := fun ht => (mem_sdiff.mp (hT ht)).2 xU
    have sep : ∀ y ∈ T, y - x ∉ D := by
      intro y hy hd
      obtain ⟨ys,yu⟩ := mem_sdiff.mp (hT hy)
      exact yu (mem_inter.mpr ⟨ys,mem_image.mpr ⟨y-x, hd, by omega⟩⟩)
    refine ⟨insert x T, insert_subset hx (Subset.trans hT sdiff_subset), ?_, ?_⟩
    · have he := card_sdiff_add_card_eq_card sub
      have hu : U.card ≤ D.card := le_trans
        (card_le_card (show U ⊆ D.image (fun d => x+d) from inter_subset_right))
        card_image_le
      rw [card_insert_of_notMem xT, Nat.add_mul, Nat.one_mul]
      omega
    · intro i hi j hj hne hd
      rcases mem_insert.mp hi with rfl|hiT
      · rcases mem_insert.mp hj with rfl|hjT
        · exact hne rfl
        · exact sep _ hjT (by simpa using symm _ hd)
      rcases mem_insert.mp hj with rfl|hjT
      · exact sep _ hiT hd
      · exact free i hiT j hjT hne hd

/-- If deleting a tiny term changes both the polynomial value and
the largest monomial by at most e times a quarter of the latter,
smallness survives deletion. -/
theorem drop {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (B B' p p' e : K) (hB : 0 < B) (he : 0 < e) (he1 : e ≤ 1)
    (small : 4*|p| ≤ e*B)
    (pert : 4*|p'-p| ≤ e*B)
    (co : 4*(B-B') ≤ e*B) :
    0 < B' ∧ |p'| ≤ e*B' := by
  have hh : B ≤ 2*B' := by
    have hh' := mul_le_mul_of_nonneg_right he1 hB.le
    linarith
  have h₁ := le_abs_self p
  have h₂ := neg_le_abs p
  have h₃ := le_abs_self (p'-p)
  have h₄ := neg_le_abs (p'-p)
  have h₅ := mul_le_mul_of_nonneg_left hh he.le
  exact ⟨by linarith, abs_le.mpr ⟨by linarith, by linarith⟩⟩

#print axioms thin
#print axioms drop

end IntegralOrbits.DateSet
