import Uniform
import Mathlib.Data.Finset.Powerset

/-!
A growing number of final odd departures before entering a forward
injective set. Arbitrarily many intervening divisions are allowed.
-/
namespace Kepler.Marked
open Finset

/-- The positive states at distance at most d in the odd clock.
Includes all even predecessors before the first odd departure. -/
def near (B : ℕ → Prop) (d z : ℕ) :=
  ∃ i, B (walk z i) ∧ odds z i ≤ d

theorem near_forward {B : ℕ → Prop} (hB : Spine B) {d z : ℕ}
    (h : near B d z) : near B d (step z) := by
  obtain ⟨i, hi, ho⟩ := h
  cases i with
  | zero => exact ⟨0,hB.forward _ hi,Nat.zero_le _⟩
  | succ i =>
    rw [show i+1=1+i by omega,walk_add] at hi
    rw [show i+1=1+i by omega,odds_add] at ho
    exact ⟨i,hi,(Nat.le_add_left _ _).trans ho⟩

theorem near_landing {B : ℕ → Prop} (hB : Spine B) {d x r i j : ℕ}
    (hit : near B d (walk x i)) (high : ∀ k, k ≤ i → r < walk x k)
    (lands : walk x j ≤ r) : near B d (walk x j) := by
  have e : i < j := by
    by_contra! h
    exact (Nat.not_lt.mpr lands) (high j h)
  have a : ∀ l, near B d (walk x (i+l)) := by
    intro l
    induction l with
    | zero => exact hit
    | succ l ih => exact near_forward hB ih
  have c := a (j-i)
  rwa [Nat.add_sub_of_le e.le] at c

def mask (z n : ℕ) := (range n).filter fun j => walk z j % 2 = 1

theorem mask_size (z n : ℕ) : (mask z n).card = odds z n := by
  induction n with
  | zero => simp [mask,odds]
  | succ n ih =>
    unfold mask at ih ⊢
    have h : n ∉ (range n).filter (fun j => walk z j % 2 = 1) := by simp
    rw [range_add_one,filter_insert,odds]
    split
    · rw [card_insert_of_notMem h, ih]
      omega
    · rw [ih]
      omega

theorem mask_agreement {x y n : ℕ} (e : mask x n = mask y n)
    (i : ℕ) (hi : i < n) : walk x i % 2 = walk y i % 2 := by
  have a : i ∈ mask x n ↔ i ∈ mask y n := by rw [e]
  simp only [mask,mem_filter,mem_range,hi,true_and] at a
  omega

theorem mask_decode {x y n : ℕ} (e : mask x n = mask y n)
    (h : walk x n = walk y n) : x = y := by
  suffices aux : ∀ k, (∀ i, i < k → walk x i % 2 = walk y i % 2) →
      walk x k = walk y k → x = y from aux n (mask_agreement e) h
  intro k
  induction k with
  | zero => exact fun _ a => a
  | succ k ih =>
    intro a b
    apply ih (fun i hi => a i (by omega))
    have p := a k (by omega)
    rw [walk,walk] at b
    unfold step at b
    split at b <;> split at b <;> omega

def words (k d : ℕ) := (range (d+1)).biUnion fun j => (range k).powersetCard j

def volume (k d : ℕ) := ∑ j ∈ range (d+1), Nat.choose k j

theorem word_count (k d : ℕ) : (words k d).card ≤ volume k d := by
  unfold words volume
  exact card_biUnion_le.trans (by simp only [card_powersetCard,card_range]; exact le_rfl)

theorem odds_mono {x k l : ℕ} (e : k ≤ l) : odds x k ≤ odds x l := by
  have a := odds_add x k (l-k)
  rw [Nat.add_sub_of_le e] at a
  omega

/-- An odd mask either gets to the injective set or uses the whole budget. -/
def Ticket (B : ℕ → Prop) (d k z n : ℕ) :=
  n ≤ k ∧ odds z n ≤ d ∧ (n=k ∨ B (walk z n))

theorem ticket {B : ℕ → Prop} {d z : ℕ} (h : near B d z) (k : ℕ) :
    ∃ n, Ticket B d k z n := by
  obtain ⟨i,hi,ho⟩ := h
  rcases Nat.le_total k i with a|a
  · exact ⟨k, le_rfl, (odds_mono a).trans ho, Or.inl rfl⟩
  · exact ⟨i,a,ho,Or.inr hi⟩

