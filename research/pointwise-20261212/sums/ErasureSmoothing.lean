import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Basic.Real.Basic
import Mathlib.Data.Nat.ModEq
import Mathlib.Data.Int.GCD
import Mathlib.Tactic.Ring

/-!
Finite estimates for additive observations of Collatz segments.

* `spaced` counts possible initial sums using the separation supplied by an
  external erasure estimate.
* `lift_count` gives a separate elementary estimate for ordinary digits,
  with no restriction on the number of observed intervals.
* `transfer` is the weighted reduction to a bound on individual initial sums.

The asymptotic restriction and Subspace Theorem inputs are separate.
-/
namespace Collatz.ErasureSmoothing
open Finset

theorem spaced {s : Finset ℕ} {D H : ℕ} (pos : 0 < D)
    (size : ∀ x ∈ s, x < H * D)
    (sep : ∀ x ∈ s, ∀ y ∈ s, x < y → x + D ≤ y) :
    s.card ≤ H := by
  rw [← card_range H]
  apply card_le_card_of_injOn (fun x => x / D)
  · intro x hx
    exact mem_range.mpr ((Nat.div_lt_iff_lt_mul pos).mpr (size x hx))
  · have step : ∀ x ∈ s, ∀ y ∈ s, x < y → x / D < y / D := by
      intro x hx y hy hxy
      have h₁ := Nat.mul_div_le x D
      have h₂ := Nat.lt_mul_div_succ y pos
      have h₃ := sep x hx y hy hxy
      by_contra h
      have h₄ := Nat.mul_le_mul_left D (le_of_not_gt h)
      rw [Nat.mul_add, Nat.mul_one] at h₂
      omega
    intro x hx y hy h
    change x / D = y / D at h
    rcases lt_trichotomy x y with lt | eq | gt
    · exact (ne_of_lt (step x hx y hy lt) h).elim
    · exact eq
    · exact (ne_of_lt (step y hy x hx gt) h.symm).elim

structure Column where
  radix : ℕ
  slope : ℕ
  values : Finset ℕ
  positive : 0 < radix
  invertible : Nat.Coprime radix slope

def Column.read (j : Column) (B x : ℕ) := j.slope * x / B % j.radix

def bound : List Column → ℕ
  | [] => 1
  | j :: js => j.radix * bound js

def choices : List Column → ℕ
  | [] => 1
  | j :: js => choices js * j.values.card

def passes (B x : ℕ) : List Column → Prop
  | [] => True
  | j :: js => j.read B x ∈ j.values ∧ passes (B * j.radix) x js

lemma split_mul (a x : ℕ) {B : ℕ} (pos : 0 < B) :
    a * x / B = a * (x % B) / B + a * (x / B) := by
  calc
    _ = (a * (x % B) + B * (a * (x / B))) / B := by
      rw [← mul_left_comm a B (x / B), ← mul_add, Nat.mod_add_div]
    _ = _ := Nat.add_mul_div_left _ _ pos

