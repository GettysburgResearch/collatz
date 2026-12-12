import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
Finite restricted Lorentz estimate in DYNAMICS_WEAK §2.
Weights w are point masses of Haar measure on a finite quotient.
The values g already include those weights, so g = f * w.
The exponent a is 1/q. The same M bounds the first and q-th moments
of U, L is a binary logarithmic bound on its maximum.
-/

namespace DynamicsWeak

open Finset
noncomputable section

variable {ι : Type*}

/-- Truncate a pairing at level z. -/
def truncPair (S : Finset ι) (U g : ι → ℝ) (z : ℝ) : ℝ :=
  ∑ i ∈ S, min (U i) z * g i

theorem layer (S : Finset ι) (U g w : ι → ℝ) (M N a b z : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hz : 0 < z) (hN : 0 ≤ N)
    (hU : ∀ i ∈ S, 0 ≤ U i) (hg : ∀ i ∈ S, 0 ≤ g i)
    (hw : ∀ i ∈ S, 0 ≤ w i)
    (weak : ∀ A ⊆ S, ∑ i ∈ A, g i ≤ N * (∑ i ∈ A, w i)^a)
    (moment : ∑ i ∈ S, U i ^ b * w i ≤ M) :
    truncPair S U g (2*z) ≤ truncPair S U g z + z^(1-b*a) * (N * M^a) := by
  let A := S.filter (fun i => z ≤ U i)
  have hA : A ⊆ S := filter_subset _ _
  have step : truncPair S U g (2*z) ≤ truncPair S U g z + z * ∑ i ∈ A, g i := by
    unfold truncPair A
    rw [sum_filter, mul_sum, ← sum_add_distrib]
    refine sum_le_sum ?_
    intro i hi
    split
    next hh =>
      rw [min_eq_right hh, ← add_mul]
      exact mul_le_mul_of_nonneg_right ((min_le_right _ _).trans (by linarith)) (hg i hi)
    next hh =>
      rw [min_eq_left (le_of_not_ge hh), mul_zero, add_zero]
      exact mul_le_mul_of_nonneg_right (min_le_left _ _) (hg i hi)
  have cheb : z^b * (∑ i ∈ A, w i) ≤ M := by
    rw [mul_sum]
    refine le_trans (b := ∑ i ∈ A, U i ^ b * w i) ?_ (le_trans ?_ moment)
    · exact (show ∑ i ∈ A, z^b * w i ≤ ∑ i ∈ A, U i ^ b * w i from
        sum_le_sum fun i hi => mul_le_mul_of_nonneg_right
          (Real.rpow_le_rpow hz.le (mem_filter.mp hi).2 hb.le) (hw i (hA hi)))
    · exact sum_le_sum_of_subset_of_nonneg hA
        fun i hi _ => mul_nonneg (Real.rpow_nonneg (hU i hi) _) (hw i hi)
  have hwA : 0 ≤ ∑ i ∈ A, w i := sum_nonneg fun i hi => hw i (hA hi)
  have hzb := Real.rpow_pos_of_pos hz b
  have pow := Real.rpow_le_rpow (mul_nonneg hzb.le hwA) cheb ha.le
  rw [Real.mul_rpow hzb.le hwA, ← Real.rpow_mul hz.le] at pow
  have bound : z^(b*a) * (∑ i ∈ A, g i) ≤ N * M^a := by
    refine le_trans (mul_le_mul_of_nonneg_left (weak A hA) (Real.rpow_nonneg hz.le _)) ?_
    rw [mul_left_comm]
    exact mul_le_mul_of_nonneg_left pow hN
  apply step.trans
  apply add_le_add_right
  calc
    _ = z^(1-b*a) * (z^(b*a) * ∑ i ∈ A, g i) := by
      rw [← mul_assoc, ← Real.rpow_add hz, sub_add_cancel, Real.rpow_one]
    _ ≤ _ := mul_le_mul_of_nonneg_left bound (Real.rpow_nonneg hz.le _)

theorem low (S : Finset ι) (U g : ι → ℝ) (a V : ℝ)
    (ha : a < 1) (hV : 0 ≤ V) (hg : ∀ i ∈ S, 0 ≤ g i)
    (step : ∀ z : ℝ, 0 < z →
      truncPair S U g (2*z) ≤ truncPair S U g z + z^(1-a)*V) :
    truncPair S U g 1 ≤ V/(2^(1-a)-1) := by
  let C := V/(2^(1-a)-1)
  have hd : 0 < (2:ℝ)^(1-a)-1 := by
    exact sub_pos.mpr (Real.one_lt_rpow (by norm_num) (by linarith))
  have hC : 0 ≤ C := div_nonneg hV hd.le
  have ident : C + V = (2:ℝ)^(1-a)*C := by
    have h : C * ((2:ℝ)^(1-a)-1) = V := div_mul_cancel₀ V hd.ne'
    linarith
  have iterate (n : ℕ) (z : ℝ) (hz : 0 < z) :
      truncPair S U g z ≤ (z/2^n) * (∑ i ∈ S, g i) + z^(1-a)*C := by
    induction n generalizing z with
    | zero =>
      rw [pow_zero, div_one, mul_sum]
      exact le_add_of_le_of_nonneg
        (sum_le_sum fun i hi => mul_le_mul_of_nonneg_right (min_le_right _ _) (hg i hi))
        (mul_nonneg (Real.rpow_nonneg hz.le _) hC)
    | succ n ih =>
      have hz2 : 0 < z/2 := by positivity
      have h := step (z/2) hz2
      rw [show 2 * (z/2) = z by ring] at h
      have aux : (z/2)^(1-a)*C + (z/2)^(1-a)*V = z^(1-a)*C := by
        rw [← mul_add, ident, ← mul_assoc, ← Real.mul_rpow hz2.le (by norm_num),
          show z/2*2 = z by ring]
      have hs := add_le_add_left (ih (z/2) hz2) ((z/2)^(1-a)*V)
      rw [add_assoc, aux, show z/2/2^n = z/2^(n+1) by rw [pow_succ]; ring] at hs
      exact h.trans hs
  by_contra! h
  have hdif : 0 < truncPair S U g 1 - C := sub_pos.mpr h
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt
    ((∑ i ∈ S, g i)/(truncPair S U g 1 - C)) (show (1:ℝ) < 2 by norm_num)
  have haux : 1/(2:ℝ)^n * (∑ i ∈ S, g i) < truncPair S U g 1 - C := by
    rw [one_div, inv_mul_eq_div, div_lt_iff₀ (by positivity), mul_comm]
    exact (div_lt_iff₀ hdif).mp hn
  have hfinal := iterate n 1 (by norm_num)
  rw [Real.one_rpow, one_mul] at hfinal
  linarith

