import Orbit12Clocks

/-!
An exact-count repair step in LOW_ANCESTORS.md and the small
positive trajectories used in its trit estimate.
-/

namespace Orbit12.Low

open Orbit12.Clocks

def Strict (w : Word) : Prop := Shortest w ∧ ∀ v, Rival w v 0 → w = v

theorem prepend_ten {w : Word} (strict : Strict w) :
    Shortest (true::false::w) := by
  intro v k rival
  by_cases hk : k=0
  · exact hk
  have hq := rival.count
  have hl := rival.len
  simp only [wt,List.length_cons] at hl hq
  obtain ⟨u,h,hq',hl',hn⟩ := split_odd v (by omega)
  have eq : wt w = wt u := by omega
  let l := h+k-1
  have el : h+k=l+1 := by unfold l; omega
  obtain ⟨t,ht⟩ := rival.same
  simp only [num,wt,hn,←eq,Int.pow_succ] at ht
  have hp : (2:Int)^k * 2^h = 2^l * 2 := by
    rw [Int.mul_comm,←Int.pow_add,el,Int.pow_succ]
  have r : Rival w u l := by
    refine ⟨by omega,eq,?_⟩
    apply cancel_two
    apply cancel_two
    exact ⟨3*t-1+2^k*2^h,by grind⟩
  have le := strict.1 u l r
  rw [le] at r hp
  rw [Int.pow_zero,Int.one_mul] at hp
  have eu := strict.2 u r
  rw [←eu] at ht
  have hp3 : 0 < (3:Int)^wt w := Int.pow_pos (by decide)
  have aux : (3:Int)^wt w * (-1) = 3^wt w * (3*t) := by grind
  have := Int.eq_of_mul_eq_mul_left (Int.ne_of_gt hp3) aux
  omega

def shortcut (x : Nat) := if x%2=0 then x/2 else (3*x+1)/2

def hitOne : Nat → Nat → Bool
  | 0, x => x == 1
  | k+1, x => x == 1 || hitOne k (shortcut x)

set_option maxHeartbeats 4000000 in
theorem small_inputs : (List.range 200).all (fun i => hitOne 79 (i+1)) = true := by
  decide +kernel

theorem short_bound (x : Nat) (hx : 1 ≤ x) (hu : x ≤ 200) : hitOne 79 x = true := by
  have h := (List.all_eq_true.mp small_inputs) (x-1) (List.mem_range.mpr (by omega))
  rwa [Nat.sub_add_cancel hx] at h

set_option exponentiation.threshold 400 in
theorem cycles_shrink : (3:Nat)^80 * 3^320 * 2^80 < 2^80 * 4^320 := by decide

#print axioms prepend_ten
#print axioms short_bound
#print axioms cycles_shrink

end Orbit12.Low
