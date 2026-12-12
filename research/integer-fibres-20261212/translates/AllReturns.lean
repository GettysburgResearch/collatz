import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
Finite bookkeeping for ALL_RETURNS. On a large separation a whole block
can be estimated. A small separation incurs a cost for just that date.
All upper bounds concern real parts. No stopping-time independence is used.
-/

namespace Boreal.AllReturns
open Finset

def block (f : ℕ → ℝ) (i n : ℕ) : ℝ := ∑ k ∈ range n, f (i+k)

lemma block_add (f : ℕ → ℝ) (i m n : ℕ) :
    block f i (m+n) = block f i m + block f (i+m) n := by
  simp only [block, sum_range_add, Nat.add_assoc]

lemma block_nonneg (w : ℕ → ℝ) (hw : ∀ i, 0 ≤ w i) (i n : ℕ) :
    0 ≤ block w i n := sum_nonneg fun _ _ => hw _

theorem adaptive (T M : ℕ) (f w : ℕ → ℝ) {ε : ℝ} (hε : 0 ≤ ε)
    (hf : ∀ i, f i ≤ 1) (hw : ∀ i, 0 ≤ w i)
    (step : ∀ i, i + M ≤ T → f i ≤ w i ∨
       ∃ n : ℕ, 0 < n ∧ n ≤ M ∧ block f i n ≤ ε * n) :
    block f 0 T ≤ block w 0 T + ε * T + M := by
  suffices h : ∀ n i : ℕ, i + n = T →
      block f i n ≤ block w i n + ε * n + M by
    exact h T 0 (Nat.zero_add _)
  intro n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro i hi
    by_cases hn : n ≤ M
    · have hle : block f i n ≤ (n:ℝ) := by
        unfold block
        calc
          _ ≤ ∑ _ ∈ range n, (1:ℝ) := sum_le_sum (fun _ _ => hf _)
          _ = (n:ℝ) := by simp
      have hm : (n:ℝ) ≤ M := by exact_mod_cast hn
      linarith [block_nonneg w hw i n, mul_nonneg hε (Nat.cast_nonneg (α:=ℝ) n)]
    obtain ⟨a, ha, hmn, hb⟩ : ∃ a : ℕ, 0 < a ∧ a ≤ n ∧
         block f i a ≤ block w i a + ε * a := by
      rcases step i (by omega) with hs | ⟨a, ha, hM, hb⟩
      · refine ⟨1, by decide, by omega, ?_⟩
        simp only [block, sum_range_one, Nat.add_zero, Nat.cast_one, mul_one]
        exact hs.trans (le_add_of_nonneg_right hε)
      · exact ⟨a, ha, by omega, hb.trans (le_add_of_nonneg_left (block_nonneg w hw i a))⟩
    have tail := ih (n-a) (by omega) (i+a) (by omega)
    have split : a+(n-a)=n := by omega
    have hs : (a:ℝ) + ((n-a:ℕ):ℝ) = n := by exact_mod_cast split
    rw [← split, block_add, block_add, split]
    linarith [congrArg (ε * ·) hs]

theorem regroup {ι κ : Type*} (s : Finset ι) (t : Finset κ)
    (P : ι → ℝ) (A : κ → ℝ) (b : ι → κ → ℝ) (K : ℕ)
    (links : ι → κ → Prop)
    [∀ i j, Decidable (links i j)]
    (hA : ∀ j ∈ t, 0 ≤ A j)
    (hP : ∀ i ∈ s, P i ≤ ∑ j ∈ t, b i j)
    (hb : ∀ i ∈ s, ∀ j ∈ t, b i j ≤ if links i j then A j else 0)
    (hK : ∀ j ∈ t, #{i ∈ s | links i j} ≤ K) :
    (∑ i ∈ s, P i) ≤ K * ∑ j ∈ t, A j := by
  refine (sum_le_sum hP).trans ?_
  rw [sum_comm, mul_sum]
  apply sum_le_sum
  intro j hj
  refine (sum_le_sum (fun i hi => hb i hi j hj)).trans ?_
  rw [← sum_filter, sum_const, nsmul_eq_mul]
  exact mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (hK j hj)) (hA j hj)

#print axioms adaptive
#print axioms regroup
end Boreal.AllReturns
