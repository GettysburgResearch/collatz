import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Int.ModEq

/-!
Two candidate sums have the same initial remainder and the same
coarse bin for every marked carry. A clear step after a prefix
then determines the next bit of the sum.
-/

namespace MergedMask

/-- Deltas along the intervening blocks. The multiplier 3^q
is odd, including q=0 for a pure even block. The final step
has vanishing carry, so the terminal difference is even. -/
inductive Prefix : ℕ → ℤ → Prop where
  | done (v : ℤ) (he : v % 2 = 0) : Prefix 0 v
  | step (s l q : ℕ) (v w c : ℤ)
      (hx : (2:ℤ)^l*w = 3^q*v+c)
      (lo : -((2:ℤ)^l) < c) (hi : c < 2^l)
      (tail : Prefix s w) : Prefix (l+s) v

private theorem small (p z c : ℤ) (hp : 0 < p) (he : p*z = c)
    (lo : -p < c) (hi : c < p) : z = 0 := by
  rcases lt_trichotomy z 0 with h|h|h
  · have t := mul_le_mul_of_nonneg_left (show z ≤ -1 by omega) hp.le
    linarith
  · exact h
  · have t := mul_le_mul_of_nonneg_left (show 1 ≤ z by omega) hp.le
    linarith

theorem digit {n : ℕ} {v : ℤ} (h : Prefix n v) (a : ℤ)
    (hv : v = 2^n*a) : a % 2 = 0 := by
  induction h generalizing a with
  | done v he => simpa [hv] using he
  | step s l q v w c hx lo hi _ ih =>
    have e : w - 2^s*(3^q*a) = 0 := by
      apply small (2^l) _ c (by positivity) _ lo hi
      rw [hv, pow_add] at hx
      linarith only [hx]
    have h' := ih (3^q*a) (sub_eq_zero.mp e)
    have h3 : (3:ℤ)^q % 2 = 1 := by
      clear hx e h'
      induction q with
      | zero => decide
      | succ q hi => rw [pow_succ, Int.mul_emod, hi]; decide
    rwa [Int.mul_emod, h3, one_mul, Int.emod_emod] at h'

theorem recover (b t : ℕ) (v a D : ℤ) (hd : D % 2 = 1)
    (he : (2:ℤ)^b*v = D*(2^(b+t)*a)) (h : Prefix t v) :
    a % 2 = 0 := by
  have hv : v = 2^t*(D*a) := by
    apply mul_left_cancel₀ (show (2:ℤ)^b ≠ 0 by positivity)
    rw [he, pow_add]
    ring
  have ha := digit h (D*a) hv
  rwa [Int.mul_emod, hd, one_mul, Int.emod_emod] at ha

#print axioms digit
#print axioms recover

end MergedMask
