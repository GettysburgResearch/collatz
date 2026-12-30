import Std
/-!
The odd-difference carry of Pairs, without the optional extra radius.
'Certified' is the interface for the external finite table. This file
does not assume any particular instance and does not use native_decide.
-/
namespace Carry

set_option maxHeartbeats 2000000

def Covers (D : Int → Prop) (B : Int) : Prop :=
  ∀ t : Int, t%2=1 → -9*B ≤ 2*t → 2*t ≤ 9*B → D t

def Certified (C : Int → Prop) (P Q : Int) : Prop :=
  ∀ R : Int, R%2=1 → -(P+9*Q) ≤ 2*R → 2*R ≤ P+9*Q →
    ∀ s : Int, ∃ j : Int, -4 ≤ j ∧ j ≤ 4 ∧ (s-j)%2=1 ∧ C (R+P*j)

def Join (C D : Int → Prop) (P B : Int) (t : Int) : Prop :=
  ∃ x y, C x ∧ D y ∧ t = B*x+P*y

theorem bez (B t : Int) (odd : B%2=1) (a : Nat) :
    ∃ z r : Int, t = 2^a*z+B*r := by
  induction a generalizing t with
  | zero => exact ⟨t,0,by simp⟩
  | succ a ih =>
    by_cases h : t%2=0
    · obtain ⟨z,r,hz⟩ := ih (t/2)
      have : 2*(t/2)=t := by omega
      exact ⟨z,2*r,by rw [Int.pow_succ]; grind⟩
    · obtain ⟨z,r,hz⟩ := ih ((t-B)/2)
      have : 2*((t-B)/2)=t-B := by omega
      exact ⟨z,2*r+1,by rw [Int.pow_succ]; grind⟩

theorem centered (B t : Int) (odd : B%2=1) (pos : B>0) (a : Nat) :
    ∃ z r : Int, t = 2^a*z+B*r ∧ -B ≤ 2*z ∧ 2*z ≤ B := by
  obtain ⟨z,r,e⟩ := bez B t odd a
  have t0 := Int.emod_add_mul_ediv z B
  have n0 := Int.emod_nonneg z (by omega : B ≠ 0)
  have l0 := Int.emod_lt_of_pos z pos
  by_cases h : 2*(z%B) ≤ B
  · exact ⟨z%B,r+2^a*(z/B), by grind,by omega,h⟩
  · exact ⟨z%B-B,r+2^a*(z/B+1),by grind,by omega,by omega⟩

theorem join {a : Nat} (ha : 0<a) {B Q : Int} (odd : B%2=1) (pos : B>0)
    {C D : Int → Prop} (tile : Certified C (2^a) Q) (tail : Covers D B) :
    Covers (Join C D (2^a) B) (Q*B) := by
  intro t ot lo hi
  obtain ⟨z,r,e,zl,zh⟩ := centered B t odd pos a
  have ep : (2:Int)^a % 2=0 := by
    obtain ⟨a,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : a≠0)
    rw [Int.pow_succ]; omega
  have ro : r%2=1 := by
    rw [e,Int.add_emod, Int.mul_emod, Int.mul_emod B,ep,odd] at ot
    simpa using ot
  have pp : (0:Int) < 2^a := Int.pow_pos (by decide)
  have a0 := Int.mul_le_mul_of_nonneg_left zl (Int.le_of_lt pp)
  have a1 := Int.mul_le_mul_of_nonneg_left zh (Int.le_of_lt pp)
  have rl : -(2^a+9*Q) ≤ 2*r := by
    apply Int.le_of_mul_le_mul_left _ pos
    grind
  have rh : 2*r ≤ 2^a+9*Q := by
    apply Int.le_of_mul_le_mul_left _ pos
    grind
  obtain ⟨j,jl,jh,oj,c⟩ := tile r ro rl rh z
  have w0 := Int.mul_le_mul_of_nonneg_left jl (Int.le_of_lt pos)
  have w1 := Int.mul_le_mul_of_nonneg_left jh (Int.le_of_lt pos)
  have oy : (z-B*j)%2=1 := by
    have : (B*j)%2=j%2 := by rw [Int.mul_emod,odd];simp
    omega
  have d := tail (z-B*j) oy (by omega) (by omega)
  exact ⟨_,_,c,d,by grind⟩


/-- Chronological parity words with length, weight and affine numerator. -/
inductive Word : Nat → Nat → Int → Prop
  | nil : Word 0 0 0
  | even {n k c} : Word n k c → Word (n+1) k (2*c)
  | odd {n k c} : Word n k c → Word (n+1) (k+1) (3^k+2*c)

theorem Word.append {m i n k : Nat} {u v : Int} (hu : Word m i u) (hv : Word n k v) :
    Word (m+n) (i+k) (3^k*u+2^m*v) := by
  induction hu with
  | nil => simpa using hv
  | @even m i u _ ih =>
    rw [Nat.succ_add, Int.pow_succ]
    rw [show (3:Int)^k*(2*u)+2^m*2*v=2*(3^k*u+2^m*v) by grind]
    exact Word.even ih
  | @odd m i u _ ih =>
    rw [Nat.succ_add,Nat.succ_add,Int.pow_succ]
    have hh := Word.odd ih
    rw [Int.pow_add] at hh
    rw [show (3:Int)^k*(3^i+2*u)+2^m*2*v=3^i*3^k+2*(3^k*u+2^m*v) by grind]
    exact hh

def Differences (n k : Nat) (t : Int) : Prop :=
  ∃ u v : Int, Word n k u ∧ Word n k v ∧ t=u-v

theorem prepend {a b n k : Nat} (ha : a>0)
    (tile : Certified (Differences a b) (2^a) (3^b))
    (tail : Covers (Differences n k) (3^k)) :
    Covers (Differences (a+n) (b+k)) (3^(b+k)) := by
  have pos : (0:Int)<3^k := Int.pow_pos (by decide)
  have odd : ∀ j : Nat, (3:Int)^j%2=1 := by
    intro j
    induction j with
    | zero => decide
    | succ j ih => rw [Int.pow_succ, Int.mul_emod,ih];decide
  rw [Int.pow_add]
  intro t hot lo hi
  obtain ⟨_,_,⟨u,v,U,V,rfl⟩,⟨x,y,X,Y,rfl⟩,rfl⟩ := join ha (odd k) pos tile tail t hot lo hi
  exact ⟨_,_,U.append X,V.append Y,by grind⟩

def CertifiedList : List (Nat × Nat) → Prop
| [] => True
| (a,b)::ts => a > 0 ∧ Certified (Differences a b) (2^a) (3^b) ∧ CertifiedList ts

theorem assemble (ts : List (Nat × Nat)) (h : CertifiedList ts) {n k : Nat}
    (base : Covers (Differences n k) (3^k)) :
    Covers (Differences ((ts.map Prod.fst).sum+n) ((ts.map Prod.snd).sum+k))
      (3^((ts.map Prod.snd).sum+k)) := by
  induction ts with
  | nil => simpa using base
  | cons t ts ih =>
    obtain ⟨a,b⟩ := t
    simp only [CertifiedList] at h
    simpa [Nat.add_assoc] using prepend h.1 h.2.1 (ih h.2.2)

end Carry
#print axioms Carry.assemble
