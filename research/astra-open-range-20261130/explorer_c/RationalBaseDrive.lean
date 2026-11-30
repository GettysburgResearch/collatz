import Std

namespace RationalBaseDrive

inductive Digit where
  | zero | one | two
deriving DecidableEq, Repr

open Digit

def number : Digit → Rat
  | zero => 0
  | one => 1
  | two => 2

def halfStep : Digit → Digit → Digit × Digit
  | zero, zero => (zero, zero)
  | zero, one  => (two, one)
  | zero, two  => (one, zero)
  | one, zero  => (two, two)
  | one, one   => (one, one)
  | one, two   => (zero, zero)
  | two, zero  => (one, two)
  | two, one   => (zero, one)
  | two, two   => (two, two)

def value : List Digit → Rat
  | [] => 0
  | a :: rest => (number a + 3 * value rest) / 2

def run (r : Digit) : List Digit → List Digit × Digit
  | [] => ([], r)
  | a :: rest =>
      let first := halfStep r a
      let later := run first.2 rest
      (first.1 :: later.1, later.2)

theorem one_resets (r : Digit) : (halfStep r one).2 = one := by
  cases r <;> rfl

theorem carry_balance (r a : Digit) :
    number a - 2 * number (halfStep r a).1 =
      2 * number r - 3 * number (halfStep r a).2 := by
  cases r <;> cases a <;> simp only [halfStep, number] <;> grind

theorem whole_word_balance (w : List Digit) (r : Digit) :
    value w - 2 * value (run r w).1 =
      number r - (3 / 2 : Rat)^w.length * number (run r w).2 := by
  induction w generalizing r with
  | nil => simp [value, run] <;> grind
  | cons a rest ih =>
      have head := carry_balance r a
      have tail := ih (halfStep r a).2
      simp only [run, value, List.length_cons, Rat.pow_succ]
      grind

theorem successful_halving (w : List Digit) (done : (run zero w).2 = zero) :
    2 * value (run zero w).1 = value w := by
  have balance := whole_word_balance w zero
  rw [done] at balance
  simp only [number, Rat.mul_zero] at balance
  grind

theorem rejected_overshoots (w : List Digit) (stuck : (run zero w).2 ≠ zero) :
    value w < 2 * value (run zero w).1 := by
  have bal := whole_word_balance w zero
  have step : 0 < (3 / 2 : Rat)^w.length := by
    clear bal stuck
    induction w with
    | nil => simp <;> grind
    | cons a rest ih =>
        simp only [List.length_cons, Rat.pow_succ]
        exact Rat.mul_pos ih (by grind)
  cases h : (run zero w).2 <;> simp only [h, number] at bal stuck <;> grind

theorem prepend_one (w : List Digit) :
    value (one :: w) = (3 * value w + 1) / 2 := by
  simp [value, number, Rat.add_comm]

#print axioms one_resets
#print axioms carry_balance
#print axioms whole_word_balance
#print axioms successful_halving
#print axioms rejected_overshoots
#print axioms prepend_one

end RationalBaseDrive
