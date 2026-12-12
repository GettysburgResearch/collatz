import Symbolic63Residual
import OneBit

/-! Two counted merges yield distinct weights at a single exact
integer offset.  The suffix is unrestricted. -/
namespace Runs
open Pointwise63.Atoms Symbolic63.Residual

def bits (x : Nat) : Nat → List Bool
  | 0 => []
  | n+1 => decide (x%2=1) :: bits (T x) n

theorem size (x n : Nat) : (bits x n).length = n := by
  induction n generalizing x <;> simp_all [bits]

theorem head (x n : Nat) :
    run x (n+1) = run (T x) n ∧ odds x (n+1) = x%2 + odds (T x) n := by
  induction n with
  | zero => simp [run,odds]
  | succ n ih =>
    rw [run,odds,ih.1,ih.2]
    simp [run,odds,Nat.add_assoc]

theorem equation (x n : Nat) :
    ones (bits x n) = odds x n ∧
    2^n*run x n = 3^odds x n*x + offset (bits x n) := by
  induction n generalizing x with
  | zero => simp [bits,ones,odds,offset,run]
  | succ n ih =>
    obtain ⟨count,h⟩ := ih (T x)
    have bit : (decide (x%2=1)).toNat = x%2 := by
      rcases (show x%2=0 ∨ x%2=1 by omega) with e|e <;> simp [e]
    rw [(head x n).1,(head x n).2,bits,ones,offset,bit,count,Nat.pow_add,
        Nat.pow_succ]
    have := congrArg (fun z => 3^odds (T x) n*z) (OneBit.branch x)
    grind

theorem suffix (u w : List Bool) :
    ones (u++w)=ones u+ones w ∧
    offset (u++w)=3^ones w*offset u+2^u.length*offset w := by
  induction u with
  | nil => simp [ones,offset]
  | cons b u ih =>
    rw [List.cons_append,ones,ones,offset,offset,ih.1,ih.2,Nat.pow_add,
      List.length_cons,Nat.pow_succ]
    grind

def together (x y n : Nat) := run x n=run y n ∧ odds x n=odds y n

theorem replace (x n : Nat)
    (a : together (2*x) (2*x+1) (n+1))
    (b : together (3*x) (3*x+2) n) (w : List Bool) :
    offset (bits x n ++ w)=offset (bits (3*x) n ++ w) ∧
    ones (bits x n ++ w)=ones (bits (3*x) n ++ w)+1 := by
  have e : T (2*x)=x := by unfold T; split <;> omega
  have o : T (2*x+1)=3*x+2 := by unfold T; split <;> omega
  unfold together at a b
  rw [(head _ _).1,(head (2*x+1) n).1,(head (2*x) n).2,
      (head (2*x+1) n).2,e,o] at a
  have q : odds x n=odds (3*x) n+1 := by omega
  have r : run x n=run (3*x) n := a.1.trans b.1.symm
  have h := (equation x n).2
  rw [q,r,(equation (3*x) n).2,Nat.pow_succ,←Nat.mul_assoc] at h
  have eq : offset (bits x n)=offset (bits (3*x) n) := by omega
  rw [(suffix _ _).1,(suffix _ _).1,(suffix _ _).2,(suffix _ _).2,
    size,size,eq,(equation _ _).1,(equation _ _).1,q]
  omega

end Runs
#print axioms Runs.size
#print axioms Runs.head
#print axioms Runs.equation
#print axioms Runs.suffix
#print axioms Runs.replace
