import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Finite interpolation and simultaneous fibre selection for ALL_SIX. -/
namespace Collatz.AllSix

open Finset

variable {ι κ K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- A six-factor inequality when the inputs are squared magnitudes. -/
theorem young3 (a b c : K) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) :
    3*a*b*c ≤ a^3 + b^3 + c^3 := by
  have h := mul_nonneg (add_nonneg (add_nonneg ha hb) hc)
    (add_nonneg (add_nonneg (sq_nonneg (a-b)) (sq_nonneg (b-c))) (sq_nonneg (c-a)))
  linarith

/-- One twist with sixth moment at most u³T already saves a factor u.
This is a finite weighted version of the Hölder step. -/
theorem one_twist (s : Finset ι) (w a b c : ι → K) (T u : K) (hu : 0 < u)
    (hw : ∀ i ∈ s, 0 ≤ w i)
    (ha : ∀ i ∈ s, 0 ≤ a i) (hb : ∀ i ∈ s, 0 ≤ b i) (hc : ∀ i ∈ s, 0 ≤ c i)
    (hA : ∑ i ∈ s, w i * a i ^ 3 ≤ u^3*T)
    (hB : ∑ i ∈ s, w i * b i ^ 3 ≤ T)
    (hC : ∑ i ∈ s, w i * c i ^ 3 ≤ T) :
    ∑ i ∈ s, w i * (a i * b i * c i) ≤ u*T := by
  have aux (i) (hi : i ∈ s) : 3*u^2 * (w i * (a i * b i * c i)) ≤
      w i * a i^3 + u^3 * (w i * b i^3) + u^3 * (w i * c i^3) := by
    have := mul_le_mul_of_nonneg_left
      (young3 (a i) (u*b i) (u*c i) (ha i hi)
        (mul_nonneg hu.le (hb i hi)) (mul_nonneg hu.le (hc i hi))) (hw i hi)
    linarith only [this]
  have hs := sum_le_sum aux
  rw [sum_add_distrib, sum_add_distrib, ← mul_sum, ← mul_sum, ← mul_sum] at hs
  have h3 : 0 ≤ u^3 := pow_nonneg hu.le _
  apply le_of_mul_le_mul_left _ (mul_pos (show 0 < (3:K) by norm_num) (pow_pos hu 2))
  linarith only [hs,hA,mul_le_mul_of_nonneg_left hB h3,mul_le_mul_of_nonneg_left hC h3]

/-- The linear-projection test with two distinct coefficients.
Only the two fourth-by-second products are needed. -/
theorem two_twists (s : Finset ι) (w a b c : ι → K) (T : K)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hb : ∀ i ∈ s, 0 ≤ b i)
    (hA : ∑ i ∈ s, w i * (a i ^ 2 * b i) ≤ T)
    (hC : ∑ i ∈ s, w i * (c i ^ 2 * b i) ≤ T) :
    ∑ i ∈ s, w i * (a i * b i * c i) ≤ T := by
  have aux (i) (hi : i ∈ s) : 2*(w i * (a i * b i * c i)) ≤
      w i * (a i^2 * b i) + w i * (c i^2 * b i) := by
    linarith only [mul_nonneg (mul_nonneg (hw i hi) (hb i hi)) (sq_nonneg (a i - c i))]
  have hs := sum_le_sum aux
  rw [sum_add_distrib, ← mul_sum] at hs
  linarith

/-- Average ratios using the square of the fibre multiplicity as weight.
The conclusion concerns one fibre simultaneously for all tests. -/
theorem one_fibre (s : Finset ι) (t : Finset κ) (n : ι → K) (B : ι → κ → K)
    (u : K) (hs : s.Nonempty)
    (hn : ∀ i ∈ s, 0 < n i)
    (hB : ∀ i ∈ s, ∀ j ∈ t, 0 ≤ B i j)
    (h : ∀ j ∈ t, ∑ i ∈ s, B i j ≤ u * ∑ i ∈ s, n i ^ 2) :
    ∃ i ∈ s, ∀ j ∈ t, B i j / n i ^ 2 ≤ (t.card : K) * u := by
  have hs' : ∑ i ∈ s, ∑ j ∈ t, B i j ≤
      ∑ i ∈ s, ((t.card : K) * u) * n i ^ 2 := by
    rw [sum_comm, ← mul_sum, mul_assoc]
    simpa [nsmul_eq_mul] using
      (sum_le_sum (s := t) (fun j hj => h j hj))
  obtain ⟨i, hi, hs''⟩ := exists_le_of_sum_le hs hs'
  refine ⟨i, hi, ?_⟩
  intro j hj
  apply (div_le_iff₀ (pow_pos (hn i hi) 2)).mpr
  exact (single_le_sum (hB i hi) hj).trans hs''

#print axioms young3
#print axioms one_twist
#print axioms two_twists
#print axioms one_fibre
end Collatz.AllSix
