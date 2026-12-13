import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Data.Finset.Max

/-! Algebraic packing and one-sided averages for the short-interval
clustering argument. The Gram inequality is an input here. -/

namespace Collatz.SumClusters

theorem gram_pack (n : ℕ) (a : ℝ) (p : Fin n → ℝ) (g : Fin n → Fin n → ℝ)
    (ha : 0 ≤ a) (hp : ∀ i, a ≤ p i)
    (hg : (∑ i, p i) ^ 2 ≤ ∑ i, ∑ j, g i j)
    (diagonal : ∀ i, g i i ≤ 1)
    (apart : ∀ i j, i ≠ j → g i j ≤ a^2 / 2) :
    (n : ℝ) * a^2 ≤ 2 := by
  have lower : (n : ℝ) * a ≤ ∑ i, p i := by
    calc
      _ = ∑ _i : Fin n, a := by simp
      _ ≤ _ := Finset.sum_le_sum fun i _ => hp i
  have hzero : 0 ≤ (n : ℝ) * a := mul_nonneg (Nat.cast_nonneg _) ha
  have top : ((n : ℝ) * a)^2 ≤ (n : ℝ) * (1 + (n : ℝ) * (a^2 / 2)) := by
    calc
      _ ≤ (∑ i, p i)^2 := sq_le_sq' (by linarith only [lower, hzero]) lower
      _ ≤ _ := hg
      _ ≤ ∑ i : Fin n, ∑ j : Fin n,
              ((if i = j then (1 : ℝ) else 0) + a^2 / 2) := by
        refine Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => ?_
        by_cases h : i = j
        · subst j
          rw [ite_eq_left rfl]
          linarith only [diagonal i, sq_nonneg a]
        · rw [ite_eq_right h, zero_add]
          exact apart i j h
      _ = _ := by simp [Finset.sum_add_distrib]
  by_cases hn : n = 0
  · simp [hn]
  have hpos : 0 < (n : ℝ) := Nat.cast_pos.mpr (Nat.pos_of_ne_zero hn)
  apply le_of_mul_le_mul_left _ hpos
  linarith only [top]

/-- A start is counted if the cumulative sum cannot fall below
its value there before the end of the given horizon. -/
theorem prefix_count (K : ℕ) (F : ℕ → ℝ)
    (hinc : ∀ i < K, F (i+1) - F i ≤ 1) :
    F K - F 0 ≤
      ∑ i ∈ Finset.range K, if (∀ j ∈ Finset.Icc i K, F i ≤ F j)
        then (1 : ℝ) else 0 := by
  let J (i : ℕ) := Finset.Icc (min i K) K
  have ne (i : ℕ) : (J i).Nonempty :=
    ⟨K, Finset.mem_Icc.mpr ⟨min_le_right i K, le_rfl⟩⟩
  let G (i : ℕ) := (J i).inf' (ne i) F
  have bound (i j : ℕ) (hij : i ≤ j) (hj : j ≤ K) : G i ≤ F j := by
    have hmem : j ∈ J i :=
      Finset.mem_Icc.mpr ⟨le_trans (min_le_left _ _) hij, hj⟩
    exact Finset.inf'_le F hmem
  have endval : F K ≤ G K := by
    apply Finset.le_inf'
    intro j hj
    obtain ⟨h₁,h₂⟩ := Finset.mem_Icc.mp hj
    rw [min_self] at h₁
    rw [le_antisymm h₂ h₁]
  calc
    _ ≤ G K - G 0 := sub_le_sub endval (bound 0 0 le_rfl (Nat.zero_le _))
    _ = ∑ i ∈ Finset.range K, (G (i+1) - G i) := (Finset.sum_range_sub G K).symm
    _ ≤ _ := by
      apply Finset.sum_le_sum
      intro i hi
      have hik := Finset.mem_range.mp hi
      obtain ⟨j,hj,hG⟩ := Finset.exists_mem_eq_inf' (ne i) F
      change G i = F j at hG
      obtain ⟨hij,hjk⟩ := Finset.mem_Icc.mp hj
      rw [min_eq_left (le_of_lt hik)] at hij
      split
      next h =>
        have hle := h j (Finset.mem_Icc.mpr ⟨hij,hjk⟩)
        linarith only [hle, hG, hinc i hik, bound (i+1) (i+1) le_rfl hik]
      next h =>
        have hn : i ≠ j := by
          rintro rfl
          apply h
          intro l hl
          rw [← hG]
          obtain ⟨h₁,h₂⟩ := Finset.mem_Icc.mp hl
          exact bound _ _ h₁ h₂
        have hb := bound (i+1) j (Nat.lt_of_le_of_ne hij hn) hjk
        linarith only [hb, hG]

#print axioms gram_pack
#print axioms prefix_count
end Collatz.SumClusters
