import Mathlib.Tactic.LinearCombination
import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
Integer bookkeeping for JOINT.md.
The rational Subspace Theorem is an external input in the note.
-/

namespace JointTransfers
open Finset

variable {ι : Type*}

/-- Clearing the arbitrary binary depths. x is the high ternary term.
The last sum is the weighted observation at the common output. -/
theorem clear_depths (I : Finset ι) (N m : ℕ) (n h r : ι → ℕ)
    (v d a : ι → ℤ)
    (le : ∀ i ∈ I, n i ≤ N)
    (eq : ∀ i ∈ I, 3^(r i)*v i+d i = 2^(n i)*a i)
    (obs : (2:ℤ)^m ∣ ∑ i ∈ I, 3^(h i)*a i) :
    (2:ℤ)^(N+m) ∣
       (∑ i ∈ I, 2^(N-n i)*3^(h i+r i)*v i) +
        ∑ i ∈ I, 2^(N-n i)*3^(h i)*d i := by
  rw [← sum_add_distrib]
  have he : (∑ i ∈ I, (2^(N-n i)*3^(h i+r i)*v i +
                    2^(N-n i)*3^(h i)*d i)) =
                 2^N * ∑ i ∈ I, 3^(h i)*a i := by
    rw [mul_sum]
    apply sum_congr rfl
    intro i hi
    have hp : (2:ℤ)^(N-n i)*2^(n i) = 2^N := by
      rw [← pow_add, Nat.sub_add_cancel (le i hi)]
    rw [pow_add, ← hp]
    linear_combination 2^(N-n i)*3^(h i) * eq i hi
  rw [he, pow_add]
  exact mul_dvd_mul_left _ obs

private theorem no_small (b : ℕ) (z : ℤ) (nz : z ≠ 0)
    (lo : -(3^b) < z) (hi : z < 3^b) : ¬ (3:ℤ)^b ∣ z := by
  rintro ⟨t, rfl⟩
  have pos : (0:ℤ) < 3^b := by positivity
  rcases lt_trichotomy t 0 with ht|ht|ht
  · have e := mul_le_mul_of_nonneg_left (show t ≤ -1 by omega) pos.le
    linarith only [e,lo]
  · exact nz (by rw [ht,mul_zero])
  · have e := mul_le_mul_of_nonneg_left (show 1 ≤ t by omega) pos.le
    linarith only [e,hi]

/-- Separate the first nonzero coefficient in any proposed relation.
z already includes that coefficient. Later terms, including the high
ternary term, are divisible by the full next power. -/
theorem first (I : Finset ι) (s h b : ℕ) (z : ℤ) (t : ι → ℤ)
    (nz : z ≠ 0) (lo : -(3^b) < z) (hi : z < 3^b)
    (later : ∀ i ∈ I, (3:ℤ)^(h+b) ∣ t i) :
    2^s * 3^h * z + (∑ i ∈ I, t i) ≠ 0 := by
  intro e
  have dvd : (3:ℤ)^(h+b) ∣ ∑ i ∈ I, t i := Finset.dvd_sum later
  have h1 : (3:ℤ)^h * 3^b ∣ 3^h * (2^s*z) := by
    rw [← pow_add, show (3:ℤ)^h*(2^s*z) = -(∑ i ∈ I, t i) by linarith]
    exact dvd_neg.mpr dvd
  have h2 : (3:ℤ)^b ∣ 2^s*z := (mul_dvd_mul_iff_left (by positivity : (3:ℤ)^h ≠ 0)).mp h1
  have hc : IsCoprime (3:ℤ) 2 := ⟨1,-1,by decide⟩
  have hp : IsCoprime ((3:ℤ)^b) (2^s) := hc.pow
  exact no_small b z nz lo hi (hp.dvd_of_dvd_mul_left h2)

#print axioms clear_depths
#print axioms first
end JointTransfers
