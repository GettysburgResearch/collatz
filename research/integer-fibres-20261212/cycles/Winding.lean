import Mathlib.Data.Int.GCD
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
Finite winding test from WINDING.md, §3. Multiply the tilted
weights and the residuals by the denominator of the winding.
Use the finite nonempty support of the polynomial as index set.
-/
namespace CycleWinding
open Finset

theorem rates :
    (3:ℕ)^971 < 2^1539 ∧
    369^739 * 2^572 < (631:ℕ)^739 ∧
    (1000:ℕ)^851 < 2^1224 * 369^851 ∧
    (1224 * 739 * 1539 - 572 * 971 * 851) * 100000 <
        94996 * (851 * 739 * 1539 : ℕ) ∧
    94996 * (100001 * 38 + 200000) < (100000 * 100000 * 38 : ℕ) ∧
    94996 * (105 * 800 + 200) < (100000 * 100 * 800 : ℕ) := by
  decide +kernel

/-- Integer valuations cannot make two tilted terms coincide
below the denominator of the reduced winding. -/
theorem no_tie {z q i j : ℕ} (co : q.Coprime z)
    (hij : i < j) (hj : j < q) (a b : ℤ) :
    q * a + (z : ℤ) * i ≠ q * b + (z : ℤ) * j := by
  intro eq
  have h : (q : ℤ) ∣ ((z * (j-i) : ℕ) : ℤ) := by
    refine ⟨a-b, ?_⟩
    rw [Nat.cast_mul, Nat.cast_sub hij.le, mul_sub, mul_sub]
    linarith
  have := Nat.le_of_dvd (show 0 < j-i by omega)
      (co.dvd_of_dvd_mul_left (Int.natCast_dvd_natCast.mp h))
  omega

variable {ι : Type*} (weight jump : ι → ℤ) (res : ℤ → ℤ) (pivot : ι)

/-- The unique minimizer is always the pivot if the central
residual already has the least value in its periodic list. -/
theorem at_minimum (t : ℤ)
    (hp : ∀ k ≠ pivot, weight pivot < weight k)
    (ht : ∀ s : ℤ, res t ≤ res s) :
    ∀ k ≠ pivot, weight pivot + res t < weight k + res (t + jump k) := by
  intro k hk
  exact add_lt_add_of_lt_of_le (hp k hk) (ht _)

/-- A uniformly bounded number of translates suffices even
without any period. A tied or cheaper competitor gives a step
to a new center whose residual has decreased by the gap. -/
theorem bounded_search (m : ℕ) (d gap lo : ℤ)
    (hd : 0 ≤ d) (hj : ∀ k, -d ≤ jump k ∧ jump k ≤ d)
    (hp : ∀ k ≠ pivot, weight pivot + gap ≤ weight k)
    (hl : ∀ t, lo ≤ res t) (s : ℤ)
    (budget : res s < lo + (m + 1 : ℤ) * gap) :
    ∃ t : ℤ, s - m * d ≤ t ∧ t ≤ s + m * d ∧
      ∀ k ≠ pivot, weight pivot + res t < weight k + res (t + jump k) := by
  induction m generalizing s with
  | zero =>
    refine ⟨s, by simp, by simp, ?_⟩
    intro k hk
    simp only [Nat.cast_zero, zero_add, one_mul] at budget
    linarith [hp k hk, hl (s + jump k)]
  | succ m ih =>
    push_cast at budget ⊢
    by_cases h : ∀ k ≠ pivot, weight pivot + res s < weight k + res (s + jump k)
    · have aux : 0 ≤ ((m : ℤ) + 1) * d :=
        mul_nonneg (by omega) hd
      exact ⟨s, by linarith, by linarith, h⟩
    push Not at h
    obtain ⟨k,hk,hk'⟩ := h
    obtain ⟨t,ht,ht',good⟩ := ih (s + jump k) (by linarith [hp k hk])
    exact ⟨t, by linarith [(hj k).1], by linarith [(hj k).2], good⟩

/-- Clear the translation denominator first. The least term
is odd after removal of 2^m, while the other terms are even. -/
theorem readout [Fintype ι] (term : ι → ℤ) (m : ℕ) (i : ι)
    (main : ∃ u : ℤ, term i = 2^m * (2*u+1))
    (other : ∀ j ≠ i, (2:ℤ)^(m+1) ∣ term j) :
    (2:ℤ)^m ∣ ∑ j, term j ∧ ¬ (2:ℤ)^(m+1) ∣ ∑ j, term j := by
  classical
  obtain ⟨u,hu⟩ := main
  have hd : (2:ℤ)^(m+1) ∣ ∑ j ∈ univ.erase i, term j :=
    Finset.dvd_sum (fun j hj => other j (mem_erase.mp hj).1)
  obtain ⟨v,hv⟩ := hd
  rw [← add_sum_erase _ term (mem_univ i),hu,hv,pow_succ]
  refine ⟨⟨2*(u+v)+1, by ring⟩, ?_⟩
  rintro ⟨z,hz⟩
  have : 2*u+1+2*v = 2*z := by
    apply mul_left_cancel₀ (a := (2:ℤ)^m) (by positivity)
    rw [mul_add _ _ (2*v), ← mul_assoc, ← mul_assoc]
    exact hz
  omega

#print axioms no_tie
#print axioms rates
#print axioms at_minimum
#print axioms bounded_search
#print axioms readout
end CycleWinding
