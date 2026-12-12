import Symbolic63Residual
import Shell

/-! Test two opposite displacements from an odd integer with the
same finite word, and check the exponential separation of the scales. -/
namespace Sides
open Pointwise63Slide ShellSweep Symbolic63.Residual

def left (n j d B : Nat) : Prop := (B+3^j*d)%2^(n+1)=2^n

theorem left_iff {n j d B : Nat} :
    left n j d B ↔ ∃ y, 0<y ∧ y%2=1 ∧ B+3^j*d=2^n*y := by
  have h := lift_iff (j:=j) (D:=0) (B:=B+3^j*d)
    (n:=n) (by simp [Nat.pow_pos])
  have u : 2^n < 2^(n+1) :=
    Nat.pow_lt_pow_right (by decide) (by omega)
  simpa only [left,residue,Nat.mul_zero,Nat.add_zero,Nat.mod_eq_of_lt u] using h

theorem opposite {n j d D B : Nat}
    (p : 0<d) (small : 3^j*d < 2^n) (small' : 3^j*D < 2^n)
    (a : left n j d B) (b : residue n j D B) : False := by
  obtain ⟨x,hx,ox,ex⟩ := left_iff.mp a
  obtain ⟨y,hy,oy,ey⟩ := (lift_iff small').mp b
  have pos := Nat.mul_pos (Nat.pow_pos (by decide : 0<3) (n:=j)) p
  have lt : y<x := by
    apply Nat.lt_of_not_ge
    intro h
    have := Nat.mul_le_mul_left (2^n) h
    omega
  have gap := Nat.mul_le_mul_left (2^n) (show y+2≤x by omega)
  rw [Nat.mul_add] at gap
  omega

theorem grow {x e : Nat → Nat} (h : OddPath x e) (n : Nat)
    (bad : ∀ i<n, x i≠1) :
    3^n*2^(time e n)*x n ≤ 10^n*x 0 := by
  induction n with
  | zero => simp [time]
  | succ n ih =>
    have a := ih (fun i hi => bad i (by omega))
    have hx := h.positive n
    have ho := h.odd n
    have hn := bad n (by omega)
    have b : 3*(2^(e n)*x (n+1)) ≤ 10*x n := by
      rw [h.step];omega
    have c := Nat.mul_le_mul_left (3^n*2^(time e n)) b
    have d := Nat.mul_le_mul_left 10 a
    rw [time,Nat.pow_add,Nat.pow_succ 3,Nat.pow_succ 10]
    grind

theorem separation {x e : Nat → Nat} (h : OddPath x e) (n : Nat)
    (bad : ∀ i<n, x i≠1) :
    27^n*(2^(time e n))^2 ≤ 25^n*12^n*(x 0)^2 := by
  have a := Nat.le_trans (Nat.le_mul_of_pos_right _ (h.positive n)) (grow h n bad)
  have b := Nat.pow_le_pow_left a 2
  rw [Nat.mul_pow,Nat.mul_pow (10^n),←Nat.pow_mul 3,←Nat.pow_mul 10,
      Nat.mul_comm n 2,Nat.pow_mul 3,Nat.pow_mul 10] at b
  have c := Nat.mul_le_mul_left (3^n) b
  rw [←Nat.mul_assoc,←Nat.mul_assoc (3^n),←Nat.mul_pow,←Nat.mul_pow 3] at c
  rw [←Nat.mul_pow 25]
  exact c

end Sides
#print axioms Sides.left_iff
#print axioms Sides.opposite
#print axioms Sides.grow
#print axioms Sides.separation
