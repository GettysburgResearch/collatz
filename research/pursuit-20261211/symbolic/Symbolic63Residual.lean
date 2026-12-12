import Std

/-!
Dyadic residues in one right hand window.
The binary words are listed with the first branch on the left.
-/

namespace Symbolic63.Residual

def ones : List Bool → Nat
  | [] => 0
  | b::w => b.toNat + ones w

def offset : List Bool → Nat
  | [] => 0
  | b::w => b.toNat * 3^ones w + 2*offset w

private theorem odd_three (q : Nat) : (3:Nat)^q%2=1 := by
  induction q with
  | zero => rfl
  | succ q ih => rw [Nat.pow_succ',Nat.mul_mod,ih]

private theorem first (b : Bool) (w : List Bool) :
    offset (b::w)%2=b.toNat := by
  have e := odd_three (ones w)
  cases b <;> simp [offset] <;> omega

private theorem cancel {N a b c : Nat} (h : (a+b)%N=(a+c)%N) : b%N=c%N := by
  have e := congrArg (fun z => (N-a%N+z)%N) h
  rw [Nat.add_mod_mod,Nat.add_mod_mod,← Nat.add_assoc,← Nat.add_assoc] at e
  by_cases n : N=0
  · subst N; simp at h ⊢; exact h
  have lt := Nat.mod_lt a (show 0<N by omega)
  have z : N-a%N+a=N*(a/N+1) := by
    have v := Nat.mod_add_div a N
    rw [Nat.mul_add,Nat.mul_one]
    omega
  rwa [z,Nat.mul_add_mod,Nat.mul_add_mod] at e

/-- Injectivity on the fixed-weight slice already holds modulo 2^n. -/
theorem inject {u v : List Bool} (len : u.length=v.length) (count : ones u=ones v)
    (h : offset u%2^u.length=offset v%2^u.length) : u=v := by
  induction u generalizing v with
  | nil => cases v <;> simp_all
  | cons b u ih =>
    cases v with
    | nil => simp at len
    | cons c v =>
      rw [List.length_cons,List.length_cons] at len
      rw [List.length_cons,Nat.pow_succ'] at h
      have eq := congrArg (fun z => z%2) h
      simp only [Nat.mod_mod_of_dvd _ (Nat.dvd_mul_right 2 _),first] at eq
      have bc : b=c := by cases b <;> cases c <;> simp_all
      subst c
      rw [ones,ones] at count
      have kw := Nat.add_left_cancel count
      rw [offset,offset,kw] at h
      have e := cancel h
      rw [Nat.mul_mod_mul_left,Nat.mul_mod_mul_left] at e
      exact congrArg (List.cons b) (ih (by omega) kw (by omega))

def residue (n j D B : Nat) : Prop := B%2^(n+1)=(2^n+3^j*D)%2^(n+1)

/-- Under the window bound the odd lift in the congruence is positive. -/
theorem lift_iff {n j D B : Nat} (small : 3^j*D<2^n) :
    residue n j D B ↔ ∃ x, 0<x ∧ x%2=1 ∧ B=2^n*x+3^j*D := by
  have lt : 2^n+3^j*D<2^(n+1) := by rw [Nat.pow_succ]; omega
  unfold residue
  rw [Nat.mod_eq_of_lt lt]
  constructor
  · intro h
    refine ⟨2*(B/2^(n+1))+1,by omega,by omega,?_⟩
    have e := Nat.mod_add_div B (2^(n+1))
    rw [h] at e
    rw [Nat.mul_add (2^n),← Nat.mul_assoc,show 2^n*2=2^(n+1) by rw [Nat.pow_succ],Nat.mul_one]
    omega
  · rintro ⟨x,_,ox,rfl⟩
    have eq : 2^n*x + 3^j*D = 2^(n+1)*(x/2) + (2^n+3^j*D) := by
      have h := congrArg (fun z => 2^n*z) (show x=2*(x/2)+1 by omega)
      rw [Nat.mul_add,← Nat.mul_assoc,show 2^n*2=2^(n+1) by rw [Nat.pow_succ],Nat.mul_one] at h
      omega
    rw [eq,Nat.mul_add_mod,Nat.mod_eq_of_lt lt]

theorem unique {n j D D' B : Nat} (small : 3^j*D<2^n) (small' : 3^j*D'<2^n)
    (h : residue n j D B) (h' : residue n j D' B) : D=D' := by
  have a : 2^n+3^j*D<2^(n+1) := by rw [Nat.pow_succ]; omega
  have b : 2^n+3^j*D'<2^(n+1) := by rw [Nat.pow_succ]; omega
  unfold residue at h h'
  rw [Nat.mod_eq_of_lt a] at h
  rw [Nat.mod_eq_of_lt b] at h'
  exact Nat.eq_of_mul_eq_mul_left (Nat.pow_pos (by decide : 0<3))
    (Nat.add_left_cancel (h.symm.trans h'))

theorem same_word {u v : List Bool} {n j D : Nat}
    (hu : u.length=n) (hv : v.length=n) (count : ones u=ones v)
    (a : residue n j D (offset u)) (b : residue n j D (offset v)) :
    u=v := by
  apply inject (hu.trans hv.symm) count
  have x := congrArg (fun z => z%2^n) (a.trans b.symm)
  rw [hu]
  simpa only [Nat.mod_mod_of_dvd _ (Nat.pow_dvd_pow 2 (show n≤n+1 by omega))] using x

/-- The recorded ternary label u represents −D/2^k. -/
theorem record {n j r x k D B u : Nat} (e : B=2^n*x+3^j*D) :
    3^(j+r) ∣ (B-2^n*x)+3^j*(2^k*u) ↔ 3^r ∣ D+2^k*u := by
  rw [e,Nat.add_sub_cancel_left,← Nat.mul_add,Nat.pow_add]
  exact Nat.mul_dvd_mul_iff_left (Nat.pow_pos (by decide))

/-- An absolute upper bound hi on the multiplicities bounds
    the mass of a list by its threshold part and its upper tail. -/
theorem levels (xs : List Nat) (lo hi : Nat) (cap : ∀ z∈xs, z≤hi) :
    xs.sum ≤ lo*xs.length+hi*(xs.filter (fun z => decide (lo≤z))).length := by
  induction xs with
  | nil => simp
  | cons a l ih =>
    have h := ih (fun z hz => cap z (by simp [hz]))
    have ha := cap a (by simp)
    simp only [List.sum_cons,List.length_cons,Nat.mul_succ,List.filter_cons]
    by_cases e : lo≤a
    · rw [ite_eq_left (by simp [e]),List.length_cons,Nat.mul_succ]
      omega
    · rw [ite_eq_right (by simp [e])]
      omega

end Symbolic63.Residual

#print axioms Symbolic63.Residual.inject
#print axioms Symbolic63.Residual.lift_iff
#print axioms Symbolic63.Residual.unique
#print axioms Symbolic63.Residual.same_word
#print axioms Symbolic63.Residual.record
#print axioms Symbolic63.Residual.levels
