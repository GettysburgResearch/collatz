import Std

/-!
Finite inequalities from BUTTERFLY.md.
Distances, magnitudes and squared magnitudes are integer surrogates
in separate statements. Each inequality is homogeneous, so rational
versions follow by clearing denominators.
-/

namespace Collatz.Butterfly

def pos (t x : Nat) : Nat := x-t

/-- Retain the two grades separately at the input.
All four values are squared magnitudes. -/
theorem singleGrade (t a b u v : Nat) (e : a+b = 2*(u+v)) :
    2*(pos t u + pos t v + if t ≤ min u v then t else 0)
      ≤ pos t a + pos t b := by
  unfold pos
  split <;> omega

def total (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | m+1 => total f m + f m

/-- One boundary of the grade range is padded by zero at each end.
All the potentials together include the charges on sibling pairs. -/
theorem gradeSum (P Q : Nat → Nat) (zero : P 0 = 0)
    (drop : ∀ j, 2*Q j ≤ P j + P (j+1))
    (n : Nat) : 2 * total Q n + P n ≤ 2 * total P (n+1) := by
  induction n with
  | zero => simp [total, zero]
  | succ n ih =>
    have := drop n
    have eq : total Q (n+1) = total Q n + Q n := rfl
    have ep : total P (n+1+1) = total P (n+1) + P (n+1) := rfl
    omega

theorem finalZero (P Q : Nat → Nat) (zero : P 0 = 0)
    (drop : ∀ j, 2*Q j ≤ P j + P (j+1)) (n : Nat)
    (endZero : P n = 0) :
    total Q n ≤ total P n := by
  have := gradeSum P Q zero drop n
  rw [total, endZero] at this
  omega

/-- At the distinguished grade let a,b be the parent magnitudes and
c,d their sibling magnitudes. The final premise follows from phase
separation by at least one half and the shared grandparent. -/
theorem anchor (a b c d u : Nat) (ab : a ≤ b + 2*u)
    (ba : b ≤ a + 2*u) (phase : b ≤ 2*(2*u+c+d)) :
    a+b ≤ 10*u + 4*min a c + 4*min b d := by
  omega

/-- Crossing a string of consecutive grades only uses the charges
at the crossed edges. The first statement is the left-to-right
estimate and the second one is the right-to-left estimate. -/
theorem alongGrades (P D : Nat → Nat)
    (up : ∀ j, P (j+1) ≤ P j + 2*D j)
    (down : ∀ j, P j ≤ P (j+1) + 2*D j) (i n : Nat) :
    P (i+n) + 2*total D i ≤ P i + 2*total D (i+n) ∧
    P i + 2*total D i ≤ P (i+n) + 2*total D (i+n) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have := up (i+n)
    have := down (i+n)
    rw [← Nat.add_assoc]
    have eq : total D (i+n+1) = total D (i+n) + D (i+n) := rfl
    omega

/-- In the real coordinate scale by the common trit denominator,
then by an optional additional denominator. The grid spacing is L.
The integer z accounts for a change of the trit residue and wrap. -/
theorem packetUnique (L x y z : Int)
    (hx : -L ≤ 4*x ∧ 4*x ≤ L) (hy : -L ≤ 4*y ∧ 4*y ≤ L)
    (hL : 0 < L) (h : x-y = L*z) :
    x = y ∧ z = 0 := by
  rcases Int.lt_trichotomy z 0 with hn | hz | hp
  · have he := Int.mul_le_mul_of_nonneg_left (show z ≤ -1 by omega)
      (show 0 ≤ L by omega)
    rw [Int.mul_neg, Int.mul_one] at he
    omega
  · subst z
    rw [Int.mul_zero] at h
    omega
  · have he := Int.mul_le_mul_of_nonneg_left (show 1 ≤ z by omega)
      (show 0 ≤ L by omega)
    rw [Int.mul_one] at he
    omega

/-- The distinguished phase is separated from both 1 and -1.
This is the positive-frequency version in turns scaled by L. -/
theorem awayFromHalf (L x z : Int)
    (hL : 0 < L) (hx : L ≤ 8*x ∧ 4*x ≤ L) :
    4*(2*x-L*z) ≤ -L ∨ L ≤ 4*(2*x-L*z) := by
  by_cases hp : 0 < z
  · have he := Int.mul_le_mul_of_nonneg_left (show 1 ≤ z by omega)
      (show 0 ≤ L by omega)
    rw [Int.mul_one] at he
    omega
  · have he := Int.mul_le_mul_of_nonneg_left (show z ≤ 0 by omega)
      (show 0 ≤ L by omega)
    rw [Int.mul_zero] at he
    omega

end Collatz.Butterfly

#print axioms Collatz.Butterfly.singleGrade
#print axioms Collatz.Butterfly.gradeSum
#print axioms Collatz.Butterfly.finalZero
#print axioms Collatz.Butterfly.anchor
#print axioms Collatz.Butterfly.alongGrades
#print axioms Collatz.Butterfly.packetUnique
#print axioms Collatz.Butterfly.awayFromHalf
