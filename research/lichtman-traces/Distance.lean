import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith

/-! Finite estimates for the random one-point trace test.
Use g for the indicator of the trace mismatch. At two or three
permuted inputs the event b of odd sum forces a mismatch.
The finite field witness construction is in Point.md. -/
namespace TraceDistance
open Finset

variable {E : Type*} [Fintype E]

lemma resample (g : E → ℕ) (p : Equiv.Perm E) : ∑ x, g (p x) = ∑ x, g x :=
  Fintype.sum_equiv p _ _ (fun _ => rfl)

theorem two (g b : E → ℕ) (p : Equiv.Perm E)
    (bal : Fintype.card E = 2 * ∑ x, b x)
    (force : ∀ x, b x ≤ g x + g (p x)) :
    Fintype.card E ≤ 4 * ∑ x, g x := by
  have he := sum_le_sum (s:=univ) (fun x _ => force x)
  rw [sum_add_distrib, resample g p] at he
  omega

theorem three (g b : E → ℕ) (p q r : Equiv.Perm E)
    (bal : Fintype.card E = 2 * ∑ x, b x)
    (force : ∀ x, b x ≤ g (p x) + g (q x) + g (r x)) :
    Fintype.card E ≤ 6 * ∑ x, g x := by
  have he := sum_le_sum (s:=univ) (fun x _ => force x)
  rw [sum_add_distrib, sum_add_distrib, resample g p, resample g q, resample g r] at he
  omega

theorem charge (h n Q A U D : ℕ) (block : h*U ≤ D+h)
    (align : A + Q ≤ n + U + 1) (cover : Q ≤ A + U + D) :
    h*(2*Q) ≤ h*(n+3) + (h+2)*D := by
  linarith only [block, Nat.mul_le_mul_left h align, Nat.mul_le_mul_left h cover]

theorem sample (h n Q A U D F B : ℕ) (block : h*U ≤ D+h)
    (align : A + Q ≤ n + U + 1) (cover : Q ≤ A + U + D)
    (distance : F*D ≤ 6*B) :
    F*(h*(2*Q)) ≤ F*(h*(n+3)) + 6*(h+2)*B := by
  linarith only [Nat.mul_le_mul_left F (charge h n Q A U D block align cover),
    Nat.mul_le_mul_left (h+2) distance]

#print axioms sample
end TraceDistance
