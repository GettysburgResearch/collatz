import Induction

/-!
Run via verify.py. It puts this source in a temporary directory alongside
slots.txt, a printable encoding of the proposed witness. The table entries
are data. The only native decision is the finite Boolean acceptance test.
-/
namespace CapThree
set_option autoImplicit false

private def witness : String := include_str "slots.txt"

private theorem accepted : checked witness.toUTF8 = true := by native_decide

theorem cap_three (x y : Nat) (hx : 0 < x) (hy : 0 < y) (hu : y%3 ≠ 0) :
    Relaxed x y 0 :=
  (sound accepted x y hx hy hu).toRelaxed hx

theorem two_choices (x y : Nat) (hx : 0 < x) (hy : 0 < y) (hu : y%3 ≠ 0) :
    Choices x y :=
  (sound accepted x y hx hy hu).toChoices hx

#print axioms CapThree.cap_three
#print axioms CapThree.two_choices
end CapThree
