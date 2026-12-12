import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Finset.Max
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith

/-!
The signed selection in SPANS §2. Clear a common odd denominator first.
Include the charge per retained coordinate in c. A cut is an integer
t < p after all terms with exponent ≤ t. Equal exponents are allowed.
-/
namespace Erasure.Spans
open Finset
variable {ι : Type} (a : ι → ℕ) (X : ι → ℤ) (p : ℕ) (c : ι → ℝ)

def left (s : Finset ι) (t : ℕ) : ℤ :=
  ∑ i ∈ s, if a i ≤ t then X i else 0

def cuts (s : Finset ι) := (range p).filter (fun t => left a X s t ≠ 0)

theorem cuts_bound {s : Finset ι} {l r : ℕ} (hl : ∀ i ∈ s, l ≤ a i)
    (hr : r = p ∨ ((∑ i ∈ s, X i) = 0 ∧ ∀ i ∈ s, a i ≤ r)) :
    (cuts a X p s).card ≤ r-l := by
  have hb (t : ℕ) (h : t ∈ cuts a X p s) : l ≤ t ∧ t < r := by
    obtain ⟨ht,hne⟩ := mem_filter.mp h
    rw [mem_range] at ht
    constructor
    · by_contra he
      apply hne
      apply sum_eq_zero
      intro i hi
      exact ite_eq_right (by have := hl i hi; omega)
    · rcases hr with hh|⟨hh,hd⟩
      · omega
      by_contra he
      apply hne
      unfold left
      rw [← hh]
      apply sum_congr rfl
      intro i hi
      exact ite_eq_left (by have := hd i hi; omega)
  rw [← card_range (r-l)]
  apply card_le_card_of_injOn (fun t => t-l)
  · intro t ht
    have := hb t ht
    exact mem_range.mpr (show t-l < r-l by omega)
  · intro t ht u hu he
    have := hb t ht
    have := hb u hu
    dsimp at he
    omega

theorem cuts_split [DecidableEq ι] {s z : Finset ι} (hz : z ⊆ s) :
    (cuts a X p s).card ≤ (cuts a X p (s \ z)).card + (cuts a X p z).card := by
  apply le_trans _ (card_union_le _ _)
  apply card_le_card
  intro t ht
  obtain ⟨hp,hne⟩ := mem_filter.mp ht
  have he : left a X (s \ z) t + left a X z t = left a X s t :=
    sum_sdiff hz
  apply mem_union.mpr
  by_cases h : left a X z t = 0
  · exact Or.inl (mem_filter.mpr ⟨hp,by omega⟩)
  exact Or.inr (mem_filter.mpr ⟨hp,h⟩)

def Selected (s : Finset ι) : Prop :=
  ∃ (u : Finset ι) (l r : ℕ), u ⊆ s ∧ u.Nonempty ∧ r ≤ p ∧ l ≤ r ∧
    (∃ j ∈ u, a j = l) ∧ (∀ i ∈ u, l ≤ a i ∧ a i ≤ r) ∧
    (∀ v : Finset ι, v ⊆ u → v.Nonempty → (∑ i ∈ v, X i) ≠ 0) ∧
    (2:ℤ)^r ∣ (∑ i ∈ u, X i) ∧ (∑ i ∈ u, c i) ≤ ((r-l : ℕ) : ℝ)

theorem Selected.mono {a : ι → ℕ} {X : ι → ℤ} {p : ℕ} {c : ι → ℝ}
    {s t : Finset ι} (h : Selected a X p c s) (hst : s ⊆ t) :
    Selected a X p c t := by
  obtain ⟨u,l,r,hu,h⟩ := h
  exact ⟨u,l,r,hu.trans hst,h⟩

