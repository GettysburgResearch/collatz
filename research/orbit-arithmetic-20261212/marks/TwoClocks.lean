import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
Finite elimination for the nested tangent calculation.
I and J are the positive lengths at the two ends, and A and B are
the corresponding positive increments of the halving clock.
-/
namespace OrbitTwoClocks

theorem eliminate {d u v I J A B r s : ℝ}
    (hI : I = (d-u)*r) (hJ : J = u*r)
    (hA : A = (d-v)*s) (hB : B = v*s) :
    u*I = (d-u)*J ∧ v*A = (d-v)*B := by
  rw [hI,hJ,hA,hB]
  constructor <;> ring

/-- If both clocks have the same linear part, two different internal
exponents force the family to have bounded span. -/
theorem short {d u v I J A B γ E : ℝ} (hv : 0 < v)
    (hvd : v < d) (hgap : u+1 ≤ v) (hγ : 1 ≤ γ)
    (hI : 0 < I) (hJI : 0 < J) (h₁ : u*I = (d-u)*J) (h₂ : v*A = (d-v)*B)
    (h₃ : γ*I-E ≤ A) (h₄ : B ≤ γ*J+E) :
    I+J ≤ d*E := by
  have hspan : d*J = u*(I+J) := by linarith
  have e : γ * (v-u) * (I+J) ≤ d*E := by
    have a := mul_le_mul_of_nonneg_left h₃ hv.le
    have b := mul_le_mul_of_nonneg_left h₄ (sub_nonneg.mpr hvd.le)
    linarith [congrArg (fun x => γ*x) hspan]
  have hi : 0 ≤ I+J := (add_pos hI hJI).le
  have hg : 1 ≤ γ * (v-u) := one_le_mul_of_one_le_of_one_le hγ (by linarith)
  exact (le_mul_of_one_le_left hi hg).trans e

theorem cubic_impossible {I J A B : ℝ}
    (hi : 0 < I) (h₁ : I = 2*J) (h₂ : 2*A = B)
    (h₃ : I ≤ A) (h₄ : B ≤ 3*J) : False := by linarith

#print axioms eliminate
#print axioms short
#print axioms cubic_impossible
end OrbitTwoClocks
