import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

open Finset Complex
open scoped ComplexConjugate

/-! An absolute cubic Fourier lift for the shortcut parity carries.
CUBIC.md gives the arithmetic sampling and resulting interval bound. -/

namespace ReturnCubic

private theorem chord {x l u : ℝ} (hl : 0 ≤ l) (hlx : l ≤ x) (hxu : x ≤ u) :
    (u+l)*x^3 ≤ (u^2+u*l+l^2)*x^2-u^2*l^2 := by
  have hx := hl.trans hlx
  have hu := hx.trans hxu
  have p := mul_nonneg (mul_nonneg (sub_nonneg.mpr hxu) (sub_nonneg.mpr hlx))
    (show 0 ≤ (u+l)*x+u*l by positivity)
  linarith only [p]

private theorem endpoint {x y l u : ℝ} (hl : 0 ≤ l)
    (hx : l ≤ x) (hxu : x ≤ u) (hy : l ≤ y) (hyu : y ≤ u)
    (hs : x^2+y^2 = u^2+l^2) :
    x^3+y^3 ≤ u^3+l^3 := by
  have hu := hl.trans (hx.trans hxu)
  rcases hu.eq_or_lt with h | h
  · have hx' : x = 0 := le_antisymm (hxu.trans h.ge) (hl.trans hx)
    have hy' : y = 0 := le_antisymm (hyu.trans h.ge) (hl.trans hy)
    rw [hx', hy', ← h]
    simp only [zero_pow, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_add]
    positivity
  · apply le_of_mul_le_mul_left _ (show 0 < u + l by positivity)
    have e := congrArg (fun z => (u^2+u*l+l^2)*z) hs
    linarith only [e, chord hl hx hxu, chord hl hy hyu]

private theorem phase (z w : ℂ) :
    ‖z+w‖^3+‖z-w‖^3 ≤ (‖z‖+‖w‖)^3 + |‖z‖-‖w‖|^3 := by
  apply endpoint (abs_nonneg _)
  · simpa using abs_norm_sub_norm_le z (-w)
  · exact norm_add_le _ _
  · exact abs_norm_sub_norm_le _ _
  · exact norm_sub_le _ _
  · rw [sq_abs, Complex.sq_norm, Complex.sq_norm, Complex.normSq_add, Complex.normSq_sub,
        Complex.normSq_eq_norm_sq, Complex.normSq_eq_norm_sq]
    ring

private theorem majorant {a b t : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (ht : 1 ≤ t) :
    t^2*((a+b)^3+|a-b|^3) ≤ 4*t^3*a^3 + 2*(t^2+1)*b^3 := by
  have ht0 : 0 ≤ t := by linarith only [ht]
  rcases le_total a b with h | h
  · rw [abs_of_nonpos (sub_nonpos.mpr h)]
    have h1 := mul_nonneg (sq_nonneg (b-t*a)) (show 0 ≤ b+2*t*a by positivity)
    linarith only [h1]
  · rw [abs_of_nonneg (sub_nonneg.mpr h)]
    have h1 := pow_le_pow_left₀ hb h 3
    have h2 := mul_nonneg (sub_nonneg.mpr (one_le_pow₀ ht : 1 ≤ t^2)) (sub_nonneg.mpr h1)
    have h3 := mul_nonneg (sq_nonneg (a-b)) (show 0 ≤ t^2*(a+2*b) by positivity)
    have h4 := mul_nonneg (sq_nonneg (t-1)) (show 0 ≤ (2*t+1)*a^3 by positivity)
    linarith only [h2, h3, h4]

/-- At lifts differing by a half turn, the odd contribution changes sign. -/
theorem cubic (z w : ℂ) {t : ℝ} (ht : 1 ≤ t) :
    t^2*(‖z+w‖^3+‖z-w‖^3) ≤ 4*t^3*‖z‖^3 + 2*(t^2+1)*‖w‖^3 :=
  le_trans (mul_le_mul_of_nonneg_left (phase z w) (sq_nonneg t))
    (majorant (norm_nonneg _) (norm_nonneg _) ht)

#print axioms cubic
end ReturnCubic

namespace ReturnCubic

/-- Third moments for words of a fixed length and odd count. The two
recurrences follow by summing the cubic inequality over lift pairs. -/
theorem tilt {t : ℝ} (ht : 1 ≤ t) (M : ℕ → ℕ → ℝ)
    (init : ∀ g, t^(3*g) * M 0 g ≤ 1) (nil : ∀ n, M (n+1) 0 ≤ 2*t*M n 0)
    (step : ∀ n g, t^2*M (n+1) (g+1) ≤ 2*t^3*M n (g+1) + (t^2+1)*M n g)
    (n g : ℕ) : t^(3*g) * M n g ≤ (t^3+3*t)^n := by
  have ht0 : 0 < t := by linarith only [ht]
  induction n generalizing g with
  | zero => simpa using init g
  | succ n ih =>
    rw [pow_succ]
    cases g with
    | zero =>
      have e := ih 0
      simp only [mul_zero, pow_zero, one_mul] at e ⊢
      exact (nil n).trans ((mul_le_mul_of_nonneg_left e (by positivity)).trans
        (by nlinarith only [show 0 ≤ (t^3+3*t)^n*(t^3+t) by positivity]))
    | succ g =>
      calc
        _ = t^(3*g) * t * (t^2*M (n+1) (g+1)) := by
          rw [Nat.mul_add, pow_add]; ring
        _ ≤ t^(3*g) * t * (2*t^3*M n (g+1) + (t^2+1)*M n g) :=
          mul_le_mul_of_nonneg_left (step n g) (by positivity)
        _ = 2*t*(t^(3*(g+1))*M n (g+1)) + t*(t^2+1)*(t^(3*g)*M n g) := by
          rw [Nat.mul_add, pow_add]; ring
        _ ≤ 2*t*(t^3+3*t)^n + t*(t^2+1)*(t^3+3*t)^n :=
          add_le_add (mul_le_mul_of_nonneg_left (ih _) (by positivity))
            (mul_le_mul_of_nonneg_left (ih _) (by positivity))
        _ = _ := by ring

set_option exponentiation.threshold 1500 in
/-- Numerical certificate for t = 31/20, P = t^3 + 3*t.
Logarithmic consequences are drawn in CUBIC.md. -/
theorem margin :
    2^435 * (20:ℕ)^688 < 31^688 ∧
    (31^3 + 3*31*20^2 : ℕ)^349 < 2^1070 * (20^3)^349 ∧
    (3:ℕ)^306 < 2^485 ∧
    (1070:ℕ)*688*485*100000 < 3*435*306*349*100000 + 2*93458*349*688*485 := by
  decide

#print axioms tilt
#print axioms margin
end ReturnCubic