theorem lorentz (S : Finset ι) (U g w : ι → ℝ) (M N a q : ℝ) (L : ℕ)
    (ha : 0 < a) (ha1 : a < 1) (hq : 0 < q) (hqa : q*a = 1)
    (hM : 0 ≤ M) (hN : 0 ≤ N)
    (hU : ∀ i ∈ S, 0 ≤ U i) (hg : ∀ i ∈ S, 0 ≤ g i)
    (hw : ∀ i ∈ S, 0 ≤ w i)
    (weak : ∀ A ⊆ S, ∑ i ∈ A, g i ≤ N * (∑ i ∈ A, w i)^a)
    (first : ∑ i ∈ S, U i * w i ≤ M)
    (moment : ∑ i ∈ S, U i ^ q * w i ≤ M)
    (maxbound : ∀ i ∈ S, U i ≤ 2^L) :
    ∑ i ∈ S, U i * g i ≤ (1/(2^(1-a)-1) + L) * (N * M^a) := by
  have small : truncPair S U g 1 ≤ (N * M^a)/(2^(1-a)-1) := by
    apply low S U g a _ ha1 (by positivity) hg
    intro z hz
    have hfirst : ∑ i ∈ S, U i ^ (1:ℝ) * w i ≤ M := by simpa using first
    have h := layer S U g w M N a 1 z ha (by norm_num) hz hN hU hg hw weak hfirst
    rwa [one_mul] at h
  have large : ∀ n : ℕ, truncPair S U g (2^n) ≤
      (1/(2^(1-a)-1) + n) * (N * M^a) := by
    intro n
    induction n with
    | zero =>
      rw [pow_zero, Nat.cast_zero, add_zero, one_div, inv_mul_eq_div]
      exact small
    | succ n ih =>
      have h := layer S U g w M N a q (2^n) ha hq (by positivity) hN hU hg hw weak moment
      rw [hqa, sub_self, Real.rpow_zero, one_mul, ← pow_succ'] at h
      rw [Nat.cast_succ]
      linarith
  have eq : ∑ i ∈ S, U i * g i = truncPair S U g (2^L) := by
    exact sum_congr rfl fun i hi => by rw [min_eq_left (maxbound i hi)]
  rw [eq]
  exact large L

/-- A trough between n-j and n leaves a positive suffix and a
preceding segment of length l whose normalized multiplier is at most one. -/
theorem trough (D : ℕ → ℝ) (hD : ∀ i, 0 < D i) (n j : ℕ) (hj : j ≤ n) :
    ∃ i l : ℕ, l ≤ i ∧ i ≤ n ∧ j = n-i+l ∧ D i / D (i-l) ≤ 1 ∧
      ∀ k, k ≤ n-i → 1 ≤ D (i+k) / D i := by
  have hn : (Icc (n-j) n).Nonempty := ⟨n, mem_Icc.mpr ⟨Nat.sub_le _ _, le_rfl⟩⟩
  obtain ⟨i, hi, hmin⟩ := exists_min_image (Icc (n-j) n) D hn
  obtain ⟨hl, hr⟩ := mem_Icc.mp hi
  refine ⟨i, i-(n-j), by omega, hr, by omega, ?_, ?_⟩
  · apply (div_le_one (hD _)).mpr
    exact hmin _ (mem_Icc.mpr (by omega))
  · intro k hk
    apply (one_le_div (hD _)).mpr
    exact hmin _ (mem_Icc.mpr (by omega))

/-- Coefficient factorization at this split, with v's length k = n-i. -/
theorem factor (A B U V s t : ℝ) (ha : 0 < A) (hb : 0 < B)
    (hu : 0 < U) (hv : 0 < V) (l k : ℕ) :
    ((A*B)^s * (U*V)^t) / (3:ℝ)^(l+k) =
      (A^s / (3:ℝ)^l) * (V^(s+t) / (3:ℝ)^k) * (B/V)^s * U^t := by
  rw [Real.mul_rpow ha.le hb.le, Real.mul_rpow hu.le hv.le,
    Real.rpow_add hv, Real.div_rpow hb.le hv.le, pow_add]
  have hvs : V^s ≠ 0 := (Real.rpow_pos_of_pos hv s).ne'
  field_simp

#print axioms lorentz
#print axioms trough
#print axioms factor
end
end DynamicsWeak
