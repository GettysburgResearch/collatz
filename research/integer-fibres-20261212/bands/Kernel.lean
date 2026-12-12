import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.GCongr
import Mathlib.Basic.Real.Basic

/-! The binary tree inequality of KERNEL.md, given the scalar estimate. -/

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
