import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Data.Nat.Basic

/-!
Finite identities for conditional replicas, and a nonfair
locked pair of supercritical frequency. See TWINS.md.
-/
namespace Collatz.Twins

section Replica
variable {R : Type*} [CommRing R]

/-- A conditioned prefix of the replica, in the quotient ring. -/
theorem exchange (y a u v : R) :
    y + a * (v - u) + a * (u - v) = y := by ring


/-- Translation conjugated by the two affine maps for a given
pair of parity records. ri is the inverse of the first multiplier. -/
theorem conjugate (m r ri s c c' a w D y z : R)
    (hi : r * ri = 1) (h : m*z = r*y + c) :
    s*ri*(m*(z + r*D*w) - c) + s*a*D + c' =
      s*(y+(a+m*w)*D)+c' := by
  rw [mul_add m, h]
  calc
    _ = s*y*(r*ri) + s*m*D*w*(r*ri) + s*a*D + c' := by ring
    _ = _ := by rw [hi]; ring

theorem direction_bit (r D w : ℕ)
    (hr : r % 2 = 1) (hd : D % 2 = 1) (hw : w % 2 = 1) :
    (r*D*w)%2 = 1 := by
  rw [Nat.mul_mod, Nat.mul_mod r, hr, hd, hw]
end Replica

def T (x : ℕ) := if x % 2 = 0 then x / 2 else (3*x+1)/2
def P (x : ℕ) := 5*x+45
def bits (a : ℕ) (w : List ℕ) (b : ℕ) : Prop :=
  match w with
  | [] => b = a
  | i::v => a%2 = i ∧ bits (T a) v b

theorem trace (a i z : ℕ) (w : List ℕ) :
    bits a (i::w) z ↔ a%2 = i ∧ bits (if i=0 then a/2 else (3*a+1)/2) w z := by
  simp only [bits,T]
  apply and_congr_right
  intro h
  rw [h]

theorem row0 (x : ℕ) (h : x%64=54) :
    bits x [0,1,1,0,1,1] (81*(x/64)+71) ∧
    bits (P x) [1,1,0,1,1,0] (P (81*(x/64)+71)) := by
  simp only [trace, P, Nat.one_ne_zero, ↓reduceIte]
  simp only [bits]
  omega

theorem row1 (x : ℕ) (h : x%64=61) :
    bits x [1,0,0,1,1,1] (81*(x/64)+80) ∧
    bits (P x) [0,1,1,1,1,0] (P (81*(x/64)+80)) := by
  simp only [trace, P, Nat.one_ne_zero, ↓reduceIte]
  simp only [bits]
  omega

theorem centered (x : ℕ) (h : x%64=54 ∨ x%64=61) (k : ℕ) (hx : x+10 = 9*k) :
    ∃ y l b : ℕ, bits x (if b=0 then [0,1,1,0,1,1] else [1,0,0,1,1,1]) y ∧
      bits (P x) (if b=0 then [1,1,0,1,1,0] else [0,1,1,1,1,0]) (P y) ∧
      y+10=9*l ∧ b ≤ 1 ∧ 64*l = 81*k+b ∧
      64*(17*l+1) + 17*(1-b) = 81*(17*k+1) := by
  rcases h with h|h
  · refine ⟨_, 9*(x/64)+9, 0, (row0 x h).1, (row0 x h).2, ?_⟩
    omega
  · refine ⟨_, 9*(x/64)+10, 1, (row1 x h).1, (row1 x h).2, ?_⟩
    omega

#print axioms exchange
#print axioms conjugate
#print axioms direction_bit
#print axioms row0
#print axioms row1
#print axioms centered
end Collatz.Twins
