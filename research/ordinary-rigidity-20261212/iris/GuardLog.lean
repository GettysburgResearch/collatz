import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

namespace Guard

open Real

set_option maxHeartbeats 2000000

private theorem log_bounds (x y : ℝ) (n : ℕ) (h₀ : 0 ≤ x) (h₁ : x < 1)
    (e : (1+x)/(1-x)=y) :
    (∑ i ∈ Finset.range n, x^(2*i+1)/(2*i+1)) ≤ 1/2 * log y ∧
    1/2 * log y ≤ (∑ i ∈ Finset.range n, x^(2*i+1)/(2*i+1)) +
      x^(2*n+1)/(1-x^2) := by
  rw [← e]
  exact ⟨sum_range_le_log_div h₀ h₁ n, log_div_le_sum_range_add h₀ h₁ n⟩

/-- Exact scalar check for c=7/4 and a=1987/1000.
The terms are P(r), c*r, and the subtracted cost
(7/4 − γ)·h₂(4/7), with r=H'(a). -/
theorem margin :
    (1:ℝ)/10000 < log (987/3000)/log 2 + (7/4)*(log (1987/987)/log 2) -
    (7/4-log 3/log 2)*(log (7/4)/log 2+(3/7)*(2-log 3/log 2)) := by
  have L := log_bounds (1/3) 2 8 (by norm_num) (by norm_num) (by norm_num)
  have G := log_bounds (1/5) (3/2) 5 (by norm_num) (by norm_num) (by norm_num)
  have U := log_bounds (3/11) (7/4) 6 (by norm_num) (by norm_num) (by norm_num)
  have W := log_bounds (13/1987) (1000/987) 2 (by norm_num) (by norm_num) (by norm_num)
  have R := log_bounds (13/3961) (1987/1974) 2 (by norm_num) (by norm_num) (by norm_num)
  norm_num [Finset.sum_range_succ] at L G U W R
  have lp : 0 < log 2 := by linarith only [L]
  rw [Real.log_div (by norm_num) (by norm_num)] at G
  have gl : 1.584962 ≤ log 3/log 2 :=
    (le_div_iff₀ lp).mpr (by linarith only [L, G])
  have gu : log 3/log 2 ≤ 1.584963 :=
    (div_le_iff₀ lp).mpr (by linarith only [L, G])
  have uu : log (7/4)/log 2 ≤ 0.807356 :=
    (div_le_iff₀ lp).mpr (by linarith only [L, U])
  have pw : log (987/3000) = -(log 3 + log (1000/987)) := by
    rw [← Real.log_mul (by norm_num) (by norm_num), ← Real.log_inv]
    norm_num
  have pl : -1.603842 ≤ log (987/3000)/log 2 :=
    (le_div_iff₀ lp).mpr (by rw [pw]; linarith only [L, G, W])
  have rr : log (1987/987) = log 2 + log (1987/1974) := by
    rw [← Real.log_mul (by norm_num) (by norm_num)]
    norm_num
  have rl : 1.009469 ≤ log (1987/987)/log 2 :=
    (le_div_iff₀ lp).mpr (by rw [rr]; linarith only [L, R])
  have upper : (7/4-log 3/log 2)*(log (7/4)/log 2+(3/7)*(2-log 3/log 2))
      ≤ (7/4-1.584962)*(0.807356+(3/7)*(2-1.584962)) := by
    have uh : 0 ≤ log (7/4)/log 2 := div_nonneg (Real.log_nonneg (by norm_num)) lp.le
    apply mul_le_mul <;> linarith only [gl,gu,uu,uh]
  linarith only [pl,rl,upper]

#print axioms margin

end Guard
