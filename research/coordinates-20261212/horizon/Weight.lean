import Compression

/-!
For any system 2^(1+uᵢ) xᵢ₊₁ = 3 xᵢ + 1 on natural numbers,
the log of the product of the first n values 1+uᵢ is ≫ (log n)².
This applies to the exact odd-state map. Every estimate is an integer
inequality, including the product in the final theorem.
-/

namespace Horizon.Weight

open Finset

def Law (x u : ℕ → ℕ) : Prop :=
  ∀ t : ℕ, 2^(u t + 1) * x (t+1) = 3*x t + 1

def shift (u : ℕ → ℕ) (s t : ℕ) := u (s+t)

def dates (u : ℕ → ℕ) (n : ℕ) :=
  (range n).filter fun t => 0 < u t

def extra (u : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | n+1 => extra u n + u n

def weight (u : ℕ → ℕ) : ℕ → ℕ
  | 0 => 1
  | n+1 => weight u n * (u n + 1)

theorem add (u : ℕ → ℕ) (s n : ℕ) :
    weight u (s+n) = weight u s * weight (shift u s) n := by
  induction n with
  | zero => simp [weight]
  | succ n ih => rw [← Nat.add_assoc, weight, weight, ih, ← mul_assoc]; rfl

theorem growth {x u : ℕ → ℕ} (law : Law x u) (n : ℕ) :
    x n + 1 ≤ 2^n * (x 0 + 1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have p := law n
    have v : 2 * x (n+1) ≤ 3*x n+1 := by
      rw [← p]
      exact Nat.mul_le_mul_right _ (Nat.le_self_pow (by omega) _)
    rw [pow_succ', mul_assoc]
    omega

theorem weight_bounds (u : ℕ → ℕ) (n : ℕ) :
    extra u n + 1 ≤ weight u n ∧
    2^(dates u n).card ≤ weight u n := by
  induction n with
  | zero => simp [weight, extra, dates]
  | succ n ih =>
    rw [weight, extra]
    constructor
    · apply le_trans _ (Nat.mul_le_mul_right _ ih.1)
      nlinarith
    · unfold dates at *
      rw [range_add_one, filter_insert]
      split
      next pos =>
        rw [card_insert_of_notMem (by simp), pow_succ]
        exact Nat.mul_le_mul ih.2 (by omega)
      next neg => exact ih.2.trans (Nat.le_mul_of_pos_right _ (by omega))

theorem mono (u : ℕ → ℕ) {a b : ℕ} (le : a ≤ b) :
    weight u a ≤ weight u b := by
  rw [← Nat.add_sub_of_le le, add]
  exact Nat.le_mul_of_pos_right _ (by have := (weight_bounds (shift u a) (b-a)).1; omega)

theorem extra_mono (u : ℕ → ℕ) {a b : ℕ} (le : a ≤ b) :
    extra u a ≤ extra u b := by
  induction b with
  | zero => simp [Nat.eq_zero_of_le_zero le]
  | succ b ih =>
    by_cases e : a = b+1
    · rw [e]
    rw [extra]
    exact le_trans (ih (by omega)) (Nat.le_add_right _ _)

def z (x u : ℕ → ℕ) (i : ℕ) := 2^(extra u i) * (x i+1)

theorem update {x u : ℕ → ℕ} (law : Law x u) (t : ℕ) :
    2 * z x u (t+1) + 2 * 2^(extra u t) =
    3 * z x u t + 2 * 2^(extra u (t+1)) := by
  unfold z
  have eq := congrArg (fun a : ℕ => 2^(extra u t) * a) (law t)
  rw [pow_succ] at eq
  rw [extra, pow_add]
  nlinarith

/-- Either many dates are interrupted or the sum of all
extra halvings is large on the segment. -/
theorem segment {s j : ℕ} {x u : ℕ → ℕ} (law : Law x u) (jp : 10 ≤ j)
    (size : s = 2^(20*j)) (initial : x 0 + 1 ≤ 2^(2*s)) :
    j < (dates u (1025*s)).card ∨ 2^(7*j+40) ≤ extra u (1025*s)+1 := by
  by_contra! bad
  apply Compression.strong (dates u (1025*s)) (z x u) jp size _ bad.1
    (j := extra u (1025*s)) (by omega)
  · simp [z, extra]
  · simpa [z, extra] using initial
  · intro t ht
    have next := update law t
    have left : 2 * 2^(extra u t) ≤ 2 * 2^(extra u (t+1)) :=
      Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by decide) (extra_mono u (by omega)))
    have right : 2 * 2^(extra u (t+1)) ≤ 3^(extra u (1025*s)+1) := by
      rw [← pow_succ']
      exact (Nat.pow_le_pow_left (by decide : 2 ≤ 3) _).trans
        (Nat.pow_le_pow_right (by decide) (Nat.succ_le_succ (extra_mono u ht)))
    omega
  · intro t ht no
    have zero : u t = 0 := by
      by_contra! ne
      exact no (mem_filter.mpr ⟨mem_range.mpr ht, by omega⟩)
    have eq := update law t
    simp only [extra, zero, Nat.add_zero] at eq
    omega
  · intro t ht
    have lt := mem_range.mp (mem_filter.mp ht).1
    exact lt.le.trans (Nat.mul_le_mul_right _ (by decide : 1025 ≤ Lattice.C))

theorem annulus {x u : ℕ → ℕ} (law : Law x u) {j : ℕ} (jp : 10 ≤ j)
    (initial : x 0 + 1 ≤ 2^(2^(20*j))) :
    weight u (2^(20*j)) * 2^(j+1) ≤ weight u (2^(20*(j+1))) := by
  let s := 2^(20*j)
  have shifted : Law (shift x s) (shift u s) := by
    intro t
    unfold shift
    rw [← Nat.add_assoc]
    exact law _
  have init : shift x s 0 + 1 ≤ 2^(2*s) := by
    apply le_trans (growth law s)
    apply le_trans (Nat.mul_le_mul_left _ initial)
    rw [show 2*s = s+s by omega, pow_add]
  have gain : 2^(j+1) ≤ weight (shift u s) (1025*s) := by
    obtain ⟨e,c⟩ := weight_bounds (shift u s) (1025*s)
    rcases segment shifted jp (show s = 2^(20*j) from rfl) init with many | large
    · exact (Nat.pow_le_pow_right (by decide) many).trans c
    · exact (Nat.pow_le_pow_right (by decide) (show j+1 ≤ 7*j+40 by omega)).trans
        (large.trans e)
  have le : s+1025*s ≤ 2^(20*(j+1)) := by
    rw [Nat.mul_succ, pow_add, mul_comm (2^(20*j)) (2^20)]
    change s+1025*s ≤ 2^20*s
    omega
  have bound := mono u le
  rw [add] at bound
  exact (Nat.mul_le_mul_left _ gain).trans bound

theorem square {x u : ℕ → ℕ} (law : Law x u) {m n : ℕ} (mp : 10 ≤ m)
    (initial : x 0 + 1 ≤ 2^(2^(20*m))) (time : 2^(40*m) ≤ n) :
    2^(m^2) ≤ weight u n := by
  have lower (k : ℕ) : 2^(k*m) ≤ weight u (2^(20*(m+k))) := by
    induction k with
    | zero =>
      simp only [zero_mul, pow_zero]
      exact le_trans (Nat.le_add_left _ _) (weight_bounds _ _).1
    | succ k ih =>
      have p := initial.trans (Nat.pow_le_pow_right (by decide)
        (Nat.pow_le_pow_right (by decide) (show 20*m ≤ 20*(m+k) by omega)))
      have inc := annulus law (show 10 ≤ m+k by omega) p
      rw [← Nat.add_assoc, Nat.succ_mul, pow_add]
      exact (Nat.mul_le_mul ih (Nat.pow_le_pow_right (by decide)
        (show m ≤ m+k+1 by omega))).trans inc
  have at_m := lower m
  rw [show 20*(m+m) = 40*m by omega] at at_m
  rw [pow_two]
  exact at_m.trans (mono u time)

end Horizon.Weight
