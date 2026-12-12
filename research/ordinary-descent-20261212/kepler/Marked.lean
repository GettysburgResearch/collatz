import Mathlib.Data.Finset.Prod
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Range

/-!
A prefix minimum before the first visit to a forward set on which the
shortcut map is injective. The bound counts all such minima at once.
It does not require the orbit to be bounded or the visit to be guaranteed.
-/

namespace Kepler.Marked

def step (x : ℕ) := if x % 2 = 0 then x / 2 else (3*x+1)/2

def walk (x : ℕ) : ℕ → ℕ
  | 0 => x
  | t+1 => step (walk x t)

def odds (x : ℕ) : ℕ → ℕ
  | 0 => 0
  | t+1 => odds x t + walk x t % 2

def pair (k x : ℕ) := (walk x k, odds x k)

theorem walk_add (x a b : ℕ) : walk x (a+b) = walk (walk x a) b := by
  induction b with
  | zero => rfl
  | succ b ih => exact congrArg step ih

theorem odds_add (x a b : ℕ) : odds x (a+b) = odds x a + odds (walk x a) b := by
  induction b with
  | zero => simp [odds]
  | succ b ih =>
    change odds x (a+b) + walk x (a+b) % 2 =
      odds x a + (odds (walk x a) b + walk (walk x a) b % 2)
    rw [ih, walk_add x a b, Nat.add_assoc]

theorem positive {x : ℕ} (hx : 0 < x) (k : ℕ) : 0 < walk x k := by
  induction k with
  | zero => exact hx
  | succ t ih =>
    rw [walk]
    unfold step
    split <;> omega

/-- Any first stop before which the source does not decrease. -/
def reaches (B : ℕ → Prop) (v t : ℕ) :=
  B (walk v t) ∧ ∀ j, j ≤ t → v ≤ walk v j

def marked (B : ℕ → Prop) (v : ℕ) := ∃ t, reaches B v t

def stuck (m v : ℕ) := ∀ j, j ≤ m → v ≤ walk v j

structure Spine (B : ℕ → Prop) : Prop where
  forward : ∀ v, B v → B (step v)
  unique : ∀ v w, B v → B w → step v = step w → v = w

theorem Spine.remains {B : ℕ → Prop} (h : Spine B) {v : ℕ} (hv : B v) (t : ℕ) :
    B (walk v t) := by
  induction t with
  | zero => exact hv
  | succ t ih => exact h.forward _ ih

theorem Spine.cancel {B : ℕ → Prop} (h : Spine B) {v w : ℕ} (hv : B v) (hw : B w)
    (t : ℕ) (e : walk v t = walk w t) : v = w := by
  induction t with
  | zero => exact e
  | succ t ih => exact ih (h.unique _ _ (h.remains hv t) (h.remains hw t) e)

/-- Prefix minima of first visits are marked. No choice of a minimum is assumed. -/
theorem prefix_minimum {B : ℕ → Prop} {x h i : ℕ} (hi : i ≤ h)
    (hit : B (walk x h)) (low : ∀ j, j ≤ h → walk x i ≤ walk x j) :
    marked B (walk x i) := by
  refine ⟨h-i, ?_, ?_⟩
  · rwa [← walk_add, Nat.add_sub_of_le hi]
  · intro j hj
    rw [← walk_add]
    exact low _ (by omega)

/-- If the first visit is above a fixed floor throughout, the first
later landing at or below that floor must be in B as well. -/
theorem landing {B : ℕ → Prop} (hB : Spine B) {x r i j : ℕ}
    (hit : B (walk x i)) (high : ∀ k, k ≤ i → r < walk x k)
    (lands : walk x j ≤ r) : B (walk x j) := by
  have lt : i < j := by
    by_contra! h
    exact (Nat.not_lt.mpr lands) (high j h)
  have a := hB.remains hit (j-i)
  rwa [← walk_add, Nat.add_sub_of_le lt.le] at a

theorem lower (x t : ℕ) : 3^(odds x t)*x ≤ 2^t*walk x t := by
  induction t with
  | zero => simp [odds, walk]
  | succ i ih =>
    rw [odds, walk, Nat.pow_add 3, Nat.pow_succ, Nat.mul_assoc (2^i)]
    have h : 2*step (walk x i) =
        3^(walk x i % 2)*walk x i + walk x i % 2 := by
      unfold step
      split
      · next e => simp [e]; omega
      · next e =>
        have a : walk x i % 2 = 1 := by omega
        simp [a]; omega
    rw [h]
    have b := Nat.mul_le_mul_left (3^(walk x i % 2)) ih
    grind

