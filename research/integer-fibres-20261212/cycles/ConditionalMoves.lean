import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Basic.Real.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Finite ingredients of ConditionalMoves.md. For interpolation we take the
integer common multiple V as an input. The derivative estimates, rational
approximation, entropy arguments, and asymptotic choices are written.
-/

namespace ConditionalMoves
open Finset

/-- Rounding a divided difference at distinct integer nodes. In the
application each a is the product of the signed gaps from one node. -/
theorem no_rounding {ι : Type*} [Fintype ι] (a y : ι → ℤ) (x : ι → ℝ)
    (V : ℤ) (ε : ℝ) (hv : 0 < V) (ha : ∀ i, a i ≠ 0)
    (hd : ∀ i, a i ∣ V) (he : ∀ i, |x i - y i| ≤ ε)
    (hlo : Fintype.card ι * ε < |∑ i, x i / a i|)
    (hhi : (V:ℝ) * (|∑ i, x i / a i| + Fintype.card ι * ε) < 1) :
    False := by
  have hdiff : |(∑ i, x i / a i) - (∑ i, (y i:ℝ) / a i)| ≤
      Fintype.card ι * ε := by
    rw [← sum_sub_distrib]
    refine (abs_sum_le_sum_abs _ _).trans ?_
    have h (i : ι) : |x i / a i - (y i:ℝ) / a i| ≤ ε := by
      rw [← sub_div, abs_div]
      have h1 : (1:ℝ) ≤ |(a i:ℝ)| := by
        rw [← Int.cast_abs, ← Int.cast_one (R := ℝ)]
        exact Int.cast_le.mpr (Int.one_le_abs (ha i))
      exact (div_le_self (abs_nonneg _) h1).trans (he i)
    simpa using (sum_le_card_nsmul univ _ ε (fun i _ => h i))
  let z : ℤ := ∑ i, (V / a i) * y i
  have hz : (z:ℝ) = V * (∑ i, (y i:ℝ) / a i) := by
    dsimp [z]
    rw [Int.cast_sum, mul_sum]
    apply sum_congr rfl
    intro i _
    have hi : (V:ℝ) = (a i:ℝ) * ((V / a i : ℤ):ℝ) := by
      rw [← Int.cast_mul, Int.mul_ediv_cancel' (hd i)]
    rw [Int.cast_mul, hi, mul_comm (a i:ℝ), mul_assoc,
        mul_div_cancel₀ _ (Int.cast_ne_zero.mpr (ha i))]
  have hv' : (0:ℝ) < V := Int.cast_pos.mpr hv
  by_cases hzero : z = 0
  · have hy : ∑ i, (y i:ℝ) / a i = 0 := by
      rw [hzero, Int.cast_zero] at hz
      exact (mul_eq_zero.mp hz.symm).resolve_left hv'.ne'
    rw [hy, sub_zero] at hdiff
    exact (not_lt_of_ge hdiff) hlo
  · have h1 : (1:ℝ) ≤ |(z:ℝ)| := by
      rw [← Int.cast_abs, ← Int.cast_one (R := ℝ)]
      exact Int.cast_le.mpr (Int.one_le_abs hzero)
    rw [hz, abs_mul, abs_of_pos hv'] at h1
    apply (not_lt_of_ge h1)
    refine lt_of_le_of_lt (mul_le_mul_of_nonneg_left ?_ hv'.le) hhi
    have h := abs_sub_abs_le_abs_sub (∑ i, (y i:ℝ) / a i) (∑ i, x i / a i)
    rw [abs_sub_comm (∑ i, (y i:ℝ) / a i) (∑ i, x i / a i)] at h
    linarith

/-- Common modular observations and the real approximation imply
a simultaneous near-integer test. Here U and U' are the scaled anchor
states, Z and Z' their images and r the rotated exponential. -/
theorem near_integer (U U' Z Z' q N : ℤ) (r E : ℝ)
    (hq : U-U' = N*q) (hd : N ∣ Z-Z') (hn : 0 < N)
    (h : |(Z:ℝ)-r*U| ≤ E) (h' : |(Z':ℝ)-r*U'| ≤ E) :
    ∃ v : ℤ, |r*q-v| ≤ 2*E/N := by
  obtain ⟨v,hv⟩ := hd
  refine ⟨v, ?_⟩
  rw [le_div_iff₀ (Int.cast_pos.mpr hn), ← abs_of_pos (Int.cast_pos.mpr hn : (0:ℝ) < N),
      ← abs_mul]
  have h1 : ((U:ℝ)-U') = N*(q:ℝ) := by
    rw [← Int.cast_sub, hq, Int.cast_mul]
  have h2 : ((Z:ℝ)-Z') = N*(v:ℝ) := by
    rw [← Int.cast_sub, hv, Int.cast_mul]
  have hid : (r*q-v)*(N:ℝ) = ((Z':ℝ)-r*U')-((Z:ℝ)-r*U) := by
    calc
      _ = r*(N*(q:ℝ))-N*(v:ℝ) := by ring
      _ = _ := by rw [← h1, ← h2]; ring
  rw [hid]
  exact (abs_sub _ _).trans (by linarith)

/-- Subtract equal affine iterates and cancel the odd multiplier. -/
theorem divisible (x y u v A D b : ℤ) (n : ℕ)
    (h1 : D*u = A*x+b) (h2 : D*v = A*y+b)
    (hd : (2:ℤ)^n ∣ D) (ha : Int.gcd (2^n) A = 1) :
    (2:ℤ)^n ∣ x-y := by
  apply Int.dvd_of_dvd_mul_right_of_gcd_one _ ha
  have he : A*(x-y)=D*(u-v) := by linarith
  rw [he]
  exact dvd_mul_of_dvd_left hd _

/-- A tuple in E avoiding simultaneous membership in any of the
prescribed exceptional sets. -/
theorem select_tuple {ι α : Type*} [DecidableEq α] (Q : Finset ι) (E : Finset α)
    (R : ι → Finset α) (k d : ℕ) (hr : ∀ i ∈ Q, #(R i) ≤ k)
    (h : #Q * k^d < #E ^ d) :
    ∃ t : Fin d → α, (∀ j, t j ∈ E) ∧ ∀ i ∈ Q, ∃ j, t j ∉ R i := by
  let good := Fintype.piFinset (fun _ : Fin d => E)
  let bad (i : ι) := Fintype.piFinset (fun _ : Fin d => R i)
  have hcard : #(Q.biUnion bad) < #good := by
    apply lt_of_le_of_lt card_biUnion_le
    rw [show #good = #E ^ d from Fintype.card_piFinset_const E d]
    refine lt_of_le_of_lt ?_ h
    have hb (i : ι) (hi : i ∈ Q) : #(bad i) ≤ k ^ d := by
      rw [show #(bad i) = #(R i) ^ d from Fintype.card_piFinset_const (R i) d]
      exact Nat.pow_le_pow_left (hr i hi) d
    simpa using (sum_le_card_nsmul Q _ (k^d) hb)
  obtain ⟨t,ht,hn⟩ := exists_mem_notMem_of_card_lt_card hcard
  refine ⟨t, Fintype.mem_piFinset.mp ht, ?_⟩
  intro i hi
  by_contra! ha
  exact hn (mem_biUnion.mpr ⟨i,hi,Fintype.mem_piFinset.mpr ha⟩)

end ConditionalMoves
