import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
Finite estimates underlying DYNAMICS_RIESZ.md.
The integer z represents any simultaneous collection of finite trits.
D y is bounded by 3^(j y) and y agrees with z through j y digits.
The shell estimates and law of the unbounded series are written separately.
-/

namespace DynamicsRiesz
open Finset

variable {D : ℕ → ℝ} {j : ℕ → ℕ} {z : ℕ}

theorem separated
    (hle : ∀ i, D i ≤ (3:ℝ) ^ j i) (he : ∀ i, i ≡ z [MOD 3 ^ j i])
    {i k : ℕ} (hik : i < k) (hk : (k:ℝ) < D k) : D i ≤ k := by
  by_contra! hi
  have hn : k < 3 ^ j k := by exact_mod_cast hk.trans_le (hle k)
  have hm : k < 3 ^ j i := by exact_mod_cast hi.trans_le (hle i)
  apply hik.ne
  rcases le_total (j i) (j k) with h | h
  · have hq := Nat.ModEq.of_dvd (Nat.pow_dvd_pow 3 h) (he k)
    exact ((he i).trans hq.symm).eq_of_lt_of_lt (hik.trans hm) hm
  · have hq := Nat.ModEq.of_dvd (Nat.pow_dvd_pow 3 h) (he i)
    exact (hq.trans (he k).symm).eq_of_lt_of_lt (hik.trans hn) hn

/-- Every level L has at most one pole of label at most L above the level. -/
theorem small_poles (S : Finset ℕ) (L : ℝ)
    (hle : ∀ i, D i ≤ (3:ℝ) ^ j i) (he : ∀ i, i ≡ z [MOD 3 ^ j i]) :
    (S.filter (fun i : ℕ => (i:ℝ) ≤ L ∧ L < D i)).card ≤ 1 := by
  refine card_le_one.mpr ?_
  intro i hi k hk
  obtain ⟨_, hiL, hiD⟩ := mem_filter.mp hi
  obtain ⟨_, hkL, hkD⟩ := mem_filter.mp hk
  rcases lt_trichotomy i k with h | h | h
  · exact absurd hiD (not_lt.mpr ((separated hle he h (hkL.trans_lt hkD)).trans hkL))
  · exact h
  · exact absurd hkD (not_lt.mpr ((separated hle he h (hiL.trans_lt hiD)).trans hiL))

/-- Finite version of the pointwise inequality (1), proved by removing the
largest label. The same argument applies to all finite truncations. -/
theorem sum_le_max_add_clipped (S : Finset ℕ)
    (hle : ∀ i, D i ≤ (3:ℝ) ^ j i) (he : ∀ i, i ≡ z [MOD 3 ^ j i])
    {B : ℝ} (hB : 0 ≤ B) (hmax : ∀ i ∈ S, D i ≤ B) :
    ∑ i ∈ S, D i ≤ B + ∑ i ∈ S, min (i:ℝ) (D i) := by
  induction S using Finset.induction_on_max generalizing B with
  | empty => simpa using hB
  | insert k S hlt ih =>
    have hnot : k ∉ S := fun h => lt_irrefl _ (hlt k h)
    rw [sum_insert hnot, sum_insert hnot]
    rcases le_or_gt (D k) ↑k with h | h
    · rw [min_eq_right h]
      have hb := ih hB (fun i hi => hmax i (mem_insert_of_mem hi))
      linarith
    · rw [min_eq_left h.le]
      have hb := ih (B := k) (Nat.cast_nonneg k)
        (fun i hi => separated hle he (hlt i hi) h)
      have hk := hmax k (mem_insert_self _ _)
      linarith

section Heights

variable {h : ℕ → ℝ} {r : ℝ} (hr : 1 < r) (h0 : 0 < h 0)
  (grow : ∀ i, r * h i ≤ h (i+1))
include hr grow

theorem growth (a n : ℕ) : r ^ n * h a ≤ h (a+n) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ', mul_assoc, Nat.add_succ]
    exact (mul_le_mul_of_nonneg_left ih (le_trans zero_le_one hr.le)).trans (grow (a+n))

include h0

theorem crossing {L : ℝ} (hL : h 0 ≤ L) :
    ∃! t : ℕ, h t ≤ L ∧ L < h (t+1) := by
  have hp : 0 < r := lt_trans zero_lt_one hr
  have hm : StrictMono h := by
    apply strictMono_nat_of_lt_succ
    intro n
    have hb := growth hr grow 0 n
    rw [zero_add] at hb
    have hn := lt_of_lt_of_le (mul_pos (pow_pos hp n) h0) hb
    exact (lt_mul_of_one_lt_left hn hr).trans_le (grow n)
  have hex : ∃ n, L < h (n+1) := by
    obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (L / h 0) hr
    have hb := growth hr grow 0 n
    rw [zero_add] at hb
    exact ⟨n, (((div_lt_iff₀ h0).mp hn).trans_le hb).trans (hm (Nat.lt_succ_self n))⟩
  classical
  have hpre : h (Nat.find hex) ≤ L := by
    cases he : Nat.find hex with
    | zero => exact hL
    | succ n => exact le_of_not_gt (Nat.find_min hex (m := n) (by omega))
  refine ⟨Nat.find hex, ⟨hpre, Nat.find_spec hex⟩, ?_⟩
  rintro m ⟨hml, hmr⟩
  refine (Nat.find_min' hex hmr).antisymm' ?_
  by_contra! hh
  exact absurd (Nat.find_spec hex) (not_lt.mpr ((hm.monotone hh).trans hml))

end Heights

#print axioms separated
#print axioms small_poles
#print axioms sum_le_max_add_clipped
#print axioms crossing
end DynamicsRiesz
