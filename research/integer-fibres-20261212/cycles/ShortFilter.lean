import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Integer corrections and the finite information estimates of SHORT_FILTER. -/
namespace Collatz.ShortFilter
open Finset

/-- The n-th nearest-integer readout is subtracted after clearing the
rational correction's denominator. -/
def adjusted (d : ℕ) (p : ℕ → ℤ) (q : ℤ)
    (z : ℕ → ℕ → ℤ) (u : ℕ → ℤ) (k : ℕ) :=
  (∑ j ∈ range d, p j * z k j) - q * u k

theorem update {d k h : ℕ} {z : ℕ → ℕ → ℤ} {e p u : ℕ → ℤ} {q : ℤ}
    (hz : ∀ j < d, 2^h * z (k+1) j = 3 * z k j + e j) :
    2^h * adjusted d p q z u (k+1) = 3 * adjusted d p q z u k +
      ((∑ j ∈ range d, p j * e j) - q * (2^h * u (k+1) - 3 * u k)) := by
  have hs : 2^h * (∑ j ∈ range d, p j * z (k+1) j) =
      3 * (∑ j ∈ range d, p j * z k j) + ∑ j ∈ range d, p j * e j := by
    rw [mul_sum,mul_sum,← sum_add_distrib]
    apply sum_congr rfl
    intro j hj
    linarith only [congrArg (fun v : ℤ => p j * v) (hz j (mem_range.mp hj))]
  unfold adjusted
  rw [mul_sub,hs]
  ring

/-- The recorded correction word determines the initial integer
modulo the product of the consecutive dyadic clocks. -/
theorem code_separation (a : ℕ → ℕ) (v w e : ℕ → ℤ) (n : ℕ)
    (hv : ∀ k < n, 2^(a k) * v (k+1) = 3 * v k + e k)
    (hw : ∀ k < n, 2^(a k) * w (k+1) = 3 * w k + e k) :
    (2:ℤ)^(∑ k ∈ range n, a k) ∣ v 0 - w 0 := by
  have h : (2:ℤ)^(∑ k ∈ range n, a k) * (v n - w n) = 3^n * (v 0 - w 0) := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [sum_range_succ,pow_add,mul_assoc,mul_sub,hv n (by omega),hw n (by omega),
          add_sub_add_right_eq_sub,←mul_sub,mul_left_comm,
          ih (fun k hk => hv k (by omega)) (fun k hk => hw k (by omega)),pow_succ]
      ring
  have hco : IsCoprime ((2:ℤ)^(∑ k ∈ range n, a k)) (3^n) :=
    (show IsCoprime (2:ℤ) 3 from ⟨-1,1,by decide⟩).pow
  exact hco.dvd_of_dvd_mul_left ⟨v n - w n,h.symm⟩

section Information
variable {ι κ K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Bound the average ratio of the output atom to c plus the input
atom from a conditional collision estimate. K may be the reals. -/
theorem upper_ratio (s : Finset ι) (p B : ι → K) (h : ι → ι → K)
    (c A L : K) (hc : 0 < c) (hA : 0 ≤ A)
    (hp : ∀ i ∈ s, 0 ≤ p i) (hs : ∑ i ∈ s, p i = 1)
    (hh : ∀ i ∈ s, ∀ j ∈ s, 0 ≤ h i j)
    (hl : ∀ j ∈ s, (∑ i ∈ s, h i j) ≤ L)
    (hb : ∀ i ∈ s, B i ≤ A * (c + ∑ j ∈ s, p j * h i j)) :
    (∑ i ∈ s, p i * B i / (p i + c)) ≤ A * (1 + L) := by
  have aux (i) (hi : i ∈ s) :
      p i * B i / (p i + c) ≤ A * (p i + ∑ j ∈ s, p j * h i j) := by
    have hpi := hp i hi
    have hsum : 0 ≤ ∑ j ∈ s, p j * h i j :=
      sum_nonneg fun j hj => mul_nonneg (hp j hj) (hh i hi j hj)
    apply (div_le_iff₀ (add_pos_of_nonneg_of_pos hpi hc)).mpr
    refine (mul_le_mul_of_nonneg_left (hb i hi) hpi).trans ?_
    linarith only [mul_nonneg hA (sq_nonneg (p i)), mul_nonneg hA (mul_nonneg hc.le hsum)]
  refine (sum_le_sum aux).trans ?_
  rw [← mul_sum,sum_add_distrib,hs,sum_comm]
  apply mul_le_mul_of_nonneg_left _ hA
  apply add_le_add_right
  have h' := sum_le_sum (s := s) fun j hj => mul_le_mul_of_nonneg_left (hl j hj) (hp j hj)
  simp_rw [mul_sum] at h'
  rw [← sum_mul,hs,one_mul] at h'
  exact h'

/-- The reverse average ratio costs only the maximum number of possible
outputs for an input, plus c times the size of the output alphabet. -/
theorem lower_ratio (s : Finset ι) (t : Finset κ) (p : ι → K) (q : κ → K)
    (w : ι → κ → K) (c L : K)
    (hp : ∀ i ∈ s, 0 ≤ p i) (hs : ∑ i ∈ s, p i = 1)
    (hq : ∀ j ∈ t, 0 < q j) (hw : ∀ j ∈ t, ∑ i ∈ s, w i j = q j)
    (hrow : ∀ i ∈ s, (∑ j ∈ t, w i j / q j) ≤ L) :
    (∑ i ∈ s, ∑ j ∈ t, w i j * (p i + c) / q j) ≤ L + c * t.card := by
  have hleft : (∑ i ∈ s, ∑ j ∈ t, p i * (w i j / q j)) ≤ L := by
    have h' := sum_le_sum (s := s) fun i hi => mul_le_mul_of_nonneg_left (hrow i hi) (hp i hi)
    simp_rw [mul_sum] at h'
    rwa [←sum_mul,hs,one_mul] at h'
  have hright : (∑ i ∈ s, ∑ j ∈ t, c * (w i j / q j)) = c * t.card := by
    rw [sum_comm]
    have hcol (j) (hj : j ∈ t) : (∑ i ∈ s, c * (w i j / q j)) = c := by
      simp_rw [div_eq_mul_inv]
      rw [←mul_sum,←sum_mul,hw j hj,mul_inv_cancel₀ (ne_of_gt (hq j hj)),mul_one]
    rw [sum_congr rfl hcol,sum_const,nsmul_eq_mul,mul_comm]
  have hterm (i : ι) (j : κ) :
      w i j * (p i + c) / q j = p i * (w i j / q j) + c * (w i j / q j) := by
    ring
  simp_rw [hterm,sum_add_distrib]
  rw [hright]
  exact add_le_add_left hleft _

end Information

#print axioms update
#print axioms code_separation
#print axioms upper_ratio
#print axioms lower_ratio
end Collatz.ShortFilter
