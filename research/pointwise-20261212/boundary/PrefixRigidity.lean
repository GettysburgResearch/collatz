import BoundaryCollision
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.GCongr

/-!
A prefix whose low bits encode the negative of a reciprocal power
of three has to spend a positive fraction of its ticks at odd states.
We work entirely with integers.  The odd denominator is called D
after the first shortcut step.
-/

namespace PrefixRigidity
open BoundaryCollision

/-- A positive numerator cannot sustain a long word with very few odd bits.
The equality is the lift of a congruence at precision L. -/
theorem numerator (D : ℕ) (hD : D%2 = 1) (L u b z : ℕ) (hb : 0 < b)
    (ha : D*u = b + 2^L*z) :
    2^L ≤ (D+3)^(count u L)*b := by
  induction L generalizing u b z with
  | zero =>
      simp only [count, pow_zero, one_mul]
      exact hb
  | succ L ih =>
      rw [pow_succ,show 2^L*2*z=2*(2^L*z) by ring] at ha
      have hp : b%2 = u%2 := by
        have h := congrArg (fun x : ℕ => x % 2) ha
        simp only [Nat.mul_mod D u, hD, one_mul, Nat.mod_mod] at h
        omega
      rcases Nat.mod_two_eq_zero_or_one u with h|h
      · have ha' : D*(T u) = b/2+2^L*z := by
          have hu : 2*T u = u := by unfold T; split <;> omega
          have h' : 2*(D*T u) = D*u := by rw [← mul_assoc, mul_comm 2 D, mul_assoc, hu]
          omega
        have h' := ih (T u) (b/2) z (by omega) ha'
        rw [count,h, Nat.add_zero,pow_succ]
        calc
          _ ≤ (D+3)^(count (T u) L)*(b/2)*2 := Nat.mul_le_mul_right 2 h'
          _ = _ := by rw [mul_assoc, show b/2*2=b by omega]; rfl
      · have ha' : D*T u = (3*b+D)/2+2^L*(3*z) := by
          have hu : 2*T u = 3*u+1 := by unfold T; split <;> omega
          have h' : 2*(D*T u) = 3*(D*u)+D := by
            rw [← mul_assoc, mul_comm 2 D, mul_assoc, hu]
            ring
          rw [show 2^L*(3*z) = 3*(2^L*z) by ring]
          omega
        have h' := ih (T u) ((3*b+D)/2) (3*z) (by omega) ha'
        rw [count,h,pow_succ,pow_succ]
        calc
          _ ≤ (D+3)^(count (T u) L)*((3*b+D)/2)*2 := Nat.mul_le_mul_right 2 h'
          _ ≤ (D+3)^(count (T u) L)*((D+3)*b) := by
            rw [mul_assoc]
            apply Nat.mul_le_mul_left
            have : D ≤ D*b := by simpa using Nat.mul_le_mul_left D hb
            rw [add_mul]
            omega
          _ = _ := by rw [mul_assoc]

/-- If a prefix v has low L+1 bits of -1/(3D), one odd departure
converts it into the *positive* numerator (D-1)/2 over D. -/
theorem rigid (D L v z R : ℕ) (hD : D%2=1) (hd : 1 < D)
    (hs : 3*D*v+1=2^(L+1)*z) (hc : count v (L+1) ≤ R) :
    2^L ≤ (D+3)^R*((D-1)/2) := by
  rw [pow_succ,show 2^L*2*z=2*(2^L*z) by ring] at hs
  have ho : v%2=1 := by
    have hp : (D*v)%2=1 := by rw [mul_assoc] at hs; omega
    rw [Nat.mul_mod,hD] at hp
    simpa using hp
  have ht : 2*T v=3*v+1 := by unfold T; split <;> omega
  have eq : D*T v=(D-1)/2+2^L*z := by
    have h : 2*(D*T v) = 3*D*v+D := by
      rw [← mul_assoc, mul_comm 2 D, mul_assoc, ht]; ring
    omega
  apply (numerator D hD L (T v) ((D-1)/2) z (by omega) eq).trans
  refine Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by omega) ?_)
  rw [count] at hc
  omega

theorem short (D L v z R K : ℕ) (hD : D%2=1) (hd : 1 < D)
    (hs : 3*D*v+1=2^(L+1)*z) (hc : count v (L+1) ≤ R)
    (hk : D+3 ≤ 2^K) : L ≤ K*(R+1) := by
  apply (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp
  rw [pow_mul,pow_succ]
  exact (rigid D L v z R hD hd hs hc).trans
    (Nat.mul_le_mul (Nat.pow_le_pow_left hk R) (by omega))

end PrefixRigidity

#print axioms PrefixRigidity.short
