import RunTransfer
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.LinearCombination

/-!
A homogeneous test for the middle half of the circle, used in
PUNCTURE.md. The numerator and denominator are in an arbitrary
ordered field so the comparison includes irrational perturbations.
-/

namespace Runs.Puncture

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

def hot (x d : K) : Prop :=
  ∃ k : ℤ, (4*(k : K)+1)*d ≤ 4*x ∧ 4*x ≤ (4*(k : K)+3)*d

private theorem odd_ne {z n : ℕ} (hz : z % 2 = 1) (hn : 1 ≤ n)
    (w : ℤ) : (z:ℤ) ≠ w*2^n := by
  intro e
  have he : (2:ℤ) ∣ w*2^n :=
    dvd_mul_of_dvd_right (dvd_pow_self _ (by omega)) _
  rw [← e] at he
  omega

private theorem int_test {z n : ℕ} (hz : z % 2 = 1) (hn : 1 ≤ n)
    (k : ℤ) :
    ((4*k+1)*(2:ℤ)^n < z ∧ (z:ℤ) < (4*k+3)*2^n) ↔
     (4*k+1 ≤ (↑(z / 2^n) : ℤ) ∧ (↑(z / 2^n) : ℤ) < 4*k+3) := by
  let a := z / 2^n
  have hp : 0 < (2:ℤ)^n := by positivity
  have hu : (a:ℤ)*2^n ≤ z := by exact_mod_cast Nat.div_mul_le_self z (2^n)
  have hv : (z:ℤ) < ((a:ℤ)+1)*2^n := by
    exact_mod_cast (Nat.div_lt_iff_lt_mul (by positivity : 0 < 2^n)).mp
      (Nat.lt_succ_self (z / 2^n))
  change _ ↔ (4*k+1 ≤ (a:ℤ) ∧ (a:ℤ) < 4*k+3)
  constructor
  · rintro ⟨h1,h2⟩
    exact ⟨by have h := (mul_lt_mul_iff_left₀ hp).mp (h1.trans hv); omega,
           (mul_lt_mul_iff_left₀ hp).mp (hu.trans_lt h2)⟩
  · rintro ⟨h1,h2⟩
    exact ⟨lt_of_le_of_ne ((mul_le_mul_of_nonneg_right h1 hp.le).trans hu)
             (odd_ne hz hn _).symm, hv.trans_le (mul_le_mul_of_nonneg_right (by omega) hp.le)⟩

theorem hit_iff_change {z n : ℕ} (hz : z % 2 = 1) (hn : 1 ≤ n)
    {s : K} (hlo : -1 < s) (hhi : s < 1) :
    hot ((z:K)+s) (2^(n+2)) ↔ change z n := by
  have aux : ∀ k : ℤ,
      ((4*(k:K)+1)*2^(n+2) ≤ 4*((z:K)+s) ∧
       4*((z:K)+s) ≤ (4*(k:K)+3)*2^(n+2)) ↔
      (4*k+1 ≤ (↑(z / 2^n) : ℤ) ∧ (↑(z / 2^n) : ℤ) < 4*k+3) := by
    intro k
    rw [← int_test hz hn k, pow_add]
    constructor
    · rintro ⟨h1,h2⟩
      have h3 : (4*k+1)*(2:ℤ)^n < z+1 := by
        have h : (4*(k:K)+1)*2^n < (z:K)+1 := by linarith
        exact_mod_cast h
      have h4 : (z:ℤ) < (4*k+3)*2^n+1 := by
        have h : (z:K) < (4*(k:K)+3)*2^n+1 := by linarith
        exact_mod_cast h
      have hlo' := odd_ne hz hn (4*k+1)
      have hhi' := odd_ne hz hn (4*k+3)
      omega
    · rintro ⟨h1,h2⟩
      have h3 : (4*(k:K)+1)*2^n+1 ≤ (z:K) := by
        exact_mod_cast (show (4*k+1)*2^n+1 ≤ (z:ℤ) by omega)
      have h4 : (z:K)+1 ≤ (4*(k:K)+3)*2^n := by
        exact_mod_cast (show (z:ℤ)+1 ≤ (4*k+3)*2^n by omega)
      constructor <;> linarith
  unfold hot change bitAt
  simp_rw [aux, pow_succ, ← Nat.div_div_eq_div_mul]
  constructor
  · rintro ⟨k, h, h'⟩
    have hn0 : (0:ℤ) ≤ ↑(z / 2^n) := by positivity
    have hk : 0 ≤ k := by omega
    have hh : 4*k.toNat+1 ≤ z / 2^n := by omega
    have hl : z / 2^n < 4*k.toNat+3 := by omega
    clear h h' hk
    rcases (show z / 2^n = 4*k.toNat+1 ∨ z / 2^n = 4*k.toNat+2 by omega) with e | e <;>
      rw [e] <;> omega
  · intro h
    exact ⟨↑(z / 2^n / 4), by omega, by omega⟩

def nearHalf (x : K) (r : ℕ) : Prop :=
  ∃ k : ℤ, -1 < (2:K)^r * (4*x-(4*(k:K)+2)) ∧ (2:K)^r * (4*x-(4*(k:K)+2)) < 1

private theorem weaken {p q u : K} (hp : 0 < p) (hpq : p ≤ q)
    (h1 : -1 < q*u) (h2 : q*u < 1) : -1 < p*u ∧ p*u < 1 := by
  rcases le_total u 0 with h | h
  · exact ⟨h1.trans_le (mul_le_mul_of_nonpos_right hpq h),
           (mul_nonpos_of_nonneg_of_nonpos hp.le h).trans_lt (by norm_num)⟩
  · exact ⟨lt_of_lt_of_le (show (-1:K)<0 by norm_num) (mul_nonneg hp.le h),
           (mul_le_mul_of_nonneg_right hpq h).trans_lt h2⟩

theorem no_return {x : K} {r i : ℕ} (hi : i+1 ≤ r)
    (h : nearHalf x r) : ¬nearHalf (2^(i+1)*x) r := by
  rintro ⟨k, h1, h2⟩
  obtain ⟨a, h3, h4⟩ := h
  have e := weaken (by positivity : (0:K) < 2^(i+1))
    (pow_le_pow_right₀ (by norm_num) hi) h3 h4
  have f := weaken (by norm_num : (0:K)<1)
    (one_le_pow₀ (by norm_num)) h1 h2
  let z : ℤ := 2^i*(2*a+1)
  have hz : (z:K) = 2^i*(2*(a:K)+1) := by unfold z; push_cast; rfl
  rw [pow_succ] at e f
  rcases le_or_gt z k with hk | hk
  · have : (z:K) ≤ k := by exact_mod_cast hk
    rw [hz] at this
    linarith
  · have : (k:K)+1 ≤ z := by exact_mod_cast (show k+1 ≤ z by omega)
    rw [hz] at this
    linarith

theorem disjoint {x : K} {r i j : ℕ} (hij : i < j) (hj : j ≤ r)
    (h : nearHalf (2^i*x) r) : ¬nearHalf (2^j*x) r := by
  obtain ⟨t, ht⟩ : ∃ t, j = (t+1)+i := ⟨j-i-1, by omega⟩
  have hn := no_return (by omega : t+1 ≤ r) h
  rwa [← mul_assoc, ← pow_add, ← ht] at hn

#print axioms hit_iff_change
#print axioms no_return
#print axioms disjoint
end Runs.Puncture
