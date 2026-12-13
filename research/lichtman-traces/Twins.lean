import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Equiv.Defs
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring
import Mathlib.Data.ZMod.Basic

/-! Rectangular fourth moments and their centering. Everything is
unnormalized. The weight can in particular be a prime indicator. -/
namespace PrimeRows
open Finset
variable {G H : Type*} [Fintype G] [AddCommGroup G] [Fintype H] [AddCommGroup H]

def cross (f g : G → ℚ) (k : G) := ∑ x, f x * g (x+k)

theorem pair (f g : G → ℚ) :
    ∑ k, cross f g k ^ 2 = ∑ v, cross f f v * cross g g v := by
  unfold cross
  simp only [sq, sum_mul, mul_sum]
  rw [sum_comm]
  conv_rhs =>
    arg 2
    ext v
    rw [sum_comm]
  conv_rhs => rw [sum_comm]
  apply sum_congr rfl
  intro x _
  rw [sum_comm]
  apply Fintype.sum_equiv (Equiv.subRight x)
  intro y
  apply Fintype.sum_equiv (Equiv.addLeft x)
  intro k
  change _ = f x * f (x+(y-x)) * (g (x+k) * g (x+k+(y-x)))
  rw [show x+(y-x) = y by abel, show x+k+(y-x) = y+k by abel]
  ring

def row (w : H → G → ℚ) (h : H) (k : G) (a : H) := cross (w a) (w (a+h)) k
def total (w : H → G → ℚ) (h : H) (k : G) := ∑ a, row w h k a

theorem fourth (w : H → G → ℚ) :
    ∑ h, ∑ k, ∑ a, row w h k a ^ 2 = ∑ v, total w 0 v ^ 2 := by
  simp only [total, row, add_zero]
  simp_rw [sum_comm (s := (univ : Finset G)) (t := (univ : Finset H))]
  rw [sum_comm]
  simp_rw [pair]
  simp only [sq, sum_mul, mul_sum]
  conv_rhs => rw [sum_comm]
  apply sum_congr rfl
  intro a _
  rw [sum_comm]
  apply sum_congr rfl
  intro v _
  apply Fintype.sum_equiv (Equiv.addLeft a)
  intro h
  exact mul_comm _ _

theorem centered (w : H → G → ℚ) :
    (∑ h, ∑ k, ∑ a, ((Fintype.card H:ℚ)*row w h k a - total w h k)^2) =
      (Fintype.card H:ℚ)^2 * ∑ v, total w 0 v ^ 2 -
      Fintype.card H * ∑ h, ∑ k, total w h k ^ 2 := by
  have aux (h : H) (k : G) :
      (∑ a, ((Fintype.card H:ℚ)*row w h k a - total w h k)^2) =
        (Fintype.card H:ℚ)^2 * (∑ a, row w h k a^2) - Fintype.card H * total w h k^2 := by
    simp only [sub_sq, mul_pow, sum_add_distrib, sum_sub_distrib, sum_const,
      card_univ, nsmul_eq_mul, ← sum_mul, ← mul_sum]
    unfold total
    ring
  simp_rw [aux, sum_sub_distrib, ← mul_sum]
  rw [fourth]

#print axioms centered
end PrimeRows
