import Mathlib.Analysis.Convex.SpecificFunctions.Basic
import Mathlib.Analysis.Convex.Jensen
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-! The finite product estimate in ENDPOINT.md. The frequency separation
and the input on the first moments are separate written arguments. -/

namespace Collatz.Endpoint

theorem log_lower (x : ℝ) (hx : -(1/2 : ℝ) ≤ x) :
    x - x^2 ≤ Real.log (1 + x) := by
  by_cases hz : 0 ≤ x
  · have hp : 0 < 1 + x := by linarith
    refine le_trans ?_ (Real.one_sub_inv_le_log_of_pos hp)
    apply le_of_mul_le_mul_left _ hp
    rw [mul_sub (1+x) 1, mul_inv_cancel₀ hp.ne']
    linarith only [mul_nonneg (sq_nonneg x) hz]
  let f (t : ℝ) := Real.log (1+t) - (t - t^2)
  let A := Set.Icc (-(1/2 : ℝ)) 0
  have hd (t : ℝ) (ht : t ∈ A) :
      HasDerivAt f (1 / (1+t) - (1 - 2*t)) t := by
    have ht' : 0 < 1 + t := by linarith only [ht.1]
    have h := (((hasDerivAt_id' t).const_add 1).log ht'.ne').sub
      ((hasDerivAt_id' t).sub ((hasDerivAt_id' t).pow 2))
    simpa [f, Pi.pow_def, Pi.sub_def] using h
  have anti : AntitoneOn f A := by
    refine antitoneOn_of_deriv_nonpos (convex_Icc _ _)
      (fun t ht => (hd t ht).continuousAt.continuousWithinAt)
      (fun t ht => (hd t (interior_subset ht)).differentiableAt.differentiableWithinAt) ?_
    intro t hint
    have ht : t ∈ A := interior_subset hint
    have ht' : 0 < 1 + t := by linarith only [ht.1]
    rw [(hd t ht).deriv, sub_nonpos]
    apply (div_le_iff₀ ht').mpr
    linarith only [mul_nonpos_of_nonpos_of_nonneg ht.2 (show 0 ≤ 1 + 2*t by
      linarith only [ht.1])]
  have hh := anti (show x ∈ A from ⟨hx, le_of_not_ge hz⟩)
      (show (0 : ℝ) ∈ A from ⟨by norm_num, le_rfl⟩) (le_of_not_ge hz)
  simpa [f] using hh

def digit (d : Fin 3) : ℝ := if d = 0 then 0 else if d = 1 then 1 else -1

noncomputable def coeff (r : ℝ) (d : Fin 3) : ℝ := if d = 0 then 1 else r / 2

lemma single_factor (x r : ℝ) :
    ((1 + r * Real.cos x : ℝ) : ℂ) =
      ∑ d : Fin 3, (coeff r d : ℂ) * Complex.exp (↑(digit d * x) * Complex.I) := by
  rw [Fin.sum_univ_three]
  simp [digit, coeff, Complex.exp_mul_I]
  rw [← neg_mul, Complex.exp_mul_I, Complex.cos_neg, Complex.sin_neg]
  ring

theorem expand {n : ℕ} (x : Fin n → ℝ) (r : ℝ) :
    (∏ i, (1 + r * Real.cos (x i))) =
      ∑ d : Fin n → Fin 3, (∏ i, coeff r (d i)) *
        Real.cos (∑ i, digit (d i) * x i) := by
  have h : ((∏ i, (1 + r * Real.cos (x i)) : ℝ) : ℂ) =
      ∑ d : Fin n → Fin 3, ((∏ i, coeff r (d i) : ℝ) : ℂ) *
        Complex.exp (↑(∑ i, digit (d i) * x i) * Complex.I) := by
    rw [Complex.ofReal_prod]
    simp_rw [single_factor]
    rw [Fintype.prod_sum (fun i d =>
      (coeff r d : ℂ) * Complex.exp (↑(digit d * x i) * Complex.I))]
    apply Finset.sum_congr rfl
    intro d _
    rw [Finset.prod_mul_distrib, Complex.ofReal_prod, Complex.ofReal_sum,
      Finset.sum_mul, Complex.exp_sum]
  simpa only [Complex.ofReal_re, Complex.re_sum, Complex.re_ofReal_mul,
      Complex.exp_ofReal_mul_I_re] using congrArg Complex.re h

/-- A finite version, allowing arbitrary real arrays of phases in radians.
The application uses a probability law with nonnegative Fourier coefficients
at all signed sums of the given frequencies. -/
theorem riesz_lower {m n : ℕ} (w : Fin m → ℝ) (x : Fin m → Fin n → ℝ)
    (hw : ∀ j, 0 ≤ w j) (hw' : ∑ j, w j = 1)
    (a : ℝ) (ha : 0 ≤ a) (ha' : a ≤ 1)
    (first : (n : ℝ) * a ≤ ∑ i, ∑ j, w j * Real.cos (x j i))
    (positive : ∀ d : Fin n → Fin 3,
      0 ≤ ∑ j, w j * Real.cos (∑ i, digit (d i) * x j i)) :
    Real.exp ((n : ℝ) * a^2 / 4) ≤
      ∑ d : Fin n → Fin 3, ∑ j, w j * Real.cos (∑ i, digit (d i) * x j i) := by
  let r := a / 2
  let P (j : Fin m) := ∏ i, (1 + r * Real.cos (x j i))
  have hr : 0 ≤ r := by unfold r; linarith only [ha]
  have hr' : r ≤ 1/2 := by unfold r; linarith only [ha']
  have bound (j : Fin m) (i : Fin n) : |r * Real.cos (x j i)| ≤ r := by
    rw [abs_mul, abs_of_nonneg hr]
    exact mul_le_of_le_one_right hr (Real.abs_cos_le_one _)
  have pos (j : Fin m) (i : Fin n) : 0 < 1 + r * Real.cos (x j i) := by
    linarith only [(abs_le.mp (bound j i)).1, hr']
  have posP (j : Fin m) : 0 < P j := Finset.prod_pos (fun i _ => pos j i)
  have hlog (j : Fin m) :
      r * (∑ i, Real.cos (x j i)) - (n : ℝ) * r^2 ≤ Real.log (P j) := by
    unfold P
    rw [Real.log_prod (fun i _ => (pos j i).ne')]
    calc
      _ = ∑ i, (r * Real.cos (x j i) - r^2) := by
        simp [Finset.sum_sub_distrib, Finset.mul_sum]
      _ ≤ _ := by
        refine Finset.sum_le_sum (fun i _ => ?_)
        have hh := abs_le.mp (bound j i)
        refine le_trans ?_ (log_lower _ (by linarith only [hh.1, hr']))
        exact sub_le_sub_left (sq_le_sq' hh.1 hh.2) _
  have mean :
      (n : ℝ) * a^2 / 4 ≤ ∑ j, w j * Real.log (P j) := by
    calc
      _ = r * ((n : ℝ) * a) - (n : ℝ) * r^2 := by unfold r; ring
      _ ≤ r * (∑ i, ∑ j, w j * Real.cos (x j i)) - (n : ℝ) * r^2 :=
        sub_le_sub (mul_le_mul_of_nonneg_left first hr) le_rfl
      _ = ∑ j, w j * (r * (∑ i, Real.cos (x j i)) - (n : ℝ) * r^2) := by
        rw [Finset.sum_comm]
        simp only [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, hw', one_mul,
          ← Finset.mul_sum, mul_left_comm (w _) r]
      _ ≤ _ := Finset.sum_le_sum (fun j _ => mul_le_mul_of_nonneg_left (hlog j) (hw j))
  have hj : (∑ j, w j * Real.log (P j)) ≤ Real.log (∑ j, w j * P j) := by
    simpa only [smul_eq_mul] using strictConcaveOn_log_Ioi.concaveOn.le_map_sum
      (fun j _ => hw j) hw' (fun j _ => show P j ∈ Set.Ioi 0 from posP j)
  have hp : 0 < ∑ j, w j * P j := by
    obtain ⟨j,hj',hne⟩ := Finset.exists_ne_zero_of_sum_ne_zero
      (show ∑ j, w j ≠ 0 by rw [hw']; exact one_ne_zero)
    exact Finset.sum_pos' (fun j _ => mul_nonneg (hw j) (posP j).le)
      ⟨j,hj',mul_pos (lt_of_le_of_ne (hw j) (Ne.symm hne)) (posP j)⟩
  refine le_trans ((Real.le_log_iff_exp_le hp).mp (le_trans mean hj)) ?_
  unfold P
  simp_rw [expand, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_le_sum (fun d _ => ?_)
  have hcoeff : ∏ i, coeff r (d i) ≤ 1 := by
    refine Finset.prod_le_one₀ (fun i _ => ?_) (fun i _ => ?_)
    · unfold coeff
      split <;> linarith only [hr]
    · unfold coeff
      split <;> linarith only [hr']
  simp_rw [mul_left_comm (w _) (∏ i, coeff r (d i)), ← Finset.mul_sum]
  exact mul_le_of_le_one_left (positive d) hcoeff

#print axioms riesz_lower
end Collatz.Endpoint
