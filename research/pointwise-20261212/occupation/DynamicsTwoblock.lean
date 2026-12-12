import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-!
Finite and one-variable checks in DYNAMICS_TWOBLOCK.md.
q = 13/11, t = 13/9, r = (t-1)/(t+1) = 2/11.
-/
namespace DynamicsTwoblock
noncomputable section

def quad (a b : ℝ) := ((a+b)/2)^2 + (2/11) * ((a-b)/2)^2

theorem bilinear (a b c d : ℝ) :
    ((13*(a*c+b*d) + 9*(a*d+b*c))/44)^2 ≤ quad a b * quad c d := by
  have hs : 0 ≤ (a*d-b*c)^2 := sq_nonneg _
  unfold quad
  linarith

def den (u : ℝ) := 13*u^22 + 18*u^11 + 13

theorem normalize (u : ℝ) : quad (u^11) 1 = den u / 44 := by
  unfold quad den
  ring

def ratioLog (u : ℝ) :=
  22 * Real.log (u^13 + 1) - 13 * Real.log (den u)

def derivVal (u : ℝ) :=
   286*u^10*(9*u^13 - 13*u^11 + 13*u^2 - 9) / ((u^13+1)*den u)

theorem den_pos (u : ℝ) (hu : 1 ≤ u) : 0 < den u := by
  have h : 0 < u := by linarith
  unfold den
  positivity

theorem compare_deriv (u : ℝ) (hu : 1 ≤ u) :
    HasDerivAt ratioLog (derivVal u) u := by
  have hup : 0 < u := by linarith
  have ha : u^13 + 1 ≠ 0 := by positivity
  have hb := (den_pos u hu).ne'
  have ht := hasDerivAt_id' u
  have hd : HasDerivAt den (286*u^21 + 198*u^10) u := by
    have h := (((ht.pow 22).const_mul (13 : ℝ)).add
      ((ht.pow 11).const_mul (18 : ℝ))).add_const 13
    simp only [Pi.pow_apply, Nat.cast_ofNat, show 22-1 = 21 by rfl, show 11-1 = 10 by rfl, mul_one] at h
    rw [show 286*u^21 + 198*u^10 = 13*(22*u^21) + 18*(11*u^10) by ring]
    exact h
  have hn : HasDerivAt (fun u : ℝ => u^13+1) (13*u^12) u := by
    simpa using (ht.pow 13).add_const 1
  have hv := ((hn.log ha).const_mul (22 : ℝ)).sub ((hd.log hb).const_mul (13 : ℝ))
  change HasDerivAt ratioLog
    (22 * (13*u^12 / (u^13+1)) - 13*((286*u^21 + 198*u^10) / den u)) u at hv
  have h : derivVal u =
      22 * (13*u^12 / (u^13+1)) - 13*((286*u^21 + 198*u^10) / den u) := by
    unfold derivVal
    field_simp
    unfold den
    ring
  rw [h]
  exact hv

theorem compare_nonneg (u : ℝ) (hu : 1 ≤ u) : 0 ≤ derivVal u := by
  have hup : 0 < u := by linarith
  have hum : 0 ≤ u-1 := by linarith
  have hd := den_pos u hu
  have h : 9*u^13 - 13*u^11 + 13*u^2 - 9 =
       (u-1)^3*(9*u^10 + 27*u^9 + 41*u^8 + 51*u^7 + 57*u^6 + 59*u^5 +
                 57*u^4 + 51*u^3 + 41*u^2 + 27*u + 9) := by ring
  unfold derivVal
  rw [h]
  positivity

theorem ratio_mono : MonotoneOn ratioLog (Set.Ici 1) := by
  have h : DifferentiableOn ℝ ratioLog (Set.Ici 1) := by
    intro u hu
    exact (compare_deriv u hu).differentiableAt.differentiableWithinAt
  apply monotoneOn_of_deriv_nonneg (convex_Ici (1 : ℝ)) h.continuousOn
    (h.mono interior_subset)
  intro u hu
  have hu' : 1 ≤ u := interior_subset hu
  rw [(compare_deriv u hu').deriv]
  exact compare_nonneg u hu'

theorem one_bit (u : ℝ) (hu : 1 ≤ u) :
    13 * Real.log (quad (u^11) 1) ≤ 22 * Real.log ((u^13 + 1)/2) := by
  have h := ratio_mono (Set.mem_Ici.mpr le_rfl) (Set.mem_Ici.mpr hu) hu
  have hp : 0 < u := by linarith
  have hq := den_pos u hu
  unfold ratioLog at h
  rw [show den 1 = 44 by norm_num [den], show (1 : ℝ)^13 + 1 = 2 by norm_num] at h
  rw [normalize, Real.log_div hq.ne' (by norm_num),
    Real.log_div (show u^13 + 1 ≠ 0 by positivity) (by norm_num)]
  linarith

set_option exponentiation.threshold 10000 in
theorem powers :
    13^13*100000^11 < 9^13*154433^11 ∧
    9*13^13*100000^11 < 9^13*188577^11 ∧
    254433^1529 < 2^2060*100000^1529 ∧
    288577^3229 < 2^4937*100000^3229 ∧
    3^971 < 2^1539 ∧
    13^1868 > 2^991*9^1868 ∧
    11^791 < 2^229*9^791 := by decide +kernel

theorem margin :
    (11/13 : ℚ)*(2060/1529) < 1140012/1000000 ∧
    (11/13 : ℚ)*(4937/3229) - 2/13 < 1140012/1000000 ∧
    ((4/13 : ℚ)*(1+2/10000) + 229/791 -
       (3*971/1539 - 1/10000)*(991/1868) + 2*(1140012/1000000))/2 <
         9366/10000 := by norm_num

#print axioms bilinear
#print axioms one_bit
#print axioms powers
#print axioms margin

end
end DynamicsTwoblock
