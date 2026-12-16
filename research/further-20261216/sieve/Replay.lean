/-
Finite implications used in TARGETS.md, NINE.md and TRIT_TAIL.md.

This file checks the strict first-arrival argument, the replay identity,
weighted support intersection, suffix records and disjoint marked starts.
It assumes no asymptotics and does
not check the analytic or Diophantine estimates that produce the masses.
-/
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Range
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace SieveReplay

def T (x : ℕ) : ℕ := if x % 2 = 0 then x / 2 else (3 * x + 1) / 2

def atTime (x : ℕ) : ℕ → ℕ
  | 0 => x
  | n + 1 => T (atTime x n)

def grade (x : ℕ) : ℕ → ℕ
  | 0 => 0
  | n + 1 => grade x n + atTime x n % 2

def C (x n : ℕ) := 3 ^ grade x n * x
def P (x n : ℕ) := 2 ^ n * atTime x n

lemma evenStep (x : ℕ) (h : x % 2 = 0) : 2 * T x = x := by
  unfold T
  rw [if_pos h]
  omega

lemma oddStep (x : ℕ) (h : x % 2 = 1) : 2 * T x = 3 * x + 1 := by
  unfold T
  rw [if_neg (by omega)]
  omega

lemma evenUpdates (x n : ℕ) (h : atTime x n % 2 = 0) :
    C x (n + 1) = C x n ∧ P x (n + 1) = P x n := by
  constructor
  · simp [C, grade, h]
  · unfold P
    rw [atTime, pow_succ, mul_assoc, evenStep _ h]

lemma oddUpdates (x n : ℕ) (h : atTime x n % 2 = 1) :
    C x (n + 1) = 3 * C x n ∧ P x (n + 1) = 3 * P x n + 2 ^ n := by
  constructor
  · unfold C
    rw [grade, h, pow_succ]
    ring
  · unfold P
    rw [atTime, pow_succ, mul_assoc, oddStep _ h]
    ring

lemma C_le_P (x n : ℕ) : C x n ≤ P x n := by
  induction n with
  | zero => simp [C, P, atTime, grade]
  | succ n ih =>
    by_cases h : atTime x n % 2 = 0
    · obtain ⟨hC, hP⟩ := evenUpdates x n h
      rwa [hC, hP]
    · obtain ⟨hC, hP⟩ := oddUpdates x n (by omega)
      rw [hC, hP]
      exact Nat.le_trans (Nat.mul_le_mul_left 3 ih) (Nat.le_add_right _ _)

/-- A scaled residual less than 1/(3y+1) excludes every earlier visit at
or below y, provided the final state is at least y. -/
theorem earlierAbove (x y t : ℕ) (hy : 1 ≤ y)
    (ht : y ≤ atTime x t) (h : 3 * y * P x t < (3 * y + 1) * C x t) :
    ∀ i < t, y < atTime x i := by
  induction t with
  | zero => simp
  | succ n ih =>
    have hw : y < atTime x n ∧ 3 * y * P x n < (3 * y + 1) * C x n := by
      by_cases he : atTime x n % 2 = 0
      · obtain ⟨hC, hP⟩ := evenUpdates x n he
        rw [hC, hP] at h
        rw [atTime] at ht
        have hprev := evenStep _ he
        exact ⟨by omega, h⟩
      · obtain ⟨hC, hP⟩ := oddUpdates x n (by omega)
        rw [hC, hP] at h
        have hb := Nat.mul_le_mul_left (3 * y + 1) (C_le_P x n)
        constructor
        · by_contra hl
          have hp : P x n ≤ 2 ^ n * y := Nat.mul_le_mul_left _ (le_of_not_gt hl)
          nlinarith
        · nlinarith [Nat.zero_le (y * 2 ^ n)]
    intro i hi
    rcases Nat.eq_or_lt_of_le (Nat.le_of_lt_succ hi) with hi' | hi'
    · exact hi' ▸ hw.1
    · exact ih hw.1.le hw.2 i hi'

