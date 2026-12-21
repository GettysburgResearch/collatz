import Mathlib.LinearAlgebra.Matrix.Adjugate
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Ring

/-! Integer cofactor elimination with one distinguished coordinate.
The rows to erase and a nonsingular minor are supplied as input.
The cost of the first coordinate occurs once in the output bound. -/
open Matrix Finset

namespace Eliminate

theorem rowBound {n : ℕ} (A : Matrix (Fin (n+1)) (Fin (n+1)) ℤ)
    (C B : ℤ) (hc : 0 ≤ C) (hb : 0 ≤ B)
    (row : ∀ j, |A 0 j| ≤ C) (rest : ∀ i : Fin n, ∀ j, |A i.succ j| ≤ B) :
    |A.det| ≤ ↑(n+1).factorial * C * B^n := by
  induction n generalizing C with
  | zero =>
    simpa [Matrix.det_unique, Fin.default_eq_zero] using row 0
  | succ n ih =>
    rw [Matrix.det_succ_row_zero]
    apply (Finset.abs_sum_le_sum_abs _ _).trans
    calc
      _ ≤ ∑ _j : Fin (n+2), C * (↑(n+1).factorial * B * B^n) := by
        apply sum_le_sum
        intro j _
        have h := ih (A.submatrix Fin.succ j.succAbove) B hb
          (fun l => rest 0 _) (fun i l => rest i.succ _)
        rw [abs_mul,abs_mul,abs_pow,abs_neg,abs_one,one_pow,one_mul]
        exact mul_le_mul (row j) h (abs_nonneg _) hc
      _ = _ := by
        rw [sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul,
          Nat.factorial_succ (n+1),pow_succ,Nat.cast_mul]
        ring

variable {n d : ℕ}

def Y (U : Fin d → ℤ) (z : Fin d → ℤ) := ∑ i, U i * z i

theorem eliminate (Z : Matrix (Fin d) (Fin (n+1)) ℤ)
    (U : Fin d → ℤ) (m : ℤ)
    (A : Matrix (Fin (n+1)) (Fin (n+1)) ℤ)
    (del : Fin n → Fin d)
    (top : ∀ j, A 0 j = Y U (fun i => Z i j))
    (erase : ∀ a : Fin n, A a.succ = Z (del a))
    (ns : A.det ≠ 0) (hm : ∀ j, m ∣ A 0 j)
    (B : ℤ) (C : Fin d → ℤ) (hb : 0 ≤ B) (hc : ∀ i, 0 ≤ C i)
    (entry : ∀ i j, |Z i j| ≤ C i) (cheap : ∀ a, C (del a) ≤ B) :
    ∃ z, Y U z ≠ 0 ∧ m ∣ Y U z ∧ (∀ a, z (del a) = 0) ∧
      ∀ i, |z i| ≤ ↑(n+1).factorial * C i * B^n := by
  let z := fun i => (A.updateRow 0 (Z i)).det
  have linear (i : Fin d) :
      z i = ∑ j, Z i j * A.adjugate j 0 := by
    unfold z
    rw [← Matrix.cramer_transpose_apply, Matrix.cramer_eq_adjugate_mulVec,
        ← Matrix.adjugate_transpose, Matrix.mulVec, dotProduct]
    simp [mul_comm]
  have eq : Y U z = A.det := by
    unfold Y
    simp_rw [linear, mul_sum, ← mul_assoc]
    rw [sum_comm]
    simp_rw [← sum_mul]
    have h : ∀ j, ∑ i, U i * Z i j = A 0 j := fun j => (top j).symm
    simp_rw [h]
    rw [← Matrix.mul_apply,Matrix.mul_adjugate]
    simp
  refine ⟨z,eq.symm ▸ ns,?_,?_,?_⟩
  · rw [eq, Matrix.det_succ_row_zero]
    apply Finset.dvd_sum
    intro j _
    exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_right (hm j) _) _
  · intro a
    unfold z
    rw [← erase]
    exact Matrix.det_updateRow_eq_zero (Fin.succ_ne_zero _)
  · intro i
    apply rowBound _ _ _ (hc i) hb
    · intro j
      simpa using entry i j
    · intro a j
      simpa [Fin.succ_ne_zero, erase] using (entry (del a) j).trans (cheap a)

#print axioms eliminate
end Eliminate
