import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
Arithmetic core of REGULAR.md, §1. The leading term of a fixed
denominator times the n-th power of the stripped series is integral.
One sufficiently high power suffices, even for finite truncations.
The holomorphic bound, formal series calculations and base change
are separate written arguments.
-/
namespace IntegralOrbits.Regular
open Finset

/-- Use absolute numerator p, denominator d and absolute leading
coefficient b of the common multiplier. -/
theorem denominator (b n p d : ℕ) (hb : 0 < b) (hd : 0 < d)
    (large : b < 2^n) (red : d.Coprime p)
    (cleared : d^n ∣ b*p^n) : d = 1 := by
  have dvd : d^n ∣ b := (red.pow n n).dvd_of_dvd_mul_right cleared
  have h := Nat.le_of_dvd hb dvd
  by_contra ne
  have two : 2 ≤ d := by omega
  exact (not_lt_of_ge ((Nat.pow_le_pow_left two n).trans h)) large

/-- The multiplier starts in degree l. If its product with the power
is only known modulo X^M, count exactly which coefficients are covered. -/
theorem through (b n l M : ℕ) (p d : ℕ → ℕ)
    (hb : 0 < b) (large : b < 2^n)
    (hd : ∀ j, 0 < d j) (red : ∀ j, (d j).Coprime (p j))
    (read : ∀ j, l+n*j < M → (∀ i < j, d i = 1) →
         (d j)^n ∣ b*(p j)^n) :
    ∀ j, l+n*j < M → d j = 1 := by
  intro j
  induction j using Nat.strong_induction_on with
  | ind j ih =>
    intro ok
    apply denominator b n (p j) (d j) hb (hd j) large (red j)
    apply read j ok
    intro i hi
    exact ih i hi (lt_of_le_of_lt
      (Nat.add_le_add_left (Nat.mul_le_mul_left n hi.le) l) ok)

/-- Given the squared coefficient bound, only finitely many nonzero
integer coefficients are possible. -/
theorem eventually_zero (p : ℕ → ℕ) (B : ℕ)
    (energy : ∀ n, (∑ i ∈ range n, (p i)^2) ≤ B) :
    ∃ m, ∀ j ≥ m, p j = 0 := by
  let S := fun n => ∑ i ∈ range n, (p i)^2
  have max : ∃ m, ∀ n, S n ≤ S m := by
    by_contra h
    have more : ∀ m, ∃ n, S m < S n := by
      intro m
      by_contra hn
      exact h ⟨m, fun n => le_of_not_gt (fun hlt => hn ⟨n,hlt⟩)⟩
    have unb : ∀ k : ℕ, ∃ m, k ≤ S m := by
      intro k
      induction k with
      | zero => exact ⟨0,Nat.zero_le _⟩
      | succ k ih =>
        obtain ⟨m,hm⟩ := ih
        obtain ⟨n,hn⟩ := more m
        exact ⟨n,lt_of_le_of_lt hm hn⟩
    obtain ⟨m,hm⟩ := unb (B+1)
    exact Nat.not_succ_le_self B (hm.trans (energy m))
  obtain ⟨m,hm⟩ := max
  refine ⟨m,?_⟩
  intro j hj
  have ge : S m ≤ S j :=
    sum_le_sum_of_subset (range_mono hj)
  have le := hm (j+1)
  change (∑ i ∈ range (j+1), (p i)^2) ≤ S m at le
  rw [sum_range_succ] at le
  change S j + p j ^ 2 ≤ S m at le
  have zero : p j ^ 2 = 0 := by omega
  by_contra h
  exact (Nat.pow_pos (Nat.pos_of_ne_zero h) (n := 2)).ne' zero

#print axioms denominator
#print axioms through
#print axioms eventually_zero
end IntegralOrbits.Regular
