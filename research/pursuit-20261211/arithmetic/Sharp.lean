import Stops

/-! Finite steps in the sharp stopping-set estimate. -/
namespace Sharp
open Tubes Pointwise63Window

-- Distances are in units of the old slope after a common rescaling.
-- An arbitrary even partner v in range u gives a shorter representative.
theorem compress {P : Int → Prop} {x v u : Int} {h t : Nat}
    (hx : Stops.hit P x h) (ht : t < h)
    (hv : 0 < v) (e : v%2 = 0) (bound : v ≤ 2*x)
    (early : ∀ i, i ≤ t → ¬ P (go v i))
    (join : go x t = go v t ∧ q x t = q v t)
    (near : -u ≤ v-x ∧ v-x ≤ u) :
    ∃ z : Int, 0 < z ∧ z ≤ x ∧ h-1 < h ∧
        Stops.hit P z (h-1) ∧ go z (h-1) = go x h ∧ q z (h-1) = q x h ∧
        -(2*z-x) - 2*u ≤ -u ∧ u ≤ -(2*z-x) + 2*u := by
  cases h with
  | zero => omega
  | succ h =>
    obtain ⟨hp, hg, hq⟩ := Stops.syncHit hx ht early join
    have h1 : Stops.hit P v (1+h) := by rwa [Nat.add_comm]
    have h2 : Stops.hit P (go v 1) h := Stops.shift h1
    simp [go,q,run,step,odds,e] at hg hq h2
    refine ⟨v/2, by omega, by omega, by omega, h2, hg, hq, ?_, ?_⟩ <;> omega

-- If two successive odd departures are e steps apart, in common units
-- the new slope w is 2^e * v / 3. The new distance a is at least v/3.
-- Check that 1 + w/(3*a) is at most 2^e, and if it is at least two
-- then w is at least v. The second implication only uses the distance.
theorem jump (e a w v : Nat) (he : 1 ≤ e) (ha : v ≤ 3*a)
    (hw : 3*w = 2^e*v) :
    3*a + w ≤ 2^e * (3*a) ∧ (3*a+3*a ≤ 3*a+w → v ≤ w) := by
  have h2 : 2 ≤ 2^e := Nat.pow_le_pow_right (by decide : 0 < 2) he
  have h3 := Nat.mul_le_mul_left (2^e) ha
  have h4 := Nat.mul_le_mul_right (3*a) h2
  omega

def chain (s : Nat) (x : Nat) : List Nat → Prop
  | [] => True
  | y :: ys => 2^s*x ≤ y ∧ chain s y ys

-- List of selected sites. After scaling denominators out, the first
-- slope dominates one unit, each following slope is at least 2^s times
-- as large, and each is at most 2^J units.
theorem blocks (s J unit : Nat) (hu : 0 < unit) (x : Nat) (xs : List Nat)
    (h : chain s x xs)
    (lo : unit ≤ x) (hi : ∀ y ∈ x :: xs, y ≤ 2^J*unit) :
    s * xs.length ≤ J := by
  suffices H : 2^(s*xs.length)*x ≤ 2^J*unit by
    have hp := Nat.le_trans (Nat.mul_le_mul_left _ lo) H
    have p := Nat.le_of_mul_le_mul_right hp hu
    apply Nat.le_of_not_gt
    intro hlt
    exact Nat.not_le_of_gt (Nat.pow_lt_pow_right (by decide : 1 < 2) hlt) p
  clear lo hu
  induction xs generalizing x with
  | nil => simpa using hi x (by simp)
  | cons y ys ih =>
    rw [chain] at h
    have h1 := ih y h.2 (fun z hz => hi z (List.mem_cons_of_mem _ hz))
    have h2 := Nat.mul_le_mul_left (2^(s*ys.length)) h.1
    rw [List.length_cons,Nat.mul_add,Nat.mul_one,Nat.pow_add,Nat.mul_assoc]
    exact Nat.le_trans h2 h1

end Sharp
#print axioms Sharp.compress
#print axioms Sharp.jump
#print axioms Sharp.blocks
