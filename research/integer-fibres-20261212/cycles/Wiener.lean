import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
Local moment certificates for the two-grade calendar Fourier estimate.
The lift moments are supplied as hypotheses.  The companion text applies
the root-of-unity filter to derive them from the counts checked below.
-/
namespace Boreal.Wiener

open Finset

lemma bin_poly (t : ℝ) (ht : 0 ≤ t) :
    108*t ≤ 44 + 75*t^2 - 12*t^4 + t^6 := by
  have E : 44 + 75*t^2 - 12*t^4 + t^6 - 108*t =
      (t-2)^2 * (t-1)^2 * (t^2+6*t+11) := by ring
  exact sub_nonneg.mp (E.symm ▸ (by positivity :
      0 ≤ (t-2)^2 * (t-1)^2 * (t^2+6*t+11)))

lemma tri_poly (t : ℝ) (ht : 0 ≤ t) :
    1802240*t ≤ 940775 + 968496*t^2 - 88832*t^4 + 4096*t^6 := by
  have E : 940775 + 968496*t^2 - 88832*t^4 + 4096*t^6 - 1802240*t =
      (4*t-11)^2 * (4*t-5)^2 * (16*t^2+128*t+311) := by ring
  exact sub_nonneg.mp (E.symm ▸ (by positivity :
      0 ≤ (4*t-11)^2 * (4*t-5)^2 * (16*t^2+128*t+311)))

lemma bin_average (x : ℕ → ℝ) (hx : ∀ i, 0 ≤ x i)
    (h2 : ∑ i ∈ range 3, (x i)^2 = 3*2)
    (h4 : ∑ i ∈ range 3, (x i)^4 = 3*6)
    (h6 : ∑ i ∈ range 3, (x i)^6 ≤ 3*22) :
    3 * ∑ i ∈ range 3, x i ≤ 4*3 := by
  have H := sum_le_sum (s := range 3) (fun i _ => bin_poly (x i) (hx i))
  simp only [sum_add_distrib, sum_sub_distrib, ← mul_sum, sum_const, card_range,
    nsmul_eq_mul] at H
  norm_num at H
  linarith

lemma tri_average (x : ℕ → ℝ) (hx : ∀ i, 0 ≤ x i)
    (h2 : ∑ i ∈ range 9, (x i)^2 = 9*3)
    (h4 : ∑ i ∈ range 9, (x i)^4 = 9*15)
    (h6 : ∑ i ∈ range 9, (x i)^6 ≤ 9*101) :
    8 * ∑ i ∈ range 9, x i ≤ 13*9 := by
  have H := sum_le_sum (s := range 9) (fun i _ => tri_poly (x i) (hx i))
  simp only [sum_add_distrib, sum_sub_distrib, ← mul_sum, sum_const, card_range,
    nsmul_eq_mul] at H
  norm_num at H
  linarith

def digits (D : List ℕ) : ℕ → List ℕ
  | 0 => [0]
  | k+1 => D.flatMap fun i => (digits D k).map (fun x => x+i)

def diffs (D : List ℕ) (k : ℕ) : List (ℕ × ℕ) :=
  (digits D k).flatMap fun x => (digits D k).map (fun y => (x,y))

def count (D : List ℕ) (p k : ℕ) : ℕ :=
  ((diffs D k).filter (fun (x,y) => x%p == y%p)).length

def exactCount (D : List ℕ) (k : ℕ) : ℕ :=
  ((diffs D k).filter (fun (x,y) => x == y)).length

set_option maxRecDepth 6000 in
set_option maxHeartbeats 800000 in
theorem counts :
    count [0,1] 3 1 = 2 ∧ count [0,1] 3 2 = 6 ∧ count [0,1] 3 3 = 22 ∧
    exactCount [0,1] 1 = 2 ∧ exactCount [0,1] 2 = 6 ∧
    count [0,2,5] 9 1 = 3 ∧ count [0,2,5] 9 2 = 15 ∧
    count [0,2,5] 9 3 = 101 ∧
    exactCount [0,2,5] 1 = 3 ∧ exactCount [0,2,5] 2 = 15 := by
  decide +kernel

theorem logs :
    2^15849 < (3:ℕ)^10000 ∧ (3:ℕ)^10000 < 2^15850 ∧
    (13:ℕ)^10000 < 2^37005 := by
  decide +kernel

#print axioms counts
#print axioms logs
#print axioms bin_average
#print axioms tri_average

end Boreal.Wiener