theorem ticket_decode {B : ℕ → Prop} (hB : Spine B) {d k x y n : ℕ}
    (a : Ticket B d k x n) (b : Ticket B d k y n) (e : mask x n = mask y n)
    (h : walk x k = walk y k) : x = y := by
  apply mask_decode e
  by_cases same : n=k
  · rwa [same]
  · apply hB.cancel (a.2.2.resolve_left same) (b.2.2.resolve_left same) (k-n)
    rwa [←walk_add,←walk_add,Nat.add_sub_of_le a.1]

theorem ticket_word {B : ℕ → Prop} {d z k n l : ℕ} (h : Ticket B d k z n)
    (a : k ≤ l) : mask z n ∈ words l d := by
  apply mem_biUnion.mpr
  refine ⟨odds z n,mem_range.mpr (Nat.lt_succ_of_le h.2.1),
    mem_powersetCard.mpr ⟨?_,mask_size z n⟩⟩
  intro j hj
  exact mem_range.mpr ((mem_range.mp (mem_filter.mp hj).1).trans_le (h.1.trans a))

/-- In particular each translated interval has few members of this stopping set. -/
theorem near_count {B : ℕ → Prop} (hB : Spine B) {d k : ℕ} (I : Finset ℕ)
    (h : ∀ z ∈ I, near B d z) :
    I.card ≤ (I.image (pair k)).card * ((k+1)*volume k d) := by
  classical
  have tt : ∀ z, ∃ n, z ∈ I → Ticket B d k z n := by
    intro z
    by_cases hz : z ∈ I
    · obtain ⟨n,hn⟩ := ticket (h z hz) k
      exact ⟨n,fun _ => hn⟩
    · exact ⟨0, fun h => False.elim (hz h)⟩
  choose τ hs using tt
  have aux : I.card ≤ (I.image (pair k) ×ˢ (range (k+1) ×ˢ words k d)).card := by
    apply card_le_card_of_injOn (fun z => (pair k z, τ z, mask z (τ z)))
    · intro z hz
      exact mem_product.mpr ⟨mem_image_of_mem _ hz,mem_product.mpr
        ⟨mem_range.mpr (Nat.lt_succ_of_le (hs z hz).1),ticket_word (hs z hz) le_rfl⟩⟩
    · intro x hx y hy e
      simp only [Prod.mk.injEq] at e
      obtain ⟨p, t, f⟩ := e
      rw [t] at f
      have a := hs x hx
      rw [t] at a
      exact ticket_decode hB a (hs y hy) f (congrArg Prod.fst p)
  rw [card_product,card_product,card_range] at aux
  exact aux.trans (Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ (word_count k d)))

def coupon (k m d : ℕ) :=
  (range (m+1)) ×ˢ (range (m+1) ×ˢ (range (k+1) ×ˢ words k d))

def coupons (k m d : ℕ) := (m+1)*((m+1)*((k+1)*volume k d))

theorem coupon_count (k m d : ℕ) : (coupon k m d).card ≤ coupons k m d := by
  simp only [coupon,coupons,card_product,card_range]
  exact Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ (word_count k d)))

theorem fast_near {B : ℕ → Prop} (hB : Spine B) {d m k : ℕ} (h : m ≤ k)
    (I : Finset ℕ) (short : ∀ x ∈ I, m < x ∧ ∃ t ≤ m, reaches (near B d) x t) :
    I.card ≤ (I.image (pair k)).card * coupons k m d := by
  classical
  have e : ∀ x, ∃ t n, x ∈ I →
      t ≤ m ∧ reaches (near B d) x t ∧ Ticket B d (k-t) (walk x t) n := by
    intro x
    by_cases a : x ∈ I
    · obtain ⟨t, ht, hr⟩ := (short x a).2
      obtain ⟨n, hn⟩ := ticket hr.1 (k-t)
      exact ⟨t,n,fun _ => ⟨ht,hr,hn⟩⟩
    · exact ⟨0,0,fun b => False.elim (a b)⟩
  choose t n hh using e
  have bound : I.card ≤ (I.image (pair k) ×ˢ coupon k m d).card := by
    apply card_le_card_of_injOn (fun x =>
      (pair k x, t x, x % (m+1), n x, mask (walk x (t x)) (n x)))
    · intro x hx
      obtain ⟨ht, _, u⟩ := hh x hx
      exact mem_product.mpr ⟨mem_image_of_mem _ hx,mem_product.mpr
        ⟨mem_range.mpr (Nat.lt_succ_of_le ht),mem_product.mpr
          ⟨mem_range.mpr (Nat.mod_lt _ (by omega)),mem_product.mpr
            ⟨mem_range.mpr (Nat.lt_succ_of_le (u.1.trans (Nat.sub_le _ _))),
              ticket_word u (Nat.sub_le _ _)⟩⟩⟩⟩
    · intro x hx y hy eq
      simp only [Prod.mk.injEq] at eq
      obtain ⟨p,a,b,c,f⟩ := eq
      obtain ⟨tx,rx,ux⟩ := hh x hx
      obtain ⟨ty,ry,uy⟩ := hh y hy
      rw [a,c] at ux f
      rw [a] at rx
      have he : walk x k = walk y k := congrArg Prod.fst p
      have ho : odds x k = odds y k := congrArg Prod.snd p
      have w : walk x (t y) = walk y (t y) := by
        apply ticket_decode hB ux uy f
        rwa [←walk_add,←walk_add,Nat.add_sub_of_le (ty.trans h)]
      have o : odds x (t y) = odds y (t y) := by
        have x1 := odds_add x (t y) (k-t y)
        have y1 := odds_add y (t y) (k-t y)
        rw [Nat.add_sub_of_le (ty.trans h), w] at x1
        rw [Nat.add_sub_of_le (ty.trans h)] at y1
        omega
      have m1 := (short x hx).1
      have m2 := (short y hy).1
      have g1 := source_gap (by omega : 0 < x) (by omega) rx.2 w o
      have g2 := source_gap (by omega : 0 < y) (by omega) ry.2 w.symm o.symm
      exact near_same_residue (by omega) (by omega) b
  rw [card_product] at bound
  exact bound.trans (Nat.mul_le_mul_left _ (coupon_count _ _ _))

