import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
The strict real inequalities excluding repeated shadow pairs in the
fourfold cubic case. These arguments use exact rational constants.
-/
namespace OrbitCubicBand

theorem log_two : Real.log 2 < 694/1000 := by linarith [Real.log_two_lt_d9]

theorem upper {t : ℝ} (ht : 0 < t) :
    4 * Real.log t < 2*t - 1224/1000 := by
  have h := Real.log_le_sub_one_of_pos (show 0 < t/2 by positivity)
  rw [Real.log_div ht.ne' (by norm_num)] at h
  linarith [log_two]

theorem cubicEstimate {t y : ℝ} (t₀ : 1 ≤ t) (t₁ : t ≤ 2)
    (y₀ : 1 ≤ y) (y₁ : y ≤ 2) :
    (2*t+y-2224/1000)^3 < (27/4)*t^2*y := by
  have ht : 0 < t := by linarith
  have hy : 0 < y := by linarith
  have hp : 0 ≤ 2*t+y-2224/1000 := by linarith
  by_cases h : t ≤ y
  · calc
      _ ≤ ((1888/1000)*t)^3 := pow_le_pow_left₀ hp (by linarith) _
      _ < (27/4)*t^2*t := by
        linarith [show 0 < t^3 by positivity]
      _ ≤ _ := by gcongr
  · have h₁ : y ≤ t := le_of_not_ge h
    have h₂ : t ≤ 2*y := by linarith
    have h₃ : 0 ≤ y^2+4*y*t-t^2 := by
      nlinarith [mul_le_mul_of_nonneg_right h₂ ht.le]
    have h₄ : (t+y)^3 ≤ 8*t^2*y := by
      nlinarith [mul_nonneg (sub_nonneg.mpr h₁) h₃]
    calc
      _ ≤ ((944/1000)*(t+y))^3 := pow_le_pow_left₀ hp (by linarith) _
      _ = (944/1000)^3 * (t+y)^3 := mul_pow _ _ _
      _ ≤ (944/1000)^3 * (8*t^2*y) := by gcongr
      _ < _ := by linarith [show 0 < t^2*y by positivity]

theorem negative {t x y g : ℝ} (t₀ : 1 ≤ t) (t₁ : t ≤ 2)
    (hx : t ≤ x) (y₀ : 1 ≤ y) (y₁ : y ≤ 2) (hg : 0 ≤ g)
    (hc : g^3 = (27/4)*x^2*y) :
    4 * Real.log t < x/t-y+g := by
  have ht : 0 < t := by linarith
  have hy : 0 < y := by linarith
  have h : (2*t+y-2224/1000)^3 < g^3 := by
    rw [hc]
    exact (cubicEstimate t₀ t₁ y₀ y₁).trans_le (by gcongr)
  have h' : 2*t+y-2224/1000 < g := by
    by_contra! h'
    exact h.not_ge (pow_le_pow_left₀ hg h' _)
  have hxt : 1 ≤ x/t := (le_div_iff₀ ht).mpr (by simpa)
  linarith [upper ht]

theorem positive {t x y g : ℝ} (t₀ : 1 ≤ t) (t₁ : t ≤ 2)
    (hx : 1 ≤ x) (hxt : x*t ≤ 2) (hy : 1 ≤ y)
    (hg : 0 ≤ g) (hc : g^3 = (27/4)*x*y^2) :
    Real.log t < y-x*t+g := by
  have ht : 0 < t := by linarith
  have h : (1888/1000:ℝ)^3 < g^3 := by
    rw [hc]
    calc
      _ < (27/4:ℝ)*1*1^2 := by norm_num
      _ ≤ _ := by gcongr
  have h' : 1888/1000 < g := by
    by_contra! h'
    exact h.not_ge (pow_le_pow_left₀ hg h' _)
  linarith [Real.log_le_log ht t₁, log_two]

#print axioms negative
#print axioms positive
end OrbitCubicBand
