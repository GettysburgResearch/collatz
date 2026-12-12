import Rotation

/-!
Count separated frequencies using the full list of mantissas
for the row space.  The mask is common to all columns and need
not be a restriction to an interval. Unit phases on columns make
the masked correlations positive.
-/
namespace OddRotation
open Finset
open scoped ComplexConjugate

variable {ι κ : Type} [Fintype ι] [Fintype κ]

theorem masked_sum (f : ι → ℝ) (g : ι → ℂ) (B : ℝ) (hB : 0 ≤ B)
    (hf : ∑ i, f i^2 ≤ B) :
    (∑ i, f i*(g i).re)^2 ≤ B * ∑ i, ‖g i‖^2 := by
  refine (sum_mul_sq_le_sq_mul_sq univ f (fun i => (g i).re)).trans ?_
  apply mul_le_mul hf _ (sum_nonneg fun _ _ => sq_nonneg _) hB
  refine sum_le_sum fun i _ => ?_
  rw [← Complex.normSq_eq_norm_sq,Complex.normSq_apply]
  nlinarith [sq_nonneg (g i).im]

theorem separated (z : ι → κ → ℂ) (f : ι → ℝ) (B a : ℝ) (hB : 0 < B)
    (ha : 0 < a) (hf : ∑ i, f i^2 ≤ B)
    (large : ∀ j, a*B ≤ ∑ i, f i*(z i j).re)
    (diag : ∀ j, (∑ i, ‖z i j‖^2) ≤ B)
    (off : ∀ h j, h ≠ j → (∑ i, (z i h * conj (z i j)).re) ≤ a^2*B/2) :
    (Fintype.card κ : ℝ)*a^2 ≤ 2 := by
  classical
  let m : ℝ := Fintype.card κ
  have hm : 0 ≤ m := by unfold m; positivity
  have low : m*(a*B) ≤ ∑ i, f i*(∑ j, z i j).re := by
    have h := sum_le_sum (s:=univ) fun j _ => large j
    rw [sum_const,card_univ,nsmul_eq_mul,sum_comm] at h
    simp_rw [Complex.re_sum,mul_sum]
    exact h
  have up : (∑ i, ‖∑ j, z i j‖^2) ≤ m*(B+m*(a^2*B/2)) := by
    simp_rw [row_identity]
    rw [sum_comm]
    have bound (u : κ) : (∑ i, ∑ j, (z i u * conj (z i j)).re)
        ≤ B + m*(a^2*B/2) := by
      rw [sum_comm]
      calc
        _ ≤ ∑ j : κ, ((if u = j then B else 0) + a^2*B/2) := by
          refine sum_le_sum fun j _ => ?_
          by_cases e : u = j
          · subst j
            simp only [ite_true, Complex.mul_conj, Complex.ofReal_re,
              Complex.normSq_eq_norm_sq]
            exact (diag u).trans (le_add_of_nonneg_right (by positivity))
          · simp only [e, ↓reduceIte, zero_add]
            exact off u j e
        _ = _ := by simp [sum_add_distrib,m]
    simpa only [sum_const, card_univ, nsmul_eq_mul,m] using (sum_le_sum (s:=univ) fun u _ => bound u)
  have total : (m*(a*B))^2 ≤ B*(m*(B+m*(a^2*B/2))) :=
    (pow_le_pow_left₀ (by positivity) low 2).trans
      ((masked_sum f _ B hB.le hf).trans (mul_le_mul_of_nonneg_left up hB.le))
  change m*a^2 ≤ 2
  rcases hm.eq_or_lt with h|h
  · simp [← h]
  apply le_of_mul_le_mul_left _ (by positivity : 0 < m*B^2)
  linarith

end OddRotation
#print axioms OddRotation.separated