theorem marked_near {B : ℕ → Prop} (hB : Spine B) {d m k : ℕ} (h : m ≤ k)
    (I A S : Finset ℕ) (inside : A ⊆ I)
    (marks : ∀ v ∈ A, marked (near B d) v) (slow : ∀ v ∈ I, stuck m v → v ∈ S) :
    A.card ≤ m+1+S.card+(I.image (pair k)).card*coupons k m d := by
  classical
  let J := A \ (range (m+1) ∪ S)
  have e : ∀ x ∈ J, m < x ∧ ∃ t ≤ m, reaches (near B d) x t := by
    intro x hx
    obtain ⟨ha,hb⟩ := mem_sdiff.mp hx
    have nh : x ∉ S := fun c => hb (mem_union_right _ c)
    have u : x ∉ range (m+1) := fun c => hb (mem_union_left _ c)
    obtain ⟨t, h1, h2⟩ := marks x ha
    refine ⟨by simpa only [mem_range, not_lt, Nat.succ_le_iff] using u, t, ?_, h1, h2⟩
    by_contra! hgt
    exact nh (slow x (inside ha) (fun i hi => h2 i (by omega)))
  have r := fast_near hB h J e
  have g : (J.image (pair k)).card ≤ (I.image (pair k)).card :=
    card_le_card (image_mono _ fun _ a => inside (mem_sdiff.mp a).1)
  have u := r.trans (Nat.mul_le_mul_right _ g)
  have c : A ⊆ (range (m+1) ∪ S) ∪ J := by
    intro x hx
    by_cases b : x ∈ range (m+1) ∪ S
    · exact mem_union_left _ b
    · exact mem_union_right _ (mem_sdiff.mpr ⟨hx,b⟩)
  have e' := (card_le_card c).trans (card_union_le _ _)
  have f := card_union_le (range (m+1)) S
  rw [card_range] at f
  omega

/-- Effective translated-window bound for a history of d odd departures. -/
theorem uniform_near {B : ℕ → Prop} (hB : Spine B) {b t d : ℕ} (ht : 0 < t)
    (I : Finset ℕ) (w : interval b (64*t) I) (marks : ∀ x ∈ I, marked (near B d) x) :
    I.card ≤ 64*t+1 + 4060000000000000000^t +
      3*4060000000000000000^t*(39*t+1)*coupons (64*t) (64*t) d := by
  obtain ⟨bound,large,small⟩ := cutoffConstants ht
  obtain ⟨L,inc,pairs,short⟩ := cutoff bound I w marks
  have c := fast_near hB (Nat.le_refl _) L short
  have f := c.trans (Nat.mul_le_mul_right _ pairs)
  exact inc.trans (Nat.add_le_add (Nat.add_le_add_left large _)
    (f.trans (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (Nat.mul_le_mul_left 3 small)))))

end Kepler.Marked

#print axioms Kepler.Marked.uniform_near

#print axioms Kepler.Marked.near_landing
#print axioms Kepler.Marked.ticket_decode
#print axioms Kepler.Marked.near_count
#print axioms Kepler.Marked.marked_near
