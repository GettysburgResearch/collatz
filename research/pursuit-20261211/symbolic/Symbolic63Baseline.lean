import Std

/-!
Cleared arithmetic for the first odd lift.
Use m = 3^j and n = 2^s, with B = 2^s Z_j.
-/
namespace Symbolic63.Baseline

theorem below {x y m n B : Nat} (hx : x<2*m) (hn : 0<n)
    (e : n*x=m*y+B) : y<2*n := by
  apply Nat.lt_of_mul_lt_mul_left (a:=m)
  have lt := Nat.mul_lt_mul_of_pos_left hx hn
  rw [e,show n*(2*m)=m*(2*n) by grind] at lt
  omega

theorem translate {x y m n B : Nat} (e : n*x=m*y+B) (l : Nat) :
    n*(x+2*m*l)=m*(y+2*n*l)+B := by
  rw [Nat.mul_add,e,Nat.mul_add m]
  grind

theorem first_cut {x y m n B : Nat} (hx : x<2*m) (hn : 0<n)
    (hy : 0<y) (e : n*x=m*y+B) (l : Nat) : y+2*n*l<2*n ↔ l=0 := by
  constructor
  · intro h
    by_cases hne : l=0
    · exact hne
    have p := Nat.mul_le_mul_left (2*n) (show 1≤l by omega)
    omega
  · rintro rfl
    simpa using below hx hn e

theorem octave {m s y : Nat} (low : 2^m≤y) (high : y<2^(m+1)) :
    y<2*2^s ↔ m≤s := by
  rw [← Nat.pow_succ']
  constructor
  · intro h
    have a := (Nat.pow_lt_pow_iff_right (by decide : 1<2)).mp (Nat.lt_of_le_of_lt low h)
    omega
  · intro h
    exact Nat.lt_of_lt_of_le high (Nat.pow_le_pow_right (by decide) (show m+1≤s+1 by omega))

/-- The j-th zero-based one occurs after at least m positions
    precisely when at most j ones occur before m. -/
theorem cutoff {q : Nat → Nat} (mono : ∀ i k, i≤k → q i≤q k)
    {e j : Nat} (left : q e=j) (right : q (e+1)=j+1) (m : Nat) :
    q m≤j ↔ m≤e := by
  constructor
  · intro h
    by_cases bad : m≤e
    · exact bad
    have z := mono (e+1) m (by omega)
    omega
  · intro h
    have z := mono m e h
    omega

/-- With source Y = y + 2 n l and t = a/b the omitted summand
    b_j(Y,t)/Y equals n a /(Y*(m b Y+n a)). -/
theorem tail (y m n l a b : Nat) :
    let Y := y+2*n*l
    (n*a)*(m*b*(2*n*l)^2) ≤ (n*a)*(Y*(m*b*Y+n*a)) := by
  dsimp
  have h : 2*n*l≤y+2*n*l := by omega
  apply Nat.mul_le_mul_left
  have e := Nat.mul_le_mul_left (m*b) (Nat.pow_le_pow_left h 2)
  exact Nat.le_trans e (by rw [Nat.pow_two]; grind)

end Symbolic63.Baseline
#print axioms Symbolic63.Baseline.below
#print axioms Symbolic63.Baseline.translate
#print axioms Symbolic63.Baseline.first_cut
#print axioms Symbolic63.Baseline.octave
#print axioms Symbolic63.Baseline.cutoff
#print axioms Symbolic63.Baseline.tail