/-- Real upper distortion here costs t additive units, with no logs or division. -/
theorem upper {x t : ℕ} (hx : 0 < x) (ht : t ≤ x)
    (hold : ∀ j, j ≤ t → x ≤ walk x j) :
    2^t*walk x t ≤ 3^(odds x t)*(x+t) := by
  induction t with
  | zero => simp [odds, walk]
  | succ i ih =>
    have b := ih (by omega) (fun j hj => hold j (by omega))
    have c : 2^i ≤ 2*3^(odds x i) := by
      apply Nat.le_of_mul_le_mul_right _ hx
      have d := Nat.mul_le_mul_left (2^i) (hold i (by omega))
      have e := Nat.mul_le_mul_left (3^(odds x i)) (show x+i ≤ 2*x by omega)
      grind
    rw [odds, walk, Nat.pow_add 3, Nat.pow_succ, Nat.mul_assoc (2^i)]
    by_cases e : walk x i % 2 = 0
    · have d : 2*step (walk x i) = walk x i := by simp [step,e]; omega
      rw [d, e, Nat.pow_zero, Nat.mul_one]
      exact b.trans (Nat.mul_le_mul_left _ (by omega))
    · have d : 2*step (walk x i) = 3*walk x i + 1 := by simp [step,e]; omega
      have f : walk x i % 2 = 1 := by omega
      rw [d, f, Nat.pow_one]
      grind

theorem source_gap {x y t : ℕ} (hx : 0 < x) (ht : t ≤ x)
    (hold : ∀ j, j ≤ t → x ≤ walk x j)
    (he : walk x t = walk y t) (ho : odds x t = odds y t) :
    y ≤ x+t := by
  have a := upper hx ht hold
  rw [he, ho] at a
  exact Nat.le_of_mul_le_mul_left ((lower y t).trans a) (Nat.pow_pos (by decide))

theorem backtrack {B : ℕ → Prop} (hB : Spine B) {x y t k : ℕ}
    (ex : B (walk x t)) (ey : B (walk y t)) (h : t ≤ k)
    (eq : pair k x = pair k y) : pair t x = pair t y := by
  have e : walk x k = walk y k := congrArg Prod.fst eq
  have o : odds x k = odds y k := congrArg Prod.snd eq
  have ae : walk x t = walk y t := by
    apply hB.cancel ex ey (k-t)
    rwa [← walk_add, ← walk_add, Nat.add_sub_of_le h]
  have ao : odds x t = odds y t := by
    have x1 := odds_add x t (k-t)
    have y1 := odds_add y t (k-t)
    rw [Nat.add_sub_of_le h, ae] at x1
    rw [Nat.add_sub_of_le h] at y1
    omega
  exact Prod.ext ae ao

theorem near_same_residue {x y m : ℕ}
    (a : y ≤ x+m) (b : x ≤ y+m) (c : x % (m+1) = y % (m+1)) : x=y := by
  have dx := Nat.mod_add_div x (m+1)
  have dy := Nat.mod_add_div y (m+1)
  rcases Nat.lt_trichotomy (x/(m+1)) (y/(m+1)) with l | r | g
  · have h := Nat.mul_le_mul_left (m+1) (show x/(m+1)+1 ≤ y/(m+1) from l)
    rw [Nat.mul_add, Nat.mul_one] at h
    omega
  · rw [r] at dx
    omega
  · have h := Nat.mul_le_mul_left (m+1) (show y/(m+1)+1 ≤ x/(m+1) from g)
    rw [Nat.mul_add, Nat.mul_one] at h
    omega

