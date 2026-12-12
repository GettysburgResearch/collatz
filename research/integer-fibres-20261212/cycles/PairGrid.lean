import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Finite estimates and grid identities for PAIR_GRID. -/
namespace Collatz.PairGrid

open Finset

variable {ι κ K : Type*} [CommRing K]

/-- An array evaluated on a grid of translates only tests its row
and column sums. Evaluate first in ℤ and then reduce modulo p. -/
theorem translates (s : Finset ι) (t : Finset κ)
    (a : ι → κ → K) (x : ι → K) (v : κ → K) :
    (∑ i ∈ s, ∑ j ∈ t, a i j * (x i + v j)) =
    (∑ i ∈ s, (∑ j ∈ t, a i j) * x i) +
      ∑ j ∈ t, (∑ i ∈ s, a i j) * v j := by
  simp only [mul_add, sum_add_distrib, sum_mul]
  rw [sum_comm (s := s) (t := t) (f := fun i j => a i j * v j)]

/-- The paired array contains the same displacement h in every row. -/
theorem paired (s : Finset ι) (t : Finset κ)
    (a b y : ι → κ → K) (h : κ → K) :
    (∑ i ∈ s, ∑ j ∈ t, (a i j * y i j + b i j * (y i j + h j))) =
    (∑ i ∈ s, ∑ j ∈ t, (a i j + b i j) * y i j) +
      ∑ j ∈ t, (∑ i ∈ s, b i j) * h j := by
  simp only [mul_add,add_mul, sum_add_distrib, sum_mul, ← add_assoc]
  rw [sum_comm (s := s) (t := t) (f := fun i j => b i j * h j)]

theorem forced_zero (s : Finset ι) (t : Finset κ)
    (a b y : ι → κ → K) (h : κ → K)
    (hc : ∀ i ∈ s, ∀ j ∈ t, a i j + b i j = 0)
    (hd : ∀ j ∈ t, ∑ i ∈ s, b i j = 0) :
    (∑ i ∈ s, ∑ j ∈ t, (a i j * y i j + b i j * (y i j + h j))) = 0 := by
  rw [paired]
  have h1 (i) (hi : i ∈ s) : (∑ j ∈ t, (a i j + b i j) * y i j) = 0 :=
    sum_eq_zero fun j hj => by rw [hc i hi j hj,zero_mul]
  have h2 (j) (hj : j ∈ t) : (∑ i ∈ s, b i j) * h j = 0 := by
    rw [hd j hj,zero_mul]
  rw [sum_eq_zero h1, sum_eq_zero h2, add_zero]

/-- Once the remaining coefficient is separated from zero and the
labels are spaced, at most one candidate can fail a small-value test. -/
theorem at_most_one (u x y z w c G L D E : ℝ)
    (hu : L ≤ |u|) (hg : 0 ≤ G) (hxy : G ≤ |x-y|)
    (hz : |z-(u*x+c)| ≤ E) (hw : |w-(u*y+c)| ≤ E)
    (gap : 2*(D+E) < L*G) : ¬ (|z| ≤ D ∧ |w| ≤ D) := by
  rintro ⟨h1,h2⟩
  have h3 := mul_le_mul hu hxy hg (abs_nonneg _)
  rw [← abs_mul, mul_sub] at h3
  obtain ⟨_,_⟩ := abs_le.mp h1
  obtain ⟨_,_⟩ := abs_le.mp h2
  obtain ⟨_,_⟩ := abs_le.mp hz
  obtain ⟨_,_⟩ := abs_le.mp hw
  have h4 : |u*x-u*y| ≤ 2*(D+E) := abs_le.mpr ⟨by linarith, by linarith⟩
  linarith

/-- Quadratic growth from a one-sided lower bound for increments.
The analytic proof applies the bound after orienting each monotone piece. -/
theorem one_side (F : ℕ → ℝ) (n : ℕ) (c y e : ℝ)
    (h : ∀ i < n, c * (2*(i:ℝ)+1) ≤ F (i+1) - F i)
    (h0 : |F 0-y| ≤ e) (hn : |F n-y| ≤ e) :
    c * (n:ℝ)^2 ≤ 2*e := by
  have aux (m : ℕ) (hm : m ≤ n) : c*(m:ℝ)^2 ≤ F m - F 0 := by
    induction m with
    | zero => simp
    | succ m ih =>
      push_cast
      linarith [ih (by omega), h m hm]
  obtain ⟨_,_⟩ := abs_le.mp h0
  obtain ⟨_,_⟩ := abs_le.mp hn
  linarith [aux n le_rfl]

theorem rates (v : ℚ) (h : v ≤ 30001/10000) :
    8/3*(998/1000-2/100) - 8528/10000*v - 2/100 >
      29/1000 ∧
    8/3*(998/1000-2/100) - 8528/10000*v - 2/100 >
      29/1000 + (3-v)/2 := by
  constructor <;> linarith

#print axioms translates
#print axioms paired
#print axioms forced_zero
#print axioms at_most_one
#print axioms one_side
#print axioms rates

end Collatz.PairGrid
