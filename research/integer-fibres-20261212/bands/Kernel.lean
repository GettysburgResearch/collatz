import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum

import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.GCongr
import Mathlib.Basic.Real.Basic

/-! The binary tree inequality of KERNEL.md, including the scalar maximum. -/

namespace Collatz.Kernel

noncomputable def quad (d a b : ℝ) := d*(a^2+b^2) + 2*a*b

noncomputable def form (d a b x y : ℝ) := d*(a*x+b*y) + a*y + b*x

theorem gram (d a b x y : ℝ) :
    quad d a b * quad d x y =
        form d a b x y ^ 2 + (d^2-1) * (a*y-b*x)^2 := by
  unfold quad form
  ring

theorem bilinear {d a b x y R S : ℝ}
    (hd : 1 ≤ d)
    (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hr : 0 ≤ R)
    (hA : quad d a b ≤ R) (hX : quad d x y ≤ S) :
    form d a b x y ^ 2 ≤ R*S := by
  have hD : 0 ≤ d := by linarith
  have hQ : 0 ≤ quad d x y := by unfold quad; positivity
  have h := mul_le_mul hA hX hQ hr
  have h1 : 0 ≤ d^2-1 := by nlinarith
  rw [gram] at h
  linarith only [h, mul_nonneg h1 (sq_nonneg (a*y-b*x))]

structure Scalar (w : ℕ → ℝ) (d L : ℝ) : Prop where
  d_ge : 1 ≤ d
  L_ge : 0 ≤ L
  w_ge : ∀ i, 0 ≤ w i
  w_one : 1 ≤ w 1
  scalar : ∀ i j, quad d (w i) (w j) ≤ L * (w (i+j))^2

theorem Scalar.bound {w : ℕ → ℝ} {d L : ℝ} (h : Scalar w d L)
    (a b x y : ℕ) :
    form d (w a) (w b) (w x) (w y) ≤ L*w (a+b)*w (x+y) := by
  have hr := h.L_ge
  have hp := h.w_ge (a+b)
  have hq := h.w_ge (x+y)
  have hc := bilinear h.d_ge
      (h.w_ge x) (h.w_ge y) (by positivity)
      (h.scalar a b) (h.scalar x y)
  have hpos : 0 ≤ L*w (a+b)*w (x+y) := by positivity
  nlinarith only [hc, hpos]

inductive SetTree : ℕ → Type
  | leaf (active : Bool) : SetTree 0
  | split {n : ℕ} (left right : SetTree n) : SetTree (n+1)

def card : {n : ℕ} → SetTree n → ℕ
  | _, .leaf true => 1
  | _, .leaf false => 0
  | _, .split s t => card s + card t

/-- A swap choice can be different at every pair of earlier prefixes. -/
inductive KernelTree : ℕ → Type
  | leaf : KernelTree 0
  | node {n : ℕ} (swap : Bool) (p q r s : KernelTree n) : KernelTree (n+1)

noncomputable def total (d : ℝ) : {n : ℕ} → KernelTree n → SetTree n → SetTree n → ℝ
  | _, .leaf, .leaf a, .leaf b => if a && b then 1 else 0
  | _, .node swap p q r s, .split a b, .split x y =>
    if swap then
       d*(total d p a y + total d s b x) + total d q a x + total d r b y
    else
       d*(total d p a x + total d s b y) + total d q a y + total d r b x

