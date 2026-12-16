/-
Finite implications used in TARGETS.md.

This file checks the strict first-arrival argument, the replay identity,
and the support-intersection step. It assumes no asymptotics and does
not check the analytic or Diophantine estimates that produce the masses.
-/
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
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

end SieveReplay
