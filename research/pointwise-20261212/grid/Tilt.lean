import Mathlib.Analysis.MeanInequalities
import Mathlib.Analysis.Convex.Jensen
import Mathlib.Analysis.Convex.SpecificFunctions.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! Finite identities for the sharp positive fixed-density construction. -/
namespace Tilt
open Finset
noncomputable section
variable {ι κ : Type*}

/-- The loss from normalizing a cylinder by the true product C. -/
theorem cost {C W s a : ℝ} (hc : 0 < C) (hw : 0 ≤ W) :
    C^2 * (W / C^s)^a = C^((2:ℝ)-s*a) * W^a := by
  rw [Real.div_rpow hw (Real.rpow_pos_of_pos hc s).le,
    ← Real.rpow_mul hc.le, Real.rpow_sub hc, Real.rpow_two]
  ring

/-- The two terminal cylinder moments control the overlap at a random word. -/
theorem mixture (I : Finset ι) (U V : ι → ℝ)
    {q r a b A B : ℝ} (hu : ∀ i ∈ I, 0 ≤ U i) (hv : ∀ i ∈ I, 0 ≤ V i)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hs : a+b=1)
    (hr : r*a=1) (hA : ∑ i ∈ I, U i ^ r ≤ A)
    (hB : ∑ i ∈ I, V i ^ q ≤ B) :
    ∑ i ∈ I, U i * V i ^ (q*b) ≤ a*A+b*B := by
  calc
    _ ≤ ∑ i ∈ I, (a*U i^r+b*V i^q) := by
      apply sum_le_sum
      intro i hi
      have h := Real.geom_mean_le_arith_mean2_weighted ha hb
        (Real.rpow_nonneg (hu i hi) r) (Real.rpow_nonneg (hv i hi) q) hs
      rw [← Real.rpow_mul (hu i hi), ← Real.rpow_mul (hv i hi), hr, Real.rpow_one] at h
      exact h
    _ ≤ _ := by
      rw [sum_add_distrib, ← mul_sum, ← mul_sum]
      exact add_le_add (mul_le_mul_of_nonneg_left hA ha) (mul_le_mul_of_nonneg_left hB hb)

/-- Two rows have identical grade. The normalized overlap cannot decrease
when the same next gap is appended to the actual word. -/
theorem extend {L C W Z s : ℝ} (hl : 0 < L) (hc : 0 < C)
    (hz : L^s * W ≤ Z) :
    W / C^s ≤ Z / (L*C)^s := by
  rw [Real.mul_rpow hl.le hc.le]
  have hc' := Real.rpow_pos_of_pos hc s
  have hl' := Real.rpow_pos_of_pos hl s
  rw [div_le_div_iff₀ hc' (mul_pos hl' hc')]
  calc
    _ = L^s * W * C^s := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_right hz hc'.le

/-- For a matched pair of length-j cylinders, pullback of the earlier
density is by an isometry. This is the finite permutation average. -/
theorem pullback [Fintype κ] (I : Finset ι)
    (w : ι → ℝ) (f : κ → ℝ) (e : ι → Equiv.Perm κ)
    {p : ℝ} (hp : 1 ≤ p) (hw : ∀ i ∈ I, 0 ≤ w i)
    (hf : ∀ k, 0 ≤ f k) (h : ∑ i ∈ I, w i = 1) :
    (∑ k, (∑ i ∈ I, w i * f (e i k)) ^ p) ≤ ∑ k, f k ^ p := by
  calc
    _ ≤ ∑ k, ∑ i ∈ I, w i * (f (e i k))^p := by
      apply sum_le_sum
      intro k _
      exact (convexOn_rpow hp).map_sum_le (p := fun i => f (e i k)) hw h (fun i _ => hf _)
    _ = _ := by
      rw [sum_comm]
      simp_rw [← mul_sum, fun i => Equiv.sum_comp (e i) (fun k => f k ^ p)]
      rw [← sum_mul, h, one_mul]

theorem off_endpoint {C r p t : ℝ} (hc : 0 < C)
    (h : r*p = 2) : C^(r*t) = C^2 / C^(r*(p-t)) := by
  rw [← Real.rpow_two, ← h, ← Real.rpow_sub hc, show r*p - r*(p-t) = r*t by ring]

#print axioms cost
#print axioms mixture
#print axioms extend
#print axioms pullback
#print axioms off_endpoint
end
end Tilt