theorem decode {B : ℕ → Prop} (hB : Spine B) {x y t m k : ℕ}
    (ht : t ≤ m) (hk : m ≤ k) (hx : m < x) (hy : m < y)
    (ex : reaches B x t) (ey : reaches B y t)
    (p : pair k x = pair k y) (c : x % (m+1) = y % (m+1)) : x=y := by
  have a := backtrack hB ex.1 ey.1 (ht.trans hk) p
  have e : walk x t = walk y t := congrArg Prod.fst a
  have o : odds x t = odds y t := congrArg Prod.snd a
  have d := source_gap (by omega : 0 < x) (by omega) ex.2 e o
  have f := source_gap (by omega : 0 < y) (by omega) ey.2 e.symm o.symm
  exact near_same_residue (by omega) (by omega) c

open Finset

/-- The finite compression argument, uniform in the choice of spine. -/
theorem fast_bound {B : ℕ → Prop} (hB : Spine B) {m k : ℕ} (h : m ≤ k)
    (I J : Finset ℕ) (incl : J ⊆ I)
    (short : ∀ x ∈ J, m < x ∧ ∃ t ≤ m, reaches B x t) :
    J.card ≤ (I.image (pair k)).card * ((m+1)*(m+1)) := by
  classical
  have e : ∀ x, ∃ t, x ∈ J → t ≤ m ∧ reaches B x t := by
    intro x
    by_cases a : x ∈ J
    · obtain ⟨t, ht, hr⟩ := (short x a).2
      exact ⟨t, fun _ => ⟨ht,hr⟩⟩
    · exact ⟨0, fun b => False.elim (a b)⟩
  choose τ hτ using e
  have aux : J.card ≤ ((I.image (pair k)) ×ˢ (range (m+1) ×ˢ range (m+1))).card := by
    apply card_le_card_of_injOn (fun x => (pair k x, τ x, x % (m+1)))
    · intro x hx
      exact mem_product.mpr ⟨mem_image_of_mem _ (incl hx), mem_product.mpr
        ⟨mem_range.mpr (Nat.lt_succ_of_le (hτ x hx).1),
         mem_range.mpr (Nat.mod_lt _ (by omega))⟩⟩
    · intro x hx y hy eq
      have p : pair k x = pair k y := congrArg Prod.fst eq
      have u : (τ x, x % (m+1)) = (τ y, y % (m+1)) := congrArg Prod.snd eq
      have t : τ x = τ y := congrArg Prod.fst u
      apply decode hB (hτ x hx).1 h (short x hx).1 (short y hy).1
        (hτ x hx).2 _ p (congrArg Prod.snd u)
      rw [t]
      exact (hτ y hy).2
  simpa only [card_product, card_range] using aux

theorem marked_bound {B : ℕ → Prop} (hB : Spine B) {m k : ℕ} (h : m ≤ k)
    (I A S : Finset ℕ) (inside : A ⊆ I)
    (marks : ∀ v ∈ A, marked B v) (slow : ∀ v ∈ I, stuck m v → v ∈ S) :
    A.card ≤ m+1+S.card+(I.image (pair k)).card*((m+1)*(m+1)) := by
  classical
  let J := A \ (range (m+1) ∪ S)
  have e : ∀ x ∈ J, m < x ∧ ∃ t ≤ m, reaches B x t := by
    intro x hx
    obtain ⟨ha,hb⟩ := mem_sdiff.mp hx
    have nh : x ∉ S := fun c => hb (mem_union_right _ c)
    have u : x ∉ range (m+1) := fun c => hb (mem_union_left _ c)
    obtain ⟨t, h1, h2⟩ := marks x ha
    refine ⟨by simpa only [mem_range, not_lt, Nat.succ_le_iff] using u, t, ?_, h1, h2⟩
    by_contra! hgt
    exact nh (slow x (inside ha) (fun i hi => h2 i (by omega)))
  have r := fast_bound hB h I J (fun _ a => inside (mem_sdiff.mp a).1) e
  have c : A ⊆ (range (m+1) ∪ S) ∪ J := by
    intro x hx
    by_cases b : x ∈ range (m+1) ∪ S
    · exact mem_union_left _ b
    · exact mem_union_right _ (mem_sdiff.mpr ⟨hx,b⟩)
  have d := (card_le_card c).trans (card_union_le _ _)
  have f := card_union_le (range (m+1)) S
  rw [card_range] at f
  omega

end Kepler.Marked

#print axioms Kepler.Marked.prefix_minimum
#print axioms Kepler.Marked.landing
#print axioms Kepler.Marked.upper
#print axioms Kepler.Marked.decode
#print axioms Kepler.Marked.marked_bound
