import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Int.ModEq

/-! Finite bounds for recording a bounded-variation correction on a set
of runs, and the endpoint divisibility used to localize the height. -/

namespace Collatz.RunRecord

def variation (F : ℕ → ℝ) (n : ℕ) : ℝ :=
  ∑ i ∈ Finset.range n, |F (i+1)-F i|

def activeVariation (a : ℕ → Bool) (F : ℕ → ℝ) (n : ℕ) : ℝ :=
  ∑ i ∈ Finset.range n, if a i then |F (i+1)-F i| else 0

def changes {α : Type} [DecidableEq α] (F : ℕ → α) (n : ℕ) : ℝ :=
  ∑ i ∈ Finset.range n, if F (i+1) = F i then (0:ℝ) else 1

/-- At a change the new recorded value has error at most half the
mesh. If not entering a new run, the old value had become inadequate. -/
structure Records (a : ℕ → Bool) (F R : ℕ → ℝ) (m : ℝ) (n : ℕ) : Prop where
  pos : 0 < m
  approx : ∀ i ≤ n, a i = true → |F i-R i| ≤ m
  step : ∀ i < n, R (i+1) ≠ R i →
    a (i+1) = true ∧ |F (i+1)-R (i+1)| ≤ m/2 ∧
      (a i = true → m ≤ |F (i+1)-R i|)

theorem bound_changes (a : ℕ → Bool) (F R : ℕ → ℝ) (m : ℝ) (n : ℕ)
    (h : Records a F R m n) :
    (m/2)*changes R n ≤ activeVariation a F n + m*changes a n + m := by
  let P (i : ℕ) := if a i then |F i-R i| else (0:ℝ)
  have start : P 0 ≤ m := by
    unfold P
    split
    next ha => exact h.approx 0 (Nat.zero_le _) ha
    next => exact h.pos.le
  have finish : 0 ≤ P n := by
    unfold P
    split
    · exact abs_nonneg _
    · exact le_rfl
  have hh : (m/2)*changes R n + (P n-P 0) ≤
      activeVariation a F n + m*changes a n := by
    unfold changes activeVariation
    rw [Finset.mul_sum, ← Finset.sum_range_sub P n, ← Finset.sum_add_distrib,
      Finset.mul_sum, ← Finset.sum_add_distrib]
    apply Finset.sum_le_sum
    intro i hi
    have hin := Finset.mem_range.mp hi
    have tri := abs_sub_le (F (i+1)) (F i) (R i)
    have hp := h.pos
    by_cases hR : R (i+1) = R i
    · cases ha : a i <;> cases hb : a (i+1) <;>
        simp [P, ha, hb, hR]
      all_goals first
        | simpa only [hR] using h.approx (i+1) hin hb
        | linarith only [abs_nonneg (F i-R i), abs_nonneg (F (i+1)-F i), hp, tri]
    · obtain ⟨hb, hnew, hold⟩ := h.step _ hin hR
      cases ha : a i
      · simp [P, ha, hb, hR]
        linarith only [hnew]
      · simp [P, ha, hb, hR]
        linarith only [hnew, hold ha, tri]
  linarith only [start, finish, hh]

theorem bound_variation (a : ℕ → Bool) (F R : ℕ → ℝ) (m : ℝ) (n : ℕ)
    (h : Records a F R m n) :
    variation R n ≤ variation F n + m*changes R n + |F 0-R 0| := by
  let D (i : ℕ) := |F i-R i|
  have hh : variation R n + (D n-D 0) ≤ variation F n + m*changes R n := by
    unfold changes variation
    rw [← Finset.sum_range_sub D n, ← Finset.sum_add_distrib,
      Finset.mul_sum, ← Finset.sum_add_distrib]
    apply Finset.sum_le_sum
    intro i hi
    have hin := Finset.mem_range.mp hi
    have tri := abs_sub_le (F (i+1)) (F i) (R i)
    by_cases hR : R (i+1) = R i
    · simp [D, hR]
      linarith only [tri]
    · have hnew := (h.step _ hin hR).2.1
      have tri' := abs_sub_le (R (i+1)) (F (i+1)) (R i)
      rw [abs_sub_comm (R (i+1)) (F (i+1))] at tri'
      simp [D, hR]
      linarith only [hnew, tri, tri']
  unfold D at hh
  linarith only [hh, abs_nonneg (F n-R n)]

theorem homogeneous_dvd (b l : ℕ) (x y : ℤ)
    (h : (2:ℤ)^b*y = 3^l*x) : (2:ℤ)^b ∣ x := by
  have hmod : (3:ℤ)^l*0 ≡ 3^l*x [ZMOD (2:ℤ)^b] := by
    rw [Int.modEq_iff_dvd, mul_zero, sub_zero, ← h]
    exact dvd_mul_right _ _
  have hcop : ((2:ℤ)^b).gcd (3^l) = 1 := by
    rw [Int.gcd_eq_natAbs_gcd_natAbs, Int.natAbs_pow, Int.natAbs_pow]
    exact ((by decide : Nat.Coprime 2 3).pow_left b).pow_right l
  have hm := Int.ModEq.cancel_left_div_gcd
    (pow_pos (by decide : (0:ℤ) < 2) b) hmod
  rw [hcop, Nat.cast_one, Int.ediv_one, Int.modEq_iff_dvd, sub_zero] at hm
  exact hm

#print axioms bound_changes
#print axioms bound_variation
#print axioms homogeneous_dvd

end Collatz.RunRecord
