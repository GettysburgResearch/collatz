import Uniform

/-!
Finite compression in EXCURSIONS §1.
* A forward path with gain at least one before every odd departure
  has only floor(q/3)+1 possible starting integers at fixed grade q,
  clock and terminal.
* For any array of scores, the maximal long return intervals
  are disjoint, are few in number, and cover all positions
  witnessing a late strict minimum.

The two results are stated independently of a law on paths.
-/

namespace Kepler.Excursion
open Marked Finset

/-- A one-sided gain condition, tested at odd departures only. -/
def Cold (x t : ℕ) : Prop := ∀ i, i < t → walk x i % 2 = 1 → 2^i ≤ 3^(odds x i)

theorem Cold.band {x t : ℕ} (h : Cold x t) :
    3*(2^t * walk x t) ≤ 3^(odds x t) * (3*x + odds x t) := by
  induction t with
  | zero => simp [odds,walk]
  | succ t ih =>
    have a := ih (fun i hi => h i (by omega))
    rw [walk, odds, Nat.pow_add 3, Nat.pow_succ 2, Nat.mul_assoc (2^t)]
    by_cases z : walk x t % 2 = 0
    · have e : 2*step (walk x t) = walk x t := by simp [step,z]; omega
      rw [z,e,Nat.add_zero,Nat.pow_zero,Nat.mul_one]
      exact a
    · have e : 2*step (walk x t) = 3*walk x t+1 := by simp [step,z]; omega
      have w : walk x t % 2 = 1 := by omega
      have c := h t (by omega) w
      rw [w,e,Nat.pow_one]
      grind

theorem Cold.close {x y t : ℕ} (h : Cold x t)
    (e : walk x t = walk y t) (o : odds x t = odds y t) : y ≤ x + odds x t/3 := by
  have b := h.band
  have c := Nat.mul_le_mul_left 3 (lower y t)
  rw [← e,← o] at c
  rw [Nat.mul_left_comm] at c
  have d := Nat.le_of_mul_le_mul_left (c.trans b) (Nat.pow_pos (by decide))
  omega

/-- A rank in a set of floor(q/3)+1 possibilities can encode the path. -/
theorem cold_count {J : Finset ℕ} {q t y : ℕ}
    (f : ∀ x ∈ J, Cold x t ∧ odds x t = q ∧ walk x t = y) :
    J.card ≤ q/3 + 1 := by
  have d : ∀ x ∈ J, ∀ z ∈ J, z ≤ x + q/3 := by
    intro x hx z hz
    obtain ⟨a,b,c⟩ := f x hx
    obtain ⟨_,e,g⟩ := f z hz
    rw [←b]
    exact a.close (c.trans g.symm) (b.trans e.symm)
  rw [←card_range (q/3+1)]
  apply card_le_card_of_injOn (fun x => x % (q/3+1))
  · intro x _
    exact mem_range.mpr (Nat.mod_lt _ (by omega))
  · intro x hx z hz eq
    exact near_same_residue (d x hx z hz) (d z hz x hx) eq

section Scores
variable {α : Type*} [LinearOrder α] {S : ℕ → α} {b : ℕ → ℕ}

def Returns (S : ℕ → α) (b : ℕ → ℕ) :=
  ∀ j, 0 < j → b j < j ∧ (b j = 0 ∨ S (b j) ≤ S j) ∧
    ∀ t, b j < t → t < j → S j < S t

theorem returns_exist (S : ℕ → α) : ∃ b, Returns S b := by
  have a : ∀ j, ∃ i, 0 < j → i < j ∧ (i = 0 ∨ S i ≤ S j) ∧
      ∀ t, i < t → t < j → S j < S t := by
    intro j
    by_cases hj : 0 < j
    · let J := (range j).filter fun i => i = 0 ∨ S i ≤ S j
      have u : 0 ∈ J := mem_filter.mpr ⟨mem_range.mpr hj, Or.inl rfl⟩
      obtain ⟨i,hi,v⟩ := exists_max_image J id ⟨_,u⟩
      have w := mem_filter.mp hi
      refine ⟨i,fun _ => ⟨mem_range.mp w.1, w.2, ?_⟩⟩
      intro t ht h
      exact lt_of_not_ge fun n =>
        ht.not_ge (v t (mem_filter.mpr ⟨mem_range.mpr h,Or.inr n⟩))
    · exact ⟨0,fun h => False.elim (hj h)⟩
  choose c hc using a
  exact ⟨c,hc⟩

theorem Returns.nested (ret : Returns S b) {j k : ℕ} (jk : j < k) (o : b k < j) :
    b k ≤ b j := by
  have u := ret k (by omega)
  have v := ret j (by omega)
  rcases u.2.1 with e | e
  · omega
  · exact le_of_not_gt fun g =>
      (v.2.2 (b k) g o).not_ge (e.trans (u.2.2 j o jk).le)

def segment (b : ℕ → ℕ) (j : ℕ) : Finset ℕ := range j \ range (b j)

theorem segment_mem {i j : ℕ} : i ∈ segment b j ↔ b j ≤ i ∧ i < j := by
  simp only [segment,mem_sdiff,mem_range]
  omega

open scoped Classical in
noncomputable def Maximal (b : ℕ → ℕ) (n R : ℕ) : Finset ℕ :=
  (range (n+1)).filter fun j => 0 < j ∧ b j + R ≤ j ∧
    ∀ k, j < k → k ≤ n → j ≤ b k

