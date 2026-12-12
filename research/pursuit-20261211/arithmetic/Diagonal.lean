import Local

/-!
Identify the positive odd source from a ternary congruence without
assuming a sign for the difference, and bound the rescaled window.
-/
namespace Diagonal
open Decode Fiber Symbolic63.Horizon

def congruent (g : List Nat) (y : Nat) : Prop :=
  ∃ u v : Nat, 2^g.sum*y + 3^g.length*u = num g + 3^g.length*v

theorem peel (a y : Nat) (g : List Nat) (hay : 2 ≤ 2^a*y)
    (h : congruent (a::g) y) :
    ∃ z : Nat, 0 < z ∧ 2^a*y = 3*z+1 ∧ congruent g z := by
  obtain ⟨u,v,e⟩ := h
  rw [List.sum_cons,List.length_cons,Nat.pow_add,num,Nat.pow_succ] at e
  have d : 3 ∣ 2^g.sum*(2^a*y-1) := by
    have eq : 2^g.sum*(2^a*y-1)+3*(3^g.length*u) = 3*(num g+3^g.length*v) := by
      rw [Nat.mul_sub,Nat.mul_one]
      have g1 : 2^g.sum*(2^a*y) + 3*(3^g.length*u) =
          2^g.sum + 3*(num g+3^g.length*v) := by grind
      have g2 := Nat.mul_le_mul_left (2^g.sum) hay
      omega
    exact (Nat.dvd_add_iff_left (Nat.dvd_mul_right 3 (3^g.length*u))).mpr
      (by rw [eq];exact Nat.dvd_mul_right ..)
  have dz := ((show Nat.Coprime 3 2 by decide).pow_right g.sum).dvd_of_dvd_mul_left d
  obtain ⟨z,hz⟩ := dz
  have e2 : 2^a*y = 3*z+1 := by omega
  refine ⟨z,by omega,e2,u,v,?_⟩
  have := congrArg (fun n => 2^g.sum*n) e2
  grind

theorem source (g : List Nat) (y : Nat) (hy : 0<y)
    (pos : Positive g) (h : congruent g y) :
    ∃ x : Nat, 0<x ∧ 2^g.sum*y=3^g.length*x+num g := by
  induction g generalizing y with
  | nil => exact ⟨y,hy,by simp [num]⟩
  | cons a g ih =>
    have a1 := pos a (by simp)
    have a2 := Nat.pow_le_pow_right (by decide : 0<2) a1
    have ay : 2 ≤ 2^a*y := by
      have := Nat.mul_le_mul_left (2^a) hy
      simp only [Nat.mul_one] at this
      omega
    obtain ⟨z,hz,step,next⟩ := peel a y g ay h
    obtain ⟨x,hx,rel⟩ := ih z hz (fun i hi => pos i (by simp [hi])) next
    refine ⟨x,hx,?_⟩
    rw [List.sum_cons,List.length_cons,Nat.pow_add,num,Nat.pow_succ]
    have := congrArg (fun n => 2^g.sum*n) step
    grind

theorem scale {x y t q c : Nat} (h : Path 1 x t q y c) :
    2^t*y ≤ 4^q*x := by
  induction h with
  | nil => simp
  | @next i q y c z e _ floor bit step ih =>
    have a : 2*z ≤ 4^e*y := by
      rcases (show e=0 ∨ e=1 by omega) with rfl|rfl <;> simp at step ⊢ <;> omega
    have b := Nat.mul_le_mul_left (2^i) a
    have d := Nat.mul_le_mul_left (4^e) ih
    rw [Nat.pow_succ,Nat.pow_add]
    grind

theorem diagonal (g : List Nat) (pos : Positive g) (ne : g≠[]) :
    congruent g 1 ↔ ∃ x, 0<x ∧ x%2=1 ∧ 2^g.sum=3^g.length*x+num g ∧
      Path 1 x g.sum g.length 1 (num g) ∧ 2^g.sum ≤ 4^g.length*x := by
  constructor
  · intro h
    obtain ⟨x,hx,e⟩ := source g 1 (by decide) pos h
    have p := LocalHit.realize hx (by decide) g pos e
    have gs : 0<g.sum := by
      cases g with
      | nil => contradiction
      | cons a g => have := pos a (by simp); simp;omega
    have o := (Parity.first_bit p
      (show good g.sum g.length (num g) g from ⟨pos,rfl,by omega,by simp⟩) gs).mpr rfl
    exact ⟨x,hx,o,by simpa using e,p,by simpa using scale p⟩
  · rintro ⟨x,_,_,e,_⟩
    exact ⟨0,x,by simpa [Nat.add_comm] using e⟩

end Diagonal

#print axioms Diagonal.peel
#print axioms Diagonal.source
#print axioms Diagonal.scale
#print axioms Diagonal.diagonal