/-- Cross-multiplied version of the cap y - 3^m x / 2^t < 1/4. -/
theorem firstArrival (x y t m : ℕ) (hy : 1 ≤ y)
    (ht : atTime x t = y) (hm : grade x t = m)
    (h : 4 * 2 ^ t * y < 4 * 3 ^ m * x + 2 ^ t) :
    ∀ i < t, y < atTime x i := by
  apply earlierAbove x y t hy ht.ge
  unfold C P
  rw [hm, ht]
  have hs := Nat.mul_lt_mul_of_pos_left h (show 0 < 3 * y + 1 by omega)
  nlinarith [Nat.mul_le_mul_left (2 ^ t) hy]

/-- Equal low bits give exactly the prescribed word and affine discrepancy. -/
theorem replay (x v s i : ℕ) (hi : i ≤ s) :
    grade (x + 2 ^ s * v) i = grade x i ∧
    atTime (x + 2 ^ s * v) i =
      atTime x i + 2 ^ (s - i) * 3 ^ grade x i * v := by
  induction i with
  | zero => simp [grade, atTime]
  | succ i ih =>
    obtain ⟨ha, hb⟩ := ih (by omega)
    let z := 2 ^ (s - (i + 1)) * 3 ^ grade x i * v
    have hw : atTime (x + 2 ^ s * v) i = atTime x i + 2 * z := by
      unfold z
      rw [hb, show s - i = s - (i + 1) + 1 by omega, pow_succ]
      ring
    have hp : atTime (x + 2 ^ s * v) i % 2 = atTime x i % 2 := by omega
    constructor
    · rw [grade, grade, ha, hp]
    · rw [atTime, atTime, grade]
      by_cases he : atTime x i % 2 = 0
      · rw [he, Nat.add_zero]
        have he' := evenStep _ (hp.trans he)
        have ho := evenStep _ he
        change _ = _ + z
        omega
      · have ho : atTime x i % 2 = 1 := by omega
        have h1 := oddStep _ (hp.trans ho)
        have h2 := oddStep _ ho
        rw [ho, pow_succ]
        have hz : 2 ^ (s - (i + 1)) * (3 ^ grade x i * 3) * v = 3 * z := by
          unfold z
          ring
        rw [hz]
        omega

open scoped Classical

/-- If the total missing model mass is small, every class realizes a common
record. An arbitrary finite part of the model suffices. -/
theorem commonRecord {α β : Type*} (A : Finset α) (S : Finset β)
    (μ : β → ℝ) (hμ : ∀ d, 0 ≤ μ d) (hit : α → β → Prop)
    (h : ∑ y ∈ A, ∑ d ∈ S, (if hit y d then 0 else μ d) < ∑ d ∈ S, μ d) :
    ∃ d ∈ S, ∀ y ∈ A, hit y d := by
  by_contra hc
  rw [Finset.sum_comm] at h
  apply h.not_ge
  apply Finset.sum_le_sum
  intro d hd
  have hbad : ¬ ∀ y ∈ A, hit y d := fun hgood => hc ⟨d, hd, hgood⟩
  push_neg at hbad
  obtain ⟨y, hy, hb⟩ := hbad
  have hn : ∀ z ∈ A, 0 ≤ (if hit z d then 0 else μ d) := by
    intro z _
    split
    · exact le_rfl
    · exact hμ d
  simpa [hb] using Finset.single_le_sum hn hy

def realizes {β : Type*} (record : ℕ → β) (W : ℕ → Prop) (t m y : ℕ) (d : β) :=
  ∃ x, record x = d ∧ W x ∧ atTime x t = y ∧ grade x t = m ∧
    4 * 2 ^ t * y < 4 * 3 ^ m * x + 2 ^ t

/-- The finite intersection and cap arguments together. -/
theorem commonArrival {β : Type*} (A : Finset ℕ) (S : Finset β)
    (μ : β → ℝ) (hμ : ∀ d, 0 ≤ μ d) (record : ℕ → β)
    (W : ℕ → Prop) (t m : ℕ) (hA : ∀ y ∈ A, 1 ≤ y)
    (h : ∑ y ∈ A, ∑ d ∈ S, (if realizes record W t m y d then 0 else μ d)
      < ∑ d ∈ S, μ d) :
    ∃ d ∈ S, ∀ y ∈ A, ∃ x, record x = d ∧ W x ∧ atTime x t = y ∧
      grade x t = m ∧ ∀ i < t, y < atTime x i := by
  obtain ⟨d, hd, hh⟩ := commonRecord A S μ hμ (realizes record W t m) h
  refine ⟨d, hd, ?_⟩
  intro y hy
  obtain ⟨x, hx, hw, ht, hm, hb⟩ := hh y hy
  exact ⟨x, hx, hw, ht, hm, firstArrival x y t m (hA y hy) ht hm hb⟩


