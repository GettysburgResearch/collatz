import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Finset.Prod
import Mathlib.Data.Finset.Card
import Mathlib.Basic.Real.Basic

/-!
Two consecutive multiples of a delay and the linear price for
two descriptions of the same word. No empirical-law assumption.
-/

namespace DelayedWords
open Finset

section Pair
variable {G : Type*} [AddCommGroup G]

private theorem step_back (x q : G) (i : ℕ) :
    x - (i + 1) • q = x - i • q - q := by
  rw [succ_nsmul]
  abel

private theorem end_run (U : Finset G) (x q : G) (hx : x ∈ U)
    (k : ℕ) (hk : x - k • q ∉ U) :
    ∃ i < k, x - i • q ∈ U ∧ x - i • q - q ∉ U := by
  classical
  induction k with
  | zero => simp [hx] at hk
  | succ k ih =>
    by_cases h : x - k • q ∈ U
    · exact ⟨k, by omega, h, (step_back x q k) ▸ hk⟩
    obtain ⟨i,hi,hu⟩ := ih h
    exact ⟨i, by omega, hu⟩

theorem pair_cost (U M : Finset G) (q : G) (k : ℕ)
    (out : ∀ x ∈ U, x ∉ M)
    (a : ∀ x ∈ U, x - k • q ∈ M)
    (b : ∀ x ∈ U, x - (k+1) • q ∈ M) :
    U.card * (k+1) ≤ M.card * k := by
  classical
  let V := U.image (fun x => x - k • q)
  have vc : V.card = U.card := card_image_of_injective _ (by
    intro x y h
    exact sub_left_inj.mp h)
  have vm : V ⊆ M := by
    intro z hz
    obtain ⟨x,hx,rfl⟩ := mem_image.mp hz
    exact a x hx
  have ex (x) (hx : x ∈ U) :
      ∃ i < k, x - i • q ∈ U ∧ x - i • q - q ∉ U :=
    end_run U x q hx k (fun h => out _ h (a x hx))
  choose! j hj hu hn using ex
  let f (x : G) := (x - (j x) • q - (k+1) • q, j x)
  have size : U.card ≤ ((M \ V) ×ˢ range k).card := by
    apply card_le_card_of_injOn f
    · intro x hx
      apply mem_product.mpr
      refine ⟨mem_sdiff.mpr ⟨b _ (hu x hx), ?_⟩, mem_range.mpr (hj x hx)⟩
      intro h
      obtain ⟨y,hy,he⟩ := mem_image.mp h
      apply hn x hx
      have e : y = x - j x • q - q := by
        change y - k • q = x - j x • q - (k+1) • q at he
        refine sub_left_inj.mp (show y - k • q = x - j x • q - q - k • q from ?_)
        rw [he, step_back]
        abel
      exact e ▸ hy
    · intro x _ y _ h
      have je : j x = j y := congrArg Prod.snd h
      have p : x - j x • q - (k+1) • q = y - j y • q - (k+1) • q :=
        congrArg Prod.fst h
      rw [je] at p
      exact sub_left_inj.mp (sub_left_inj.mp p)
  rw [card_product, card_range] at size
  have hc : (M \ V).card + U.card = M.card := by
    rw [← vc]
    exact card_sdiff_add_card_eq_card vm
  rw [← hc, Nat.add_mul, Nat.mul_add, Nat.mul_one]
  omega

end Pair

theorem prices (f rev cost z w p d m c a : ℝ)
    (hc : 0 ≤ c) (hf : a ≤ f) (hr : a ≤ rev)
    (h : 1 ≤ z) (packed : m*w ≤ p)
    (budget : cost + c*p ≤ c*d)
    (pair : (z-1)*f + rev ≤ cost + c*m*w) :
    z*a ≤ c*d := by
  have ef : (z-1)*a ≤ (z-1)*f := mul_le_mul_of_nonneg_left hf (by linarith)
  have ew := mul_le_mul_of_nonneg_left packed hc
  linarith

#print axioms pair_cost
#print axioms prices
end DelayedWords
