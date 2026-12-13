import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! The finite current estimate on arbitrary cyclic residue groups.
The three masses may have either sign, including after cancellation. -/
namespace TraceCurrent
open Finset

variable {m : ℕ} [NeZero m]

def flux (R L : ZMod m → ℚ) (x : ZMod m) := R x - L (x+1)

omit [NeZero m] in
theorem divergence (R L S : ZMod m → ℚ) (x : ZMod m) :
    (R (x-1) + S x + L (x+1)) - (R x + S x + L x) =
      flux R L (x-1) - flux R L x := by
  simp only [flux, sub_add_cancel]
  ring

omit [NeZero m] in
lemma walk (J : ZMod m → ℚ) (D : ℚ) (h : ∀ x, |J x-J (x+1)| ≤ D)
    (x : ZMod m) (i : ℕ) : |J x| ≤ |J (x+i)| + i*D := by
  induction i with
  | zero => simp
  | succ i ih =>
    have hs : |J (x+i)| ≤ D + |J (x+i+1)| := by
      calc
        _ ≤ |J (x+i)-J (x+i+1)| + |J (x+i+1)| := by linarith [abs_sub_abs_le_abs_sub (J (x+i)) (J (x+i+1))]
        _ ≤ _ := add_le_add_left (h _) _
    rw [Nat.cast_succ, Nat.cast_succ, ← add_assoc]
    linarith

lemma local_bound (J : ZMod m → ℚ) (B D : ℚ) (l : ℕ) (hl : l ≤ m)
    (hd : 0 ≤ D) (ht : ∑ x, |J x| ≤ B) (h : ∀ x, |J x-J (x+1)| ≤ D)
    (x : ZMod m) : (l:ℚ)*|J x| ≤ B + (l:ℚ)^2*D := by
  classical
  have hs : (∑ i ∈ range l, |J (x+i)|) ≤ B := by
    let f := fun i : ℕ => x + (i : ZMod m)
    have hi : Set.InjOn f (range l) := by
      intro a ha b hb he
      have e := congrArg ZMod.val (add_left_cancel he : (a:ZMod m) = b)
      rw [ZMod.val_natCast, ZMod.val_natCast,
        Nat.mod_eq_of_lt (lt_of_lt_of_le (mem_range.mp ha) hl),
        Nat.mod_eq_of_lt (lt_of_lt_of_le (mem_range.mp hb) hl)] at e
      exact e
    rw [← sum_image (f:=fun y => |J y|) hi]
    exact (sum_le_sum_of_subset_of_nonneg (subset_univ _) (fun _ _ _ => abs_nonneg _)).trans ht
  have hc : (∑ _i ∈ range l, |J x|) ≤ ∑ i ∈ range l, (|J (x+i)| + (l:ℚ)*D) := by
    apply sum_le_sum
    intro i hi
    have he : (i:ℚ) ≤ l := Nat.cast_le.mpr (mem_range.mp hi).le
    exact (walk J D h x i).trans (add_le_add_right (mul_le_mul_of_nonneg_right he hd) _)
  rw [sum_add_distrib, sum_const, sum_const, card_range, nsmul_eq_mul, nsmul_eq_mul] at hc
  linarith

theorem sparse_bound (J : ZMod m → ℚ) (B D η : ℚ) (l : ℕ) (hl : l ≤ m)
    (hd : 0 ≤ D) (ht : ∑ x, |J x| ≤ B) (h : ∀ x, |J x-J (x+1)| ≤ D)
    (s : Finset (ZMod m)) (hs : ∑ x ∈ sᶜ, |J x| ≤ η) :
    (l:ℚ) * ∑ x, |J x| ≤ l*η + s.card*(B + (l:ℚ)^2*D) := by
  have he : ∑ x ∈ s, ((l:ℚ)*|J x|) ≤ ∑ _x ∈ s, (B + (l:ℚ)^2*D) :=
    sum_le_sum fun x _ => local_bound J B D l hl hd ht h x
  rw [sum_const, nsmul_eq_mul, ← mul_sum] at he
  rw [← sum_add_sum_compl s (fun x => |J x|), mul_add, add_comm]
  exact add_le_add (mul_le_mul_of_nonneg_left hs (by positivity)) he

#print axioms divergence
#print axioms sparse_bound
end TraceCurrent
