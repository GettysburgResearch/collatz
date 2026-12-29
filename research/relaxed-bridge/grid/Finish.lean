import SignedGrid

/-!
Run via verify.py. It puts this source in a temporary directory alongside
slots.txt, a printable encoding of the proposed witness. The table entries
are data. The only native decision is the finite Boolean acceptance test.
-/
namespace CapThree
set_option autoImplicit false

private def witness : String := include_str "slots.txt"

private theorem accepted : checked witness.toUTF8 = true := by native_decide

def acceptedHit : Hit := readHit witness.toUTF8

theorem signed_prescribed (x y : Int) (a b c i j : Nat) (hy3 : y%3 ≠ 0)
    (hc : 0 < c) (he : 2^(b+1)*y = 3^a*(2*x+1)+c)
    (hi : i < 200) (hj : j < 180) (cell : Cell 20 20 i j (3^a) (2^(b+1)) c)
    (bit : acceptedHit i j (x%64).toNat (y%243).toNat = true) :
    Signed x y a b :=
  solveSigned accepted x y a b c i j hy3 hc he hi hj cell bit

theorem cap_three (x y : Nat) (hx : 0 < x) (hy : 0 < y) (hu : y%3 ≠ 0) :
    Relaxed x y 0 :=
  (sound accepted x y hx hy hu).toRelaxed hx

theorem two_choices (x y : Nat) (hx : 0 < x) (hy : 0 < y) (hu : y%3 ≠ 0) :
    Choices x y :=
  (sound accepted x y hx hy hu).toChoices hx

#print axioms CapThree.signed_prescribed
#print axioms CapThree.cap_three
#print axioms CapThree.two_choices
end CapThree
