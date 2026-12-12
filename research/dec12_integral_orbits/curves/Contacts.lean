import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
Finite steps of CONTACT_TIMES.md. Rank inequalities are stated with
integer clock weights after scaling. The inverse Weyl estimate and
Subspace Theorem are external inputs.
-/

namespace IntegralOrbits.Contacts
open Finset

/-- The price of the reverse greedy basis via the successive
differences of the suffix counts. The list is indexed 0,...,n. -/
theorem telescope (n : ℕ) (t e f c : ℕ → ℤ)
    (c0 : c 0 = 0)
    (step : ∀ i, i ≤ n → f i - e i = c i - c (i+1)) :
    (∑ i ∈ range (n+1), (f i-e i)*t i) =
    (∑ i ∈ range n, c (i+1)*(t (i+1)-t i)) - c (n+1)*t n := by
  induction n with
  | zero =>
    simp [step 0 (le_refl _), c0]
  | succ n ih =>
    have hx := ih fun i hi => step i (by omega)
    rw [sum_range_succ, hx, sum_range_succ, step (n+1) (le_refl _)]
    ring

/-- e is a forward indicator. At a skipped index the suffix
excess must be positive. -/
theorem capped_gaps (n : ℕ) (r : ℤ) (t e f c : ℕ → ℤ)
    (start : e 0 = 1) (c0 : c 0 = 0) (cn : c (n+1) = 0)
    (step : ∀ i, i ≤ n → f i - e i = c i - c (i+1))
    (econ : ∀ i, i < n → (e (i+1) = 1 ∧ 0 ≤ c (i+1)) ∨
                             (e (i+1) = 0 ∧ 1 ≤ c (i+1)))
    (inc : ∀ i, i < n → t i ≤ t (i+1)) :
    r + (∑ i ∈ range n, min r (t (i+1)-t i)) ≤
      r * (∑ i ∈ range (n+1), e i) + ∑ i ∈ range (n+1), (f i-e i)*t i := by
  rw [telescope n t e f c c0 step, cn, zero_mul, sub_zero]
  clear step c0 cn
  induction n with
  | zero => simp [start]
  | succ n ih =>
    have key := ih (fun i hi => econ i (by omega)) (fun i hi => inc i (by omega))
    have hd : 0 ≤ t (n+1)-t n := by have := inc n (by omega); omega
    rw [sum_range_succ, sum_range_succ e, sum_range_succ (fun i => c (i+1)*(t (i+1)-t i)) n, mul_add]
    rcases econ n (by omega) with ⟨he,hc⟩ | ⟨he,hc⟩
    · rw [he, mul_one]
      have hp := mul_nonneg hc hd
      have hmin := min_le_left r (t (n+1)-t n)
      linarith
    · rw [he, mul_zero]
      have hp := mul_le_mul_of_nonneg_right hc hd
      have hmin := min_le_right r (t (n+1)-t n)
      linarith

/-- Exact consistency, followed by the lower bound for the first
approximant using only its two endpoint multipliers. -/
theorem chain (n : ℕ) (u q : ℕ → ℕ) (m k : ℕ → ℤ)
    (mne : ∀ i, m i ≠ 0)
    (kn : k 0 ≠ 0)
    (agree : ∀ i, i < n →
      2^(u i)*m i*k (i+1) = (3:ℤ)^(q i)*m (i+1)*k i) :
    ((2:ℤ)^(∑ i ∈ range n, u i)).natAbs ≤ (m n*k 0).natAbs := by
  have aux (j : ℕ) (hj : j ≤ n) :
      2^(∑ i ∈ range j, u i)*m 0*k j =
        (3:ℤ)^(∑ i ∈ range j, q i)*m j*k 0 := by
    induction j with
    | zero => simp
    | succ j ih =>
      have h := ih (by omega)
      have a := agree j (by omega)
      rw [sum_range_succ, sum_range_succ, pow_add, pow_add]
      apply mul_left_cancel₀ (mne j)
      calc
        _ = 2^(∑ i ∈ range j, u i) * m 0 * (2^(u j) * m j * k (j+1)) := by ring
        _ = _ := by
          rw [a]
          calc
            _ = (3:ℤ)^(q j)*m (j+1)*(2^(∑ i ∈ range j, u i)*m 0*k j) := by ring
            _ = _ := by rw [h]; ring
  have cop : IsCoprime (2:ℤ) 3 := ⟨-1,1,by decide⟩
  apply Int.natAbs_le_of_dvd_ne_zero _ (mul_ne_zero (mne n) kn)
  apply (cop.pow (m := ∑ i ∈ range n, u i) (n := ∑ i ∈ range n, q i)).dvd_of_dvd_mul_left
  rw [← mul_assoc, ← aux n le_rfl]
  exact dvd_mul_of_dvd_left (dvd_mul_right _ _) _

#print axioms telescope
#print axioms capped_gaps
#print axioms chain
end IntegralOrbits.Contacts
