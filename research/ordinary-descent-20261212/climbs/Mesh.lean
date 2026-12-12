import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-! The height table in §1. Three coordinate bounds are expressed in
units of h bits. The first coordinate is separated from the other
n-1 before centering. -/

namespace OrdinaryDescent.Climb

structure Row where
  inf : ℚ
  two : ℚ
  three : ℚ

def Row.cost (x : Row) := x.inf + x.two + x.three

def lead (τ b : ℚ) : Row := ⟨1+b+3*τ,-2,-b⟩
def other (τ a b : ℚ) : Row := ⟨a+b+3*τ,-a,-b⟩

theorem rounded_lead {τ b B u : ℚ} (hu : u ≤ τ) (hb : B ≤ b) (hg : b ≤ B+τ) :
    1+u+b ≤ (lead τ B).inf ∧ -b ≤ (lead τ B).three := by
  simp only [lead]
  constructor <;> linarith

theorem rounded_term {τ a b A B u : ℚ} (hu : u ≤ τ)
    (ha : A ≤ a) (hf : a ≤ A+τ) (hb : B ≤ b) (hg : b ≤ B+τ) :
    u+a+b ≤ (other τ A B).inf ∧ -a ≤ (other τ A B).two ∧ -b ≤ (other τ A B).three := by
  simp only [other]
  refine ⟨?_,?_,?_⟩ <;> linarith

theorem row_cost (τ a b : ℚ) :
    (lead τ b).cost = -1 + 3*τ ∧ (other τ a b).cost = 3*τ := by
  simp only [Row.cost,lead,other]
  constructor <;> ring

theorem table_cost (n : ℕ) (τ b : ℚ) (a u : ℕ → ℚ)
    (hτ : 8*((n:ℚ)+1)*τ = 1) :
    (lead τ b).cost + ∑ i ∈ Finset.range n, (other τ (a i) (u i)).cost = -5/8 := by
  simp_rw [(row_cost τ 0 b).1, fun i => (row_cost τ (a i) (u i)).2]
  simp only [Finset.sum_const,Finset.card_range,nsmul_eq_mul]
  linarith

def center (x m : ℚ) := (x-m)/16

theorem centering (x m t : ℚ) (h : t ≤ x) : t - 16 * center x m ≤ m := by
  unfold center
  linarith

theorem normalized {x y z a b c : ℚ}
    (hx : x-a ≤ 7) (hy : y-b ≤ 2) (hz : z-c ≤ 4) :
    center x a + center y b + center z c ≤ 1 := by
  unfold center
  linarith

theorem negative_height {n h a b c : ℚ} (hn : 0 < n) (hh : 0 < h)
    (ht : n*(a+b+c) = -5/8) :
    h*a+h*b+h*c ≤ -(1/(32*n))*(16*h) := by
  field_simp
  nlinarith [congrArg (· * h) ht]

#print axioms rounded_lead
#print axioms rounded_term
#print axioms table_cost
#print axioms normalized
#print axioms negative_height
end OrdinaryDescent.Climb
