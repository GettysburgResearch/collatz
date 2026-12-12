import Mathlib.Tactic.Ring
import Mathlib.Data.Finset.Card
import Mathlib.Data.Rat.Cast.Order

/-!
Avoiding the exceptional hypersurface by a finite Cartesian product.
Each coordinate slice has degree at most d, given by factorization
of its differences. The next coordinate is chosen while all other
current entries are held fixed.
-/

namespace OrbitGrid

def Deg : ℕ → (ℚ → ℚ) → Prop
  | 0, f => ∀ x y, f x = f y
  | d+1, f => ∀ a, ∃ g, Deg d g ∧ ∀ x, f x - f a = (x-a) * g x

theorem roots {d : ℕ} {f : ℚ → ℚ} (hf : Deg d f) (S : Finset ℚ)
    (big : d < S.card) (hz : ∀ x ∈ S, f x = 0) : ∀ y, f y = 0 := by
  induction d generalizing f S with
  | zero =>
    obtain ⟨a,ha⟩ := Finset.card_pos.mp big
    intro y
    exact (hf y a).trans (hz a ha)
  | succ d ih =>
    obtain ⟨a,ha⟩ := Finset.card_pos.mp (Nat.zero_lt_of_lt big)
    obtain ⟨g,hg,he⟩ := hf a
    have hb : d < (S.erase a).card := by rw [Finset.card_erase_of_mem ha]; omega
    have hz' : ∀ x ∈ S.erase a, g x = 0 := by
      intro x hx
      obtain ⟨hna,hs⟩ := Finset.mem_erase.mp hx
      have hx' := he x
      rw [hz x hs, hz a ha, sub_zero] at hx'
      exact (mul_eq_zero.mp hx'.symm).resolve_left (sub_ne_zero.mpr hna)
    intro y
    have hy := he y
    rw [hz a ha, sub_zero, ih hg _ hb hz' y, mul_zero] at hy
    exact hy

variable {ι : Type} [DecidableEq ι]

theorem fill {d : ℕ} {F : (ι → ℚ) → ℚ}
    (hf : ∀ v i, Deg d (fun t => F (Function.update v i t)))
    (S : ι → Finset ℚ) (big : ∀ i, d < (S i).card)
    {start : ι → ℚ} (hne : F start ≠ 0) (indices : Finset ι) :
    ∃ v, (∀ i ∈ indices, v i ∈ S i) ∧ F v ≠ 0 := by
  induction indices using Finset.induction_on with
  | empty => exact ⟨start, by simp, hne⟩
  | @insert i J hi ih =>
    obtain ⟨v,hv,hgood⟩ := ih
    have exists_value : ∃ x ∈ S i, F (Function.update v i x) ≠ 0 := by
      by_contra no
      have allZero : ∀ x ∈ S i, F (Function.update v i x) = 0 := by
        intro t ht
        by_contra h
        exact no ⟨t,ht,h⟩
      have bad := roots (hf v i) (S i) (big i) allZero (v i)
      simp only [Function.update_eq_self] at bad
      exact hgood bad
    obtain ⟨x,hx,hnew⟩ := exists_value
    refine ⟨Function.update v i x, ?_, hnew⟩
    intro j hj
    rcases Finset.mem_insert.mp hj with rfl|h
    · simpa using hx
    · have hji : j ≠ i := fun h' => hi (h' ▸ h)
      rw [Function.update_of_ne hji]
      exact hv j h

theorem avoid [Fintype ι] {d : ℕ} {F : (ι → ℚ) → ℚ}
    (hf : ∀ v i, Deg d (fun t => F (Function.update v i t)))
    (S : ι → Finset ℚ) (big : ∀ i, d < (S i).card)
    {start : ι → ℚ} (hne : F start ≠ 0) :
    ∃ v, (∀ i, v i ∈ S i) ∧ F v ≠ 0 := by
  obtain ⟨v,h,he⟩ := fill hf S big hne Finset.univ
  exact ⟨v, fun i => h i (Finset.mem_univ i), he⟩

#print axioms roots
#print axioms avoid
end OrbitGrid
