import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
import Mathlib.Data.Finset.Prod
import Mathlib.Data.Finset.Card

/-!
Finite counting step of DIFFERENCES, §4. May take G cyclic.
The shifts here exclude the distinguished shift zero.
-/
namespace DelayedWords

theorem packing {G : Type*} [AddCommGroup G] (U M : Finset G) (f : ℕ → G) (m : ℕ)
    (out : ∀ x ∈ U, x ∉ M)
    (masked : ∀ x ∈ U, ∀ i < m, x - f i ∈ M)
    (diff : ∀ x ∈ U, ∀ i j, i < j → j < m → x - (f j - f i) ∈ M) :
    U.card * m ≤ M.card := by
  let S := U ×ˢ Finset.range m
  let g : G × ℕ → G := fun a => a.1 - f a.2
  have noclash : ∀ a ∈ S, ∀ b ∈ S, a.2 < b.2 → g a ≠ g b := by
    intro a ha b hb hij h
    obtain ⟨hau, _⟩ := Finset.mem_product.mp ha
    obtain ⟨hbu, hb'⟩ := Finset.mem_product.mp hb
    have hit := diff b.1 hbu a.2 b.2 hij (Finset.mem_range.mp hb')
    apply out a.1 hau
    have he : a.1 = b.1 - (f b.2 - f a.2) := by
      change a.1 - f a.2 = b.1 - f b.2 at h
      rw [sub_eq_iff_eq_add.mp h]
      abel
    exact he.symm ▸ hit
  have h : S.card ≤ M.card := by
    apply Finset.card_le_card_of_injOn g
    · intro a ha
      obtain ⟨hu, hi⟩ := Finset.mem_product.mp ha
      exact masked a.1 hu a.2 (Finset.mem_range.mp hi)
    · intro a ha b hb he
      rcases lt_trichotomy a.2 b.2 with hlt|heq|hgt
      · exact (noclash a ha b hb hlt he).elim
      · change a.1 - f a.2 = b.1 - f b.2 at he
        rw [heq] at he
        exact Prod.ext (sub_left_inj.mp he) heq
      · exact (noclash b hb a ha hgt he.symm).elim
  simpa [S] using h

#print axioms packing
end DelayedWords
