import Compression

/-!
A lower bound on the number of even departures of the ordinary
shortcut Collatz map. For m ≥ 10, at least m² of the first
2^(40m) steps from x are even whenever x+1 ≤ 2^(2^(20m)).
-/

namespace Horizon.EvenSquare

open Finset

def step (x : ℕ) := if x % 2 = 0 then x / 2 else (3*x+1)/2

def state (x : ℕ) : ℕ → ℕ
  | 0 => x
  | i+1 => step (state x i)

def dates (x n : ℕ) : Finset ℕ :=
  (range n).filter fun i => state x i % 2 = 0

def count (x n : ℕ) := (dates x n).card

theorem count_zero (x : ℕ) : count x 0 = 0 := by
  simp [count, dates]

theorem count_succ (x n : ℕ) :
    count x (n+1) = count x n + if state x n % 2 = 0 then 1 else 0 := by
  unfold count dates
  rw [range_add_one, filter_insert]
  split
  · rw [card_insert_of_notMem]
    simp
  · simp

theorem count_mono (x : ℕ) {a b : ℕ} (le : a ≤ b) : count x a ≤ count x b := by
  apply card_le_card
  exact filter_subset_filter _ (range_mono le)

theorem state_add (x s n : ℕ) : state x (s+n) = state (state x s) n := by
  induction n with
  | zero => simp [state]
  | succ n ih => rw [← Nat.add_assoc, state, state, ih]

theorem count_add (x s n : ℕ) :
    count x (s+n) = count x s + count (state x s) n := by
  induction n with
  | zero => simp [count_zero]
  | succ n ih =>
    rw [← Nat.add_assoc, count_succ, count_succ (state x s), ih, state_add, Nat.add_assoc]

theorem growth (x n : ℕ) : state x n + 1 ≤ 2^n * (x+1) := by
  induction n with
  | zero => simp [state]
  | succ n ih =>
    have hn : step (state x n) + 1 ≤ 2 * (state x n + 1) := by
      unfold step
      split <;> omega
    rw [state, pow_succ', mul_assoc]
    exact hn.trans (Nat.mul_le_mul_left _ ih)

def z (x i : ℕ) := 3^(count x i) * (state x i + 1)

theorem update (x t : ℕ) :
    2 * z x (t+1) = 3 * z x t +
      if state x t % 2 = 0 then 3^(count x t+1) else 0 := by
  unfold z
  rw [count_succ, state]
  by_cases test : state x t % 2 = 0
  · have h : 2 * (step (state x t)+1) = state x t+1+1 := by
      rw [step, ite_eq_left test]
      omega
    rw [ite_eq_left test, ite_eq_left test, mul_left_comm, h, pow_succ]
    ring
  · have h : 2 * (step (state x t)+1) = 3 * (state x t+1) := by
      rw [step, ite_eq_right test]
      omega
    rw [ite_eq_right test, ite_eq_right test, mul_left_comm, h]
    ring

/-- A short segment beginning at a bounded ordinary start has many
even departures. No bound on the final state is assumed. -/
theorem segment {s j x : ℕ} (jp : 10 ≤ j)
    (size : s = 2^(20*j)) (initial : x+1 ≤ 2^(2*s)) :
    j < count x (1025*s) := by
  by_contra! few
  apply Compression.contradiction (dates x (1025*s)) (z x) jp size _ few
  · simp [z, count_zero, state]
  · simpa [z, count_zero, state] using initial
  · intro t ht
    have next := update x t
    have le := (count_mono x ht.le).trans few
    have powle := Nat.pow_le_pow_right (n := 3) (by decide) (Nat.succ_le_succ le)
    rw [next]
    refine ⟨Nat.le_add_right _ _, Nat.add_le_add_left ?_ _⟩
    split
    · exact powle
    · exact Nat.zero_le _
  · intro t ht no
    have test : state x t % 2 ≠ 0 := by
      intro eq
      exact no (mem_filter.mpr ⟨mem_range.mpr ht, eq⟩)
    rw [update, ite_eq_right test, Nat.add_zero]
  · intro t ht
    have lt := mem_range.mp (mem_filter.mp ht).1
    exact lt.le.trans (Nat.mul_le_mul_right _ (by decide : 1025 ≤ Lattice.C))

/-- A bound on each geometric annulus, with the starting number
unchanged from one annulus to the next. -/
theorem annulus {x j : ℕ} (jp : 10 ≤ j) (initial : x+1 ≤ 2^(2^(20*j))) :
    count x (2^(20*j)) + j < count x (2^(20*(j+1))) := by
  let s := 2^(20*j)
  have init : state x s+1 ≤ 2^(2*s) := by
    apply le_trans (growth x s)
    apply le_trans (Nat.mul_le_mul_left _ initial)
    rw [show 2*s = s+s by omega, pow_add]
  have bound := segment jp (show s = 2^(20*j) from rfl) init
  have le : s+1025*s ≤ 2^(20*(j+1)) := by
    rw [Nat.mul_succ, pow_add, mul_comm (2^(20*j)) (2^20)]
    change s+1025*s ≤ 2^20*s
    omega
  have co := count_mono x le
  rw [count_add] at co
  exact lt_of_lt_of_le (Nat.add_lt_add_left bound _) co

/-- In particular, on every fixed positive ordinary trajectory
the even count is bounded below by a constant times (log n)². -/
theorem square {x m n : ℕ} (mp : 10 ≤ m) (initial : x+1 ≤ 2^(2^(20*m)))
    (time : 2^(40*m) ≤ n) : m^2 ≤ count x n := by
  have lower (k : ℕ) : k*m ≤ count x (2^(20*(m+k))) := by
    induction k with
    | zero => simp
    | succ k ih =>
      have p := initial.trans (Nat.pow_le_pow_right (by decide)
        (Nat.pow_le_pow_right (by decide) (show 20*m ≤ 20*(m+k) by omega)))
      have inc := annulus (show 10 ≤ m+k by omega) p
      rw [← Nat.add_assoc, Nat.succ_mul]
      omega
  have at_m := lower m
  rw [show 20*(m+m) = 40*m by omega] at at_m
  rw [pow_two]
  exact at_m.trans (count_mono x time)

end Horizon.EvenSquare
