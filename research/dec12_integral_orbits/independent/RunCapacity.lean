import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
Arithmetic in RUNS.md. These lemmas check the width allocation in
the trit packing argument, the final exclusion of a fixed relation,
and the discrepancy calculation. Entropy and the Subspace Theorem
are written inputs.
-/

namespace IntegralOrbits.RunCapacity

/-- Trimming M from cumulative widths u and v at two successive
cuts respects the intervening width and both prefix capacities. -/
theorem trim (u v M s t : ℚ) (mono : u ≤ v) (hs : 0 ≤ s) (ht : 0 ≤ t)
    (cap₁ : u - M ≤ s) (cap₂ : v - M ≤ t) :
    0 ≤ max 0 (v-M) - max 0 (u-M) ∧
    max 0 (v-M) - max 0 (u-M) ≤ v-u ∧
    max 0 (u-M) ≤ s ∧ max 0 (v-M) ≤ t := by
  have h : u-M ≤ v-M := by linarith
  refine ⟨sub_nonneg.mpr (max_le_max (le_refl _) h), ?_,
    max_le hs cap₁, max_le ht cap₂⟩
  rcases le_total 0 (u-M) with lo|lo
  · rw [max_eq_right lo, max_eq_right (lo.trans h)]
    linarith
  · rw [max_eq_left lo, sub_zero]
    exact max_le (sub_nonneg.mpr mono) (by linarith)

/-- A relation with later coordinates more divisible by two forces
the first coefficient times its difference to vanish if small. -/
theorem separate (s h l : ℕ) (z y : ℤ)
    (later : (2:ℤ)^(s+l) ∣ y)
    (relation : 2^s * 3^h * z + y = 0)
    (lo : -(2^l) < z) (hi : z < 2^l) :
    z = 0 := by
  have h₁ : (2:ℤ)^s * 2^l ∣ 2^s * (3^h*z) := by
    rw [← pow_add, ← mul_assoc, show (2:ℤ)^s * 3^h * z = -y by linarith]
    exact dvd_neg.mpr later
  have h₂ : (2:ℤ)^l ∣ 3^h * z :=
    (mul_dvd_mul_iff_left (by positivity : (2:ℤ)^s ≠ 0)).mp h₁
  have hc : IsCoprime (2:ℤ) 3 := ⟨-1,1,by decide⟩
  have hc' : IsCoprime ((2:ℤ)^l) (3^h) := hc.pow
  obtain ⟨k, hk⟩ := hc'.dvd_of_dvd_mul_left h₂
  have p : (0:ℤ) < 2^l := by positivity
  rcases lt_trichotomy k 0 with kneg|kzero|kpos
  · have := mul_le_mul_of_nonneg_left (show k ≤ -1 by omega) p.le
    linarith
  · simp [hk, kzero]
  · have := mul_le_mul_of_nonneg_left (show 1 ≤ k by omega) p.le
    linarith

/-- Exact identity behind the discrepancy term in (7). -/
theorem discrepancy (a l p r g : ℚ) :
    a - g*(r*a+(l-a)) =
      (p-g*(1-p*(1-r)))*l + (1+g*(1-r))*(a-p*l) := by
  ring

#print axioms trim
#print axioms separate
#print axioms discrepancy

end IntegralOrbits.RunCapacity
