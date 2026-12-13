import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
Arithmetic of the affine recurrence in BLOCKS.md.
-/
namespace IntegralOrbits.Blocks
open Finset

theorem aggregate (k j : ℕ) (x b c : ℕ → ℤ) (A B D C : ℤ)
    (step : ∀ i ≤ k, B*x (j+i+1) = A*x (j+i) + C + D*b (j+i))
    (bal : ∑ i ∈ range (k+1), c i = 0) :
    B*(∑ i ∈ range (k+1), c i * x (j+i+1)) =
      A*(∑ i ∈ range (k+1), c i * x (j+i)) +
      D*(∑ i ∈ range (k+1), c i * b (j+i)) := by
  have h : (∑ i ∈ range (k+1), c i * x (j+i+1)) * B =
      (∑ i ∈ range (k+1), c i * x (j+i))*A +
      (∑ i ∈ range (k+1), c i)*C +
      (∑ i ∈ range (k+1), c i * b (j+i))*D := by
    simp only [sum_mul, ← sum_add_distrib]
    apply sum_congr rfl
    intro i hi
    have h := step i (Nat.lt_succ_iff.mp (mem_range.mp hi))
    rw [mul_assoc, mul_comm (x (j+i+1)), h]
    ring
  rw [bal, zero_mul, add_zero] at h
  rw [mul_comm, h, mul_comm A, mul_comm D]

theorem seed (d : ℕ) (A B : ℤ) (v : ℕ → ℤ)
    (co : IsCoprime B A)
    (step : ∀ j < d, B * v (j+1) = A * v j)
    (small : (v 0).natAbs < (B^d).natAbs) :
    v 0 = 0 := by
  have h : ∀ j ≤ d, B^j * v j = A^j * v 0 := by
    intro j
    induction j with
    | zero => simp
    | succ j ih =>
      intro hj
      rw [pow_succ, mul_assoc, step j hj, mul_left_comm, ih (by omega)]
      ring
  apply Int.eq_zero_of_dvd_of_natAbs_lt_natAbs _ small
  apply (co.pow (m:=d) (n:=d)).dvd_of_dvd_mul_left
  rw [← h d le_rfl]
  exact dvd_mul_right _ _

/-- The factor dividing D may be cancelled because R divides
the NEXT aggregate. This hypothesis stops before the final state. -/
theorem propagate (n : ℕ) (v w : ℕ → ℤ) (A B R D : ℤ)
    (r0 : R ≠ 0) (b0 : B ≠ 0) (co : IsCoprime B D)
    (start : v 0 = 0) (div : ∀ j ≤ n, R ∣ v j)
    (step : ∀ j < n, B*v (j+1) = A*v j + R*D*w j)
    (small : ∀ j < n, (w j).natAbs < B.natAbs) :
    (∀ j ≤ n, v j = 0) ∧ (∀ j < n, w j = 0) := by
  have one (j : ℕ) (hj : j < n) (z : v j = 0) :
      v (j+1) = 0 ∧ w j = 0 := by
    have s := step j hj
    rw [z, mul_zero, zero_add] at s
    have d : B ∣ D * w j := by
      obtain ⟨a, ha⟩ := div (j+1) hj
      rw [ha, mul_left_comm, mul_assoc R] at s
      exact ⟨a,(mul_left_cancel₀ r0 s).symm⟩
    have w0 := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs
      (co.dvd_of_dvd_mul_left d) (small j hj)
    rw [w0, mul_zero] at s
    exact ⟨(mul_eq_zero.mp s).resolve_left b0, w0⟩
  have all (j : ℕ) (hj : j ≤ n) : v j = 0 := by
    induction j with
    | zero => exact start
    | succ j ih => exact (one j hj (ih (by omega))).1
  exact ⟨all,fun j hj => (one j hj (all j (by omega))).2⟩

/-- Rational-root step for the recurrence on the actual states.
The final term and the remaining, B-divisible terms are separated. -/
theorem no_root (A B c t : ℤ) (k : ℕ) (co : IsCoprime B A)
    (nz : c ≠ 0) (small : c.natAbs < B.natAbs) :
    A^k * c + B * t ≠ 0 := by
  intro h
  have d : B ∣ A^k * c := ⟨-t, by rw [mul_neg]; linarith⟩
  have cp : IsCoprime B (A^k) := by simpa using (co.pow (m:=1) (n:=k))
  exact nz (Int.eq_zero_of_dvd_of_natAbs_lt_natAbs (cp.dvd_of_dvd_mul_left d) small)

#print axioms aggregate
#print axioms seed
#print axioms propagate
#print axioms no_root
end IntegralOrbits.Blocks