/-! Critical trit tests. -/

lemma atTime_add (x a b : ℕ) :
    atTime x (a + b) = atTime (atTime x a) b := by
  induction b with
  | zero => rfl
  | succ b ih =>
    rw [← Nat.add_assoc, atTime, ih, atTime]

lemma grade_add (x a b : ℕ) :
    grade x (a + b) = grade x a + grade (atTime x a) b := by
  induction b with
  | zero => simp [grade]
  | succ b ih =>
    rw [← Nat.add_assoc, grade, ih, atTime_add, grade, Nat.add_assoc]

/-- Running record of 8 Q - 5 t, with the subtraction removed. -/
def isRecord (x t : ℕ) : Prop :=
  ∀ i < t, 8 * grade x i + 5 * t < 8 * grade x t + 5 * i

def suffixDense (x t : ℕ) : Prop :=
  ∀ i ≤ t, 5 * (t - i) ≤ 8 * grade (atTime x i) (t - i)

theorem recordSuffix (x n : ℕ) (h : isRecord x n) : suffixDense x n := by
  intro i hi
  rcases Nat.eq_or_lt_of_le hi with he|hl
  · subst i
    simp
  · have hq := grade_add x i (n-i)
    rw [Nat.add_sub_of_le hi] at hq
    specialize h i hl
    omega

