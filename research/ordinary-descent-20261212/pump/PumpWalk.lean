import Mathlib.Data.Fintype.Card
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-! A highest cycle mean attained by a finite walk, and an additive
error bound valid on every walk. Signed integer weights are allowed. -/
namespace OrdinaryDescent.Pump
variable {Q : Type} {E : Q → Q → ℤ → Prop}

inductive Walk (E : Q → Q → ℤ → Prop) : Q → Q → ℕ → ℤ → Prop where
  | nil {x} : Walk E x x 0 0
  | snoc {x y z l w v} : Walk E x y l w → E y z v → Walk E x z (l+1) (w+v)

theorem Walk.join {x y z : Q} {l m : ℕ} {w v : ℤ}
    (p : Walk E x y l w) (q : Walk E y z m v) :
    Walk E x z (l+m) (w+v) := by
  induction q with
  | nil => simpa using p
  | snoc _ e ih =>
    rw [← add_assoc,← add_assoc]
    exact .snoc ih e

theorem Walk.cap {M : ℕ} (cost : ∀ x y w, E x y w → w ≤ M)
    {x y : Q} {l : ℕ} {w : ℤ} (p : Walk E x y l w) : w ≤ (l:ℤ)*M := by
  induction p with
  | nil => simp
  | snoc _ e ih =>
    have h := cost _ _ _ e
    rw [Nat.cast_succ,add_mul,one_mul]
    omega

theorem Walk.table {x y : Q} {l : ℕ} {w : ℤ}
    (p : Walk E x y l w) :
    ∃ (s : ℕ → Q) (g : ℕ → ℤ), s 0=x ∧ s l=y ∧ g 0=0 ∧ g l=w ∧
        ∀ i j, i ≤ j → j ≤ l → Walk E (s i) (s j) (j-i) (g j-g i) := by
  induction p with
  | nil =>
    refine ⟨fun _ => x,fun _ => 0,rfl,rfl,rfl,rfl,?_⟩
    intro i j hi hj
    rw [show j-i=0 by omega,sub_self]
    exact .nil
  | @snoc y z l w v _ e ih =>
    obtain ⟨s,g,s0,sl,g0,gl,h⟩ := ih
    refine ⟨fun k => if k≤l then s k else z,fun k => if k≤l then g k else w+v,
      by simpa,by simp,by simpa,by simp,?_⟩
    intro i j hi hj
    by_cases hji : i=j
    · subst j
      rw [Nat.sub_self,sub_self]
      exact .nil
    have il : i ≤ l := by omega
    by_cases jl : j ≤ l
    · simpa only [ite_eq_left il,ite_eq_left jl] using h i j hi jl
    have st := h i l il le_rfl
    rw [sl, gl] at st
    simp only [ite_eq_left il,ite_eq_right jl]
    rw [show j-i=l-i+1 by omega,show w+v-g i=(w-g i)+v by ring]
    exact .snoc st e

variable [Fintype Q]

theorem repeat_vertex (s : ℕ → Q) :
    ∃ i j : ℕ, i<j ∧ j ≤ Fintype.card Q ∧ s i=s j := by
  let f (i : Fin (Fintype.card Q+1)) := s i
  have h : ¬ Function.Injective f := by
    intro hh
    have bad := Fintype.card_le_of_injective _ hh
    rw [Fintype.card_fin] at bad
    omega
  unfold Function.Injective at h
  push Not at h
  obtain ⟨i,j,hij,d⟩ := h
  have diff : i.val ≠ j.val := fun he => d (Fin.ext he)
  rcases lt_or_gt_of_ne diff with lt|gt
  · exact ⟨i,j,lt,by omega,hij⟩
  · exact ⟨j,i,gt,by omega,hij.symm⟩

theorem Walk.cut {x y : Q} {l : ℕ} {w : ℤ}
    (p : Walk E x y l w) (hl : Fintype.card Q ≤ l) :
    ∃ (z : Q) (n : ℕ) (v : ℤ), 0<n ∧ n≤Fintype.card Q ∧
      Walk E z z n v ∧ Walk E x y (l-n) (w-v) := by
  obtain ⟨s,g,s0,sl,g0,gl,h⟩ := p.table
  obtain ⟨i,j,lt,jl,eq⟩ := repeat_vertex s
  have a := h 0 i (Nat.zero_le _) (by omega)
  have b := h i j (by omega) (by omega)
  have c := h j l (by omega) le_rfl
  rw [s0,g0,Nat.sub_zero,sub_zero] at a
  rw [← eq] at b
  rw [← eq,sl,gl] at c
  refine ⟨s i,j-i,g j-g i,by omega,by omega,b,?_⟩
  rw [show l-(j-i)=i+(l-j) by omega,show w-(g j-g i)=g i+(w-g j) by omega]
  exact a.join c

end OrdinaryDescent.Pump
