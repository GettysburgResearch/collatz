import Std

/-!
The finite binary cells of the inverse affine law in DUAL_CROSSING.md.
For a bit b the inverse recursion is (2y+b)/3^b. Its rational prefix
on the input zero has numerator carry(w) and denominator den(w).
All statements allow signed integer centers.
-/
namespace DualCrossing

def bit (x : Int) : Bool := decide (x % 2 = 1)

def step (b : Bool) (x : Int) : Int :=
  if b then (3*x+1)/2 else x/2

def T (x : Int) := step (bit x) x

def den : List Bool → Int
  | [] => 1
  | b::w => (if b then 3 else 1) * den w

def carry : List Bool → Int
  | [] => 0
  | b::w => 2 * carry w + (if b then 1 else 0) * den w

def counts : List Bool → Nat
  | [] => 0
  | b::w => counts w + (if b then 1 else 0)

def tape : Nat → Int → List Bool
  | 0, _ => []
  | n+1, x => bit x :: tape n (T x)

def run : Nat → Int → Int
  | 0, x => x
  | n+1, x => run n (T x)

theorem denominator (w : List Bool) : den w = 3 ^ counts w := by
  induction w with
  | nil => simp [den, counts]
  | cons b w ih =>
    cases b <;> simp [den, counts, ih, Int.pow_succ, Int.mul_comm]

theorem den_odd (w : List Bool) : den w % 2 = 1 := by
  induction w with
  | nil => decide
  | cons b w ih =>
    cases b <;> simp only [den, Bool.false_eq_true, ↓reduceIte] <;> omega

theorem peel (w : List Bool) (x : Int) :
    den (bit x :: w) * x + carry (bit x :: w) =
      2 * (den w * T x + carry w) := by
  have key : (if bit x then 3 else 1) * x +
      (if bit x then 1 else 0) = 2 * T x := by
    unfold T
    cases e : bit x <;> simp [step] <;> simp [bit] at e <;> omega
  simp only [den,carry]
  have e := congrArg (fun y => den w * y) key
  simp only [Int.mul_add] at e
  rw [Int.mul_comm (if bit x then 3 else 1) (den w),
    Int.mul_comm (if bit x then 1 else 0) (den w),
    Int.mul_assoc (den w), Int.mul_add 2,
    ← Int.mul_assoc 2 (den w), Int.mul_comm 2 (den w),
    Int.mul_assoc (den w)]
  omega

theorem first_bit {w : List Bool} {b : Bool} {x : Int}
    (h : (2:Int) ∣ den (b::w) * x + carry (b::w)) :
    b = bit x := by
  have odd := den_odd (b::w)
  have tailOdd := den_odd w
  have prod : (den (b::w) * x) % 2 = x % 2 := by
    rw [Int.mul_emod,odd]
    simp
  cases b <;> simp [bit, carry] at h ⊢ <;> omega

/-- The dyadic cell of the inverse random series selects precisely
    one word, including when the center -x is a positive integer. -/
theorem cell (w : List Bool) (x : Int) :
    (2:Int)^w.length ∣ den w * x + carry w ↔ w = tape w.length x := by
  induction w generalizing x with
  | nil => simp [tape]
  | cons b w ih =>
    rw [List.length_cons,Int.pow_succ,Int.mul_comm _ 2,tape]
    constructor
    · intro h
      have key : b = bit x := by
        apply first_bit (w := w)
        exact Int.dvd_trans (Int.dvd_mul_right _ _) h
      subst b
      rw [peel,Int.mul_dvd_mul_iff_left (by decide : (2:Int) ≠ 0),ih] at h
      exact congrArg (List.cons (bit x)) h
    · intro h
      have e := List.cons.inj h
      rw [e.1,peel,Int.mul_dvd_mul_iff_left (by decide : (2:Int) ≠ 0), ih]
      exact e.2

/-- Cleared affine increment for the matched real prefix. -/
theorem endpoint (n : Nat) (x : Int) :
    den (tape n x) * x + carry (tape n x) = 2^n * run n x := by
  induction n generalizing x with
  | zero => simp [tape,den,carry,run]
  | succ n ih =>
    rw [tape,peel,ih,run,Int.pow_succ,Int.mul_comm _ 2,Int.mul_assoc]

/-- A tail value v in the inverse recursion yields
    x + V = 2^n (T^n x + v) / 3^q after substitution.
    The identity with an integer indeterminate also clears
    the numerator of the binary congruence. -/
theorem shifted (n : Nat) (x v : Int) :
    den (tape n x) * x + (carry (tape n x) + 2^n * v) =
        2^n * (run n x + v) := by
  rw [← Int.add_assoc,endpoint,Int.mul_add]

theorem cutoff : 3^4 < (2:Nat)^7 ∧ (10:Nat)^7 < 3^15 := by decide

#print axioms cell
#print axioms endpoint
#print axioms shifted

end DualCrossing
