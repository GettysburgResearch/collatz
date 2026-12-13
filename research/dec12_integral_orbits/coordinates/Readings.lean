import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

/-!
Finite identities and the clipped information bookkeeping in READINGS.md.
The count q in scaled is a remaining count after the current boundary.
-/
namespace Collatz.Readings
open Finset

def scaled (s q : ℕ) (a : ℤ) : ℤ := 2^s * 3^q * a

/-- The aggregate affine correction is all that is needed across
a read interval, even when the individual terms differ. -/
theorem same_record (s n q r : ℕ) {a a' b b' : ℤ}
    (eq : 2^n * b - 3^r * a = 2^n * b' - 3^r * a') :
    scaled s (q+r) (a-a') = scaled (s+n) q (b-b') := by
  unfold scaled
  rw [pow_add, pow_add]
  linarith only [congrArg (fun t : ℤ => 2^s * 3^q * t) eq]

theorem finite_places (s n q r : ℕ) {a a' b b' : ℤ}
    (eq : 2^n * b - 3^r * a = 2^n * b' - 3^r * a') :
    (2:ℤ)^(s+n) ∣ scaled s (q+r) (a-a') ∧
    (3:ℤ)^(q+r) ∣ scaled s (q+r) (a-a') := by
  constructor
  · rw [same_record s n q r eq, scaled, mul_assoc]
    exact dvd_mul_right _ _
  · rw [scaled, mul_comm ((2:ℤ)^s), mul_assoc]
    exact dvd_mul_right _ _

/-- Subtracting the preceding coordinate removes all its correction terms.
The remaining C and C' come only from the unread gap. -/
theorem gap_residual (s n q r m h : ℕ) {a a' b b' c c' C C' : ℤ}
    (eq : 2^n * b - 3^r * a = 2^n * b' - 3^r * a')
    (gap : 2^m * c = 3^h * b + C)
    (gap' : 2^m * c' = 3^h * b' + C') :
    scaled (s+n+m) q (c-c') - scaled s (q+h+r) (a-a') =
        scaled (s+n) q (C-C') := by
  rw [same_record s n (q+h) r eq]
  unfold scaled
  rw [pow_add (2:ℤ) (s+n), pow_add (3:ℤ) q]
  linarith only [congrArg (fun t : ℤ => 2^(s+n) * 3^q * t) gap,
    congrArg (fun t : ℤ => 2^(s+n) * 3^q * t) gap']

/-- Integer version of the suffix bound at the infinite place.
Here U bounds the products 2^i 3^(remaining count) within the gap. -/
theorem correction_bound (m : ℕ) (r : ℕ → ℕ) (k : ℕ → ℤ)
    (U K : ℤ) (hU : ∀ i < m, (2:ℤ)^i * 3^(r i) ≤ U)
    (hK : ∀ i < m, |k i| ≤ K) :
    |∑ i ∈ range m, (2:ℤ)^i * 3^(r i) * k i| ≤ (m:ℤ) * (U*K) := by
  apply (abs_sum_le_sum_abs _ _).trans
  have hsum : (∑ _i ∈ range m, U * K) = (m:ℤ) * (U*K) := by simp
  rw [← hsum]
  apply sum_le_sum
  intro i hi
  rw [abs_mul, abs_of_nonneg (show 0 ≤ (2:ℤ)^i * 3^(r i) from
    mul_nonneg (pow_nonneg (by decide) _) (pow_nonneg (by decide) _))]
  exact mul_le_mul (hU i (mem_range.mp hi)) (hK i (mem_range.mp hi)) (abs_nonneg _)
    ((mul_nonneg (pow_nonneg (by decide) _) (pow_nonneg (by decide) _)).trans
      (hU i (mem_range.mp hi)))

/-!
In the next statements all costs can be measured in any common integer unit.
The price includes its coefficient. A positive integer cutoff H is reset
whenever the sum since the previous cut reaches H.
-/

def raw (n p d : ℤ) := if -d ≤ n-p then n else -d
def fee (n p d : ℤ) := if -d ≤ n-p then p else 0

theorem clipping (n p d : ℤ) (hn : 0 ≤ n) (hp : 0 ≤ p) (hd : 0 ≤ d) :
    raw n p d ≤ n ∧ 0 ≤ fee n p d ∧
    raw n p d - fee n p d = n - min p (n+d) := by
  unfold raw fee
  split <;> omega

theorem clipped_prefix (k : ℕ) (n : ℤ) (p d : ℕ → ℤ) (hn : 0 ≤ n)
    (hp : ∀ i, 0 ≤ p i) (hd : ∀ i, 0 ≤ d i) :
    (∑ i ∈ range k, raw n (p i) (d i)) - (∑ i ∈ range k, fee n (p i) (d i))
      = (k:ℤ) * n - ∑ i ∈ range k, min (p i) (n + d i) := by
  have hs : (∑ _i ∈ range k, n) = (k:ℤ) * n := by simp
  rw [← hs, ← sum_sub_distrib, ← sum_sub_distrib]
  exact sum_congr rfl fun i _ => (clipping n _ _ hn (hp i) (hd i)).2.2

/-- A deterministic cut estimate. S is cumulative raw score and F cumulative
fee. Any interval reaching H must pay at least H+n-e. The excess e allows
both slack in the fee bound and the overshoot of the crossing block. -/
theorem cut_estimate (k : ℕ) (H n e : ℤ) (hH : 0 < H) (hn : 0 ≤ n) (he : 0 ≤ e)
    (S F : ℕ → ℤ) (init : S 0 = F 0)
    (score : ∀ i < k, S (i+1) - S i ≤ n)
    (cost : ∀ i < k, F i ≤ F (i+1))
    (pay : ∀ i j, i ≤ j → j ≤ k → H ≤ S j - S i → H + n - e ≤ F j - F i) :
    H * (S k - F k) ≤ H * H + k * n * e := by
  have len : ∀ j ≤ k, ∀ i ≤ j, S j - S i ≤ ((j:ℤ)-i)*n ∧ F i ≤ F j := by
    intro j
    induction j with
    | zero =>
      intro _ i hi
      have : i = 0 := by omega
      simp [this]
    | succ j ih =>
      intro hj i hi
      by_cases h : i = j+1
      · simp [h]
      obtain ⟨hs,hf⟩ := ih (by omega) i (by omega)
      constructor
      · simp only [Nat.cast_succ]
        linarith only [hs,score j (by omega)]
      · exact hf.trans (cost j (by omega))
  have cut : ∀ j ≤ k, ∃ i ≤ j, H * (S i - F i) ≤ i*n*e ∧ S j - S i < H := by
    intro j
    induction j with
    | zero =>
      intro _
      exact ⟨0,le_rfl,by simp [init],by simpa using hH⟩
    | succ j ih =>
      intro hj
      obtain ⟨i,hi,paid,rest⟩ := ih (by omega)
      by_cases h : H ≤ S (j+1) - S i
      · have hgap := pay i (j+1) (by omega) hj h
        have hstep : S (j+1) - F (j+1) - (S i - F i) ≤ e := by
          linarith only [hgap,rest,score j (by omega)]
        have hl := (len (j+1) hj i (by omega)).1
        have he' := mul_le_mul_of_nonneg_right (h.trans hl) he
        refine ⟨j+1,le_rfl,?_,by simpa using hH⟩
        linarith only [paid,mul_le_mul_of_nonneg_left hstep hH.le,he']
      · exact ⟨i,by omega,paid,lt_of_not_ge h⟩
  obtain ⟨i,hi,paid,rest⟩ := cut k le_rfl
  have hf := (len k le_rfl i hi).2
  have ht : S k - F k - (S i - F i) ≤ H := by linarith only [rest,hf]
  have hmul := mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_right (Int.ofNat_le.mpr hi) hn) he
  linarith only [paid,mul_le_mul_of_nonneg_left ht hH.le,hmul]

#print axioms finite_places
#print axioms gap_residual
#print axioms correction_bound
#print axioms clipped_prefix
#print axioms cut_estimate

end Collatz.Readings
