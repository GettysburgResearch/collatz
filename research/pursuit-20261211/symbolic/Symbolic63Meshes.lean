import Decode

/-!
Integer mesh transport for the real geometric transfer operator.
D denotes the final odd denominator. Each reverse step multiplies it
by three. The words in 'via' are in reverse chronological order.
-/
namespace Symbolic63.Meshes
open Decode

private theorem factor (n : Nat) (hn : 0 < n) :
    ∃ a q : Nat, q%2=1 ∧ n=2^a*q := by
  by_cases h : n%2=0
  · obtain ⟨a,q,o,e⟩ := factor (n/2) (by omega)
    refine ⟨a+1,q,o,?_⟩
    rw [Nat.pow_succ,Nat.mul_right_comm]
    omega
  · exact ⟨0,n,by omega,by simp⟩
termination_by n
decreasing_by omega

theorem factor_unique (a b x y : Nat) (ox : x%2=1) (oy : y%2=1)
    (h : 2^a*x=2^b*y) : a=b ∧ x=y := by
  induction a generalizing b with
  | zero =>
    cases b with
    | zero => simp_all
    | succ b =>
      rw [Nat.pow_succ,Nat.mul_right_comm] at h
      simp at h
      omega
  | succ a ih =>
    cases b with
    | zero =>
      rw [Nat.pow_succ,Nat.mul_right_comm] at h
      simp at h
      omega
    | succ b =>
      rw [Nat.pow_succ,Nat.pow_succ,Nat.mul_right_comm,
          Nat.mul_right_comm (2^b)] at h
      obtain ⟨rfl,rfl⟩ := ih _ (Nat.eq_of_mul_eq_mul_right (by decide : 0<2) h)
      simp

def step (D p a q : Nat) : Prop :=
  0 < a ∧ q%2=1 ∧ p+D=2^a*q

theorem step_exists {D p : Nat} (od : D%2=1) (op : p%2=1) :
    ∃ a q, step D p a q := by
  obtain ⟨a,q,oq,e⟩ := factor (p+D) (by omega)
  refine ⟨a,q,?_,oq,e⟩
  cases a with
  | zero => simp at e; omega
  | succ => omega

theorem preimage {D a q : Nat} (od : D%2=1) (oq : q%2=1)
    (ha : 0<a) (h : D<2^a*q) :
    let p := 2^a*q-D
    0<p ∧ p%2=1 ∧ step D p a q := by
  dsimp [step]
  have even : (2^a*q)%2=0 := by
    obtain ⟨b,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt ha)
    rw [Nat.pow_succ,Nat.mul_right_comm]
    omega
  omega

/-- The positive odd labels giving a fixed next odd label q. -/
theorem parents {D p q : Nat} (op : p%2=1) (oq : q%2=1) :
    (∃ a, step D p a q) ↔
    ∃ a, 0<a ∧ D<2^a*q ∧ p=2^a*q-D := by
  constructor
  · rintro ⟨a,ha,_,h⟩
    exact ⟨a,ha,by omega,by omega⟩
  · rintro ⟨a,ha,h,e⟩
    exact ⟨a,ha,oq,by omega⟩

def via (D p : Nat) : List Nat → Nat → Prop
  | [], y => p=y
  | a::g, y => ∃ z, via (3*D) p g z ∧ step D z a y

/-- The full backward word can be tested using one affine equation.
    There is no extra residue condition once p is allowed at the
    denominator with g.length more factors of three. -/
theorem trace {D p y : Nat} {g : List Nat} (od : D%2=1)
    (op : p%2=1) (oy : y%2=1) (pos : ∀ a ∈ g, 0<a) :
    via D p g y ↔ 2^g.sum*y=p+D*num g := by
  induction g generalizing y D with
  | nil => simp [via,num,eq_comm]
  | cons a g ih =>
    have a1 := pos a (by simp)
    have ho : (3*D)%2=1 := by omega
    have pg : ∀ b ∈ g, 0<b := fun b hb => pos b (by simp [hb])
    rw [via,List.sum_cons,Nat.pow_add,num]
    constructor
    · rintro ⟨z,hz,_,_,h⟩
      have oz : z%2=1 := by
        obtain ⟨b,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt a1)
        rw [Nat.pow_succ,Nat.mul_right_comm] at h
        omega
      have e := (ih ho oz pg).mp hz
      have e' := congrArg (fun n => 2^g.sum*n) h
      grind
    · intro h
      have lt : D<2^a*y := by
        apply Nat.lt_of_mul_lt_mul_left (a:=2^g.sum)
        grind
      obtain ⟨_,oz,hz⟩ := preimage od oy a1 lt
      refine ⟨_,(ih ho oz pg).mpr ?_,hz⟩
      have e := congrArg (fun n => 2^g.sum*n) hz.2.2
      grind

theorem deterministic {D p y z : Nat} {g h : List Nat}
    (e : g.length=h.length) (v : via D p g y) (w : via D p h z) :
    g=h ∧ y=z := by
  induction g generalizing D h y z with
  | nil =>
    cases h with
    | nil => simp_all [via]
    | cons => simp at e
  | cons a g ih =>
    cases h with
    | nil => simp at e
    | cons b h =>
      obtain ⟨x,vx,_,oy,ey⟩ := v
      obtain ⟨u,wu,_,oz,ez⟩ := w
      obtain ⟨rfl,rfl⟩ := ih (by simpa using e : g.length=h.length) vx wu
      obtain ⟨rfl,rfl⟩ := factor_unique a b y z oy oz (ey.symm.trans ez)
      exact ⟨rfl,rfl⟩

end Symbolic63.Meshes

#print axioms Symbolic63.Meshes.factor_unique
#print axioms Symbolic63.Meshes.step_exists
#print axioms Symbolic63.Meshes.preimage
#print axioms Symbolic63.Meshes.parents
#print axioms Symbolic63.Meshes.trace
#print axioms Symbolic63.Meshes.deterministic
