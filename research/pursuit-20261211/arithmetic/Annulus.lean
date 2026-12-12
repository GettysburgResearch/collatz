import Diagonal

/-!
One gap of size two contracts the residual by 3/4.  The invariants
also give the harmonic weight, uniqueness on one arrival level, and
the disjointness of threshold crossings for a single height.
-/
namespace Annulus
open Decode Fiber Symbolic63.Horizon

def rem (g : List Nat) := 2^g.sum - num g

theorem lap (g : List Nat) : rem (2::g) = 3 * rem g := by
  unfold rem
  rw [num,List.sum_cons,Nat.pow_add]
  omega

theorem laps (n : Nat) (g : List Nat) :
    rem (List.replicate n 2 ++ g) = 3^n * rem g ∧
    2^(List.replicate n 2 ++ g).sum = 4^n * 2^g.sum := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.replicate_succ,List.cons_append,lap,ih.1,List.sum_cons,Nat.pow_add 2 2,
        ih.2,show 3^(n+1)=3*3^n from Nat.pow_succ',show 4^(n+1)=4*4^n from Nat.pow_succ']
    constructor <;> simp [Nat.mul_assoc]

theorem harmonic (g : List Nat) (p : Positive g) (h : Diagonal.congruent g 1) :
    ∃ x, 0<x ∧ 2^g.sum = num g + rem g ∧ rem g = 3^g.length*x := by
  obtain ⟨x,hx,e⟩ := Diagonal.source g 1 (by decide) p h
  rw [Nat.mul_one] at e
  exact ⟨x,hx,by unfold rem; omega,by unfold rem; omega⟩

private theorem ordered {x y k l : Nat} (_a : x % 2 = 1) (b : y % 2 = 1)
    (h : 2^l*x = 2^k*y) : l ≤ k := by
  apply Nat.le_of_not_gt
  intro hk
  obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le (show k+1≤l from hk)
  rw [Nat.pow_add,Nat.pow_succ,Nat.mul_assoc,
      Nat.mul_assoc] at h
  have t := Nat.eq_of_mul_eq_mul_left (Nat.pow_pos (by decide)) h
  omega

theorem phase {x y k l n : Nat} (a : x % 2 = 1) (b : y % 2 = 1)
    (h : 3^n*x*2^l = 3^n*y*2^k) : x = y ∧ k = l := by
  have h' : 2^l*x=2^k*y := by
    apply Nat.eq_of_mul_eq_mul_left (Nat.pow_pos (by decide : 0 < 3) (n:=n))
    rw [Nat.mul_comm _ x,Nat.mul_comm (2^k),← Nat.mul_assoc,← Nat.mul_assoc,h]
  have eq := Nat.le_antisymm (ordered b a h'.symm) (ordered a b h')
  subst k
  exact ⟨Nat.eq_of_mul_eq_mul_left (Nat.pow_pos (by decide)) h',rfl⟩

theorem cross {x y q d : Nat} (_p : 0<q)
    (one : 3*q*x ≤ d ∧ d < 3*q*x+q)
    (two : 3*q*y ≤ d ∧ d < 3*q*y+q) :
    x=y := by
  have a : x ≤ y := by
    apply Nat.le_of_not_gt
    intro h
    have z := Nat.mul_le_mul_left (3*q) (show y+1≤x from h)
    rw [Nat.mul_succ] at z
    omega
  have b : y ≤ x := by
    apply Nat.le_of_not_gt
    intro h
    have z := Nat.mul_le_mul_left (3*q) (show x+1≤y from h)
    rw [Nat.mul_succ] at z
    omega
  omega

end Annulus
#print axioms Annulus.lap
#print axioms Annulus.laps
#print axioms Annulus.harmonic
#print axioms Annulus.phase
#print axioms Annulus.cross
