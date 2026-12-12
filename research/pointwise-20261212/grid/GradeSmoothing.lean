import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Finite steps of the progression estimate in CARDINAL.
The first chart uses low and high binary digits. The failure of
counted fusion in the second chart is known from the low digits
and the chosen progression index and smoothing shift.
-/

namespace Collatz.GradeSmoothing
open Finset

theorem adjacent (J L : ℕ) (f : ℕ → ℝ) :
    (∑ j ∈ range J, ∑ h ∈ range L, f (j * L + h)) =
    ∑ i ∈ range (J * L), f i := by
  induction J with
  | zero => simp
  | succ J ih =>
    rw [sum_range_succ, ih, Nat.succ_mul, sum_range_add]

variable {α β γ : Type*} [Fintype α] [Fintype β] [Fintype γ]

/-- The indices are low bits, remaining bits, and the pair
(progression index, perturbation). No independence of either
grade event from the other is assumed. -/
theorem smooth
    (g : α → β → ℝ) (orig blurred : α → β → γ → ℝ)
    (fail : α → γ → ℝ) (bad : α → β → γ → ℝ)
    (G P F R : ℝ)
    (hg : ∀ a b, 0 ≤ g a b ∧ g a b ≤ 1)
    (hG : 0 ≤ G) (hf : ∀ a c, 0 ≤ fail a c)
    (hb : ∀ a b c, 0 ≤ bad a b c)
    (fresh : ∀ a, ∑ b, g a b ≤ G)
    (interval : ∀ a b, ∑ c, blurred a b c ≤ P)
    (fusion : (∑ a, ∑ c, fail a c) ≤ F)
    (tail : (∑ a, ∑ b, ∑ c, bad a b c) ≤ R)
    (transfer : ∀ a b c, orig a b c ≤ blurred a b c + fail a c + bad a b c) :
    (∑ a, ∑ b, ∑ c, g a b * orig a b c) ≤
      (∑ a, ∑ b, g a b) * P + G * F + R := by
  have point (a : α) (b : β) (c : γ) :
      g a b * orig a b c ≤ g a b * blurred a b c + g a b * fail a c + bad a b c := by
    calc
      _ ≤ g a b * (blurred a b c + fail a c + bad a b c) :=
        mul_le_mul_of_nonneg_left (transfer a b c) (hg a b).1
      _ ≤ _ := by
        rw [mul_add, mul_add]
        exact add_le_add_right (mul_le_of_le_one_left (hb a b c) (hg a b).2) _
  have first :
      (∑ a, ∑ b, ∑ c, g a b * blurred a b c) ≤ (∑ a, ∑ b, g a b) * P := by
    simp only [← mul_sum, sum_mul]
    exact sum_le_sum fun a _ => sum_le_sum fun b _ =>
      mul_le_mul_of_nonneg_left (interval a b) (hg a b).1
  have second :
      (∑ a, ∑ b, ∑ c, g a b * fail a c) ≤ G * F := by
    apply le_trans _ (mul_le_mul_of_nonneg_left fusion hG)
    rw [mul_sum]
    apply sum_le_sum
    intro a _
    rw [sum_comm, mul_sum]
    apply sum_le_sum
    intro c _
    rw [← sum_mul]
    exact mul_le_mul_of_nonneg_right (fresh a) (hf a c)
  calc
    _ ≤ ∑ a, ∑ b, ∑ c, (g a b * blurred a b c + g a b * fail a c + bad a b c) :=
      sum_le_sum fun a _ => sum_le_sum fun b _ => sum_le_sum fun c _ => point a b c
    _ ≤ _ := by
      simp only [sum_add_distrib]
      exact add_le_add (add_le_add first second) tail

/-- Normalizing the perturbed second input with a common binary source. -/
theorem align (v w U X X' : ℤ) (q d : ℕ)
    (hx : 3^(q+d) * (X - v) = U) (hy : 3^q * (X' - w) = U) :
    X' = 3^d * X + (w - 3^d * v) := by
  rw [pow_add, mul_assoc] at hx
  have h : X' - w = 3^d * (X - v) :=
    mul_left_cancel₀ (by positivity : (3:ℤ)^q ≠ 0) (hy.trans hx.symm)
  linarith

private theorem valuation {a b c d : ℕ}
    (eq : 2^a * 3^c = 2^b * 3^d) : a ≤ b := by
  by_contra! h
  obtain ⟨u, e⟩ : ∃ u, a = b + (u + 1) := ⟨a-b-1, by omega⟩
  rw [e, Nat.pow_add, Nat.mul_assoc] at eq
  have w := Nat.mul_left_cancel (Nat.pow_pos (by decide : 0 < 2)) eq
  rw [pow_succ] at w
  have odd : 3^d % 2 = 1 := by
    rw [Nat.pow_mod]
    simp
  rw [← w, Nat.mul_mod, Nat.mul_mod (2^u)] at odd
  simp at odd

/-- The affine coefficient on an anchor progression cannot vanish
for distinct labels, including distinct dates of one actual path. -/
theorem step_ne (l i j d : ℕ) (Q : ℕ → ℕ)
    (hi : i ≤ l) (hj : j ≤ l) (hne : i ≠ j ∨ d ≠ 0) :
    2^(l-j) * 3^(Q j) ≠ 3^d * (2^(l-i) * 3^(Q i)) := by
  intro eq
  rw [← mul_assoc, mul_comm (3^d), mul_assoc, ← pow_add] at eq
  have h1 := valuation eq
  have h2 := valuation eq.symm
  have same : i = j := by omega
  subst j
  have positive := Nat.pow_pos (n := l-i) (by decide : 0 < 2)
  have samepow := Nat.mul_left_cancel positive eq
  have hd : 0 < d := by omega
  have lt : 3^(Q i) < 3^(d + Q i) :=
    Nat.pow_lt_pow_right (by decide) (by omega)
  exact lt.ne samepow

end Collatz.GradeSmoothing

#print axioms Collatz.GradeSmoothing.adjacent
#print axioms Collatz.GradeSmoothing.smooth
#print axioms Collatz.GradeSmoothing.align
#print axioms Collatz.GradeSmoothing.step_ne
