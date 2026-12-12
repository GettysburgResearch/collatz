import Linear
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring

/-!
Two exact binary lifts per prefix. No stochastic variables or
limiting assumptions enter the two finite moment identities.
-/
namespace Erasure.Linear
open Finset

def gap (a b : ℕ) := a-b+(b-a)
def height (k d x : ℕ) := gap (oddCount k x) (oddCount k (x+d))
def bit (k x : ℕ) := steps T k x % 2

def jump (k d x : ℕ) : ℕ :=
  if bit k x = bit k (x+d) then 0 else 1

def birth (k d x : ℕ) : ℕ :=
  if oddCount k x = oddCount k (x+d) then jump k d x else 0

theorem last (k x : ℕ) :
    oddCount (k+1) x = oddCount k x + bit k x := by
  induction k generalizing x with
  | zero => simp [oddCount,bit,steps]
  | succ k ih =>
    change x%2+oddCount (k+1) (T x) = x%2+oddCount k (T x)+bit k (T x)
    rw [ih,add_assoc]

theorem flip (k x : ℕ) : bit k (x+2^k) = 1-bit k x := by
  have h := (block k x 1).2
  simp only [mul_one] at h
  have he (n : ℕ) : 3^n%2 = 1 := by
    induction n with
    | zero => decide
    | succ n ih => rw [pow_succ]; omega
  unfold bit
  rw [h]
  have := he (oddCount k x)
  omega

theorem last_lift (k x : ℕ) :
    oddCount (k+1) (x+2^k) = oddCount k x + (1-bit k x) := by
  have h := (block k x 1).1
  simp only [mul_one] at h
  rw [last,h,flip]

theorem pair_law (a b e f : ℕ) (he : e ≤ 1) (hf : f ≤ 1) :
    let u := gap (a+e) (b+f)
    let v := gap (a+(1-e)) (b+(1-f))
    let j := if e=f then 0 else 1
    let z := if a=b then j else 0
    u+v = 2*(gap a b+z) ∧ u^2+v^2 = 2*((gap a b)^2+j) := by
  dsimp only
  generalize hu : gap (a+e) (b+f) = u
  generalize hv : gap (a+(1-e)) (b+(1-f)) = v
  generalize hg : gap a b = g
  unfold gap at hu hv hg
  constructor
  · split_ifs <;> omega
  · split_ifs with h
    · have eq : u=g ∧ v=g := by omega
      rw [eq.1,eq.2]
      ring
    · have hn : (u=1 ∧ v=1 ∧ g=0) ∨ (g=u+1 ∧ v=u+2) ∨ (g=v+1 ∧ u=v+2) := by omega
      rcases hn with ⟨rfl,rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩ <;> ring

theorem pair_step (k d x : ℕ) :
    height (k+1) d x + height (k+1) d (x+2^k) = 2*(height k d x+birth k d x) ∧
    height (k+1) d x ^ 2 + height (k+1) d (x+2^k)^2 = 2*((height k d x)^2 + jump k d x) := by
  unfold height
  rw [show x+2^k+d=x+d+2^k by omega, last_lift, last_lift, last, last]
  exact pair_law _ _ _ _ (by unfold bit; omega) (by unfold bit; omega)

theorem first_moment (k d : ℕ) :
    ∑ x ∈ range (2^(k+1)), height (k+1) d x =
      2*((∑ x ∈ range (2^k), height k d x) + ∑ x ∈ range (2^k), birth k d x) := by
  rw [pow_succ, mul_two, sum_range_add, ← sum_add_distrib, ← sum_add_distrib, mul_sum]
  apply sum_congr rfl
  intro x _
  rw [add_comm (2^k) x]
  exact (pair_step k d x).1

theorem second_moment (k d : ℕ) :
    ∑ x ∈ range (2^(k+1)), height (k+1) d x ^ 2 =
      2*((∑ x ∈ range (2^k), height k d x ^ 2) + ∑ x ∈ range (2^k), jump k d x) := by
  rw [pow_succ, mul_two, sum_range_add, ← sum_add_distrib, ← sum_add_distrib, mul_sum]
  apply sum_congr rfl
  intro x _
  rw [add_comm (2^k) x]
  exact (pair_step k d x).2

#print axioms first_moment
#print axioms second_moment
end Erasure.Linear