theorem bound {w : ℕ → ℝ} {d L : ℝ} (h : Scalar w d L)
    {n : ℕ} (K : KernelTree n) (A B : SetTree n) :
    total d K A B ≤ L^n * w (card A) * w (card B) := by
  have hd : 0 ≤ d := by linarith only [h.d_ge]
  have hL := h.L_ge
  induction K with
  | leaf =>
    cases A with
    | leaf a =>
      cases B with
      | leaf b =>
        cases a <;> cases b <;> simp only [total, Bool.and_true,
            Bool.and_false, Bool.false_eq_true, ite_false, ite_true, card,
            pow_zero, one_mul]
        all_goals nlinarith [h.w_ge 0, h.w_one]
  | @node n swap p q r s ip iq ir is' =>
    cases A with
    | split a b =>
      cases B with
      | split x y =>
        have aux (x y : SetTree n) :
            d * (total d p a x + total d s b y) + total d q a y + total d r b x ≤
              L^(n+1) * w (card a+card b) * w (card x+card y) := by
          have h₁ := mul_le_mul_of_nonneg_left
            (add_le_add (ip a x) (is' b y)) hd
          have h₂ := mul_le_mul_of_nonneg_left
            (h.bound (card a) (card b) (card x) (card y))
            (show 0 ≤ L^n by positivity)
          unfold form at h₂
          rw [pow_succ]
          linarith only [h₁, h₂, iq a y, ir b x]
        cases swap
        · exact aux x y
        · simpa only [total, ite_true, card, Nat.add_comm (card y) (card x)]
            using aux y x

#print axioms gram
#print axioms Scalar.bound
#print axioms bound
end Collatz.Kernel

namespace Collatz.Kernel
open Set

noncomputable section
set_option maxRecDepth 2500
set_option maxHeartbeats 900000

def G (x : ℝ) := 13*x^50 - 50*x^13 + 37

def H (x : ℝ) := 13*(x^87 - 1) - 87*(x^50 - x^37)

def D (x : ℝ) := (x^100-1)/(x^87-x^13)

def P (d x : ℝ) := d*(x^174+1)+2*x^87

def Q (x : ℝ) := x^100+1

def F (d x : ℝ) := 50 * Real.log (P d x) - 87 * Real.log (Q x)

def c (d x : ℝ) := P d x / (Q x) ^ (87/50 : ℝ)

def w (a : ℕ) := (a : ℝ) ^ (87/100 : ℝ)

theorem deriv_G (x : ℝ) : HasDerivAt G (650*x^12*(x^37-1)) x := by
  unfold G
  convert ((((hasDerivAt_pow 50 x).const_mul 13).sub
      ((hasDerivAt_pow 13 x).const_mul 50)).add_const 37) using 1
  norm_num
  ring

theorem G_nonneg (x : ℝ) (hx : 1 ≤ x) : 0 ≤ G x := by
  have hG : MonotoneOn G (Ici 1) := by
    refine monotoneOn_of_deriv_nonneg (convex_Ici 1)
      (fun y _ => (deriv_G y).continuousAt.continuousWithinAt)
      (fun y _ => (deriv_G y).differentiableAt.differentiableWithinAt) ?_
    intro y hy
    rw [(deriv_G y).deriv]
    have hy1 : 1 ≤ y := interior_subset hy
    exact mul_nonneg (by positivity) (sub_nonneg.mpr (one_le_pow₀ hy1))
  have g1 : G 1 = 0 := by norm_num [G]
  simpa only [g1] using hG (show (1 : ℝ) ∈ Ici 1 by simp) (show x ∈ Ici (1 : ℝ) from hx) hx

theorem deriv_H (x : ℝ) : HasDerivAt H (87*x^36*G x) x := by
  unfold H G
  convert ((((hasDerivAt_pow 87 x).sub_const 1).const_mul 13).sub
      (((hasDerivAt_pow 50 x).sub (hasDerivAt_pow 37 x)).const_mul 87)) using 1
  norm_num
  ring

theorem H_nonneg (x : ℝ) (hx : 1 ≤ x) : 0 ≤ H x := by
  have hH : MonotoneOn H (Ici 1) := by
    refine monotoneOn_of_deriv_nonneg (convex_Ici 1)
      (fun y _ => (deriv_H y).continuousAt.continuousWithinAt)
      (fun y _ => (deriv_H y).differentiableAt.differentiableWithinAt) ?_
    intro y hy
    rw [(deriv_H y).deriv]
    exact mul_nonneg (by positivity) (G_nonneg y (interior_subset hy))
  simpa [H] using hH (show (1 : ℝ) ∈ Ici 1 by simp) (show x ∈ Ici (1 : ℝ) from hx) hx

theorem D_denom (x : ℝ) (hx : 1 < x) : 0 < x^87 - x^13 :=
  sub_pos.mpr (pow_lt_pow_right₀ hx (by decide))

theorem deriv_D (x : ℝ) (hx : 1 < x) :
    HasDerivAt D (x^12*H (x^2) / (x^87-x^13)^2) x := by
  unfold D H
  convert (((hasDerivAt_pow 100 x).sub_const 1).div
      ((hasDerivAt_pow 87 x).sub (hasDerivAt_pow 13 x)) (D_denom x hx).ne') using 1
  norm_num
  ring

theorem D_mono : MonotoneOn D (Ioi 1) := by
  refine monotoneOn_of_deriv_nonneg (convex_Ioi 1)
      (fun y hy => (deriv_D y hy).continuousAt.continuousWithinAt)
      (fun y hy => (deriv_D y (interior_subset hy)).differentiableAt.differentiableWithinAt)
      ?_
  intro y hy
  have hy1 : 1 < y := interior_subset hy
  rw [(deriv_D y hy1).deriv]
  exact div_nonneg (mul_nonneg (by positivity) (H_nonneg (y^2) (one_le_pow₀ hy1.le)))
      (sq_nonneg _)

theorem D_ge (x : ℝ) (hx : 1 < x) : 1 ≤ D x := by
  unfold D
  rw [le_div_iff₀ (D_denom x hx)]
  have hy : 0 ≤ x^13 - 1 := sub_nonneg.mpr (one_le_pow₀ hx.le)
  have hz : 0 ≤ x^87 + 1 := by positivity
  linarith only [mul_nonneg hy hz]


theorem P_pos (d x : ℝ) (hd : 1 ≤ d) (hx : 1 ≤ x) : 0 < P d x := by
  unfold P; positivity

theorem Q_pos (x : ℝ) : 0 < Q x := by
  unfold Q; positivity

theorem c_pos (d x : ℝ) (hd : 1 ≤ d) (hx : 1 ≤ x) : 0 < c d x :=
  div_pos (P_pos d x hd hx) (Real.rpow_pos_of_pos (Q_pos x) _)

theorem deriv_F (d x : ℝ) (hd : 1 ≤ d) (hx : 1 ≤ x) :
    HasDerivAt (F d)
      (8700*x^86*(d*(x^87-x^13)+1-x^100) / (P d x * Q x)) x := by
  have hp : P d x ≠ 0 := (P_pos d x hd hx).ne'
  have hq : Q x ≠ 0 := (Q_pos x).ne'
  have dhp : HasDerivAt (P d) (174 * (d*x^173 + x^86)) x := by
    unfold P
    convert ((((hasDerivAt_pow 174 x).add_const 1).const_mul d).add
      ((hasDerivAt_pow 87 x).const_mul 2)) using 1
    norm_num
    ring
  have dhq : HasDerivAt Q (100*x^99) x := by
    unfold Q
    convert (hasDerivAt_pow 100 x).add_const 1 using 1
  unfold F
  convert (((dhp.log hp).const_mul 50).sub ((dhq.log hq).const_mul 87)) using 1
  field_simp
  unfold P Q
  ring

theorem F_max (r x : ℝ) (hr : 1 < r) (hx : 1 ≤ x) :
    F (D r) x ≤ F (D r) r := by
  have hd := D_ge r hr
  rcases le_total x r with hxr | hrx
  · have hf : MonotoneOn (F (D r)) (Icc 1 r) := by
      refine monotoneOn_of_deriv_nonneg (convex_Icc 1 r)
          (fun y hy => (deriv_F _ y hd hy.1).continuousAt.continuousWithinAt)
          (fun y hy => (deriv_F _ y hd (mem_Icc.mp (interior_subset hy)).1
            ).differentiableAt.differentiableWithinAt) ?_
      intro y hy
      rw [interior_Icc] at hy
      have hy1 : 1 < y := hy.1
      have hc := D_mono (show y ∈ Ioi (1 : ℝ) from hy1) (show r ∈ Ioi (1 : ℝ) from hr)
          hy.2.le
      unfold D at hc
      have hdy := (div_le_iff₀ (D_denom y hy1)).mp hc
      rw [(deriv_F _ y hd hy1.le).deriv]
      have hs : 0 ≤ D r * (y^87-y^13)+1-y^100 := by unfold D; linarith
      exact div_nonneg (mul_nonneg (by positivity) hs)
          (mul_nonneg (P_pos _ _ hd hy1.le).le (Q_pos y).le)
    exact hf ⟨hx,hxr⟩ ⟨hr.le,le_rfl⟩ hxr
  · have hf : AntitoneOn (F (D r)) (Ici r) := by
      refine antitoneOn_of_deriv_nonpos (convex_Ici r)
          (fun y hy => (deriv_F _ y hd (hr.le.trans hy)).continuousAt.continuousWithinAt)
          (fun y hy => (deriv_F _ y hd (hr.le.trans (interior_subset hy))
            ).differentiableAt.differentiableWithinAt) ?_
      intro y hy
      have hry : r ≤ y := interior_subset hy
      have hy1 := hr.trans_le hry
      have hc := D_mono (show r ∈ Ioi (1 : ℝ) from hr) (show y ∈ Ioi (1 : ℝ) from hy1) hry
      unfold D at hc
      have hdy := (le_div_iff₀ (D_denom y hy1)).mp hc
      rw [(deriv_F _ y hd hy1.le).deriv]
      have hs : D r * (y^87-y^13)+1-y^100 ≤ 0 := by unfold D; linarith
      exact div_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonneg_of_nonpos
            (by positivity) hs)
          (mul_nonneg (P_pos _ _ hd hy1.le).le (Q_pos y).le)
    exact hf (by simp) hrx hrx

theorem c_max (r x : ℝ) (hr : 1 < r) (hx : 1 ≤ x) :
    c (D r) x ≤ c (D r) r := by
  have hd := D_ge r hr
  have hf := F_max r x hr hx
  unfold F at hf
  rw [← Real.log_le_log_iff (c_pos _ _ hd hx) (c_pos _ _ hd hr.le)]
  unfold c
  rw [Real.log_div (P_pos _ _ hd hx).ne' (Real.rpow_pos_of_pos (Q_pos x) _).ne',
      Real.log_div (P_pos _ _ hd hr.le).ne' (Real.rpow_pos_of_pos (Q_pos r) _).ne',
      Real.log_rpow (Q_pos x), Real.log_rpow (Q_pos r)]
  linarith only [hf]


theorem P_bound (r x : ℝ) (hr : 1 < r) (hx : 1 ≤ x) :
    P (D r) x ^ 50 ≤ c (D r) r ^ 50 * Q x ^ 87 := by
  have ht : c (D r) x ≤ c (D r) r := c_max r x hr hx
  unfold c at ht
  have hc := (div_le_iff₀ (Real.rpow_pos_of_pos (Q_pos x) (87/50 : ℝ))).mp ht
  have hpow := pow_le_pow_left₀ (P_pos _ _ (D_ge r hr) hx).le hc 50
  rw [mul_pow, ← Real.rpow_mul_natCast (Q_pos x).le,
      show (87/50 : ℝ) * (↑(50:ℕ) : ℝ) = (↑(87:ℕ) : ℝ) by norm_num,
      Real.rpow_natCast] at hpow
  exact hpow

theorem quad_bound_pos (r x y : ℝ) (hr : 1 < r) (hy : 0 < y) (hxy : y ≤ x) :
    quad (D r) (x^87) (y^87) ^ 50 ≤ c (D r) r ^ 50 * (x^100+y^100)^87 := by
  let t := x/y
  have ht : 1 ≤ t := (one_le_div hy).mpr hxy
  have he : x = t*y := (div_mul_cancel₀ x hy.ne').symm
  have hl : quad (D r) (x^87) (y^87) = P (D r) t * y^174 := by
    rw [he]; unfold quad P; ring
  have hu : x^100+y^100 = Q t * y^100 := by
    rw [he]; unfold Q; ring
  rw [hl, hu, mul_pow, mul_pow, ← pow_mul, ← pow_mul y,
      show 174*50 = 100*87 by decide, ← mul_assoc]
  exact mul_le_mul_of_nonneg_right (P_bound _ _ hr ht) (by positivity)

theorem quad_bound_le (r x y : ℝ) (hr : 1 < r) (hy : 0 ≤ y) (hxy : y ≤ x) :
    quad (D r) (x^87) (y^87) ^ 50 ≤ c (D r) r ^ 50 * (x^100+y^100)^87 := by
  rcases (hy.trans hxy).eq_or_lt with h | h
  · have eq := hy.antisymm (hxy.trans h.ge)
    rw [← h, ← eq]
    norm_num [quad]
  have hf : Continuous fun y : ℝ => quad (D r) (x^87) (y^87) ^ 50 := by
    unfold quad
    exact ((continuous_const.mul (continuous_const.add ((continuous_id.pow 87).pow 2))).add
      (continuous_const.mul (continuous_id.pow 87))).pow 50
  have hg : Continuous fun y : ℝ => c (D r) r ^ 50 * (x^100+y^100)^87 :=
    continuous_const.mul ((continuous_const.add (continuous_id.pow 100)).pow 87)
  have hsub : Ioc 0 x ⊆ {z | quad (D r) (x^87) (z^87) ^ 50
      ≤ c (D r) r ^ 50 * (x^100+z^100)^87} :=
      fun z hz => quad_bound_pos r x z hr hz.1 hz.2
  have hh := closure_minimal hsub (isClosed_le hf hg)
  rw [closure_Ioc h.ne] at hh
  exact hh ⟨hy,hxy⟩

theorem quad_bound (r x y : ℝ) (hr : 1 < r) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    quad (D r) (x^87) (y^87) ^ 50 ≤ c (D r) r ^ 50 * (x^100+y^100)^87 := by
  rcases le_total y x with h | h
  · exact quad_bound_le r x y hr hy h
  · have e : quad (D r) (x^87) (y^87) = quad (D r) (y^87) (x^87) := by unfold quad; ring
    rw [e, add_comm (x^100)]
    exact quad_bound_le r y x hr hx h


def root (a : ℕ) := (a : ℝ) ^ ((↑(100:ℕ) : ℝ)⁻¹)

theorem root_ge (a : ℕ) : 0 ≤ root a := by unfold root; positivity

theorem root_100 (a : ℕ) : root a ^ 100 = (a : ℝ) :=
  Real.rpow_inv_natCast_pow (by positivity) (by decide)

theorem root_87 (a : ℕ) : root a ^ 87 = w a := by
  unfold root w
  rw [← Real.rpow_mul_natCast (by positivity)]
  norm_num

theorem scalar_w (r : ℝ) (hr : 1 < r) : Scalar w (D r) (c (D r) r) := by
  have hd := D_ge r hr
  have hc := (c_pos _ _ hd hr.le).le
  have hw (a : ℕ) : 0 ≤ w a := by unfold w; positivity
  refine ⟨hd, hc, hw, by simp [w], ?_⟩
  intro a b
  have hpos : 0 ≤ quad (D r) (w a) (w b) := by
    have ha := hw a
    have hb := hw b
    unfold quad
    positivity
  apply (pow_le_pow_iff_left₀ hpos (mul_nonneg hc (sq_nonneg _))
      (show 50 ≠ (0 : ℕ) by decide)).mp
  have hh := quad_bound r (root a) (root b) hr (root_ge a) (root_ge b)
  rw [root_87, root_87, root_100, root_100] at hh
  rw [mul_pow, ← pow_mul, show 2*50 = 100 by decide, ← root_87 (a+b),
    ← pow_mul, mul_comm 87 100, pow_mul, root_100, Nat.cast_add]
  exact hh

/-- The one-parameter kernel inequality, including the scalar maximum. -/
theorem full_bound (r : ℝ) (hr : 1 < r)
    {n : ℕ} (K : KernelTree n) (A B : SetTree n) :
    total (D r) K A B ≤ c (D r) r ^ n * w (card A) * w (card B) :=
  bound (scalar_w r hr) K A B

theorem kernel_141 {n : ℕ} (K : KernelTree n) (A B : SetTree n) :
    total (D (141/140)) K A B ≤
      c (D (141/140)) (141/140) ^ n * w (card A) * w (card B) :=
  full_bound (141/140) (by norm_num) K A B

#print axioms scalar_w
#print axioms full_bound
#print axioms kernel_141

end
end Collatz.Kernel
