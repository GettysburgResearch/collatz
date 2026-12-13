import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
Finite identities in BRIDGE. The probabilistic limit theorems are
written mathematics. The ordinary estimates below work directly
with the shortcut map on natural numbers.
-/

namespace UniformCrossing

theorem oddCross (r w θ : ℝ) (hd : 0 < r+w) :
    (r/(r+w) ≤ θ ∧ θ < ((3*r+1)/2) / (3*(r+w)/2)) ↔
    0 ≤ θ*w - (1-θ)*r ∧ θ*w - (1-θ)*r < 1/3 := by
  have hp : 0 < 3*(r+w)/2 := by linarith
  rw [div_le_iff₀ hd, lt_div_iff₀ hp]
  constructor <;> rintro ⟨h,g⟩ <;> constructor <;> linarith

theorem width (r w : ℝ) (hd : 0 < r+w) :
    (r+w) * (((3*r+1)/2) / (3*(r+w)/2) - r/(r+w)) = 1/3 := by
  field_simp
  ring

theorem evenCross (r w : ℝ) : (r/2)/(r/2+w/2) = r/(r+w) := by
  rw [← add_div]
  exact div_div_div_cancel_right₀ (by norm_num : (2:ℝ) ≠ 0) _ _

def T (x : ℕ) := if x % 2 = 0 then x/2 else (3*x+1)/2

def q (x : ℕ) : ℕ → ℕ
  | 0 => 0
  | n+1 => q x n + (T^[n] x) % 2

def Fails (x : ℕ) : Prop := 0 < x ∧ ∀ n : ℕ, T^[n] x ≠ 1

theorem pos (x : ℕ) (hx : 0 < x) : 0 < T x := by
  unfold T
  split <;> omega

theorem invariant {x : ℕ} (hx : Fails x) (n : ℕ) : Fails (T^[n] x) := by
  constructor
  · induction n with
    | zero => exact hx.1
    | succ n ih => rw [Function.iterate_succ_apply']; exact pos _ ih
  · intro j
    rw [← Function.iterate_add_apply]
    exact hx.2 _

theorem floor {x : ℕ} (hx : Fails x) : 5 ≤ x := by
  have hp := hx.1
  by_contra h
  have : x = 1 ∨ x = 2 ∨ x = 3 ∨ x = 4 := by omega
  rcases this with h | h | h | h <;> subst x
  · exact hx.2 0 rfl
  · exact hx.2 1 rfl
  · exact hx.2 5 rfl
  · exact hx.2 2 rfl

theorem oddStep {x : ℕ} (h : Fails x) (e : x % 2 = 1) : 5*(2*T x) ≤ 16*x := by
  have := floor h
  unfold T
  split <;> omega

theorem descent {x : ℕ} (h : Fails x) (n : ℕ) :
    15^n * (2^n * T^[n] x) ≤ 16^n * 3^(q x n) * x := by
  induction n with
  | zero => simp [q]
  | succ n ih =>
    rw [q, pow_add, Function.iterate_succ_apply', pow_succ, pow_succ, pow_succ]
    have hs : 15*(2*T (T^[n] x)) ≤ 16*3^(T^[n] x % 2)*T^[n] x := by
      by_cases e : T^[n] x % 2 = 0
      · rw [e, pow_zero, mul_one, T, ite_eq_left e]
        omega
      · have ho : T^[n] x % 2 = 1 := by omega
        rw [ho, pow_one]
        have := oddStep (invariant h n) ho
        omega
    calc
      _ = 15^n * 2^n * (15 * (2 * T (T^[n] x))) := by ring
      _ ≤ 15^n * 2^n * (16 * 3^(T^[n] x % 2) * T^[n] x) :=
        Nat.mul_le_mul_left _ hs
      _ = 16 * 3^(T^[n] x % 2) * (15^n * (2^n * T^[n] x)) := by ring
      _ ≤ 16 * 3^(T^[n] x % 2) * (16^n * 3^(q x n) * x) :=
        Nat.mul_le_mul_left _ ih
      _ = _ := by ring

/-- This bounds (τ T^n(x))^8 by x^8 times a geometric sequence.
In particular it bounds both τ^8 and (τ V)^8 in the failed case. -/
theorem failedCut {x : ℕ} (h : Fails x) (n : ℕ) :
    (2 * 15^8)^n * (2^(7*n) * (T^[n] x)^8) ≤
      (16^8)^n * (3^(q x n))^8 * x^8 := by
  calc
    _ = (15^n * (2^n * T^[n] x))^8 := by
      rw [mul_pow, ← pow_mul, Nat.mul_comm 8 n, pow_mul, mul_pow, mul_pow]
      ring_nf
    _ ≤ (16^n * 3^(q x n) * x)^8 := Nat.pow_le_pow_left (descent h n) _
    _ = _ := by rw [mul_pow, mul_pow, ← pow_mul, Nat.mul_comm n 8, pow_mul]

theorem geometric : 16^8 < 2 * 15^8 := by decide

theorem successCut (x n : ℕ) (h : T^[n] x = 1 ∨ T^[n] x = 2) :
    2^(7*(n+2)) * (3^(q x n))^8 > 2 * 2^(7*n) * (3^(q x (n+2)))^8 := by
  have he : q x (n+2) = q x n + 1 := by
    rw [q, q, Function.iterate_succ_apply']
    rcases h with h | h <;> rw [h] <;> simp [T]
  rw [he, pow_succ (3:ℕ) (q x n), mul_pow, Nat.mul_add, pow_add]
  have hp : 0 < 2^(7*n) * (3^(q x n))^8 := by
    exact Nat.mul_pos (Nat.pow_pos (by decide)) (Nat.pow_pos (Nat.pow_pos (by decide)))
  calc
    _ = 2^(7*n) * (3^(q x n))^8 * 2^14 := by ring
    _ > 2^(7*n) * (3^(q x n))^8 * (2*3^8) := Nat.mul_lt_mul_of_pos_left (by decide) hp
    _ = _ := by ring

#print axioms oddCross
#print axioms width
#print axioms evenCross
#print axioms failedCut
#print axioms successCut

end UniformCrossing
