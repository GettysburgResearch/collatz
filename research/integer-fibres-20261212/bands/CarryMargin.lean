import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum
import Mathlib.Basic.Real.Basic

/-! Polynomial margin in the two-level carry estimate. -/

namespace Collatz.CarryMargin

noncomputable section

set_option maxHeartbeats 1000000
set_option maxRecDepth 2500

def B (k u v : ℝ) := 4186*k*u^2-23000*k*u*v+11500*v^2

def C (k u v : ℝ) := 1456*k*u^3+23000*(k-1)*u^2*v+4000*v^3

def H (k u v : ℝ) := 24800*v*C k u v - B k u v ^ 2

theorem quartic (k : ℝ) (hk : k = 1 ∨ k = 2)
    (u v : ℝ) (hlo : v ≤ 4*u) (hhi : u ≤ 6*v) :
    0 ≤ H k u v := by
  have part (i j : ℝ) (hij : 0 < j-i) (hi : i*v ≤ 4*u) (hj : 4*u ≤ j*v)
      (h : ∀ x y : ℝ, 0 ≤ x → 0 ≤ y → 0 ≤ H k (i*x+j*y) (4*(x+y))) :
      0 ≤ H k u v := by
    have h1 := h (j*v-4*u) (4*u-i*v) (sub_nonneg.mpr hj) (sub_nonneg.mpr hi)
    have he :
        H k (i*(j*v-4*u)+j*(4*u-i*v)) (4*(j*v-4*u+(4*u-i*v)))
        = (4*(j-i))^4 * H k u v := by unfold H B C; ring
    rw [he] at h1
    exact nonneg_of_mul_nonneg_right h1 (by positivity)
  rcases le_total u v with huv | hvu
  · apply part 1 4 (by norm_num) (by linarith) (by linarith)
    intro x y hx hy
    rcases hk with rfl | rfl <;> unfold H C B <;> ring_nf <;> positivity
  rcases le_total u (2*v) with huv | huv
  · apply part 4 8 (by norm_num) (by linarith) (by linarith)
    intro x y hx hy
    rcases hk with rfl | rfl <;> unfold H C B <;> ring_nf <;> positivity
  · apply part 8 24 (by norm_num) (by linarith) (by linarith)
    intro x y hx hy
    rcases hk with rfl | rfl <;> unfold H C B <;> ring_nf <;> positivity

theorem cubic (k : ℝ) (hk : k = 1 ∨ k = 2)
    (u v : ℝ) (hu : 0 ≤ u) (hv : 0 ≤ v) :
    0 ≤ 6200*v + B k u v + C k u v := by
  have hk1 : 1 ≤ k := by rcases hk with rfl | rfl <;> norm_num
  have hC : 0 ≤ C k u v := by
    have hk0 := sub_nonneg.mpr hk1
    unfold C
    positivity
  rcases le_or_gt 0 (B k u v) with hB | hB
  · positivity
  have hv' : 0 < v := by
    by_contra! h
    have h0 := hv.antisymm h
    rw [← h0] at hB
    have : 0 ≤ B k u 0 := by simp only [B, mul_zero, zero_pow (by decide : 2 ≠ 0), sub_zero, add_zero]; positivity
    exact this.not_gt hB
  have hlo : v ≤ 4*u := by
    by_contra! h
    have h₁ := mul_nonneg (sub_nonneg.mpr h.le) hv
    unfold B at hB
    rcases hk with rfl | rfl <;> nlinarith [sq_nonneg u]
  have hhi : u ≤ 6*v := by
    by_contra! h
    have h₁ := mul_nonneg (sub_nonneg.mpr h.le) hu
    unfold B at hB
    rcases hk with rfl | rfl <;> nlinarith [sq_nonneg v]
  have hH := quartic k hk u v hlo hhi
  unfold H at hH
  have hm : 0 ≤ 24800*v*(6200*v + B k u v + C k u v) := by
    linarith only [hH, sq_nonneg (12400*v+B k u v)]
  exact nonneg_of_mul_nonneg_right hm (by positivity)

def budget (x y v : ℝ) :=
  4186*(x^2+y^2) + 1456*(x^3+y^3) + 11500*v^2 + 4000*v^3
    - 23000*(x+y-x*y)*v + 6200*v

theorem budget_nonneg (x y v : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) (hv : 0 ≤ v) :
    0 ≤ budget x y v := by
  rcases le_total 0 (8372+4368*(x+y)-23000*v) with h | h
  · have h₂ := cubic 2 (Or.inr rfl) ((x+y)/2) v (by positivity) hv
    unfold B C at h₂
    unfold budget
    linarith only [h₂, mul_nonneg (sq_nonneg (x-y)) h]
  · have h₁ := cubic 1 (Or.inl rfl) (x+y) v (by positivity) hv
    unfold B C at h₁
    unfold budget
    linarith only [h₁, mul_nonpos_of_nonneg_of_nonpos (mul_nonneg hx hy) h]

def poly (x : ℝ) := (23*x^2+8*x^3)/1000

theorem margin (x y v : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) (hv : 0 ≤ v) :
    ((23/1000)*(x+y-x*y)-62/10000)*v ≤
        poly v/2+(182/1000)*(poly x+poly y) := by
  have h := budget_nonneg x y v hx hy hv
  unfold budget at h
  unfold poly
  linarith only [h]


theorem norm_linear (c R D : ℝ) (hR : 0 ≤ R) (h1 : R ≤ 1) (hD : 1-R ≤ D)
    (he : (2*c^2 - 1 - (159/1000)^2*R)^2 =
      (1-R)*(1-(159/1000)^4*R)) :
    (159/1000)*c - 1/7 ≤ (23/1000)*D - 62/10000 := by
  have h0 := sub_nonneg.mpr h1
  have e0 : (2*c^2 - 1 - (159/1000)^2*R)^2 ≤ 1-R := by
    rw [he]
    nlinarith only [mul_nonneg h0 hR]
  have u := sq_nonneg (2*c^2 - 1 - (159/1000)^2*R - 17/20)
  have h : 2*c^2 ≤ 1 + (159/1000)^2 + 17/40 +
        (10/17 - (159/1000)^2)*D := by
    linarith only [e0, u, hD]
  have l : (159/1000*c)^2 ≤ (1/7 + (23/1000)*D - 62/10000)^2 := by
    linarith only [h, h0, hD, sq_nonneg (D - 4/5)]
  have hp : 0 ≤ 1/7 + (23/1000)*D - 62/10000 := by linarith only [h0,hD]
  nlinarith only [l,hp]

theorem norm_margin (c R x y v : ℝ) (hR : 0 ≤ R) (h1 : R ≤ 1)
    (hD : 1-R ≤ x+y-x*y) (hx : 0 ≤ x) (hy : 0 ≤ y) (hv : 0 ≤ v)
    (he : (2*c^2 - 1 - (159/1000)^2*R)^2 =
      (1-R)*(1-(159/1000)^4*R)) :
    ((159/1000)*c - 1/7)*v ≤ poly v/2+(182/1000)*(poly x+poly y) :=
  (mul_le_mul_of_nonneg_right (norm_linear c R _ hR h1 hD he) hv).trans
    (margin x y v hx hy hv)

#print axioms quartic
#print axioms norm_margin

end
end Collatz.CarryMargin
