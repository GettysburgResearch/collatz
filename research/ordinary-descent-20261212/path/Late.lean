import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-! The deterministic core of LATE.md. We work over the rational
numbers because every finite affine identity is rational. -/
namespace OrdinaryDescent.Late

def mul : Bool → ℚ
  | false => 1
  | true => 3

def dig : Bool → ℚ
  | false => 0
  | true => 1

def slope : List Bool → ℚ
  | [] => 1
  | a::w => (mul a / 2) * slope w

def excess : List Bool → ℚ
  | [] => 0
  | a::w => (dig a + 2 * excess w) / mul a

def applyWord : List Bool → ℚ → ℚ
  | [],x => x
  | a::w,x => applyWord w ((mul a*x + dig a)/2)

theorem pos (w : List Bool) : 0 < slope w := by
  induction w with
  | nil => simp [slope]
  | cons a w ih =>
    cases a <;> simp only [slope,mul] <;> positivity

theorem formula (w : List Bool) (x : ℚ) :
    applyWord w x = slope w * (x+excess w) := by
  induction w generalizing x with
  | nil => simp [applyWord,slope,excess]
  | cons a w ih =>
    rw [applyWord,ih,slope,excess]
    cases a <;> simp only [mul,dig] <;> ring

theorem tail (u w : List Bool) :
    excess (u++w) = excess u + excess w / slope u := by
  induction u with
  | nil => simp [excess,slope]
  | cons a u ih =>
    have hn := (pos u).ne'
    rw [List.cons_append, excess, ih, excess, slope]
    cases a <;> simp only [mul,dig] <;> field_simp <;> ring

/-- A merge with identical total multiplier fixes the affine intercept. -/
theorem close {u v : List Bool} {x A B : ℚ}
    (grade : slope u = A*slope v)
    (same : applyWord u x = applyWord v (A*x+B)) :
    B = A*excess u - excess v := by
  rw [formula,formula,grade] at same
  apply mul_left_cancel₀ (pos v).ne'
  linarith

theorem small_integer {n : ℤ} (h : |(n:ℚ)| < 1) : n = 0 := by
  rw [abs_lt] at h
  have hlo : (-1:ℤ) < n := by exact_mod_cast h.1
  have hhi : n < (1:ℤ) := by exact_mod_cast h.2
  omega

theorem separation {A : ℚ} (h : A ≤ 1/3 ∨ 3 ≤ A) :
    A + 1 ≤ 2 * |A - 1| := by
  rcases h with h|h
  · linarith [neg_le_abs (A-1)]
  · linarith [le_abs_self (A-1)]

/-- At zero grade the integrality hypothesis is needed. In the other
case we pay a universal factor two for separation of powers of three. -/
theorem target {w u v : List Bool} {x A B D : ℚ}
    (hp : 0 < A) (hs : A=1 ∨ A ≤ 1/3 ∨ 3 ≤ A)
    (hint : A = 1 → ∃ z : ℤ, B = z)
    (off : A = 1 → B ≠ 0)
    (grade : slope (w++u) = A*slope (w++v))
    (same : applyWord (w++u) x = applyWord (w++v) (A*x+B))
    (du : |excess u / slope w| ≤ D)
    (dv : |excess v / slope w| ≤ D)
    (small : 2*D<1) :
    A ≠ 1 ∧ |excess w - B/(A-1)| ≤ 2*D := by
  have hb := close grade same
  rw [tail,tail] at hb
  have hd := (abs_nonneg _).trans du
  have h₁ : |(A-1)*excess w - B| ≤ (A+1)*D := by
    rw [show (A-1)*excess w - B = excess v / slope w - A*(excess u / slope w)
        by rw [hb]; ring]
    apply (abs_sub _ _).trans
    rw [abs_mul,abs_of_pos hp]
    nlinarith [mul_le_mul_of_nonneg_left du hp.le]
  rcases hs with ha|ha
  · obtain ⟨z,hz⟩ := hint ha
    have hi : |(z:ℚ)| < 1 := by
      rw [ha,hz] at h₁
      simpa using (show |(1-1)*excess w - (z:ℚ)| < 1 by linarith)
    exact (off ha (by rw [hz,small_integer hi]; simp)).elim
  · have hne : A ≠ 1 := by rcases ha with ha|ha <;> linarith
    have ht := separation ha
    refine ⟨hne,?_⟩
    apply le_of_mul_le_mul_left _ (abs_pos.mpr (sub_ne_zero.mpr hne))
    rw [← abs_mul, mul_sub, mul_div_cancel₀ _ (sub_ne_zero.mpr hne)]
    nlinarith [mul_le_mul_of_nonneg_right ht hd]

#print axioms formula
#print axioms close
#print axioms target
end OrdinaryDescent.Late