theorem select_aux (s : Finset ι)
    (hs : s.Nonempty) (ha : ∀ i ∈ s, a i ≤ p)
    (hd : ∀ i ∈ s, (2:ℤ)^(a i) ∣ X i)
    (hn : ∀ i ∈ s, X i ≠ 0) (hc : ∀ i ∈ s, 0 ≤ c i)
    (ht : (2:ℤ)^p ∣ ∑ i ∈ s, X i)
    (hcost : (∑ i ∈ s, c i) ≤ (cuts a X p s).card) :
    Selected a X p c s := by
  classical
  induction s using Finset.strongInductionOn with
  | _ s ih =>
    by_cases hz : ∃ z : Finset ι, z ⊂ s ∧ z.Nonempty ∧ (∑ i ∈ z, X i) = 0
    · obtain ⟨z,hz,hne,hzero⟩ := hz
      have hsub := hz.1
      have hss := sdiff_ssubset hsub hne
      have hsne : (s \ z).Nonempty := by
        obtain ⟨i,hi,hni⟩ := (ssubset_iff_of_subset hsub).mp hz
        exact ⟨i,mem_sdiff.mpr ⟨hi,hni⟩⟩
      have he : (∑ i ∈ s \ z, X i) = ∑ i ∈ s, X i := by
        simpa [hzero] using (sum_sdiff (f := X) hsub)
      by_cases hcz : (∑ i ∈ z, c i) ≤ (cuts a X p z).card
      · exact (ih z hz hne (fun i hi => ha i (hsub hi)) (fun i hi => hd i (hsub hi))
             (fun i hi => hn i (hsub hi)) (fun i hi => hc i (hsub hi))
             (by rw [hzero]; exact dvd_zero _) hcz).mono hsub
      have hb : ((cuts a X p s).card : ℝ) ≤
          (cuts a X p (s \ z)).card + ((cuts a X p z).card : ℝ) := by
        exact_mod_cast cuts_split a X p hsub
      have hcr : (∑ i ∈ s \ z, c i) ≤ (cuts a X p (s \ z)).card := by
        linarith [sum_sdiff (f := c) hsub]
      exact (ih (s \ z) hss hsne (fun i hi => ha i (hss.1 hi))
        (fun i hi => hd i (hss.1 hi)) (fun i hi => hn i (hss.1 hi))
        (fun i hi => hc i (hss.1 hi)) (by rw [he]; exact ht) hcr).mono hss.1
    have clean (v : Finset ι) (hv : v ⊂ s) (hne : v.Nonempty) :
        (∑ i ∈ v, X i) ≠ 0 := fun h => hz ⟨v,hv,hne,h⟩
    by_cases hzero : (∑ i ∈ s, X i) = 0
    · obtain ⟨j,hj,hmax⟩ := s.exists_max_image a hs
      have hsub := erase_ssubset hj
      have eq := sum_erase_add s X hj
      rw [hzero] at eq
      have hne : (s.erase j).Nonempty := by
        apply nonempty_iff_ne_empty.mpr
        intro he
        rw [he,sum_empty,zero_add] at eq
        exact hn j hj eq
      obtain ⟨i,hi,hmin⟩ := (s.erase j).exists_min_image a hne
      have hle := hmax i (hsub.1 hi)
      have hlow : ∀ k ∈ s, a i ≤ a k := by
        intro k hk
        by_cases h : k = j
        · exact h ▸ hle
        exact hmin k (mem_erase.mpr ⟨h,hk⟩)
      have hb := cuts_bound a X p hlow (Or.inr ⟨hzero,hmax⟩)
      refine ⟨s.erase j,a i,a j,hsub.1,hne,ha j hj,hle,⟨i,hi,rfl⟩,
        fun k hk => ⟨hmin _ hk,hmax _ (hsub.1 hk)⟩,?_,?_,?_⟩
      · intro v hv
        exact clean v (lt_of_le_of_lt hv hsub)
      · have ha' : (∑ k ∈ s.erase j, X k) = -X j := by omega
        rw [ha']
        exact dvd_neg.mpr (hd j hj)
      · apply le_trans _ (le_trans hcost (Nat.cast_le.mpr hb))
        linarith [sum_erase_add s c hj,hc j hj]
    obtain ⟨i,hi,hmin⟩ := s.exists_min_image a hs
    have hb := cuts_bound a X p hmin (Or.inl rfl)
    refine ⟨s,a i,p,Subset.rfl,hs,le_rfl,ha i hi,⟨i,hi,rfl⟩,
      fun k hk => ⟨hmin k hk,ha k hk⟩,?_,ht,le_trans hcost (Nat.cast_le.mpr hb)⟩
    intro v hv hne
    by_cases he : v = s
    · exact he ▸ hzero
    exact clean v (lt_of_le_of_ne hv he) hne

theorem signed_span (s : Finset ι)
    (hs : s.Nonempty) (ha : ∀ i ∈ s, a i ≤ p)
    (hd : ∀ i ∈ s, (2:ℤ)^(a i) ∣ X i)
    (hn : ∀ i ∈ s, X i ≠ 0) (hc : ∀ i ∈ s, 0 ≤ c i)
    (ht : (2:ℤ)^p ∣ ∑ i ∈ s, X i)
    (hp : ∀ t < p, left a X s t ≠ 0)
    (hcost : (∑ i ∈ s, c i) ≤ p) :
    Selected a X p c s := by
  apply select_aux a X p c s hs ha hd hn hc ht
  have hh : cuts a X p s = range p := filter_true_of_mem (by
    intro t ht
    exact hp t (mem_range.mp ht))
  rwa [hh,card_range]

#print axioms signed_span
end Erasure.Spans
