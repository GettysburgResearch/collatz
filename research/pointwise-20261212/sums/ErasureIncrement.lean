import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
Finite inequalities in ERASURE_LOSS. Here F counts conditional
information, normalized by the length of one block. The inequalities
on F are supplied by the written entropy argument.
-/
namespace ErasureIncrement

theorem total (u v w k p t : ℝ) (hk : 0 < k) (hp : 0 < p)
    (ht : t = p*k) (h : (u-v)/k ≤ (w-u)/t) :
    (p*(u-v)-u)/k ≤ 2*p*(w/(2*t)-u/t) := by
  rw [ht] at h ⊢
  have key : p*(u-v) ≤ w-u := by
    have aux := (div_le_div_iff₀ hk (mul_pos hp hk)).mp h
    apply le_of_mul_le_mul_right _ hk
    linarith
  field_simp
  nlinarith

theorem gain (a b p C y : ℝ) (hp : 0 < p) (hc : 0 < C)
    (ha : a ≤ C*y/p + C*p*(b-a)) (hy : C*y/p ≤ a/2) :
    a/(2*C*p) ≤ b-a := by
  apply (div_le_iff₀ (by positivity : 0 < 2*C*p)).mpr
  linarith

theorem reciprocal (a b r : ℝ) (ha : 0 < a) (hb : a ≤ b)
    (ha' : a ≤ 1) (hr : r ≤ 1)
    (step : r*a^2 ≤ b-a) :
    1/b + r/2 ≤ 1/a := by
  have bp : 0 < b := lt_of_lt_of_le ha hb
  by_cases h : b ≤ 2*a
  · have aux : r*(a*b) ≤ 2*(b-a) := by
      by_cases h0 : r ≤ 0
      · linarith [mul_nonpos_of_nonpos_of_nonneg h0 (mul_pos ha bp).le]
      · have h1 := mul_le_mul_of_nonneg_left h (mul_pos (lt_of_not_ge h0) ha).le
        linarith
    field_simp
    linarith
  · have ha2 : r*a ≤ 1 := le_trans (mul_le_of_le_one_left ha.le hr) ha'
    have := mul_le_of_le_one_left bp.le ha2
    field_simp
    linarith

theorem telescope (f : ℕ → ℝ) (N : ℕ) (r : ℝ)
    (steps : ∀ i < N, f (i+1) + r/2 ≤ f i) :
    f N + N*r/2 ≤ f 0 := by
  induction N with
  | zero => simp
  | succ N ih =>
    have hh := ih (fun i hi => steps i (by omega))
    have hs := steps N (by omega)
    rw [Nat.cast_succ]
    linarith

#print axioms total
#print axioms gain
#print axioms reciprocal
#print axioms telescope
end ErasureIncrement
