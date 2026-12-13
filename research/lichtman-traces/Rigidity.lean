import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Algebra.Polynomial.Degree.Lemmas
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-! The rational function step for the two torsion arguments.
We do not need an algebraically closed field. After removing the orders
at zero, squaring doubles the order of a hypothetical first difference. -/

namespace ShortTrace
open Polynomial
variable {K : Type*} [Field K] [CharZero K]

omit [CharZero K] in
lemma factor_zero (P : K[X]) (hp : P ≠ 0) :
    ∃ (i : ℕ) (A : K[X]), P = X^i * A ∧ A.eval 0 ≠ 0 := by
  obtain ⟨A, hA, h⟩ := P.exists_eq_pow_rootMultiplicity_mul_and_not_dvd hp 0
  refine ⟨P.rootMultiplicity 0, A, ?_, ?_⟩
  · simpa only [map_zero, sub_zero] using hA
  · simpa only [map_zero, sub_zero, X_dvd_iff, coeff_zero_eq_eval_zero] using h

lemma unit_case (A B : K[X]) (ha : A.eval 0 ≠ 0) (hb : B.eval 0 ≠ 0)
    (h : A.comp (X^2) * B^2 = A^2 * B.comp (X^2)) : A = B := by
  have hz := congrArg (eval (0:K)) h
  simp only [eval_mul, eval_comp, eval_pow, eval_X, zero_pow (by decide : 2 ≠ 0)] at hz
  have he : A.eval 0 = B.eval 0 := by
    apply mul_left_cancel₀ (mul_ne_zero ha hb)
    linear_combination -hz
  by_contra ne
  obtain ⟨i, C, hc, hc0⟩ := factor_zero (A-B) (sub_ne_zero.mpr ne)
  have hi : i ≠ 0 := by
    intro hi
    apply hc0
    rw [hi, pow_zero, one_mul] at hc
    rw [← hc, eval_sub, he, sub_self]
  have h' : (A-B).comp (X^2) * B^2 = (A-B)*(A+B)*B.comp (X^2) := by
    rw [sub_comp]
    linear_combination h
  rw [hc, mul_comp, X_pow_comp, ← pow_mul, mul_comm 2 i, pow_mul, sq] at h'
  have hh : X^i * C.comp (X^2) * B^2 = C * (A+B) * B.comp (X^2) := by
    apply mul_left_cancel₀ (pow_ne_zero i (X_ne_zero (R:=K)))
    linear_combination h'
  have hh' := congrArg (eval (0:K)) hh
  simp only [eval_mul, eval_comp, eval_add, eval_pow, eval_X, zero_pow hi,
    zero_pow (by decide : 2 ≠ 0), zero_mul, he, ← two_mul] at hh'
  exact mul_ne_zero (mul_ne_zero hc0 (mul_ne_zero two_ne_zero hb)) hb hh'.symm

theorem rational_square (P Q : K[X]) (hp : P ≠ 0) (hq : Q ≠ 0)
    (h : P.comp (X^2) * Q^2 = P^2 * Q.comp (X^2)) :
    ∃ i j : ℕ, P * X^j = Q * X^i := by
  obtain ⟨i, A, hA, ha⟩ := factor_zero P hp
  obtain ⟨j, B, hB, hb⟩ := factor_zero Q hq
  rw [hA, hB, mul_comp, mul_comp, X_pow_comp, X_pow_comp] at h
  have h' : A.comp (X^2) * B^2 = A^2 * B.comp (X^2) := by
    apply mul_left_cancel₀ (pow_ne_zero (2*i+2*j) (X_ne_zero (R:=K)))
    linear_combination h
  have he := unit_case A B ha hb h'
  refine ⟨i,j,?_⟩
  rw [hA, hB, he]
  ring

/-- It suffices to have over 4r distinct samples, each with the same
exponent at u and its square. The exponent may vary across samples. -/
theorem rigidity (P Q : K[X]) (hp : P ≠ 0) (hq : Q ≠ 0)
    (r : ℕ) (pdeg : P.natDegree ≤ r) (qdeg : Q.natDegree ≤ r)
    (E : Finset K) (hE : 4*r < E.card)
    (h : ∀ u ∈ E, ∃ m : ℕ, P.eval u = u^m * Q.eval u ∧
                              P.eval (u^2) = (u^2)^m * Q.eval (u^2)) :
    ∃ i j : ℕ, P * X^j = Q * X^i := by
  apply rational_square P Q hp hq
  apply sub_eq_zero.mp
  let D := P.comp (X^2) * Q^2 - P^2 * Q.comp (X^2)
  change D = 0
  by_contra hn
  have hd : D.natDegree ≤ 4*r := by
    apply (natDegree_sub_le _ _).trans
    apply max_le
    · apply natDegree_mul_le.trans
      apply (Nat.add_le_add natDegree_comp_le (le_of_eq (natDegree_pow Q 2))).trans
      rw [natDegree_pow, natDegree_X]
      omega
    · apply natDegree_mul_le.trans
      apply (Nat.add_le_add (le_of_eq (natDegree_pow P 2)) natDegree_comp_le).trans
      rw [natDegree_pow, natDegree_X]
      omega
  apply (not_le.mpr hE)
  refine le_trans (card_le_degree_of_subset_roots ?_) hd
  intro u hu
  obtain ⟨m, hu1, hu2⟩ := h u hu
  apply (mem_roots hn).mpr
  change D.eval u = 0
  simp only [D, eval_sub, eval_mul, eval_comp, eval_pow, eval_X, hu1, hu2]
  ring

#print axioms rigidity
end ShortTrace
