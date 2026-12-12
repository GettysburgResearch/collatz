import OneBit

/-! A single congruence with the first m input bits unrestricted.
No stopping or trajectory operation occurs in the definition tested. -/
namespace WordTest
open Pointwise63.Atoms

def slope : Nat → Nat → Nat
 | 0, _ => 1
 | n+1, j => slope n (j/2)*3^(j%2)

def offset : Nat → Nat → Nat
 | 0, _ => 0
 | n+1, j => 2*offset n (j/2)+slope n (j/2)*(j%2)

def test (n j x : Nat) : Prop :=
  (slope n j*x+offset n j) % 2^(n+1) = 2^n

instance (n j x : Nat) : Decidable (test n j x) := by
  unfold test
  infer_instance

def count (n M : Nat) :=
  ((List.range M).map (fun x =>
    ((List.range (2^n)).filter (fun j => decide (test n j x))).length)).sum

theorem unit (n j : Nat) : slope n j % 2 = 1 := by
  induction n generalizing j with
  | zero => rfl
  | succ n ih =>
    rw [slope,Nat.mul_mod,ih]
    rcases (show j%2=0 ∨ j%2=1 by omega) with e|e <;> rw [e] <;> decide

theorem peel (n j x : Nat) :
    test (n+1) j x ↔ j%2=x%2 ∧ test n (j/2) (T x) := by
  unfold test
  have a : slope (n+1) j*x+offset (n+1) j =
      2*offset n (j/2)+slope n (j/2)*(3^(j%2)*x+j%2) := by
    rw [slope,offset]
    grind
  rw [a,Nat.pow_succ 2 (n+1),Nat.mul_comm (2^(n+1)) 2]
  by_cases p : j%2=x%2
  · rw [p,← OneBit.branch,show 2*offset n (j/2) + slope n (j/2)*(2*T x)=
        2*(slope n (j/2)*T x+offset n (j/2)) by grind,
      Nat.mul_mod_mul_left]
    have e : 2^(n+1)=2*2^n := by rw [Nat.pow_succ]; omega
    omega
  · have h : slope n (j/2)*(3^(j%2)*x+j%2)%2=1 := by
      rw [Nat.mul_mod,unit]
      rcases (show j%2=0 ∨ j%2=1 by omega) with e|e <;> rw [e] <;> omega
    have e : 2^(n+1)%2=0 := by rw [Nat.pow_succ]; omega
    constructor
    · intro bad
      have w := congrArg (fun v : Nat => v%2) bad
      simp only [Nat.mod_mod_of_dvd _ (Nat.dvd_mul_right 2 _)] at w
      omega
    · exact fun q => False.elim (p q.1)

def code (x : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => x%2 + 2*code (T x) n

theorem small (x n : Nat) : code x n < 2^n := by
  induction n generalizing x with
  | zero => exact Nat.zero_lt_one
  | succ n ih => rw [code,Nat.pow_succ]; have := ih (T x); omega

theorem unique (n j x : Nat) (h : j<2^n) :
    test n j x ↔ j=code x n ∧ run x n%2=1 := by
  induction n generalizing j x with
  | zero =>
    have : j=0 := by simpa using h
    simp [test,slope,offset,run,code,this]
  | succ n ih =>
    have a : run x (n+1)=run (T x) n := by
      clear ih h
      induction n with
      | zero => rfl
      | succ n ih => rw [run,ih]; rfl
    rw [Nat.pow_succ] at h
    rw [peel,ih (j/2) (T x) (by omega),a,code]
    omega

theorem row (n x : Nat) :
    ((List.range (2^n)).filter (fun j => decide (test n j x))).length =
          run x n % 2 := by
  let l := (List.range (2^n)).filter (fun j => decide (test n j x))
  have d : l.Nodup := List.nodup_range.filter _
  have mem (j) : j ∈ l ↔ j=code x n ∧ run x n%2=1 := by
    simp only [l,List.mem_filter,List.mem_range,decide_eq_true_eq]
    constructor
    · intro h
      exact (unique n j x h.1).mp h.2
    · intro h
      have p : j < 2^n := h.1.symm ▸ small x n
      exact ⟨p,(unique n j x p).mpr h⟩
  change l.length = _
  cases q : l with
  | nil =>
    have h := mem (code x n)
    rw [q] at h
    simp at h
    rw [List.length_nil]
    omega
  | cons a r =>
    have ma := (mem a).mp (by simp [q])
    rw [q,List.nodup_cons] at d
    have empty : r=[] := by
      cases r with
      | nil => rfl
      | cons b s =>
        have mb := (mem b).mp (by simp [q])
        have : a=b := ma.1.trans mb.1.symm
        exact False.elim (d.1 (by simp [this]))
    simp [empty,ma.2]

theorem census (n M : Nat) :
    count n M = ((List.range M).map (fun x => run x n % 2)).sum := by
  simp only [count,row]

end WordTest
#print axioms WordTest.peel
#print axioms WordTest.small
#print axioms WordTest.unique
#print axioms WordTest.row
#print axioms WordTest.census
