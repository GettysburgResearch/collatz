import Symbolic63Residual

/-!
The right residue window as an actual signed trajectory. The word is in
time order. We also compute the difference between the numbers of completions
to the adjacent central weights of an odd length.
-/

namespace SplitClock
open Symbolic63.Residual

def path (D : Int) : Int → List Bool → Int → Prop
 | x, [], y => x=y
 | x, b::w, y => x%2=b.toNat ∧
     path D ((3^b.toNat*x+D*b.toNat)/2) w y

private theorem unit (n : Nat) : (3:Int)^n % 2 = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Int.pow_succ,Int.mul_emod,ih]; decide

theorem actual {D : Int} (odd : D%2=1) (w : List Bool) (x y : Int) :
    path D x w y ↔ 3^ones w*x+D*offset w=2^w.length*y := by
  induction w generalizing x with
  | nil => simp [path,ones,offset]
  | cons b w ih =>
    have e : 3^ones (b::w)*x+D*offset (b::w) =
           3^ones w * (3^b.toNat*x+D*b.toNat) + 2*(D*offset w) := by
      rw [ones,offset,Int.pow_add,Int.natCast_add,Int.natCast_mul,
          Int.natCast_mul,Int.natCast_pow]
      grind
    rw [path,ih,e,List.length_cons,Int.pow_succ]
    let z := 3^b.toNat*x+D*b.toNat
    have a : z%2=0 ↔ x%2=b.toNat := by
      unfold z
      rw [Int.add_emod,Int.mul_emod,unit,Int.mul_emod D,odd]
      cases b <;> simp <;> omega
    constructor
    · rintro ⟨p,h⟩
      have u : z = z/2*2 := by have := a.mpr p;omega
      change 3^ones w*z+2*(D*offset w) = _
      change 3^ones w*(z/2) + _ = _ at h
      rw [u]
      grind
    · intro h
      change 3^ones w*z+2*(D*offset w) = _ at h
      have r : 3^ones w*z%2=0 := by
        rw [Int.mul_assoc (2^w.length),Int.mul_left_comm (2^w.length)] at h
        omega
      rw [Int.mul_emod,unit,Int.one_mul,Int.emod_emod] at r
      refine ⟨a.mp r,?_⟩
      change 3^ones w*(z/2) + _ = _
      have u : z = z/2*2 := by omega
      rw [u] at h
      grind

theorem window {j v p : Nat} {w : List Bool} (q : ones w=j+v)
    (small : 3^v*p<2^w.length) :
    residue w.length v p (offset w) ↔
      ∃ y : Nat, 0<y ∧ y%2=1 ∧ path (3^j) (-(p:Int)) w (3^j*y) := by
  rw [lift_iff small]
  have nz : (3:Int)^j≠0 := by have := unit j; omega
  refine exists_congr (fun y => and_congr_right (fun _ =>
     and_congr_right (fun _ => ?_)))
  rw [actual (unit j),q,Int.pow_add]
  have equivalence : offset w = 2^w.length*y+3^v*p ↔
      (offset w:Int) = (2:Int)^w.length*y+3^v*p := by
    have r := Int.ofNat_inj (m:=offset w) (n:=2^w.length*y+3^v*p)
    simp only [Int.natCast_add,Int.natCast_mul,Int.natCast_pow] at r
    exact r.symm
  rw [equivalence]
  constructor
  · intro e
    rw [e]
    grind
  · intro e
    apply Int.eq_of_mul_eq_mul_left nz
    grind

def ways : Nat → Nat → Nat
 | 0, _ => 1
 | _+1, 0 => 1
 | a+1, b+1 => ways (a+1) b + ways a (b+1)

theorem balance (a b : Nat) :
    (a+1)*ways (a+1) b = (b+1)*ways a (b+1) := by
  induction a generalizing b with
  | zero =>
    induction b with
    | zero => simp [ways]
    | succ b ih =>
      rw [ways.eq_3 0 b]
      simp only [ways.eq_1] at *
      omega
  | succ a ih =>
    induction b with
    | zero =>
      have r := ih 0
      rw [ways.eq_2] at r
      rw [ways.eq_2, ways.eq_3 a 0,ways.eq_2]
      omega
    | succ b hb =>
      have r := ih (b+1)
      have t := ways.eq_3 a b
      rw [ways.eq_3 (a+1) b,ways.eq_3 a (b+1)]
      grind

theorem central {a b u z t : Nat} (e : u+a=t) (f : z+b=t) :
    (a+b+2)*ways (a+1) b + z*(ways (a+1) b+ways a (b+1)) =
    (a+b+2)*ways a (b+1) + u*(ways (a+1) b+ways a (b+1)) := by
  have := balance a b
  grind

end SplitClock

#print axioms SplitClock.actual
#print axioms SplitClock.window
#print axioms SplitClock.balance
#print axioms SplitClock.central
