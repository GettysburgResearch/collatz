import Octave

/-!
Finite arithmetic behind the coarse quotient decoder.  The real
and the ternary cells fix the bin of the numerator and its residue
modulo the slope.  Counted merger then certifies equality of the
two formal affine functions, not just of two integer values.
-/
namespace Decoder
open WordTest

def sliced (D J A Z : Nat) : Prop :=
  A+D*J ≤ Z ∧ Z < A+D*(J+1)

theorem one_offset {D J A B Z : Nat}
    (same : A%D = B%D)
    (u : sliced D J A Z) (v : sliced D J B Z) : A=B := by
  unfold sliced at u v
  rw [Nat.mul_succ] at u v
  have a := Nat.mod_add_div A D
  have b := Nat.mod_add_div B D
  rcases Nat.lt_trichotomy (A/D) (B/D) with l|e|g
  · have h := Nat.mul_le_mul_left D l
    rw [Nat.mul_succ] at h
    omega
  · rw [e,same] at a; omega
  · have h := Nat.mul_le_mul_left D g
    rw [Nat.mul_succ] at h
    omega

theorem word {n i j D J Z : Nat} (hi : i<2^n) (hj : j<2^n)
    (ei : slope n i = D) (ej : slope n j = D)
    (same : offset n i%D = offset n j%D)
    (u : sliced D J (offset n i) Z)
    (v : sliced D J (offset n j) Z) : i=j :=
  Octave.inject n i j hi hj (ei.trans ej.symm) (one_offset same u v)

def numerator (n i x : Nat) := slope n i*x + offset n i

theorem coincide {n i j a d : Nat} (pos : 0<d)
    (sl : slope n i=slope n j)
    (hit : numerator n i a = numerator n j (a+d)) :
    i≠j ∧ offset n i=slope n j*d+offset n j ∧
       ∀ x, numerator n i x = numerator n j (x+d) := by
  unfold numerator at *
  rw [sl,Nat.mul_add] at hit
  have e : offset n i=slope n j*d+offset n j := by omega
  refine ⟨?_,e,?_⟩
  · intro h
    subst i
    have p := unit n j
    have b := Nat.mul_pos (show 0<slope n j by omega) pos
    omega
  · intro x
    rw [sl,Nat.mul_add,e,Nat.add_assoc]

theorem discrepancy {n i j d : Nat}
    (sl : slope n i=slope n j)
    (e : offset n i=slope n j*d+offset n j)
    (x y scale : Int) :
    ((slope n i : Int)*x + scale*(offset n i : Int)) -
      ((slope n j : Int)*y + scale*(offset n j : Int)) =
            (slope n i : Int)*(x+scale*(d : Int)-y) := by
  rw [e,sl,Int.natCast_add,Int.natCast_mul]
  grind

end Decoder
#print axioms Decoder.one_offset
#print axioms Decoder.word
#print axioms Decoder.coincide
#print axioms Decoder.discrepancy
