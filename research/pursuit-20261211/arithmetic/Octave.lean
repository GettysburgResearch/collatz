import WordTest

/-!
The integer arithmetic behind two uses of the real affine law.
The Fourier argument and limiting statements are written in OCTAVE.md.
-/
namespace Octave
open WordTest

theorem first (n j : Nat) : offset (n+1) j % 2 = j % 2 := by
  rw [offset,Nat.add_mod, Nat.mul_mod (slope n (j/2)), unit]
  omega

theorem inject (n j k : Nat) (hj : j < 2^n) (hk : k < 2^n)
    (hs : slope n j = slope n k) (he : offset n j = offset n k) : j = k := by
  induction n generalizing j k with
  | zero => simp at hj hk; omega
  | succ n ih =>
    have p : j % 2 = k % 2 := by rw [←first n j,he,first]
    rw [slope,slope,p] at hs
    have h := Nat.eq_of_mul_eq_mul_right (Nat.pow_pos (by decide : 0<3)) hs
    rw [offset,offset,p,h] at he
    rw [Nat.pow_succ] at hj hk
    have := ih (j/2) (k/2) (by omega) (by omega) h (by omega)
    omega

/-- At level r, a real x written as a/b has 3^r*x just below p.
The width is 1/d in numerator units. -/
def cell (d r p a b : Nat) : Prop :=
  d * (3^r*a) < d * (p*b) ∧ d * (p*b) ≤ d * (3^r*a) + b

theorem half_even (r p a b : Nat) :
    cell 2 r p a (2*b) ↔ cell 1 r (2*p) a b := by
  unfold cell
  rw [show p*(2*b)=2*p*b by grind]
  omega

/-- For the odd branch (3x+1)/2 the incoming numerator is 2p−3^r.
The equation handles a positive incoming label without subtraction. -/
theorem half_odd (r p q a b : Nat) (e : 2*p=q+3^r) :
    cell 2 r p (3*a+b) (2*b) ↔ cell 1 (r+1) q a b := by
  unfold cell
  rw [show p*(2*b)=q*b+3^r*b by grind,
    show 3^r*(3*a+b)=3^(r+1)*a+3^r*b by rw [Nat.pow_succ]; grind]
  omega

theorem outside (r p a b : Nat) (e : 2*p≤3^r) :
    ¬cell 2 r p (3*a+b) (2*b) := by
  unfold cell
  have := Nat.mul_le_mul_right b e
  rw [show p*(2*b)=2*p*b by grind, Nat.mul_add (3^r)]
  omega

theorem odd_label (r p q : Nat) (e : 2*p=q+3^r) : q%2=1 := by
  have h : 3^r%2=1 := by
    clear e
    induction r with
    | zero => rfl
    | succ r ih => rw [Nat.pow_succ,Nat.mul_mod,ih]
  omega

/-- One odd departure from q/3^(r+1) lands at p/3^r. -/
theorem grid (r p q : Nat) (e : 2*p=q+3^r) :
    3*q+3^(r+1) = 2*(3*p) := by rw [Nat.pow_succ]; omega

end Octave

#print axioms Octave.inject
#print axioms Octave.half_even
#print axioms Octave.half_odd
#print axioms Octave.outside
#print axioms Octave.odd_label
#print axioms Octave.grid
