import Std

/-!
Order theory used in the accompanying RETURN.md proof.
The increasing maps are given on natural numbers, and the observed path
is confined to 1, ..., D+1. A cut is fixed if its inverse image equals it.
-/

namespace FareyCuts

def Increasing (f : Nat → Nat) : Prop := ∀ ⦃x y⦄, x ≤ y → f x ≤ f y

def Cut (f : Nat → Nat) (k : Nat) : Prop := ∀ x, f x ≤ k ↔ x ≤ k

theorem mkCut {f : Nat → Nat} (hm : Increasing f) {k : Nat}
    (hl : f k ≤ k) (hr : k < f (k+1)) : Cut f k := by
  intro x
  constructor
  · intro hx
    apply Classical.byContradiction
    intro h
    have := hm (show k+1 ≤ x by omega)
    omega
  · intro hx
    exact Nat.le_trans (hm hx) hl

structure Agree (f g : Nat → Nat) : Prop where
  fix : ∀ d, f d = d ↔ g d = d
  cuts : ∀ k, Cut f k ↔ Cut g k

theorem Agree.symm {f g : Nat → Nat} (h : Agree f g) : Agree g f :=
  ⟨fun d => (h.fix d).symm, fun k => (h.cuts k).symm⟩

/-- A crossing of the two directions would continue up the whole chain. -/
theorem noCross {f g : Nat → Nat} (fm : Increasing f) (gm : Increasing g)
    (h : Agree f g) {d M : Nat} (lim : f M ≤ M) (hd : d ≤ M)
    (hf : d < f d) (hg : g d < d) : False := by
  have propagate : ∀ i, d+i < f (d+i) ∧ g (d+i) < d+i := by
    intro i
    induction i with
    | zero => exact ⟨hf, hg⟩
    | succ i ih =>
      rw [← Nat.add_assoc]
      let k := d+i
      change k+1 < f (k+1) ∧ g (k+1) < k+1
      change k < f k ∧ g k < k at ih
      have hg' : g (k+1) < k+1 := by
        apply Classical.byContradiction
        intro bad
        have cg := mkCut gm (Nat.le_of_lt ih.2) (by omega)
        have := ((h.cuts k).mpr cg k).mpr (Nat.le_refl k)
        omega
      have mono := fm (show k ≤ k+1 by omega)
      have nf : f (k+1) ≠ k+1 := by
        intro eq
        have := (h.fix _).mp eq
        omega
      exact ⟨by omega, hg'⟩
  have z := (propagate (M-d)).1
  rw [Nat.add_sub_of_le hd] at z
  omega

theorem upwards {f g : Nat → Nat} (fm : Increasing f) (gm : Increasing g)
    (h : Agree f g) {d M : Nat} (lim : f M ≤ M) (hd : d ≤ M)
    (hf : d < f d) : d < g d := by
  have u : g d ≠ d := fun eq => (Nat.ne_of_gt hf) ((h.fix d).mpr eq)
  have v : ¬ g d < d := noCross fm gm h lim hd hf
  omega

theorem downwards {f g : Nat → Nat} (fm : Increasing f) (gm : Increasing g)
    (h : Agree f g) {d M : Nat} (lim : g M ≤ M) (hd : d ≤ M)
    (hf : f d < d) : g d < d := by
  have u : g d ≠ d := fun eq => (Nat.ne_of_lt hf) ((h.fix d).mpr eq)
  have v : ¬ d < g d := fun hg => noCross gm fm h.symm lim hd hg hf
  omega

/-- After D returns every choice of next word fixes the current value.
Only the maps, shared fixed points, shared cuts and chain bounds are assumed. -/
theorem stabilized {ι : Type} (f : ι → Nat → Nat) (choice : Nat → ι)
    (d : Nat → Nat) (D : Nat) (hm : ∀ i, Increasing (f i))
    (h : ∀ i j, Agree (f i) (f j)) (top : ∀ i, f i (D+1) ≤ D+1)
    (bounds : ∀ t, t ≤ D+1 → 1 ≤ d t ∧ d t ≤ D+1)
    (step : ∀ t, t ≤ D → d (t+1) = f (choice t) (d t)) :
    ∀ i, f i (d D) = d D := by
  intro i
  apply Classical.byContradiction
  intro fail
  have move : ∀ t, t ≤ D → d (t+1) ≠ d t := by
    intro t ht eq
    have stay : ∀ k, t+k ≤ D → ∀ j, f j (d (t+k)) = d (t+k) := by
      intro k
      induction k with
      | zero =>
        intro _ j
        rw [Nat.add_zero]
        exact ((h (choice t) j).fix _).mp ((step t ht).symm.trans eq)
      | succ k ih =>
        intro hk j
        rw [← Nat.add_assoc]
        rw [step (t+k) (by omega), ih (by omega) (choice (t+k))]
        exact ih (by omega) j
    have ht' := stay (D-t) (by omega) i
    rw [Nat.add_sub_of_le ht] at ht'
    exact fail ht'
  have base := bounds 0 (by omega)
  have final := bounds (D+1) (by omega)
  have change := move 0 (by omega)
  change d 1 ≠ d 0 at change
  by_cases grow : d 0 < d 1
  · have rising : ∀ t, t ≤ D → 1+t ≤ d t ∧ d t < d (t+1) := by
      intro t
      induction t with
      | zero => intro _; exact ⟨base.1, grow⟩
      | succ t ih =>
        intro ht
        obtain ⟨u, v⟩ := ih (by omega)
        have hx := hm (choice t) (Nat.le_of_lt v)
        rw [← step t (by omega)] at hx
        have dir : d (t+1) ≤ f (choice (t+1)) (d (t+1)) := by
          rcases Nat.eq_or_lt_of_le hx with same | strict
          · exact Nat.le_of_eq (((h (choice t) (choice (t+1))).fix _).mp same.symm).symm
          · exact Nat.le_of_lt (upwards (hm _) (hm _) (h _ _) (top _)
              (bounds (t+1) (by omega)).2 strict)
        rw [← step (t+1) ht] at dir
        have ne := move (t+1) ht
        exact ⟨by omega, by omega⟩
    have := rising D (by omega)
    omega
  · have falling : ∀ t, t ≤ D → d t + t ≤ D+1 ∧ d (t+1) < d t := by
      intro t
      induction t with
      | zero => intro _; exact ⟨base.2, show d 1 < d 0 by omega⟩
      | succ t ih =>
        intro ht
        obtain ⟨u, v⟩ := ih (by omega)
        have hx := hm (choice t) (Nat.le_of_lt v)
        rw [← step t (by omega)] at hx
        have dir : f (choice (t+1)) (d (t+1)) ≤ d (t+1) := by
          rcases Nat.eq_or_lt_of_le hx with same | strict
          · exact Nat.le_of_eq (((h (choice t) (choice (t+1))).fix _).mp same)
          · exact Nat.le_of_lt (downwards (hm _) (hm _) (h _ _) (top _)
              (bounds (t+1) (by omega)).2 strict)
        rw [← step (t+1) ht] at dir
        have ne := move (t+1) ht
        exact ⟨by omega, by omega⟩
    have := falling D (by omega)
    omega

#print axioms noCross
#print axioms stabilized

end FareyCuts