theorem pairMark (x : ℕ) (h : x % 2 = 1) (h' : T x % 2 = 1) :
    (T (T x) + 1) % 9 = 0 := by
  have hx := oddStep x h
  have hy := oddStep (T x) h'
  omega

theorem recordMark (x n : ℕ) (hn : 2 ≤ n) (h : isRecord x n) :
    (atTime x n + 1) % 9 = 0 := by
  obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le hn
  rw [Nat.add_comm 2 i] at *
  have hp := h i (by omega)
  rw [grade, grade, atTime] at hp
  rw [atTime, atTime]
  exact pairMark _ (by omega) (by omega)

open Finset

/-- Record dates excluding zero and including n. -/
noncomputable def records (x n : ℕ) : Finset ℕ :=
  ((range (n + 1)).filter fun j => 0 < j ∧ isRecord x j)

theorem mem_records {x n j : ℕ} :
    j ∈ records x n ↔ (j ≤ n ∧ 0 < j ∧ isRecord x j) := by
  simp [records, Nat.lt_succ_iff]

lemma records_mono {x i n : ℕ} (hi : i ≤ n) : records x i ⊆ records x n := by
  intro j hj
  rw [mem_records] at *
  exact ⟨hj.1.trans hi, hj.2⟩

theorem recordCount (x n : ℕ) :
    8 * grade x n ≤ 5 * n + 3 * (records x n).card := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    cases n with
    | zero => simp [grade]
    | succ i =>
      by_cases hh : isRecord x (i+1)
      · have hb := ih i (Nat.lt_succ_self _)
        have hsub : insert (i+1) (records x i) ⊆ records x (i+1) := by
          exact insert_subset (mem_records.mpr ⟨le_rfl, by omega, hh⟩)
            (records_mono (by omega))
        have hc := card_le_card hsub
        rw [card_insert_of_notMem (by simp [mem_records])] at hc
        rw [grade]
        omega
      · unfold isRecord at hh
        push_neg at hh
        obtain ⟨j, hj, hb⟩ := hh
        have hg := ih j hj
        have hc := card_le_card (records_mono (x := x) hj.le)
        omega

/-- A convenient numerical loss after deleting the early dates. -/
theorem retainedCount (x n r : ℕ) (hn : 4000 ≤ n) (hr : 500 * r ≤ n)
    (hg : 627 * n ≤ 1000 * (grade x n + 1)) :
    n ≤ 500 * ((records x n) \ range (r+1)).card := by
  have hb := recordCount x n
  have hs : (records x n).card ≤ ((records x n) \ range (r+1)).card + (range (r+1)).card := card_le_card_sdiff_add_card
  rw [card_range] at hs
  omega

def aboveHit (x y t : ℕ) : Prop :=
  atTime x t = y ∧ ∀ i < t, y < atTime x i

lemma aboveHit_unique {x y t u : ℕ} (ht : aboveHit x y t) (hu : aboveHit x y u) : t = u := by
  rcases lt_trichotomy t u with hl|he|hl
  · have hh := hu.2 t hl
    rw [ht.1] at hh
    omega
  · exact he
  · have hh := ht.2 u hl
    rw [hu.1] at hh
    omega

/-- Disjoint first arrivals for different delays supply distinct starts
marked by the same prime square at the final date. -/
theorem markedStarts (v n K : ℕ) (A E : Finset ℕ) (B : ℕ → Finset ℕ)
    (hA : ∀ j ∈ A, 2 ≤ j ∧ j ≤ n ∧ isRecord v j)
    (hB : ∀ j ∈ A, K ≤ (B j).card)
    (hE : ∀ j ∈ A, ∀ x ∈ B j, x ∈ E ∧ aboveHit x v (n-j)) :
    A.card * K ≤ (E.filter fun x => (atTime x n + 1) % 9 = 0).card := by
  induction A using Finset.induction_on generalizing E with
  | empty => simp
  | @insert j A hj ih =>
    have hm := hA j (mem_insert_self _ _)
    have he := hE j (mem_insert_self _ _)
    have hi := hB j (mem_insert_self _ _)
    have htail : ∀ k ∈ A, ∀ x ∈ B k, x ∈ E \ B j ∧ aboveHit x v (n-k) := by
      intro k hk x hx
      obtain ⟨hxE, hhit⟩ := hE k (mem_insert_of_mem hk) x hx
      have hkN := (hA k (mem_insert_of_mem hk)).2.1
      have hn : x ∉ B j := by
        intro hxj
        have heq := aboveHit_unique hhit (he x hxj).2
        have hkj : k = j := by omega
        exact hj (hkj ▸ hk)
      exact ⟨mem_sdiff.mpr ⟨hxE, hn⟩, hhit⟩
    have hh := ih (E \ B j) (fun k hk => hA k (mem_insert_of_mem hk))
      (fun k hk => hB k (mem_insert_of_mem hk)) htail
    let D := E.filter fun x => (atTime x n + 1) % 9 = 0
    have hsub : B j ⊆ D := by
      intro x hx
      obtain ⟨hxE, hhit⟩ := he x hx
      have ha := atTime_add x (n-j) j
      rw [Nat.sub_add_cancel hm.2.1, hhit.1] at ha
      exact mem_filter.mpr ⟨hxE, by rw [ha]; exact recordMark v j hm.1 hm.2.2⟩
    have hrest : ((E \ B j).filter fun x => (atTime x n + 1) % 9 = 0) ⊆ D \ B j := by
      intro x hx
      obtain ⟨hxe, hxq⟩ := mem_filter.mp hx
      exact mem_sdiff.mpr ⟨mem_filter.mpr ⟨(mem_sdiff.mp hxe).1, hxq⟩, (mem_sdiff.mp hxe).2⟩
    have hd := card_le_card hrest
    have hdB := card_le_card hsub
    rw [card_sdiff_of_subset hsub] at hd
    rw [card_insert_of_notMem hj, Nat.add_mul, Nat.one_mul]
    change _ ≤ D.card
    omega


/-- An integral upper bound on the actual multiplicative gain per odd step. -/
theorem gainBound (v n : ℕ) (hf : ∀ j < n, 100 ≤ atTime v j) :
    2 ^ n * 100 ^ grade v n * atTime v n ≤ 301 ^ grade v n * v := by
  induction n with
  | zero => simp [atTime, grade]
  | succ n ih =>
    specialize ih (fun j hj => hf j (by omega))
    have hb := hf n (by omega)
    by_cases h : atTime v n % 2 = 0
    · rw [grade, h, Nat.add_zero, atTime, Nat.pow_succ]
      have he := evenStep _ h
      calc
        _ = 2 ^ n * 100 ^ grade v n * (2 * T (atTime v n)) := by ring
        _ ≤ _ := by rw [he]; exact ih
    · have ho : atTime v n % 2 = 1 := by omega
      have hu := oddStep _ ho
      have hm : 200 * T (atTime v n) ≤ 301 * atTime v n := by omega
      rw [grade, ho, atTime, Nat.pow_succ, Nat.pow_succ, Nat.pow_succ]
      calc
        _ = 2 ^ n * 100 ^ grade v n * (200 * T (atTime v n)) := by ring
        _ ≤ 2 ^ n * 100 ^ grade v n * (301 * atTime v n) := Nat.mul_le_mul_left _ hm
        _ = 301 * (2 ^ n * 100 ^ grade v n * atTime v n) := by ring
        _ ≤ 301 * (301 ^ grade v n * v) := Nat.mul_le_mul_left _ ih
        _ = _ := by ring

set_option exponentiation.threshold 1024 in
lemma numericalGain : (301 : ℕ) ^ 627 ≤ 2 ^ 1000 * 100 ^ 627 := by
  decide

set_option exponentiation.threshold 1024 in
/-- The numerical gain yields the strict margin over density 5/8. -/
theorem highGrade (v n : ℕ) (hf : ∀ j ≤ n, 100 ≤ atTime v j)
    (hl : v ≤ 2 * atTime v n) :
    627 * n ≤ 1000 * (grade v n + 1) := by
  have h := gainBound v n (fun j hj => hf j hj.le)
  have hpre : 2 ^ n * 100 ^ grade v n ≤ 2 * 301 ^ grade v n := by
    apply Nat.le_of_mul_le_mul_right (c := atTime v n) _ (by have := hf n le_rfl; omega)
    calc
      _ ≤ 301 ^ grade v n * v := h
      _ ≤ 301 ^ grade v n * (2 * atTime v n) := Nat.mul_le_mul_left _ hl
      _ = _ := by ring
  have hpow := Nat.pow_le_pow_left hpre 627
  rw [Nat.mul_pow, Nat.mul_pow] at hpow
  have hx := Nat.pow_le_pow_left numericalGain (grade v n)
  rw [Nat.mul_pow] at hx
  have he : 2 ^ (n * 627) ≤ 2 ^ (627 + 1000 * grade v n) := by
    apply Nat.le_of_mul_le_mul_right (c := (100 ^ grade v n) ^ 627)
      _ (Nat.pow_pos (Nat.pow_pos (by decide)))
    calc
      _ = (2 ^ n) ^ 627 * (100 ^ grade v n) ^ 627 := by rw [Nat.pow_mul]
      _ ≤ 2 ^ 627 * (301 ^ grade v n) ^ 627 := hpow
      _ = 2 ^ 627 * (301 ^ 627) ^ grade v n := by
        rw [← Nat.pow_mul, ← Nat.pow_mul, Nat.mul_comm (grade v n)]
      _ ≤ 2 ^ 627 * ((2 ^ 1000) ^ grade v n * (100 ^ 627) ^ grade v n) :=
        Nat.mul_le_mul_left _ hx
      _ = _ := by
        rw [Nat.pow_add, ← Nat.mul_assoc, Nat.pow_mul 2 1000, ← Nat.pow_mul 100 627,
          ← Nat.pow_mul 100 (grade v n), Nat.mul_comm 627 (grade v n)]
  have hcount := (Nat.pow_le_pow_iff_right (a := 2) (by decide)).mp he
  omega

/-- The two on each weight of the stationary trit row accounts for
the two equally likely outgoing choices. -/
theorem tritWeights (f : ℕ → ℕ) :
    8 * (f 5 + f 2) + 16 * (f 1 + f 8) + 11 * (f 2 + f 2) +
      4 * (f 7 + f 8) + 2 * (f 8 + f 2) + 22 * (f 4 + f 8) =
    2 * (8 * f 1 + 16 * f 2 + 11 * f 4 + 4 * f 5 + 2 * f 7 + 22 * f 8) := by
  ring

end SieveReplay
