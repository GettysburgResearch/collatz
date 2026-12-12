import Mathlib.Data.Nat.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Data.Nat.ModEq

/-!
Finite transfer in FAMILIES.md.  The integer input can be any
positive polynomial value, with no growth-rate assumption on
its later iterates.  No frequency theorem is assumed in Lean.
-/
namespace Collatz.Families

def T (x : ℕ) := (3^(x%2)*x + x%2) / 2
def Y (x : ℕ) : ℕ → ℕ
  | 0 => x
  | n+1 => T (Y x n)
def Q (x : ℕ) : ℕ → ℕ
  | 0 => 0
  | n+1 => Q x n + Y x n % 2

theorem edge (x : ℕ) : 2*T x = 3^(x%2)*x + x%2 := by
  unfold T
  rcases Nat.mod_two_eq_zero_or_one x with h|h <;> rw [h] <;> norm_num <;> omega

/-- The all-odd word bounds the affine remainder. -/
theorem carry (x n : ℕ) :
    2^n * Y x n + 2^n ≤ 3^(Q x n) * x + 3^n := by
  induction n with
  | zero => simp [Y, Q]
  | succ n ih =>
    have hx : 2^(n+1) * Y x (n+1) =
        2^n * (3^(Y x n % 2) * Y x n + Y x n % 2) := by
      rw [Y, pow_succ, mul_assoc, edge]
    rw [hx, Q, pow_add 3 (Q x n), pow_succ 2 n, pow_succ 3 n]
    rcases Nat.mod_two_eq_zero_or_one (Y x n) with h|h
    · rw [h, pow_zero]
      nlinarith [Nat.pow_le_pow_left (by decide : 2 ≤ 3) n, Nat.zero_le (3^n)]
    · rw [h, pow_one]
      nlinarith

/-- If the branch multiplier and a uniform carry bound each
use at most half the desired allowance, we have physical descent. -/
theorem drop (x n K a b : ℕ) (hn : n ≤ K)
    (hm : 2*b*3^(Q x n) ≤ a*2^n) (hb : 2*b*3^K ≤ a*x) :
    b*Y x n ≤ a*x := by
  have h1 := Nat.mul_le_mul_right x hm
  have h2 := Nat.mul_le_mul_left (2*b) (carry x n)
  have h3 : 2*b*3^n ≤ a*x*2^n := calc
    _ ≤ 2*b*3^K := Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by decide) hn)
    _ ≤ a*x := hb
    _ ≤ _ := Nat.le_mul_of_pos_right _ (Nat.pow_pos (by decide))
  refine Nat.le_of_mul_le_mul_left (show 2*2^n*(b*Y x n) ≤ 2*2^n*(a*x) from ?_) (Nat.mul_pos (by decide) (Nat.pow_pos (by decide)))
  nlinarith only [h1,h2,h3,Nat.zero_le (2*b*2^n)]

theorem low_step (x y m : ℕ) (h : x ≡ y [MOD 2*m]) :
    x%2 = y%2 ∧ T x ≡ T y [MOD m] := by
  have he : x%2 = y%2 := h.of_dvd (by simp)
  have h1 : 2*T x ≡ 2*T y [MOD 2*m] := by
    rw [edge, edge, he]
    exact (h.mul_left _).add_right _
  exact ⟨he, Nat.ModEq.mul_left_cancel' (by decide : 2 ≠ 0) h1⟩

theorem low_word (x y k n : ℕ) (h : x ≡ y [MOD 2^(k+n)]) :
    Q x n = Q y n ∧ Y x n ≡ Y y n [MOD 2^k] := by
  induction n generalizing k with
  | zero => exact ⟨rfl,h⟩
  | succ n ih =>
    rw [show k + (n+1) = (k+1)+n by omega] at h
    obtain ⟨hu,hv⟩ := ih (k+1) h
    rw [pow_succ'] at hv
    obtain ⟨he,ht⟩ := low_step _ _ _ hv
    rw [Q, Q, hu, he]
    exact ⟨rfl,ht⟩

#print axioms carry
#print axioms drop
#print axioms low_word
end Collatz.Families