theorem maximal_mem {j n R : ℕ} : j ∈ Maximal b n R ↔
    j ≤ n ∧ 0 < j ∧ b j + R ≤ j ∧ ∀ k, j < k → k ≤ n → j ≤ b k := by
  simp only [Maximal,mem_filter,mem_range,Nat.lt_succ_iff]

theorem maximal_disjoint (b : ℕ → ℕ) (n R : ℕ) :
    (↑(Maximal b n R) : Set ℕ).PairwiseDisjoint (segment b) := by
  intro j hj k hk ne
  obtain ⟨u,_,_,f⟩ := maximal_mem.mp hj
  obtain ⟨v,_,_,g⟩ := maximal_mem.mp hk
  apply disjoint_left.mpr
  intro i hi hi'
  obtain ⟨a,c⟩ := segment_mem.mp hi
  obtain ⟨d,e⟩ := segment_mem.mp hi'
  rcases lt_or_gt_of_ne ne with h|h
  · exact c.not_ge ((f k h v).trans d)
  · exact e.not_ge ((g j h u).trans a)

theorem maximal_cost (b : ℕ → ℕ) (n R : ℕ) :
    (Maximal b n R).card * R ≤ n := by
  have d : (Maximal b n R).biUnion (segment b) ⊆ range n := by
    intro i hi
    obtain ⟨j,hj,a⟩ := mem_biUnion.mp hi
    exact mem_range.mpr ((segment_mem.mp a).2.trans_le (maximal_mem.mp hj).1)
  have u := card_le_card d
  rw [card_range, card_biUnion (maximal_disjoint b n R)] at u
  have v : ∑ _ ∈ Maximal b n R, R = (Maximal b n R).card * R :=
    sum_const_nat (fun _ _ => rfl)
  rw [←v]
  apply le_trans _ u
  apply sum_le_sum
  intro j hj
  have a := (maximal_mem.mp hj).2.2.1
  rw [segment,card_sdiff_of_subset (range_mono (show b j ≤ j by omega)),
    card_range,card_range]
  omega

theorem Returns.cover (ret : Returns S b) {i j n R : ℕ} (lo : i < j)
    (len : i + R ≤ j) (hi : j ≤ n) (low : ∀ t, i ≤ t → t < j → S j < S t) :
    i ∈ (Maximal b n R).biUnion (segment b) := by
  let J := (range (n+1)).filter fun k => j ≤ k ∧ b k ≤ i
  have a : b j ≤ i := by
    obtain ⟨u,h,_⟩ := ret j (by omega)
    rcases h with h|h
    · omega
    · exact le_of_not_ge (fun c => (low _ c u).not_ge h)
  have e : j ∈ J := mem_filter.mpr ⟨mem_range.mpr (by omega),le_rfl,a⟩
  obtain ⟨k,hk,h⟩ := exists_max_image J id ⟨_,e⟩
  obtain ⟨f,g,c⟩ := mem_filter.mp hk
  have v := mem_range.mp f
  refine mem_biUnion.mpr ⟨k,maximal_mem.mpr ⟨by omega,by omega,by omega,?_⟩,
    segment_mem.mpr ⟨c,by omega⟩⟩
  intro l hl u
  apply le_of_not_gt
  intro z
  have t := ret.nested hl z
  exact hl.not_ge (h l (mem_filter.mpr ⟨mem_range.mpr (by omega),by omega,t.trans c⟩))

end Scores

/-- Scores in inverse order, in units of a common positive factor. -/
def score (x H : ℕ) (τ : ℕ → ℕ) (j : ℕ) :=
  3^(odds x (τ j)) * 2^(H - τ j)

/-- At a return interval of odd gaps, the forward multiplier test holds.
The dates τ run in reverse chronological order. The hypothesis on odd
departures means that each one in the segment occurs at some listed date. -/
theorem return_cold {x H i j : ℕ} {τ : ℕ → ℕ}
    (bound : τ i ≤ H)
    (cover : ∀ k, τ j ≤ k → k < τ i → walk x k % 2 = 1 →
      ∃ t, i < t ∧ t ≤ j ∧ τ t = k)
    (arc : ∀ t, i < t → t < j → score x H τ j < score x H τ t) :
    Cold (walk x (τ j)) (τ i - τ j) := by
  intro s hs odd
  rw [←walk_add] at odd
  obtain ⟨t,u,v,e⟩ := cover (τ j + s) (by omega) (by omega) odd
  rcases v.eq_or_lt with rfl | g
  · have z : s = 0 := by omega
    simp [z,odds]
  · have a := arc t u g
    unfold score at a
    rw [e,show H - τ j = s + (H - (τ j+s)) by omega,
        Nat.pow_add 2,← Nat.mul_assoc,odds_add,Nat.pow_add 3] at a
    have c := Nat.le_of_mul_le_mul_right a.le (Nat.pow_pos (by decide))
    exact Nat.le_of_mul_le_mul_left c (Nat.pow_pos (by decide))

end Kepler.Excursion

#print axioms Kepler.Excursion.Cold.band
#print axioms Kepler.Excursion.cold_count
#print axioms Kepler.Excursion.returns_exist
#print axioms Kepler.Excursion.Returns.nested
#print axioms Kepler.Excursion.maximal_disjoint
#print axioms Kepler.Excursion.maximal_cost
#print axioms Kepler.Excursion.Returns.cover
#print axioms Kepler.Excursion.return_cold
