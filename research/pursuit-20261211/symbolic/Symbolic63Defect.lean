import Decode

/-!
Finite part of the signed-current argument in Symbolic63Defect.md.
Every gap has a common finite cap R. Densities are multiplied by
2^(R*k) at depth k. The cap is removed only in the written argument.
-/
namespace Symbolic63.Defect
open Decode

abbrev Accept (y : Nat) (g : List Nat) : Prop :=
  (3:Int)^g.length ∣ (2:Int)^g.sum*y - (num g : Int)

def inv (y a : Nat) : Nat := (2^a*y-1)/3

theorem parent {y a : Nat} (hy : 0 < y) (ha : 0 < a)
    (hr : 2^a*y % 3 = 1) :
    0 < inv y a ∧ inv y a % 2 = 1 ∧ 2^a*y = 3*inv y a+1 := by
  have h : 0 < 2^a*y := Nat.mul_pos (Nat.pow_pos (by decide)) hy
  obtain ⟨b,hb⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt ha)
  have he : 2^a*y=2*(2^b*y) := by rw [hb,Nat.pow_succ]; ac_rfl
  unfold inv
  omega

theorem peel {y a : Nat} (hy : 0 < y) (ha : 0 < a) (g : List Nat) :
    Accept y (a::g) ↔ 2^a*y % 3 = 1 ∧ Accept (inv y a) g := by
  have shape :
      (2:Int)^(a::g).sum*y - (num (a::g) : Int) =
      (2:Int)^g.sum*((2:Int)^a*y-1)-3*(num g:Int) := by
    simp only [List.sum_cons,num,Int.pow_add,Int.natCast_add,Int.natCast_mul,
      Int.natCast_pow,Int.cast_ofNat_Int]
    grind
  have force (h : Accept y (a::g)) : 2^a*y % 3 = 1 := by
    rw [Accept,shape,List.length_cons,Int.pow_succ,Int.mul_comm ((3:Int)^g.length)] at h
    have h₁ := Int.dvd_trans (Int.dvd_mul_right ..) h
    have h₂ := Int.dvd_add h₁ (Int.dvd_mul_right (3:Int) (num g:Int))
    rw [Int.sub_add_cancel] at h₂
    rw [← Int.natAbs_dvd_natAbs,Int.natAbs_mul,Int.natAbs_pow] at h₂
    have h₃ := ((show Nat.Coprime 3 2 by decide).pow_right g.sum).dvd_of_dvd_mul_left h₂
    have h₄ : (3:Int) ∣ (2:Int)^a*y-1 := Int.natAbs_dvd_natAbs.mp h₃
    have he : ((2^a*y:Nat):Int) = (2:Int)^a*y := by simp
    rw [← he,Int.dvd_iff_emod_eq_zero] at h₄
    omega
  by_cases hr : 2^a*y % 3 = 1
  · have eq : (2:Int)^a*y-1=3*(inv y a:Int) := by
      have h := congrArg (fun n : Nat => (n:Int)) (parent hy ha hr).2.2
      simp only [Int.natCast_mul,Int.natCast_add,Int.natCast_pow] at h
      change (2:Int)^a * y=3*(inv y a:Int)+1 at h
      omega
    rw [Accept,shape,List.length_cons,Int.pow_succ,Int.mul_comm ((3:Int)^g.length),
      eq,Int.mul_left_comm,← Int.mul_sub,
      Int.mul_dvd_mul_iff_left (by decide : (3:Int) ≠ 0),and_iff_right hr]
  · exact iff_of_false (fun h => hr (force h)) (fun h => hr h.1)

def words (R : Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | k+1 => (List.range R).flatMap fun i => (words R k).map ((i+1) :: ·)

theorem enumerate {R k : Nat} {g : List Nat} :
    g ∈ words R k ↔ g.length=k ∧ ∀ a ∈ g, 0 < a ∧ a ≤ R := by
  induction k generalizing g with
  | zero => cases g <;> simp [words]
  | succ k ih =>
    rw [words,List.mem_flatMap]
    constructor
    · rintro ⟨i,hi,hm⟩
      obtain ⟨u,hu,rfl⟩ := List.mem_map.mp hm
      obtain ⟨hl,h⟩ := ih.mp hu
      have hr := List.mem_range.mp hi
      refine ⟨by simp [hl],?_⟩
      intro a ha
      rcases List.mem_cons.mp ha with rfl | hh
      · omega
      · exact h a hh
    · cases g with
      | nil => simp
      | cons a u =>
        rintro ⟨hl,h⟩
        obtain ⟨ha,hr⟩ := h a (by simp)
        obtain ⟨i,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt ha)
        exact ⟨i,List.mem_range.mpr (by omega), List.mem_map.mpr
          ⟨u,ih.mpr ⟨by simpa using hl,fun b hb => h b (by simp [hb])⟩,rfl⟩⟩