lemma lift_digit (j : Column) {B x y : ℕ} (pos : 0 < B)
    (low : x % B = y % B) (obs : j.read B x = j.read B y) :
    x % (B * j.radix) = y % (B * j.radix) := by
  unfold Column.read at obs
  rw [split_mul _ _ pos, split_mul j.slope y pos, low] at obs
  have next : x / B ≡ y / B [MOD j.radix] :=
    Nat.ModEq.cancel_left_of_coprime j.invertible
      (Nat.ModEq.add_left_cancel' (j.slope * (y % B) / B) obs)
  rw [Nat.mod_mul, Nat.mod_mul, low, show x / B % j.radix = y / B % j.radix from next]

theorem lift_count (js : List Column) {s : Finset ℕ} {B : ℕ}
    (pos : 0 < B) (size : ∀ x ∈ s, x < B * bound js)
    (low : ∀ x ∈ s, ∀ y ∈ s, x % B = y % B)
    (allowed : ∀ x ∈ s, passes B x js) : s.card ≤ choices js := by
  induction js generalizing B s with
  | nil =>
    apply card_le_one.mpr
    intro x hx y hy
    have sx : x < B := by simpa [bound] using size x hx
    have sy : y < B := by simpa [bound] using size y hy
    simpa [Nat.mod_eq_of_lt sx, Nat.mod_eq_of_lt sy] using low x hx y hy
  | cons j js ih =>
    apply card_le_mul_card_image_of_maps_to (f := j.read B) (t := j.values)
      (fun x hx => (allowed x hx).1) (choices js)
    intro b _
    apply ih (Nat.mul_pos pos j.positive)
    · intro x hx
      simpa [bound, Nat.mul_assoc] using size x (mem_filter.mp hx).1
    · intro x hx y hy
      obtain ⟨hx, ex⟩ := mem_filter.mp hx
      obtain ⟨hy, ey⟩ := mem_filter.mp hy
      exact lift_digit j pos (low x hx y hy) (ex.trans ey.symm)
    · intro x hx
      exact (allowed x (mem_filter.mp hx).1).2

structure Block where
  len : ℕ
  q : ℕ
  carry : ℤ

def spanBits : List Block → ℕ
  | [] => 0
  | j :: js => j.len + spanBits js

inductive Track : List Block → ℤ → Prop
  | nil (x : ℤ) : Track [] x
  | cons {j : Block} {js : List Block} {x y : ℤ}
      (eq : 2^j.len * y = 3^j.q * x + j.carry)
      (next : Track js y) : Track (j :: js) x

/-- For a fixed sequence of signed aggregate carries, the initial sums
are confined to one class modulo the power of two of total length. -/
theorem common_carries {js : List Block} {x y : ℤ} (a : Track js x)
    (b : Track js y) : (2 : ℤ)^spanBits js ∣ x-y := by
  induction a generalizing y with
  | nil x => simp [spanBits]
  | @cons j js x v h _ ih =>
    cases b with
    | @cons _ _ _ z hz tail =>
      have dv : (2 : ℤ)^spanBits (j :: js) ∣ 3^j.q * (x-y) := by
        rw [spanBits, pow_add, mul_sub]
        have sub : (3 : ℤ)^j.q * x - 3^j.q * y = 2^j.len * (v-z) := by
          rw [mul_sub, h, hz]
          omega
        rw [sub]
        exact mul_dvd_mul (dvd_refl _) (ih tail)
      have ndv := Int.natAbs_dvd_natAbs.mpr dv
      rw [Int.natAbs_mul, Int.natAbs_pow, Int.natAbs_pow] at ndv
      apply Int.natAbs_dvd_natAbs.mp
      rw [Int.natAbs_pow]
      exact ((by decide : Nat.Coprime 2 3).pow _ j.q).dvd_of_dvd_mul_left ndv

theorem transfer {ι : Type*} {s event : Finset ι} {w : ι → ℝ} {head : ι → ℕ}
    {P : ℝ} {K : ℕ} (sub : event ⊆ s)
    (nonneg : ∀ i ∈ s, 0 ≤ w i) (p0 : 0 ≤ P)
    (atom : ∀ n, ∑ i ∈ s with head i = n, w i ≤ P)
    (cost : (event.image head).card ≤ K) :
    ∑ i ∈ event, w i ≤ K * P := by
  have h : ∀ i ∈ event, head i ∈ event.image head := fun i hi => mem_image_of_mem _ hi
  rw [← sum_fiberwise_of_maps_to h w]
  refine le_trans (sum_le_card_nsmul _ _ P ?_) ?_
  · intro n _
    refine le_trans ?_ (atom n)
    apply sum_le_sum_of_subset_of_nonneg
    · intro i hi
      obtain ⟨he, eq⟩ := mem_filter.mp hi
      exact mem_filter.mpr ⟨sub he, eq⟩
    · intro i hi _
      exact nonneg i (mem_filter.mp hi).1
  · rw [nsmul_eq_mul]
    exact mul_le_mul_of_nonneg_right (Nat.cast_le.mpr cost) p0

end Collatz.ErasureSmoothing

#print axioms Collatz.ErasureSmoothing.spaced
#print axioms Collatz.ErasureSmoothing.lift_count
#print axioms Collatz.ErasureSmoothing.common_carries
#print axioms Collatz.ErasureSmoothing.transfer
