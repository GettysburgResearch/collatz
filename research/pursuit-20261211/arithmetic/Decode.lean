import Fiber
/-!
Turn a shortcut path read from its endpoint into a reversed geometric
gap word. The initial zero run accounts for the unspent binary clocks.
The numerator is the reversed ternary residue with its denominators
cleared. No probability estimates are assumed in this file.
-/
namespace Decode
open Fiber

def num : List Nat → Nat
  | [] => 0
  | _::gs => 2^gs.sum + 3*num gs

def good (t q c : Nat) (g : List Nat) : Prop :=
  (∀ a ∈ g, 0 < a) ∧ g.length=q ∧ g.sum ≤ t ∧ c=2^(t-g.sum)*num g

theorem encode {Y x t q y c : Nat} (h : Path Y x t q y c) :
    ∃ g, good t q c g := by
  induction h with
  | nil => exact ⟨[],by simp [good,num]⟩
  | @next i q y c z e _ _ bit _ ih =>
    obtain ⟨g,hg,len,hs,hc⟩ := ih
    rcases (show e=0 ∨ e=1 by omega) with rfl|rfl
    · cases g with
      | nil =>
        have hq : q=0 := by simpa using len.symm
        simp [num] at hc
        exact ⟨[],by simp [good,num,hq,hc]⟩
      | cons a gs =>
        refine ⟨(a+1)::gs, ?_, ?_, ?_, ?_⟩
        · simp at hg ⊢
          exact hg.2
        · simpa using len
        · simp at hs ⊢; omega
        · simp only [List.sum_cons] at hc ⊢
          rw [show i+1-(a+1+gs.sum)=i-(a+gs.sum) by omega]
          simp [num] at hc ⊢
          exact hc
    · refine ⟨1::g, by simp;exact hg,by simp [len],by simp;omega,?_⟩
      rw [List.sum_cons,show i+1-(1+g.sum)=i-g.sum by omega,num,Nat.pow_one,
          Nat.one_mul,hc]
      have hpow : 2^(i-g.sum)*2^g.sum=2^i := by
        rw [←Nat.pow_add, Nat.sub_add_cancel hs]
      grind

theorem residue {Y x t q y c : Nat} {g : List Nat}
    (h : Path Y x t q y c) (hg : good t q c g) :
    2^t*y % 3^q = (2^(t-g.sum)*num g)%3^q := by
  rw [affine h, ←hg.2.2.2, Nat.mul_add_mod]

theorem inject {Y x x' t q y c c' : Nat} {g : List Nat}
    (h : Path Y x t q y c) (h' : Path Y x' t q y c')
    (hg : good t q c g) (hg' : good t q c' g) : x=x' := by
  have a := affine h
  have b := affine h'
  have d : c=c' := hg.2.2.2.trans hg'.2.2.2.symm
  apply Nat.eq_of_mul_eq_mul_left (show 0 < (3:Nat)^q from Nat.pow_pos (by decide))
  omega

end Decode
#print axioms Decode.encode
#print axioms Decode.residue
#print axioms Decode.inject
