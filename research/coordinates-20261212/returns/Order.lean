import Spacing
import Mathlib.Data.Finset.Image
import Mathlib.Data.Finset.Prod

/-! The scale-by-scale transfer in ORDER.md. The mismatch endpoints
use a single small alphabet even when the multiple varies. -/

namespace ReturnOrder

open Finset ReturnSpacing

variable {a : ℕ → ℕ} {n D m h p d C : ℕ}

/-- Keep just the values incident with a disagreement of the original
rotation, allowing both ends. -/
def alphabet (a : ℕ → ℕ) (h p : ℕ) : Finset ℕ :=
  let S := disagreements a h p
  S.image a ∪ S.image (fun i => a (i+h))

theorem size : (alphabet a h p).card ≤ 2 * (disagreements a h p).card := by
  unfold alphabet
  dsimp only
  rw [two_mul]
  exact (card_union_le _ _).trans (Nat.add_le_add card_image_le card_image_le)

private theorem same (per : ∀ i, a (i%p) = a i) {u v : ℕ} (eq : u ≡ v [MOD p]) :
    a u = a v :=
  (per u).symm.trans ((congrArg a eq).trans (per v))

private theorem endpoints (hp : 0 < p) (per : ∀ i, a (i%p) = a i)
    (t : ℕ) (neq : a t ≠ a (t+m*h)) :
    a t ∈ alphabet a h p ∧ a (t+m*h) ∈ alphabet a h p := by
  have one (v : ℕ) (bad : a v ≠ a (v+h)) :
      a v ∈ alphabet a h p ∧ a (v+h) ∈ alphabet a h p := by
    have eq : a (v%p+h) = a (v+h) := same per ((Nat.mod_modEq v p).add_right h)
    have hit : v%p ∈ disagreements a h p :=
      mem_filter.mpr ⟨mem_range.mpr (Nat.mod_lt _ hp), by rw [per, eq]; exact bad⟩
    constructor
    · exact mem_union_left _ (mem_image.mpr ⟨_, hit, per v⟩)
    · exact mem_union_right _ (mem_image.mpr ⟨_, hit, eq⟩)
  induction m with
  | zero => simp at neq
  | succ m ih =>
    rw [Nat.succ_mul, ← Nat.add_assoc] at neq ⊢
    by_cases b : a (t+m*h) = a (t+m*h+h)
    · rw [← b] at neq ⊢
      exact ih neq
    have edge := one (t+m*h) b
    by_cases c : a t = a (t+m*h)
    · exact ⟨c.symm ▸ edge.1, edge.2⟩
    exact ⟨(ih c).1, edge.2⟩

/-- The same alphabet works for every signed multiple of h. -/
theorem pair (hp : 0 < p) (per : ∀ i, a (i%p) = a i)
    (hit : m*h % p = d ∨ (m*h+d) % p = 0) (t : ℕ) (neq : a t ≠ a (t+d)) :
    a t ∈ alphabet a h p ∧ a (t+d) ∈ alphabet a h p := by
  rcases hit with e|e
  · have em : m*h ≡ d [MOD p] := by
      unfold Nat.ModEq
      rw [← e, Nat.mod_mod]
    rw [← same per (em.add_left t)] at neq ⊢
    exact endpoints hp per _ neq
  · have em : d+m*h ≡ 0 [MOD p] := by
      unfold Nat.ModEq
      rw [Nat.add_comm, e, Nat.zero_mod]
    have eq : a (t+d+m*h) = a t := by
      rw [Nat.add_assoc, same per (em.add_left t), Nat.add_zero]
    have hd := endpoints hp per (m := m) (h := h) (t+d) (by rw [eq]; exact neq.symm)
    rw [eq] at hd
    exact hd.symm

private theorem translated (hp : 0 < p) (per : ∀ i, a (i%p) = a i)
    (s : ℕ) : (disagreements (fun t => a (s+t)) h p).card ≤
      (disagreements a h p).card := by
  apply card_le_card_of_injOn (fun t => (s+t)%p)
  · intro t ht
    have he : a (s+t) ≠ a (s+(t+h)) := (mem_filter.mp ht).2
    refine mem_filter.mpr ⟨mem_range.mpr (Nat.mod_lt _ hp), ?_⟩
    rw [per, same per ((Nat.mod_modEq _ _).add_right _), Nat.add_assoc]
    exact he
  · intro t ht u hu eq
    have hmod : s+t ≡ s+u [MOD p] := eq
    exact (Nat.ModEq.add_left_cancel (Nat.ModEq.refl s) hmod).eq_of_lt_of_lt
      (mem_range.mp (mem_filter.mp ht).1) (mem_range.mp (mem_filter.mp hu).1)

/-- Lift each of C consecutive windows with the same spacing certificate. -/
theorem windows (hp : 0 < p) (per : ∀ i, a (i%p) = a i)
    (hit : m*h % p = d ∨ (m*h+d) % p = 0) (hsp : Spaced p h m D) (hn : n ≤ C*D) :
    (disagreements a d n).card ≤ C * (disagreements a h p).card := by
  have segment (s : ℕ) : (disagreements (fun t => a (s+t)) d D).card ≤
      (disagreements a h p).card :=
    (transfer (a := fun t => a (s+t)) hp hsp (fun i => same per ((Nat.mod_modEq i p).add_left s)) hit).trans
      (translated hp per s)
  induction C generalizing n with
  | zero =>
    simp only [zero_mul, Nat.le_zero] at hn
    simp [disagreements, hn]
  | succ C ih =>
    have subset : disagreements a d n ⊆ disagreements a d (C*D) ∪
        (disagreements (fun t => a (C*D+t)) d D).image (fun t => C*D+t) := by
      intro t ht
      have he := mem_filter.mp ht
      have lt := mem_range.mp he.1
      rw [Nat.succ_mul] at hn
      by_cases lo : t < C*D
      · exact mem_union_left _ (mem_filter.mpr ⟨mem_range.mpr lo, he.2⟩)
      apply mem_union_right
      apply mem_image.mpr
      refine ⟨t-C*D, mem_filter.mpr ⟨mem_range.mpr (by omega), ?_⟩, by omega⟩
      simp only [← Nat.add_assoc, Nat.add_sub_of_le (Nat.le_of_not_gt lo)]
      exact he.2
    rw [Nat.succ_mul]
    exact ((card_le_card subset).trans (card_union_le _ _)).trans
      (Nat.add_le_add (ih le_rfl) (card_image_le.trans (segment _)))

#print axioms size
#print axioms pair
#print axioms windows
end ReturnOrder
