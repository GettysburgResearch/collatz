import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Ring

/-!
The parity application in SUPERLOG.md needs an estimate on the residues
above a prescribed m-bit prefix. This file proves that estimate on the
actual shortcut map by summing the exact weights 2^q of continuations.
The analytic distribution of those higher bits is a separate input.
-/

namespace Collatz.SuperlogWords
open Finset

def T (x : ℕ) := if x % 2 = 0 then x / 2 else (3 * x + 1) / 2

def q (x : ℕ) : ℕ → ℕ
  | 0 => 0
  | n+1 => x % 2 + q (T x) n

lemma step (x y : ℕ) :
    T (x + 2 * y) = T x + 3 ^ (x % 2) * y := by
  have parity : (x + 2 * y) % 2 = x % 2 := by omega
  rcases Nat.mod_two_eq_zero_or_one x with h | h <;> simp [T, parity, h] <;> omega

theorem unread (m x y : ℕ) :
    q (x + 2 ^ m * y) m = q x m ∧
    T^[m] (x + 2 ^ m * y) = T^[m] x + 3 ^ q x m * y := by
  induction m generalizing x y with
  | zero => simp [q]
  | succ m ih =>
    have h : (x + 2 ^ (m + 1) * y) % 2 = x % 2 := by
      rw [pow_succ', mul_assoc]
      omega
    have a : T (x + 2 ^ (m + 1) * y) = T x + 2 ^ m * (3 ^ (x % 2) * y) := by
      rw [pow_succ', mul_assoc, step]
      ring
    obtain ⟨h₁, h₂⟩ := ih (T x) (3 ^ (x % 2) * y)
    rw [q, q, h, Function.iterate_succ_apply, Function.iterate_succ_apply,
        a, h₁, h₂, pow_add]
    constructor
    · rfl
    · ring

lemma pairs (f : ℕ → ℕ) (n : ℕ) :
    ∑ i ∈ range (n * 2), f i = ∑ i ∈ range n, (f (2*i) + f (2*i+1)) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.succ_mul, sum_range_succ, sum_range_succ, ih, sum_range_succ, mul_comm n 2,
        add_assoc]

lemma powers (j : ℕ) : 3 ^ j % 2 = 1 := by
  induction j with
  | zero => rfl
  | succ j ih => rw [pow_succ]; omega

theorem weighted (n a b : ℕ) (ha : a % 2 = 1) :
    ∑ i ∈ range (2 ^ n), 2 ^ q (b + a * i) n = 3 ^ n := by
  induction n generalizing a b with
  | zero => simp [q]
  | succ n ih =>
    have half (d : ℕ) :
        ∑ i ∈ range (2 ^ n), 2 ^ q (d + a * (2 * i)) (n+1) =
          2 ^ (d % 2) * 3 ^ n := by
      have hd : (3 ^ (d % 2) * a) % 2 = 1 := by
        rw [Nat.mul_mod, powers, ha]
      rw [← ih _ (T d) hd, mul_sum]
      apply sum_congr rfl
      intro i _
      rw [q, show a * (2 * i) = 2 * (a * i) by ring, step,
        show (d + 2 * (a * i)) % 2 = d % 2 by omega, ← mul_assoc, pow_add]
    rw [pow_succ 2 n, pairs, sum_add_distrib, half]
    have h : ∀ i : ℕ, b + a * (2 * i + 1) = b + a + a * (2 * i) := by
      intro i
      ring
    simp only [h, half]
    rcases Nat.mod_two_eq_zero_or_one b with hb | hb
    · rw [hb, show (b + a) % 2 = 1 by omega, pow_succ]
      ring
    · rw [hb, show (b + a) % 2 = 0 by omega, pow_succ]
      ring

def affine (a b n k : ℕ) : Finset ℕ :=
  (range (2 ^ n)).filter (fun i => k ≤ q (b + a * i) n)

def kept (m low n k : ℕ) := affine (3 ^ q low m) (T^[m] low) n k

lemma affine_member {a b n k y : ℕ} (h : k ≤ q (b + a * y) n) :
    y % 2 ^ n ∈ affine a b n k := by
  have h₁ : b + a * y = b + a * (y % 2 ^ n) + 2 ^ n * (a * (y / 2 ^ n)) := by
    calc
      _ = b + a * (y % 2 ^ n + 2 ^ n * (y / 2 ^ n)) := by rw [Nat.mod_add_div]
      _ = _ := by ring
  rw [h₁, (unread n _ _).1] at h
  exact mem_filter.mpr ⟨mem_range.mpr (Nat.mod_lt _ (Nat.two_pow_pos _)), h⟩

/-- If the next n dates are rich in odd departures then the n bits
just above the m-bit prefix belong to the fixed set of allowed values. -/
theorem member {m x n k : ℕ} (h : k ≤ q (T^[m] x) n) :
    x / 2 ^ m % 2 ^ n ∈ kept m (x % 2 ^ m) n k := by
  let a := 3 ^ q (x % 2 ^ m) m
  let b := T^[m] (x % 2 ^ m)
  let y := x / 2 ^ m
  have hx : T^[m] x = b + a * y := by
    simpa only [a, b, y, Nat.mod_add_div] using
      (unread m (x % 2 ^ m) (x / 2 ^ m)).2
  rw [hx] at h
  exact affine_member h

theorem count (a b n k : ℕ) (ha : a % 2 = 1) :
    (affine a b n k).card * 2 ^ k ≤ 3 ^ n := by
  let f := fun i => 2 ^ q (b + a * i) n
  calc
    _ = ∑ _i ∈ affine a b n k, 2 ^ k := by rw [sum_const, nsmul_eq_mul]; simp
    _ ≤ ∑ i ∈ affine a b n k, f i := by
      apply sum_le_sum
      intro i hi
      exact Nat.pow_le_pow_right (by decide : 0 < 2) (mem_filter.mp hi).2
    _ ≤ ∑ i ∈ range (2 ^ n), f i :=
      sum_le_sum_of_subset_of_nonneg (filter_subset _ _) (by intros; exact Nat.zero_le _)
    _ = _ := weighted n a b ha

theorem saving (a b t : ℕ) (ha : a % 2 = 1) :
    (affine a b (5*t) (3*t)).card * 256 ^ t ≤ 2 ^ (5*t) * 243 ^ t := by
  have h := count a b (5*t) (3*t) ha
  calc
    _ = (affine a b (5*t) (3*t)).card * 2 ^ (3*t) * 2 ^ (5*t) := by
      rw [mul_assoc, ← pow_add, ← add_mul, pow_mul]
      rfl
    _ ≤ 3 ^ (5*t) * 2 ^ (5*t) := Nat.mul_le_mul_right _ h
    _ = _ := by rw [mul_comm, pow_mul 3]; rfl

theorem prefix_saving (m low t : ℕ) :
    (kept m low (5*t) (3*t)).card * 256 ^ t ≤ 2 ^ (5*t) * 243 ^ t :=
  saving _ _ _ (powers _)

end Collatz.SuperlogWords
#print axioms Collatz.SuperlogWords.unread
#print axioms Collatz.SuperlogWords.weighted
#print axioms Collatz.SuperlogWords.member
#print axioms Collatz.SuperlogWords.count
#print axioms Collatz.SuperlogWords.saving
#print axioms Collatz.SuperlogWords.prefix_saving
