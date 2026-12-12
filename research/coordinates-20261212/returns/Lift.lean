import Mathlib.Data.Finset.Max
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Data.Int.Basic

/-!
Two ingredients in LIFT.md. The level estimate keeps many paired shifts
after passing from multiplicities to a separated set. The second argument
prevents short integer relations among the evaluations of paired forms.
-/

open Finset
namespace ReturnLift

variable {I A : Type*} [Fintype I] [Fintype A]

private theorem layers {B : Type*} (s : Finset B) (w : B → ℕ)
    (M : ℕ) (hw : ∀ x, w x ≤ M) :
    (∑ r ∈ range M, (s.filter fun x => r < w x).card) = ∑ x ∈ s, w x := by
  simp only [card_filter]
  rw [sum_comm]
  apply sum_congr rfl
  intro x _
  have h : ((range M).filter fun r => r < w x) = range (w x) := by
    ext r
    simp only [mem_filter, mem_range]
    exact and_iff_right_of_imp (fun h => lt_of_lt_of_le h (hw x))
  rw [← card_filter, h, card_range]

/-- Weighted version of (4), given the multiplicities from the box.
Edge sets are ordered pairs. A loop contributes once. -/
theorem level [DecidableEq A] (c : A → ℕ) (E : I → Finset (A × A)) (L : I → ℕ)
    (M : ℕ) (hc : ∀ u, c u ≤ M) (hm : 0 < M) (peak : ∃ u, c u = M)
    (edges : ∀ i, 63 * (∑ u, c u) ≤ 64 * (∑ e ∈ E i, min (c e.1) (c e.2))) :
    ∃ r < M, ∃ U : Finset A, U = (univ.filter fun u => r < c u) ∧ U.Nonempty ∧
      63 * U.card * (∑ i, L i) ≤
      64 * (∑ i, L i * ((E i).filter fun (e : A × A) => e.1 ∈ U ∧ e.2 ∈ U).card) := by
  classical
  let U (r : ℕ) := univ.filter fun u => r < c u
  let p (i : I) (r : ℕ) := ((E i).filter fun (e : A × A) => e.1 ∈ U r ∧ e.2 ∈ U r).card
  have hp (i : I) : (∑ r ∈ range M, p i r) = ∑ e ∈ E i, min (c e.1) (c e.2) := by
    rw [← layers (E i) (fun e => min (c e.1) (c e.2)) M
      (fun e => le_trans (min_le_left _ _) (hc _))]
    simp only [p, U, mem_filter, mem_univ, true_and, lt_min_iff]
  have sumE : (∑ r ∈ range M, 63 * (U r).card * (∑ i, L i)) ≤
        ∑ r ∈ range M, 64 * (∑ i, L i * p i r) := by
    rw [← sum_mul, ← mul_sum, ← mul_sum, layers _ c _ hc, sum_comm, mul_sum]
    conv_rhs => rw [mul_sum]
    apply sum_le_sum
    intro i _
    rw [← mul_sum, hp, Nat.mul_comm (L i), ← Nat.mul_assoc]
    exact Nat.mul_le_mul_right _ (edges i)
  by_contra h
  apply (not_lt_of_ge sumE)
  apply sum_lt_sum_of_nonempty (nonempty_range_iff.mpr hm.ne')
  intro r hr
  have hU : (U r).Nonempty := by
    obtain ⟨u, hu⟩ := peak
    exact ⟨u, mem_filter.mpr ⟨mem_univ u, hu.symm ▸ mem_range.mp hr⟩⟩
  exact lt_of_not_ge (fun h' => h ⟨r, mem_range.mp hr, U r, rfl, hU, h'⟩)

/-- Widely separated evaluations admit no bounded nonzero integral relation
(the separation argument immediately after (8) in LIFT.md). -/
theorem separated (h : ℕ) (a : I → ℕ) (z : I → ℤ) (C : ℤ) (hc : C ≠ 0)
    (gap : ∀ i j, i ≠ j → a i ≤ a j → a i + h ≤ a j)
    (bound : ∀ i, (z i).natAbs < 2^h)
    (e : (∑ i, z i * ((2:ℤ)^a i * C)) = 0) :
    ∀ i, z i = 0 := by
  classical
  simp only [← mul_assoc, ← sum_mul, mul_eq_zero, hc, or_false] at e
  by_contra! bad
  obtain ⟨u, hu⟩ := bad
  obtain ⟨i, hi, low⟩ := exists_min_image (univ.filter fun j => z j ≠ 0)
    a ⟨u, mem_filter.mpr ⟨mem_univ _, hu⟩⟩
  have div : (2:ℤ)^(a i + h) ∣ ∑ j ∈ univ.erase i, z j * 2^a j := by
    apply dvd_sum
    intro j hj
    by_cases hz : z j = 0
    · simp [hz]
    have hg := gap i j (mem_erase.mp hj).1.symm
      (low j (mem_filter.mpr ⟨mem_univ _, hz⟩))
    exact dvd_mul_of_dvd_right (pow_dvd_pow (2:ℤ) hg) _
  rw [sum_erase_eq_sub (mem_univ i), e, zero_sub, dvd_neg,
    pow_add, mul_comm (z i)] at div
  have hd := (mul_dvd_mul_iff_left (pow_ne_zero (a i) (show (2:ℤ) ≠ 0 by decide))).mp div
  apply (mem_filter.mp hi).2
  apply Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hd
  simpa using bound i

#print axioms level
#print axioms separated

end ReturnLift
