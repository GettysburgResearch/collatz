import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! Finite identities for PairCoupling.md. -/
namespace PairCoupling
open Finset

section Lifts

variable {R X : Type*} [DecidableEq R] [Fintype R] [DecidableEq X] [Fintype X]

/-- An independently sampled table, inspected at a single residue. -/
theorem marginal (p : R → X → ℝ) (hp : ∀ r, ∑ x, p r x = 1) (a : R) (d : X) :
    (∑ f : R → X, if f a = d then ∏ r, p r (f r) else 0) = p a d := by
  let q (r : R) (x : X) := if r = a ∧ x ≠ d then (0:ℝ) else p r x
  have h (f : R → X) :
      (if f a = d then ∏ r, p r (f r) else 0) = ∏ r, q r (f r) := by
    split
    next hf =>
      apply prod_congr rfl
      intro r _
      by_cases he : r = a
      · simp [q, he, hf]
      · simp [q, he]
    next hf =>
      symm
      exact prod_eq_zero (mem_univ a) (by simp [q, hf])
  simp_rw [h]
  rw [← Fintype.prod_sum q]
  have ha (r : R) (hr : r ≠ a) : ∑ x, q r x = 1 := by simp [q, hr, hp]
  rw [Fintype.prod_eq_single a ha]
  rw [sum_eq_single d]
  · simp [q]
  · intro x _ hx
    simp [q, hx]
  · simp

variable {I : Type*} [Fintype I] [DecidableEq I]

/-- Word-by-word change of weights. The hypothesis on w is also valid
for zero-mass residue classes if an arbitrary lift is chosen there.
One may take R large enough for all letters and pad unused residues. -/
theorem lift_word (e : I → X → R) (p : I → R → X → ℝ)
    (w : I → X → ℝ) (ω : I → R → ℝ)
    (hp : ∀ i r, ∑ x, p i r x = 1)
    (hw : ∀ i x, w i x = ω i (e i x)*p i (e i x) x) (x : I → X) :
    (∑ f : I → R → X,
      (∏ i, ∏ r, p i r (f i r)) *
      (if ∀ i, f i (e i (x i)) = x i then ∏ i, ω i (e i (x i)) else 0)) =
       ∏ i, w i (x i) := by
  let u (i : I) (g : R → X) :=
    if g (e i (x i)) = x i then ∏ r, p i r (g r) else 0
  have h (f : I → R → X) :
      (∏ i, ∏ r, p i r (f i r)) *
      (if ∀ i, f i (e i (x i)) = x i then ∏ i, ω i (e i (x i)) else 0) =
      (∏ i, ω i (e i (x i))) * (∏ i, u i (f i)) := by
    dsimp [u]
    rw [prod_ite_zero]
    simp only [mem_univ, forall_true_left]
    split <;> simp [mul_comm]
  simp_rw [h]
  rw [← mul_sum, ← Fintype.prod_sum u, ← prod_mul_distrib]
  apply prod_congr rfl
  intro i _
  rw [hw]
  exact congrArg (fun v => ω i (e i (x i)) * v)
    (marginal (p i) (hp i) (e i (x i)) (x i))

end Lifts

/-- Compare a shifted pair-sum histogram with its zero-shift energy. -/
theorem histogram {R : Type*} [AddCommGroup R] [Fintype R]
    (f : R → ℝ) (a : R) :
    ∑ t, f t * f (a+t) ≤ ∑ t, (f t)^2 := by
  have h : ∑ t, (f (a+t))^2 = ∑ t, (f t)^2 :=
    Equiv.sum_comp (Equiv.addLeft a) (fun t => (f t)^2)
  have hh : ∑ t, 2*(f t*f (a+t)) ≤ ∑ t, ((f t)^2+(f (a+t))^2) := by
    apply sum_le_sum
    intro t _
    linarith [sq_nonneg (f t-f (a+t))]
  rw [← mul_sum, sum_add_distrib, h] at hh
  linarith

/-- Every integer digit on a triangle can be realized at the two dates.
The larger digit can be used here since the original digits are bounded. -/
theorem triangle (d : ℤ) : 3*d+2*(-d)=d := by ring

/-- Extract the first date error in a gap carry, dividing by two or four. -/
theorem split_carry (d : ℤ) (n : ℕ) (m : ℤ)
    (hm : m = 2 ∨ m = 4) :
    ∃ e z : ℤ, 0 ≤ e ∧ e ≤ 3 ∧ d = 3^n*e + m*z := by
  have hpow (k : ℕ) : ((3:ℤ)^k)%4 = 1 ∨ ((3:ℤ)^k)%4 = 3 := by
    induction k with
    | zero => decide
    | succ k ih =>
      rw [pow_succ]
      omega
  have h : ∃ e z : ℤ, 0 ≤ e ∧ e ≤ 3 ∧ d = 3^n*e + 4*z := by
    have hp := hpow n
    rcases hp with hp|hp
    · have hd : (d-3^n*(d%4))%4 = 0 := by
        rw [Int.sub_emod, Int.mul_emod, hp]
        omega
      exact ⟨d%4, (d-3^n*(d%4))/4, by omega, by omega, by omega⟩
    · have hd : (d-3^n*((-d)%4))%4 = 0 := by
        rw [Int.sub_emod, Int.mul_emod, hp]
        omega
      exact ⟨(-d)%4, (d-3^n*((-d)%4))/4, by omega, by omega, by omega⟩
  obtain ⟨e,z,he,he',hz⟩ := h
  rcases hm with rfl|rfl
  · exact ⟨e,2*z,he,he',by omega⟩
  · exact ⟨e,z,he,he',hz⟩

/-- The limiting powers in the cyclic cover and the strict exponent gaps. -/
theorem margins :
    ((3:ℚ)*(4/9)/4 = 1/3) ∧ (1/(4/9:ℚ)=9/4) ∧
    ((4/9:ℚ)/4 = 1/9) ∧ ((1873:ℚ)/1000 < 2) ∧
    (2*(491/1000:ℚ) < 1) ∧ ((1992:ℚ)/1000 < 2) := by
  norm_num

end PairCoupling