theorem unique (R k : Nat) : (words R k).Nodup := by
  induction k with
  | zero => simp [words]
  | succ k ih =>
    rw [words,List.Nodup,List.pairwise_flatMap]
    refine ⟨?_,List.Pairwise.imp ?_ List.nodup_range⟩
    · intro a _
      rw [List.pairwise_map]
      exact List.Pairwise.imp (by simp) ih
    · intro a b h x hx y hy
      obtain ⟨_,_,rfl⟩ := List.mem_map.mp hx
      obtain ⟨_,_,rfl⟩ := List.mem_map.mp hy
      simp [h]

def fee (R : Nat) : List Nat → Nat
  | [] => 1
  | a::g => 3*2^(R-a)*fee R g

theorem encoded {R k : Nat} {g : List Nat} (h : g ∈ words R k) :
    g.length=k ∧ g.sum ≤ R*k ∧ fee R g=3^k*2^(R*k-g.sum) := by
  induction k generalizing g with
  | zero =>
    have he : g = [] := by simpa [words] using h
    simp [he,fee]
  | succ k ih =>
    rw [words,List.mem_flatMap] at h
    obtain ⟨i,hi,hm⟩ := h
    obtain ⟨l,hl,rfl⟩ := List.mem_map.mp hm
    obtain ⟨len,he,hw⟩ := ih hl
    have hi' := List.mem_range.mp hi
    rw [List.length_cons,len,List.sum_cons,fee,hw,Nat.mul_succ]
    refine ⟨rfl,by omega,?_⟩
    rw [show R*k+R-(i+1+l.sum)=(R-(i+1))+(R*k-l.sum) by omega,
      Nat.pow_add 2,Nat.pow_succ 3]
    ac_rfl

def score (R y : Nat) (g : List Nat) : Nat := if Accept y g then fee R g else 0

def W (R k y : Nat) : Nat := ((words R k).map (score R y)).sum

private theorem flatten (l : List Nat) (F : Nat → List Nat) :
    (l.flatMap F).sum = (l.map fun a => (F a).sum).sum := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [ih]

private theorem factor (l : List (List Nat)) (c : Nat) (F : List Nat → Nat) :
    (l.map fun g => c*F g).sum = c*(l.map F).sum := by
  induction l with
  | nil => simp
  | cons a l ih => simp [Nat.mul_add,ih]

theorem recursion (R k y : Nat) (hy : 0 < y) :
    W R (k+1) y =
      ((List.range R).map fun i =>
        if 2^(i+1)*y % 3 = 1 then 3*2^(R-(i+1))*W R k (inv y (i+1)) else 0).sum := by
  unfold W
  rw [words,List.map_flatMap,flatten]
  apply congrArg List.sum
  apply List.map_congr_left
  intro i _
  rw [List.map_map]
  by_cases h : 2^(i+1)*y % 3 = 1
  · rw [ite_eq_left h,← factor]
    apply congrArg List.sum
    apply List.map_congr_left
    intro g _
    simp only [Function.comp_apply,score,peel hy (Nat.succ_pos i),h,true_and,fee]
    split <;> simp
  · simp [Function.comp_def,score,peel hy (Nat.succ_pos i),h]
    induction words R k <;> simp_all

/-- Finite duality for a potential t and the indicator of a grade tail.
The last term is the mass entering from the preceding grade. -/
theorem flux (g : Nat → Int) (S : Nat → Nat)
    (w t : Nat → Int) (j : Int) (l : List Nat)
    (hg : ∀ x ∈ l, g (S x) = g x + 1) :
    (l.map fun x =>
      (if j ≤ g x then w x*t x else 0) -
      (if j ≤ g (S x) then w x*t (S x) else 0)).sum =
    (l.map fun x =>
      if j ≤ g x then w x*(t x-t (S x)) else 0).sum -
    (l.map fun x =>
      if g x = j-1 then w x*t (S x) else 0).sum := by
  induction l with
  | nil => simp
  | cons x l ih =>
    have h : g (S x)=g x+1 := hg x (by simp)
    have a := ih (fun y hy => hg y (by simp [hy]))
    simp only [List.map_cons,List.sum_cons,a,Int.mul_sub,h]
    split <;> split <;> split <;> omega

/-- Odd multiples of three can be sent to odd units with the same
next odd state by increasing the initial gap by two. -/
theorem embed {a x y : Nat} (hx : x%3 = 0) (he : 2^a*y=3*x+1) :
    (4*x+1)%2=1 ∧ (4*x+1)%3=1 ∧ 2^(a+2)*y=3*(4*x+1)+1 := by
  rw [Nat.pow_add,Nat.mul_right_comm,he]
  omega

end Symbolic63.Defect
#print axioms Symbolic63.Defect.parent
#print axioms Symbolic63.Defect.peel
#print axioms Symbolic63.Defect.encoded
#print axioms Symbolic63.Defect.recursion
#print axioms Symbolic63.Defect.enumerate
#print axioms Symbolic63.Defect.unique
#print axioms Symbolic63.Defect.flux
#print axioms Symbolic63.Defect.embed
