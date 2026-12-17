import Clock

/-! Algebra and the numerical gap in DISTANCE.
The arithmetic inequalities, subsequences and the Subspace Theorem are written inputs.
-/
namespace PrefixPower.Frames

theorem higher_gap (g a b d : ℝ) (g0 : 1 ≤ g) (g1 : g ≤ 1.585) (b0 : 1 ≤ b)
    (d1 : 3*b-g*b ≤ 2*d) (d2 : d ≤ g*a)
    (cost : 3*a ≤ g*(a+b)-2*d) : False := by
  have hb : g*b ≤ 1.585*b := mul_le_mul_of_nonneg_right g1 (by linarith)
  have ha0 : 0 ≤ a := by
    by_contra! h
    have := mul_nonpos_of_nonneg_of_nonpos (by linarith : 0 ≤ g) h.le
    linarith
  have ha : g*a ≤ 1.585*a := mul_le_mul_of_nonneg_right g1 ha0
  rw [mul_add] at cost
  linarith

theorem square_gap (g p a b d : ℝ) (g0 : 1.5849 ≤ g) (g1 : g ≤ 1.585)
    (p0 : 0 ≤ p) (p1 : p ≤ 1) (pa : p ≤ a) (b0 : 1 ≤ b)
    (d1 : 2*b-g ≤ d) (d2 : d ≤ g*p)
    (ineq : d+a+(1-g/2)*(1-p) ≤ b) :
    0.261 < p ∧ a < 0.477 ∧ 2*a < b ∧ b < 4*a ∧
    5*(g*p-d) + 2*g + 4*(b-1-(g-1)*p) - 6*a - b < -0.013 := by
  have pl := mul_le_mul_of_nonneg_right g0 p0
  have pu := mul_le_mul_of_nonneg_right g1 p0
  have ct := mul_le_mul_of_nonneg_right (show 1-1.585/2 ≤ 1-g/2 by linarith)
    (show 0 ≤ 1-p by linarith)
  constructor
  · linarith
  constructor
  · linarith
  constructor
  · linarith
  constructor <;> linarith

variable {K : Type*} [Field K]

theorem local_forms (B Z Zl : K) (he : Zl = 1+(Z-1)*(1-2*B)^2) :
    (1-2*B)^2*(Z+4*B) = Zl-12*B^2+16*B^3 ∧
    (1-2*B)^2*(3*Z+12*B+4*B^2-8*B*Z) = (3-8*B)*Zl+16*B^4 := by
  subst Zl
  constructor <;> ring

theorem last_expansion (H e β : K) (he : e^2 = 1) :
    1+(β*H-1)*(e+H)^2 = (β-2*e)*H+(2*e*β-1)*H^2+β*H^3 := by
  rw [add_sq,he]
  ring

end PrefixPower.Frames
