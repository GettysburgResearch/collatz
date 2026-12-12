import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-!
Finite checks for PAIR_FIBRES. The cross entropy charge of a letter is in
units of its log alphabet size. The two draws have the same law.
-/

namespace Boreal.PairFibres

open Finset

lemma collision {ι : Type} (s : Finset ι) (p : ι → ℝ) (hs : s.Nonempty)
    (hp : ∑ i ∈ s, p i = 1) :
    (s.card : ℝ)⁻¹ ≤ ∑ i ∈ s, (p i)^2 := by
  have h0 : (s.card : ℝ) ≠ 0 :=
    (Nat.cast_pos.mpr (card_pos.mpr hs)).ne'
  have v : 0 ≤ ∑ i ∈ s, (p i - (s.card : ℝ)⁻¹)^2 :=
    sum_nonneg fun i _ => sq_nonneg _
  simp only [sub_sq, sum_add_distrib, sum_sub_distrib, ← sum_mul, ← mul_sum,
    sum_const, nsmul_eq_mul, hp] at v
  have h : (s.card : ℝ) * (s.card : ℝ)⁻¹ ^ 2 = (s.card : ℝ)⁻¹ := by
    field_simp
  rw [h] at v
  linarith

lemma charge {ι : Type} [DecidableEq ι] (s : Finset ι) (p : ι → ℝ) (hs : s.Nonempty)
    (hp : ∑ i ∈ s, p i = 1) :
    (∑ i ∈ s, ∑ j ∈ s, p i * p j * (if i = j then 1 else 2)) ≤
      2 - (s.card : ℝ)⁻¹ := by
  have aux (i : ι) (hi : i ∈ s) :
      (∑ j ∈ s, p i * p j * (if i = j then 1 else 2)) =
        2 * p i - (p i)^2 := by
    calc
      _ = ∑ j ∈ s, (2 * p i * p j - (if i = j then (p j)^2 else 0)) := by
        apply sum_congr rfl
        intro j _
        by_cases he : i = j
        · simp [he]; ring
        · simp [he]; ring
      _ = _ := by rw [sum_sub_distrib, ← mul_sum, hp, mul_one,
          sum_ite_eq_of_mem s i _ hi]
  rw [sum_congr rfl aux, sum_sub_distrib, ← mul_sum, hp]
  linarith [collision s p hs hp]

theorem backward (b : ℕ) (x y z d e : ℤ)
    (hx : (2:ℤ)^b * z = 3*x+d) (hy : (2:ℤ)^b * z = 3*y+e)
    (hd : -1 ≤ d ∧ d ≤ 1) (he : -1 ≤ e ∧ e ≤ 1) :
    x = y ∧ d = e := by omega

theorem spread (a b x y r t : ℝ)
    (hr : 1/2 ≤ r) (ht : 0 ≤ t)
    (h1 : |r*x-a| ≤ t) (h2 : |r*y-b| ≤ t) :
    (a = b → |x-y| ≤ 4*t) ∧ (2*t < |a-b| → x ≠ y) := by
  obtain ⟨u,v⟩ := abs_le.mp h1
  obtain ⟨w,z⟩ := abs_le.mp h2
  constructor
  · intro e
    apply abs_le.mpr
    constructor
    · by_contra! h
      nlinarith [mul_nonneg (sub_nonneg.mpr hr) (show 0 ≤ y-x by linarith)]
    · by_contra! h
      nlinarith [mul_nonneg (sub_nonneg.mpr hr) (show 0 ≤ x-y by linarith)]
  · intro h e
    subst y
    apply (not_le.mpr h)
    exact abs_le.mpr ⟨by linarith, by linarith⟩

theorem constants :
    2^15849 < (3:ℕ)^10000 ∧ (3:ℕ)^10000 < 2^15850 ∧
    1700*10000+4151*15850 < 5224*15849 ∧
    1700*9*10000+4151*10*15850 < 6*8528*15849 ∧
    61*5224+39*8528+1000+12200 < 2*332250 ∧
    61*5224+13500 < 332250 := by decide +kernel

#print axioms charge
#print axioms backward
#print axioms spread
#print axioms constants
end Boreal.PairFibres
