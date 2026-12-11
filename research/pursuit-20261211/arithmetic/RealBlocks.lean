import Climb

/-!
Finite branching in the real fibers of the inverse parity series.
For a positive rational r = U/D, a prescribed block w acting on -r
gives -(3^q U - D*C(w))/(2^L D). We do not require that the rational
number has the prescribed parities. The inequalities are homogeneous
in U, D and the lower endpoint B of the interval of numerators.
-/

namespace RealBlocks
open Climb

def Safe (L B D U q : Nat) :=
  ∀ w : List Bool, w.length = L → odds w = q →
    2^L*B + D*carry w ≤ 3^q*U ∧ 3^q*U ≤ 18*(2^L*B) + D*carry w

/-- Every arrangement of one of two weights returns to the interval.
The same weight works for all arrangements at this starting value. -/
theorem branch {L q B D U : Nat}
    (lo : 3^q ≤ 2^L) (hi : 2^L ≤ 3^(q+1))
    (enough : D*3^L ≤ 2^L*B) (start : B ≤ U) (stop : U ≤ 18*B) :
    Safe L B D U q ∨ Safe L B D U (q+2) := by
  have card (w : List Bool) (h : w.length = L) : D*carry w ≤ 2^L*B := by
    have he := (carry_bound w).2
    rw [h] at he
    exact Nat.le_trans (Nat.mul_le_mul_left D (by omega)) enough
  by_cases h : 2*(2^L*B) ≤ 3^q*U
  · left
    intro w hw _
    have := card w hw
    have hu : 3^q*U ≤ 18*(2^L*B) := by
      exact Nat.le_trans (Nat.mul_le_mul lo stop) (Nat.le_of_eq (by ac_rfl))
    omega
  · right
    intro w hw _
    have := card w hw
    rw [Nat.pow_succ 3 (q+1),Nat.pow_succ 3 q]
    have he := Nat.mul_le_mul hi start
    rw [Nat.pow_succ] at he
    rw [Nat.mul_right_comm (3^q*3) 3 U, Nat.mul_right_comm (3^q) 3 U]
    rw [Nat.mul_right_comm (3^q) 3 U] at he
    omega

/-- Count the slots left after imposing an arbitrary binary prefix. -/
theorem fill_prefix {L q : Nat} (u : List Bool)
    (lo : u.length ≤ q) (hi : q + u.length ≤ L) :
    ∃ w, (u ++ w).length = L ∧ odds (u ++ w) = q := by
  have append (a b : List Bool) : odds (a ++ b) = odds a + odds b := by
    induction a with
    | nil => simp [odds]
    | cons x a ih => rw [List.cons_append, odds, odds, ih]; omega
  have rep (n : Nat) : odds (List.replicate n true) = n ∧
      odds (List.replicate n false) = 0 := by
    induction n with
    | zero => simp [odds]
    | succ n ih => simp [List.replicate_succ,odds,ih]
  have ht := (carry_bound u).1
  let a := q - odds u
  let b := L - u.length - a
  refine ⟨List.replicate a true ++ List.replicate b false,?_⟩
  simp only [List.length_append,List.length_replicate,append,(rep a).1,(rep b).2]
  unfold b a
  omega

theorem branch_after_prefix {L q B D U : Nat}
    (lo : 3^q ≤ 2^L) (hi : 2^L ≤ 3^(q+1))
    (enough : D*3^L ≤ 2^L*B) (start : B ≤ U) (stop : U ≤ 18*B)
    (u : List Bool) (u₁ : u.length ≤ q) (u₂ : q+2+u.length ≤ L) :
    ∃ w, (u ++ w).length = L ∧
      (odds (u ++ w) = q ∨ odds (u ++ w) = q+2) ∧
      2^L*B + D*carry (u ++ w) ≤ 3^odds (u ++ w)*U ∧
      3^odds (u ++ w)*U ≤ 18*(2^L*B) + D*carry (u ++ w) := by
  rcases branch lo hi enough start stop with h|h
  · obtain ⟨w,hw,he⟩ := fill_prefix (L := L) u u₁ (by omega)
    exact ⟨w,hw,.inl he, by simpa [he] using h _ hw he⟩
  · obtain ⟨w,hw,he⟩ := fill_prefix (q := q+2) (L := L) u (by omega) u₂
    exact ⟨w,hw,.inr he, by simpa [he] using h _ hw he⟩

end RealBlocks
#print axioms RealBlocks.branch
#print axioms RealBlocks.fill_prefix
#print axioms RealBlocks.branch_after_prefix
