import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Correcting a nearly uniform law by allowing one cyclic shift.
This version also forces the probability of an edit to go to zero
with the error of the predicted distribution. -/

namespace OrdinaryDescent.Trit
variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

def accum (p : ℕ → K) : ℕ → K
  | 0 => 0
  | i + 1 => accum p i + p i

theorem bound_accum (p : ℕ → K) (u δ : K) (n : ℕ)
    (h : ∀ i < n, u - δ ≤ p i ∧ p i ≤ u + δ) :
    n*(u - δ) ≤ accum p n ∧ accum p n ≤ n*(u + δ) := by
  induction n with
  | zero => simp [accum]
  | succ n ih =>
    obtain ⟨ha,hb⟩ := ih (fun i hi => h i (by omega))
    rw [accum,Nat.cast_succ]
    obtain ⟨hc,hd⟩ := h n (by omega)
    constructor <;> linarith

/-- Index by boundaries, so v i enters site i and v (i+1) leaves it.
The hypothesis on total mass is exact. This also works for an
unnormalized measure. -/
theorem cyclic_flow (p : ℕ → K) (u δ : K) (q : ℕ)
    (htotal : accum p q = q*u)
    (h : ∀ i < q, u - δ ≤ p i ∧ p i ≤ u + δ)
    (hd : 0 ≤ δ) (hu : 2*q*δ ≤ u-δ) :
    ∃ v : ℕ → K, v q = v 0 ∧
      (∀ j ≤ q, 0 ≤ v j ∧ v j ≤ 2*q*δ) ∧
      (∀ i < q, v (i+1) ≤ p i ∧ p i - v (i+1) + v i = u) := by
  let v : ℕ → K := fun i => q*δ + accum p i - i*u
  have bnd : ∀ j ≤ q, 0 ≤ v j ∧ v j ≤ 2*q*δ := by
    intro j hj
    have ht := mul_le_mul_of_nonneg_right (Nat.cast_le.mpr hj : (j:K) ≤ q) hd
    obtain ⟨ha,hb⟩ := bound_accum p u δ j (fun i hi => h i (by omega))
    dsimp [v]
    constructor <;> linarith
  refine ⟨v,?_,bnd,?_⟩
  · simp [v,htotal,accum]
  intro i hi
  refine ⟨(bnd (i+1) hi).2.trans (hu.trans (h i hi).1),?_⟩
  simp only [v,accum,Nat.cast_succ]
  ring

#print axioms cyclic_flow
end OrdinaryDescent.Trit
