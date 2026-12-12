import Parity
import Symbolic63Horizon

/-!
From a small real reverse offset and a prescribed ternary residue
to an odd positive source and a first visit from above.
-/
namespace LocalHit
open Decode Fiber Symbolic63.Horizon

theorem coast {x i q y c : Nat} (k : Nat)
    (h : Path 1 x i q (2^k*y) c) (hy : 0 < y) :
    Path 1 x (i+k) q y c := by
  induction k generalizing i with
  | zero => simpa using h
  | succ k ih =>
    rw [Nat.pow_succ,Nat.mul_right_comm] at h
    have ht : 0 < 2^k*y := Nat.mul_pos (Nat.pow_pos (by decide)) hy
    have z := Path.next (z:=2^k*y) (e:=0) h (by omega) (by decide) (by simp [Nat.mul_comm])
    rw [show i+k.succ=i+1+k by omega]
    exact ih (by simpa using z)

theorem realize {x y : Nat} (_hx : 0 < x) (hy : 0 < y) (g : List Nat)
    (hp : Positive g) (he : 2^g.sum*y = 3^g.length*x+num g) :
    Path 1 x g.sum g.length y (num g) := by
  induction g generalizing y with
  | nil =>
    simp [num] at he
    subst y
    exact Path.nil
  | cons a g ih =>
    obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt (hp a (by simp)))
    have pos : 0 < 2^k*y := Nat.mul_pos (Nat.pow_pos (by decide)) hy
    rw [List.sum_cons,Nat.pow_add,List.length_cons,Nat.pow_succ 3,num,
      Nat.pow_succ] at he
    have h₁ : 2^g.sum*(2*(2^k*y)-1) = 3*(3^g.length*x+num g) := by
      rw [Nat.mul_sub, Nat.mul_one]
      have : 2^g.sum*(2*(2^k*y)) = 3*(3^g.length*x+num g)+2^g.sum := by
        grind
      omega
    have dv : 3 ∣ 2*(2^k*y)-1 := by
      apply ((show Nat.Coprime 3 2 by decide).pow_right g.sum).dvd_of_dvd_mul_left
      rw [h₁]
      exact Nat.dvd_mul_right ..
    obtain ⟨w,hw⟩ := dv
    have hw' : 2*(2^k*y)=3*w+1 := by omega
    rw [hw, Nat.mul_left_comm] at h₁
    have ph := ih (by omega : 0 < w) (fun b hb => hp b (by simp [hb]))
      (Nat.eq_of_mul_eq_mul_left (by decide) h₁)
    have step := Path.next (e:=1) ph (by omega) (by decide)
      (show 2*(2^k*y)=3^1*w+1 by simpa using hw')
    rw [List.sum_cons,show k.succ+g.sum=g.sum+1+k by omega,List.length_cons,num]
    apply coast k _ hy
    simpa [Nat.add_comm] using step

theorem path_iff {x y t q c : Nat} (hx : 0 < x) (hy : 0 < y) (ht : 0 < t) :
    (Path 1 x t q y c ∧ x%2=1) ↔
    (∃ g : List Nat, Positive g ∧ g.length=q ∧ g.sum=t ∧
      2^t*y=3^q*x+num g ∧ c=num g) := by
  constructor
  · rintro ⟨h,odd⟩
    obtain ⟨g,hg⟩ := encode h
    have s := (Parity.first_bit h hg ht).mp odd
    have hc : c=num g := by simpa [s] using hg.2.2.2
    exact ⟨g,hg.1,hg.2.1,s,by rw [affine h,hc],hc⟩
  · rintro ⟨g,hg,rfl,rfl,eq,rfl⟩
    have h := realize hx hy g hg eq
    exact ⟨h,(Parity.first_bit h ⟨hg,rfl,by omega,by simp⟩ ht).mpr rfl⟩

theorem unique {x y : Nat} {u v : List Nat} (hu : Positive u) (hv : Positive v)
    (hlen : u.length=v.length) (hs : u.sum=v.sum)
    (he : 2^u.sum*y=3^u.length*x+num u)
    (he' : 2^v.sum*y=3^v.length*x+num v) : u=v := by
  rw [hlen,hs] at he
  exact num_injective hu hv hlen hs (by omega)

/-- A uniform signed inequality persists under each backward step.
Changing the floor asserts a bound on every state before arrival. -/
theorem raise_floor {x t q y c a : Nat}
    (h : Path 1 x t q y c) (last : a ≤ y) (small : (3*a+1)*c < 2^t*y) :
    Path (a+1) x t q y c := by
  induction h with
  | nil => exact Path.nil
  | @next i q y c z e _ _ bit step ih =>
    rw [Nat.pow_succ,Nat.mul_assoc, step] at small
    rcases (show e=0 ∨ e=1 by omega) with rfl | rfl
    · simp only [Nat.pow_zero,Nat.one_mul,Nat.zero_mul,Nat.add_zero] at small step
      exact Path.next (ih (by omega) small) (by omega) (by decide) (by simpa using step)
    · simp only [Nat.pow_one,Nat.one_mul] at small
      have p : 2^i > 0 := Nat.pow_pos (by decide)
      have gt : a < y := by
        apply Classical.byContradiction
        intro ng
        have l := Nat.mul_le_mul_left (2^i) (show 3*y+1≤3*a+1 by omega)
        have r := Nat.mul_le_mul_left (3*a+1) (show 2^i≤3*c+2^i by omega)
        grind
      have back : (3*a+1)*c < 2^i*y := by grind
      exact Path.next (ih (by omega) back) gt (by decide) step

theorem above {x t q y c : Nat} (h : Path 1 x t q y c) (hy : 0 < y)
    (small : 4*c < 2^t) : Path (y+1) x t q y c := by
  apply raise_floor h (Nat.le_refl _)
  have a := Nat.mul_lt_mul_of_pos_right small hy
  have b := Nat.mul_le_mul_right c (show 3*y+1≤4*y by omega)
  grind

end LocalHit
#print axioms LocalHit.path_iff
#print axioms LocalHit.unique
#print axioms LocalHit.above
