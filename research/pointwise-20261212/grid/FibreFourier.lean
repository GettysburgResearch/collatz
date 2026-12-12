import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Finite comparisons for FIBRE_FOURIER and FIBRE_SUMS.
The defect identity uses incoming edges, while the terminal
weight equation uses outgoing edges.
-/

namespace Collatz.FibreFourier
open Finset

section Green
variable {V : Type*} [Fintype V] [DecidableEq V]

def defect (P : V → V → ℝ) (f : V → ℝ) (i : V) : ℝ :=
  f i - ∑ j, P j i * f j

/-- Weighted summation across a cut of either orientation.
Use real and imaginary parts separately for a complex test. -/
theorem cut_identity (P : V → V → ℝ) (f b K : V → ℝ) (o : V)
    (green : ∀ i, K i = (if i = o then 1 else 0) + ∑ j, P i j * K j) :
    (∑ i, b i * K i * defect P f i) =
      b o * f o + ∑ i, ∑ j, f i * P i j * K j * (b i - b j) := by
  have first :
      (∑ i, b i * K i * f i) =
        b o * f o + ∑ i, ∑ j, f i * P i j * K j * b i := by
    calc
      _ = ∑ i, ((if i = o then b i * f i else 0) +
          ∑ j, f i * P i j * K j * b i) := by
            apply sum_congr rfl
            intro i _
            have rearrange :
                (∑ j, f i * P i j * K j * b i) =
                    (∑ j, P i j * K j) * (f i * b i) := by
              rw [sum_mul]
              exact sum_congr rfl fun j _ => by ring
            rw [rearrange, green i]
            split <;> ring
      _ = _ := by simp [sum_add_distrib]
  unfold defect
  simp only [mul_sub, sum_sub_distrib, mul_sum]
  rw [first, sum_comm (f := fun i j => b i * K i * (P j i * f j))]
  rw [add_sub_assoc]
  congr 1
  congr 1
  exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by ring

/-- The terminal cell is outside the low side. Only a unit
band can contribute even with both positive and negative steps. -/
theorem boundary_bound (P : V → V → ℝ) (f K height : V → ℝ) (o : V) (D : ℝ)
    (green : ∀ i, K i = (if i = o then 1 else 0) + ∑ j, P i j * K j)
    (pk : ∀ i, 0 ≤ K i) (pp : ∀ i j, 0 ≤ P i j)
    (step : ∀ i j, P i j ≠ 0 → |height i - height j| ≤ 1)
    (hout : D ≤ height o) :
    |∑ i, (if height i < D then (1:ℝ) else 0) * K i * defect P f i| ≤
      ∑ i, if |height i - D| ≤ 1 then |f i| * K i else 0 := by
  let b : V → ℝ := fun i => if height i < D then 1 else 0
  have bo : b o = 0 := by simp [b, not_lt.mpr hout]
  change |∑ i, b i * K i * defect P f i| ≤ _
  rw [cut_identity P f b K o green, bo, zero_mul, zero_add]
  refine (abs_sum_le_sum_abs _ _).trans ?_
  apply sum_le_sum
  intro i _
  split
  · have hK : (∑ j, P i j * K j) ≤ K i := by
      have h : (0:ℝ) ≤ if i = o then 1 else 0 := by split <;> simp
      linarith only [green i, h]
    apply le_trans _ (mul_le_mul_of_nonneg_left hK (abs_nonneg (f i)))
    rw [mul_sum]
    refine (abs_sum_le_sum_abs _ _).trans ?_
    apply sum_le_sum
    intro j _
    have hb : |b i - b j| ≤ 1 := by
      unfold b
      split <;> split <;> simp
    rw [abs_mul, abs_mul, abs_mul, abs_of_nonneg (pp i j), abs_of_nonneg (pk j)]
    rw [← mul_assoc]
    exact mul_le_of_le_one_right
      (mul_nonneg (mul_nonneg (abs_nonneg _) (pp i j)) (pk j)) hb
  · rename_i hn
    have hz (j : V) : f i * P i j * K j * (b i - b j) = 0 := by
      by_cases h : P i j = 0
      · simp [h]
      have hs := abs_le.mp (step i j h)
      have he : b i = b j := by
        unfold b
        split <;> split
        · rfl
        · exact (hn (abs_le.mpr (by constructor <;> linarith [hs.1, hs.2]))).elim
        · exact (hn (abs_le.mpr (by constructor <;> linarith [hs.1, hs.2]))).elim
        · rfl
      simp [he]
    simp [hz]

end Green

/-- At date r a shift divisible by 2^r leaves the grade fixed
and changes an affine endpoint by the same amount on an entire
class of equal grades. -/
theorem affine_translate (x z b y y' : ℤ) (r p : ℕ)
    (a : 2^r * y = 3^p * x + b)
    (a' : 2^r * y' = 3^p * (x + 2^r * z) + b) :
    y' = y + 3^p * z := by
  apply mul_left_cancel₀ (show (2:ℤ)^r ≠ 0 by positivity)
  rw [a', mul_add (2^r), a]
  ring

/-- Long suffixes pass automatically in the central range. -/
theorem suffix (s r h q t : ℕ) (ht : 0 < t) (hr : 8*r ≤ t)
    (hs : t ≤ s+r) (hh : h ≤ q) (hq : 100*q ≤ 54*t) :
    35*h < 22*s := by omega

/-- Retain a local cancellation weight when conditioning the
count-fusion failure on the first block. -/
theorem retain_score {A B : Type*} [Fintype A] [Fintype B]
    (d : A → ℝ) (p : A → B → ℝ) (K L : ℝ)
    (hd : ∀ a, 0 ≤ d a) (hl : 0 ≤ L)
    (score : ∑ a, d a ≤ K) (failure : ∀ a, ∑ b, p a b ≤ L) :
    (∑ a, ∑ b, d a * p a b) ≤ K * L := by
  refine le_trans ?_ (mul_le_mul_of_nonneg_right score hl)
  rw [sum_mul]
  apply sum_le_sum
  intro a _
  rw [← mul_sum]
  exact mul_le_mul_of_nonneg_left (failure a) (hd a)

end Collatz.FibreFourier

#print axioms Collatz.FibreFourier.cut_identity
#print axioms Collatz.FibreFourier.boundary_bound
#print axioms Collatz.FibreFourier.affine_translate
#print axioms Collatz.FibreFourier.suffix
#print axioms Collatz.FibreFourier.retain_score
