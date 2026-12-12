import Mathlib.Analysis.Complex.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Finite differencing and the cost of its iteration.  This file treats the
time/shift array and the backward recursion.  The Diophantine estimates
producing the shifts and the bounds on the correlations are in ROTATION.md.
-/

namespace OddRotation
open Finset
open scoped ComplexConjugate

variable {ι κ : Type} [Fintype ι] [Fintype κ]

theorem row_identity (z : κ → ℂ) :
    ‖∑ h, z h‖ ^ 2 = ∑ h, ∑ j, (z h * conj (z j)).re := by
  calc
    _ = ((∑ h, z h) * conj (∑ j, z j)).re := by
      rw [Complex.mul_conj, Complex.ofReal_re, Complex.normSq_eq_norm_sq]
    _ = _ := by
      rw [map_sum, Finset.sum_mul, Complex.re_sum]
      simp_rw [Finset.mul_sum, Complex.re_sum]

theorem cauchy (f : ι → ℂ) :
    ‖∑ i, f i‖ ^ 2 ≤ Fintype.card ι * ∑ i, ‖f i‖ ^ 2 := by
  have h := Finset.sum_mul_sq_le_sq_mul_sq univ (fun _ : ι => (1:ℝ)) fun i => ‖f i‖
  have k : ‖∑ i, f i‖ ^ 2 ≤ (∑ i, ‖f i‖) ^ 2 :=
    pow_le_pow_left₀ (norm_nonneg _) (norm_sum_le _ _) 2
  exact k.trans (by simpa using h)

/-- Array version of the shift inequality. Each column has the same total A.
For ordinary zero-padded shifts take ι to be the padded time interval and κ
the shifts. The diagonal contributes a single power of the number of shifts. -/
theorem shift_bound (z : ι → κ → ℂ) (A : ℂ) (B C : ℝ) (hc : 0 ≤ C)
    (sum : ∀ h, (∑ i, z i h) = A)
    (diag : ∀ h, (∑ i, ‖z i h‖^2) ≤ B)
    (off : ∀ h j, h ≠ j → (∑ i, (z i h * conj (z i j)).re) ≤ C) :
    ((Fintype.card κ : ℝ) * ‖A‖)^2 ≤
      Fintype.card ι * ((Fintype.card κ : ℝ)*B + (Fintype.card κ : ℝ)^2*C) := by
  classical
  have h := cauchy (fun i => ∑ j, z i j)
  rw [Finset.sum_comm] at h
  simp only [sum, sum_const, card_univ, nsmul_eq_mul, norm_mul, Complex.norm_natCast] at h
  apply h.trans
  apply mul_le_mul_of_nonneg_left _ (Nat.cast_nonneg _)
  simp_rw [row_identity]
  rw [sum_comm]
  have point (u : κ) : (∑ i, ∑ j, (z i u * conj (z i j)).re)
      ≤ B + (Fintype.card κ : ℝ)*C := by
    rw [sum_comm]
    calc
      _ ≤ ∑ j : κ, ((if u = j then B else 0) + C) := by
        refine sum_le_sum fun j _ => ?_
        by_cases e : u = j
        · subst j
          simp only [ite_true, Complex.mul_conj, Complex.ofReal_re,
            Complex.normSq_eq_norm_sq]
          exact (diag u).trans (le_add_of_nonneg_right hc)
        · simp only [e, ↓reduceIte, zero_add]
          exact off u j e
      _ = _ := by simp [sum_add_distrib]
  exact (sum_le_sum (fun u _ => point u)).trans (by
    rw [sum_const, card_univ, nsmul_eq_mul]
    exact le_of_eq (by ring))

/-- A fixed factor at each squaring does not require a linear loss in
the number of scales. Here r is a proposed bound before the squarings. -/
theorem chain (D : ℕ → ℝ) (r : ℝ) (hr : 0 ≤ r) (m : ℕ)
    (step : ∀ j < m, D j ^ 2 ≤ D (j+1) + r^(2^(j+1)))
    (last : D m ≤ 2 * r ^ (2^m)) : D 0 ≤ 2 * r := by
  have back : ∀ j, j ≤ m → D j ≤ 2 * r ^ (2^j) := by
    intro j hj
    induction hj using Nat.decreasingInduction with
    | self => exact last
    | of_succ j hj ih =>
      have h := (step j hj).trans (add_le_add_left ih _)
      rw [pow_succ (2:ℕ) j, pow_mul] at h
      have nonneg : 0 ≤ r^(2^j) := pow_nonneg hr _
      nlinarith
  simpa using back 0 (Nat.zero_le m)

end OddRotation

#print axioms OddRotation.shift_bound
#print axioms OddRotation.chain
