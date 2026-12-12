import Symbolic63Defect

/-! All-ones ascents, projection to shorter ternary precision,
and the difference contributed by the other inverse paths. -/
namespace Sibling
open Symbolic63.Defect

def asc (x : Nat) : Nat → Nat → Prop
  | 0, y => y = x
  | j+1, y => ∃ v, asc x j v ∧ v%2 = 1 ∧ y%2 = 1 ∧ 2*y = 3*v+1 ∧ v < y

-- The backtracked ancestors of an odd b with 3^j dividing b+1.
-- The unit condition for x follows if 3^(j+1) divides b+1.
theorem climb (r j : Nat) (hr : 0 < r) (he : r%2 = 0) :
    asc (2^j*r-1) j (3^j*r-1) := by
  induction j generalizing r with
  | zero => simp [asc]
  | succ j ih =>
    have h := ih (2*r) (by omega) (by omega)
    rw [Nat.pow_succ, Nat.mul_assoc, Nat.pow_succ, Nat.mul_right_comm (3^j)]
    rw [Nat.mul_left_comm (3^j) 2] at h
    have pos : 0 < 3^j*r := Nat.mul_pos (Nat.pow_pos (by decide)) hr
    have even : (3^j*r)%2 = 0 := by simp [Nat.mul_mod,he]
    refine ⟨_,h,by omega,by omega,by omega,by omega⟩

theorem sibling {x y : Nat} (hx : x%3 = 2) (hy : 2*y=3*x+1) :
    (4*x+1)%3=0 ∧ (16*x+5)%3=1 ∧ (16*x+5)%2=1 ∧
    3*(16*x+5)+1=2^5*y := by omega

private theorem summand {a : Nat} {l : List Nat} (h : a ∈ l) : a ≤ l.sum := by
  induction l with
  | nil => simp at h
  | cons b l ih =>
    rw [List.sum_cons]
    rcases List.mem_cons.mp h with rfl|ht
    · omega
    · have := ih ht; omega

-- The exponent-one path is a nonnegative part of the capped recurrence.
theorem dominates (R k y : Nat) (hy : 0 < y) (hmod : 2*y%3=1) (hR : 0 < R) :
    3*2^(R-1)*W R k (inv y 1) ≤ W R (k+1) y := by
  rw [recursion R k y hy]
  apply summand
  apply List.mem_map.mpr
  exact ⟨0,List.mem_range.mpr hR, by simp [hmod]⟩

-- A lifted ternary class on b corresponds bijectively to one on x.
-- For a ≥ b, the powers of two times the difference are congruent precisely when the
-- parameters themselves are congruent.
theorem bijection (a b j m : Nat) :
    3^m ∣ 2^j*a-2^j*b ↔ 3^m ∣ a-b := by
  rw [← Nat.mul_sub]
  constructor
  · exact (((show Nat.Coprime 3 2 by decide).pow_left m).pow_right j).dvd_of_dvd_mul_left
  · exact fun h => Nat.dvd_mul_left_of_dvd h _

-- If removing the exponent-one loop leaves weight at most C at every
-- level, the excess after j steps is at most 2*C*(3/2)^j.
theorem remainder (M : Nat → Nat) (C L j : Nat)
    (e : ∀ n, 2*M (n+1) ≤ 3*M n+2*C) :
    2^j*(M (L+j) + 2*C) ≤ 3^j*(M L + 2*C) := by
  induction j with
  | zero => simp
  | succ j ih =>
    have h : 2*(M (L+j+1)+2*C) ≤ 3*(M (L+j)+2*C) := by
      have := e (L+j); omega
    rw [Nat.pow_succ,Nat.mul_assoc,Nat.pow_succ 3,←Nat.add_assoc]
    apply Nat.le_trans (Nat.mul_le_mul_left _ h)
    rw [Nat.mul_left_comm _ 3, Nat.mul_comm (3^j),Nat.mul_assoc]
    exact Nat.mul_le_mul_left 3 ih

end Sibling
#print axioms Sibling.climb
#print axioms Sibling.sibling
#print axioms Sibling.dominates
#print axioms Sibling.bijection
#print axioms Sibling.remainder
