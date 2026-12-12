import Mathlib.Data.Int.ModEq
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
A gap between nonzero rounding errors offers a smaller displacement.
When the odd count reaches the required grade, that displacement
produces an ordinary state difference at a tie, even if the shift
before that tie was a nonintegral ternary rational.
-/
namespace CarryCut

def defect (A : ℕ → ℤ) (i : ℕ) := 4 * A (i+1) - 3 * A i

theorem no_carry (A : ℕ → ℤ) (k w : ℕ)
    (z : ∀ n < w, defect A (k+n) = 0) :
    (3:ℤ)^w * A k = 4^w * A (k+w) := by
  induction w with
  | zero => simp
  | succ w ih =>
    have h := z w (by omega)
    unfold defect at h
    have e := ih (fun n hn => z n (by omega))
    rw [pow_succ', mul_assoc, e, pow_succ, ← Nat.add_assoc k w 1]
    rw [mul_assoc, sub_eq_zero.mp h]
    ring

theorem power_four (A : ℕ → ℤ) (k w : ℕ)
    (z : ∀ n < w, defect A (k+n) = 0) :
    (4:ℤ)^w ∣ A k := by
  have h : (3:ℤ)^w * 0 ≡ 3^w * A k [ZMOD 4^w] := by
    rw [Int.modEq_iff_dvd, mul_zero, sub_zero, no_carry A k w z]
    exact dvd_mul_right _ _
  have g : Int.gcd ((4:ℤ)^w) (3^w) = 1 := by
    unfold Int.gcd
    rw [Int.natAbs_pow, Int.natAbs_pow]
    exact (((show Nat.Coprime 4 3 by decide).pow_left w).pow_right w).gcd_eq_one
  have hm := Int.ModEq.cancel_left_div_gcd (by positivity) h
  rw [g, Nat.cast_one, Int.ediv_one, Int.modEq_iff_dvd, sub_zero] at hm
  exact hm

theorem smaller_tie {A : ℕ → ℤ} {k w q t : ℕ} {h e d : ℤ}
    (z : ∀ n < w, defect A (k+n) = 0)
    (enough : k ≤ q) (early : t ≤ 2*(k+w))
    (tie : (2:ℤ)^t * d = 3^q * h + e) :
    ∃ d' : ℤ, (2:ℤ)^(2*(k+w)-t) ∣ d-d' ∧
       2^t * d' = 3^(q-k)*(3^k*h - 4^k*A k) + e := by
  obtain ⟨b,hb⟩ := power_four A k w z
  let a := 3^(q-k)*b
  refine ⟨d-2^(2*(k+w)-t)*a, ?_, ?_⟩
  · rw [sub_sub_cancel]
    exact dvd_mul_right _ _
  · rw [mul_sub, tie, ← mul_assoc, ← pow_add, Nat.add_sub_of_le early,
        pow_mul, show (2:ℤ)^2=4 by decide, pow_add, hb]
    have hq : (3:ℤ)^q = 3^(q-k)*3^k := by rw [← pow_add, Nat.sub_add_cancel enough]
    rw [hq]
    unfold a
    ring

theorem signals {u v a b : ℤ} {l : ℤ} (hl : 0 < l)
    (r : 3*u = 4*v)
    (hu : -l < 7*(u-l*a) ∧ 7*(u-l*a) < l)
    (hv : -l < 7*(v-l*b) ∧ 7*(v-l*b) < l) :
    4*b-3*a = 0 := by
  have m : -l < l*(4*b-3*a) ∧ l*(4*b-3*a) < l := by constructor <;> linarith
  by_contra bad
  rcases lt_or_gt_of_ne bad with h|h
  · have k := mul_le_mul_of_nonneg_left (show 4*b-3*a ≤ -1 by omega) hl.le
    linarith
  · have k := mul_le_mul_of_nonneg_left (show 1 ≤ 4*b-3*a by omega) hl.le
    linarith

#print axioms no_carry
#print axioms power_four
#print axioms smaller_tie
#print axioms signals
end CarryCut
