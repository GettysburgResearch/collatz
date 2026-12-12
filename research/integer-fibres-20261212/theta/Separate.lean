import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-! Coefficient profiles in SEPARATE, after clearing positive
denominators. The row and tail inequalities are over the reals.
The last lemmas give the affine stage conversion and checks
for the translated determinant of TWISTS. -/
namespace Collatz.Separate

noncomputable def leftCost (Q x : ℝ) :=
  if x ≤ 1 then Q*(1-x) - (1-x^2)/2 else 0

noncomputable def rightCost (d x : ℝ) := (max (x-d+1) 0)^2/2

theorem dyadic (x Q z : ℝ) (hq : 1 ≤ Q) (hz : z ≤ 1) :
    Q-1/2-z^2/2 ≤ (Q-z)*x + leftCost Q x := by
  unfold leftCost
  split
  · nlinarith only [sq_nonneg (x-z)]
  · rename_i hx
    nlinarith only [sq_nonneg (1-z),
      mul_nonneg (sub_nonneg.mpr (hz.trans hq))
        (sub_nonneg.mpr (le_of_not_ge hx))]

theorem envelope (x d a : ℝ) (ha : 0 ≤ a) :
    a*x-rightCost d x ≤ a*(d-1)+a^2/2 := by
  unfold rightCost
  have h := mul_le_mul_of_nonneg_left (le_max_left (x-d+1) 0) ha
  nlinarith only [h, sq_nonneg (max (x-d+1) 0 - a)]

theorem ternary (x d z : ℝ) (hz : z ≤ 1) :
    (1-z)*x-rightCost d x ≤ (1-z)*d-(1-z^2)/2 := by
  linarith only [envelope x d (1-z) (sub_nonneg.mpr hz)]

theorem row_cost (x y z d Q ρ : ℝ) (hq : 1 ≤ Q)
    (hp : ρ * Q = 1) (hr : 0 ≤ ρ) (hr' : ρ ≤ 1)
    (hz : 0 ≤ z) (hz' : z ≤ 1) (w : ℝ) :
    (1-ρ)*(z*w - rightCost d w) + ((1-z)*y - rightCost d y)
       - ρ*((Q-z)*x+leftCost Q x) ≤
         (d-1)*(1-ρ*z)-(1-ρ)/2-z*(1-z) := by
  have a := mul_le_mul_of_nonneg_left (dyadic x Q z hq hz') hr
  have b := mul_le_mul_of_nonneg_left (envelope w d z hz) (sub_nonneg.mpr hr')
  linarith only [hp,a,b,ternary y d z hz']

theorem shifted_cost (x y D σ : ℝ) (hh : 0 ≤ σ)
    (hx : x ≤ y) (hy : y ≤ D) :
    (σ+y)^2/2+(D+1-y)*x-rightCost D x ≤ (σ+D)^2/2+D-1/2 := by
  have a := mul_nonneg (sub_nonneg.mpr hy) (sub_nonneg.mpr hx)
  have b := mul_nonneg (sub_nonneg.mpr hy) hh
  nlinarith only [a,b, sq_nonneg (D-y), envelope x D 1 zero_le_one]

theorem tail_cost (x Q y D σ : ℝ) (hq : 1 ≤ Q)
    (hy : D + 1 ≤ y) (hx : x ≤ D) (hσ : 0 ≤ σ) :
    (σ+D+1)^2/2+Q-1 ≤ (σ+y)^2/2+(D+Q-y)*x+leftCost Q x := by
  have a := mul_nonneg (sub_nonneg.mpr hy) (sub_nonneg.mpr hx)
  have b := mul_nonneg (sub_nonneg.mpr hy) hσ
  nlinarith only [a,b,hy, sq_nonneg (y-D-1),dyadic x Q 1 hq le_rfl]

noncomputable def margin (ρ v d s : ℝ) :=
  ρ*s + 1/2 - (1-ρ)*((s+d)^2/2+d) - v

theorem product (ρ Q v d s : ℝ) (h : ρ * Q = 1) :
    ρ*((s+d+1)^2/2+Q-1)-((s+d)^2/2+d-1/2)-(1-ρ/2+v)
      = margin ρ v d s := by
  unfold margin
  linarith only [h]

theorem shift (ρ v d b w : ℝ) :
    margin ρ v (d-w) (b+w) = margin ρ v d b+w := by
  unfold margin
  ring

theorem grid (b l d w : ℝ) (hw : 0 ≤ w) (hs : 0 ≤ b+l+d) :
    (b-l)*(b+l+d) ≤ (b+w-l)*(b+w+l+(d-w)) := by
  nlinarith only [mul_nonneg hw hs]

/-- Exponent conversion for a partial run, multiplied by 2r. -/
theorem stage (n r M : ℤ) :
    r*(r*n*(n-1)+2*M*n) = (r*n+M)^2-r*(r*n+M)+r*M-M^2 := by
  ring

theorem center (x y a b c v s p t : ℝ)
    (powStep : y-p = a*(x-p)) (gap : v = b*y+c) (off : s = b*p+c-t) :
    v-t = (b*a)*(x-p)+s := by
  rw [mul_assoc b a, ← powStep, gap, off]
  ring

/-- Integral correction in the last part of TWISTS, pointwise
difference between the capped and the uncapped quadratic. -/
theorem cap (X Y z d : ℝ) (hp : d*Y=X) :
    2*d*((Y*X-d*Y^2/2)-(z*X-d*z^2/2)) = (X-d*z)^2 := by
  rw [← hp]
  ring

theorem twist_constants :
    (1-952/1000)*(6/5:ℚ)^2 < 952/1000*(179/4205)+41/1020 ∧
    (1-953/1000)*(2:ℚ)^2 > 953/1000*(51/625)+53/676+2/26^2 ∧
    (6*(31/100)*(2-31/100):ℚ)^2*(1-2*31/100) > (193/100:ℚ)^2 := by
  norm_num

end Collatz.Separate
