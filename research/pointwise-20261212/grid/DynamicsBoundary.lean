import Mathlib.Analysis.Convex.SpecificFunctions.Basic

/-!
The ordered tail bound behind DYNAMICS_BOUNDARY (8) and (10).
The ranking k need not be injective. In (8) it is the meeting offset.
In (10) it is minus the length. The weights a at the current rank have
their tail sum bounded by a multiple U of that weight.
-/

namespace DynamicsBoundary

open Finset

theorem powerStep (a b q : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hq : 1 < q) :
    (a+b)^q ≤ q * (a * (a+b)^(q-1)) + b^q := by
  by_cases hz : a+b = 0
  · have ha0 : a = 0 := by linarith
    simp [ha0]
  have hpos : 0 < a+b := lt_of_le_of_ne (add_nonneg ha hb) (Ne.symm hz)
  have hs : -1 ≤ -a / (a+b) := (le_div_iff₀ hpos).mpr (by linarith)
  have h := one_add_mul_self_le_rpow_one_add hs hq.le
  rw [show 1 + -a / (a+b) = b / (a+b) by field_simp; ring,
    Real.div_rpow hb hpos.le] at h
  have ht := (le_div_iff₀ (Real.rpow_pos_of_pos hpos _)).mp h
  rw [Real.rpow_sub_one hz]
  have he : (1 + q * (-a / (a+b))) * (a+b)^q =
      (a+b)^q - q * (a * ((a+b)^q / (a+b))) := by ring
  rw [he] at ht
  linarith

variable {ι : Type*}

theorem ordered (S : Finset ι) (a D : ι → ℝ) (k : ι → ℤ) (q : ℝ) (hq : 1 < q)
    (ha : ∀ i ∈ S, 0 ≤ a i)
    (ht : ∀ i ∈ S, ∑ j ∈ S with k i ≤ k j, a j ≤ D i) :
    (∑ i ∈ S, a i)^q ≤ q * ∑ i ∈ S, a i * (D i)^(q-1) := by
  classical
  induction S using Finset.strongInductionOn with
  | _ S ih =>
    by_cases hs : S.Nonempty
    · obtain ⟨i, hi, hmin⟩ := exists_min_image S k hs
      have sub : S.erase i ⊆ S := erase_subset i S
      have rest := ih (S.erase i) (erase_ssubset hi) (fun j hj => ha j (sub hj))
        (fun j hj =>
          (sum_le_sum_of_subset_of_nonneg (filter_subset_filter (fun h => k j ≤ k h) sub)
            (fun x hx _ => ha x (mem_filter.mp hx).1)).trans (ht j (sub hj)))
      have head := ht i hi
      rw [filter_eq_self.mpr hmin] at head
      have htail : 0 ≤ ∑ j ∈ S.erase i, a j := sum_nonneg fun j hj => ha j (sub hj)
      have hp := powerStep (a i) (∑ j ∈ S.erase i, a j) q (ha i hi) htail hq
      rw [add_sum_erase S a hi] at hp
      have hpow := Real.rpow_le_rpow (sum_nonneg ha) head (sub_nonneg.mpr hq.le)
      have up := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hpow (ha i hi))
        (show 0 ≤ q by linarith)
      exact hp.trans ((add_le_add up rest).trans_eq (by
        rw [← mul_add, add_sum_erase S (fun h => a h * D h^(q-1)) hi]))
    · rw [not_nonempty_iff_eq_empty.mp hs]
      simp [Real.zero_rpow (show q ≠ 0 by linarith)]

theorem weightedTail (S : Finset ι) (a U : ι → ℝ) (k : ι → ℤ) (q : ℝ) (hq : 1 < q)
    (ha : ∀ i ∈ S, 0 < a i) (hu : ∀ i ∈ S, 0 ≤ U i)
    (ht : ∀ i ∈ S, ∑ j ∈ S with k i ≤ k j, a j ≤ a i * U i) :
    (∑ i ∈ S, a i)^q ≤ q * ∑ i ∈ S, (a i)^q * (U i)^(q-1) := by
  apply (ordered S a (fun i => a i * U i) k q hq (fun i hi => (ha i hi).le) ht).trans_eq
  congr 1
  apply sum_congr rfl
  intro i hi
  rw [Real.mul_rpow (ha i hi).le (hu i hi), ← mul_assoc, Real.rpow_sub_one (ha i hi).ne']
  rw [mul_div_cancel₀ _ (ha i hi).ne']

#print axioms weightedTail
end DynamicsBoundary
