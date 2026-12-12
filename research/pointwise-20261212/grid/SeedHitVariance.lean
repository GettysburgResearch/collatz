import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Basic.Real.Basic
import Mathlib.Data.Nat.ModEq
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Finite ingredients for sparse coverage of a dyadic output grid.
A target is hit when at least one of its candidate seeds is selected
in independent Bernoulli sampling. The variance is the sum of the
pair covariances, which for the missed-target indicators have the
product form in `variance`.
-/
namespace Collatz.SeedHitVariance
open Finset

variable {ι τ : Type*} [DecidableEq ι]

def miss (p : ι → ℝ) (A : Finset ι) : ℝ := ∏ i ∈ A, (1 - p i)

omit [DecidableEq ι] in
lemma miss_bounds {p : ι → ℝ} (hp : ∀ i, 0 ≤ p i ∧ p i ≤ 1) (A : Finset ι) :
    0 ≤ miss p A ∧ miss p A ≤ 1 := by
  classical
  induction A using Finset.induction_on with
  | empty => simp [miss]
  | @insert i A hi ih =>
    rw [show miss p (insert i A) = (1 - p i) * miss p A from prod_insert hi]
    exact ⟨mul_nonneg (sub_nonneg.mpr (hp i).2) ih.1,
      (mul_le_of_le_one_left ih.1 (sub_le_self _ (hp i).1)).trans ih.2⟩

lemma union_bound {p : ι → ℝ} (hp : ∀ i, 0 ≤ p i ∧ p i ≤ 1) (A : Finset ι) :
    1 - miss p A ≤ ∑ i ∈ A, p i := by
  induction A using Finset.induction_on with
  | empty => simp [miss]
  | @insert i A hi ih =>
    rw [show miss p (insert i A) = (1 - p i) * miss p A from prod_insert hi, sum_insert hi]
    have h := mul_le_mul_of_nonneg_left (miss_bounds hp A).2 (hp i).1
    linarith

theorem covariance {p : ι → ℝ} (hp : ∀ i, 0 ≤ p i ∧ p i ≤ 1)
    (A B : Finset ι) :
    miss p (A ∪ B) - miss p A * miss p B ≤ ∑ i ∈ A ∩ B, p i := by
  have e : miss p (A ∪ B) * miss p (A ∩ B) = miss p A * miss p B :=
    prod_union_inter
  rw [← e, ← mul_one_sub]
  exact (mul_le_of_le_one_left (sub_nonneg.mpr (miss_bounds hp _).2)
    (miss_bounds hp _).2).trans (union_bound hp _)

theorem variance {p : ι → ℝ} (hp : ∀ i, 0 ≤ p i ∧ p i ≤ 1)
    (A : τ → Finset ι) (targets : Finset τ) (seeds : Finset ι) (F : ℕ)
    (ha : ∀ x ∈ targets, A x ⊆ seeds)
    (degree : ∀ i ∈ seeds, (targets.filter (fun x => i ∈ A x)).card ≤ F) :
    (∑ x ∈ targets, ∑ y ∈ targets, (miss p (A x ∪ A y) - miss p (A x) * miss p (A y)))
        ≤ (F : ℝ)^2 * ∑ i ∈ seeds, p i := by
  let b (i : ι) (x : τ) : ℝ := if i ∈ A x then 1 else 0
  have bound (x : τ) (hx : x ∈ targets) (y : τ) :
      (∑ i ∈ A x ∩ A y, p i) =
      ∑ i ∈ seeds, b i x * b i y * p i := by
    have setEq : A x ∩ A y = seeds.filter (fun i => i ∈ A x ∧ i ∈ A y) := by
      ext i
      simp only [mem_inter, mem_filter]
      exact ⟨fun h => ⟨ha x hx h.1, h⟩, fun h => h.2⟩
    rw [setEq, sum_filter]
    apply sum_congr rfl
    intro i _
    by_cases h : i ∈ A x <;> by_cases h' : i ∈ A y <;> simp [b, h, h']
  calc
    _ ≤ ∑ x ∈ targets, ∑ y ∈ targets, ∑ i ∈ seeds, b i x * b i y * p i := by
      apply sum_le_sum
      intro x hx
      apply sum_le_sum
      intro y _
      rw [← bound x hx y]
      exact covariance hp _ _
    _ = ∑ i ∈ seeds, (∑ x ∈ targets, b i x)^2 * p i := by
      have swap (x : τ) :
          (∑ y ∈ targets, ∑ i ∈ seeds, b i x * b i y * p i) =
          ∑ i ∈ seeds, ∑ y ∈ targets, b i x * b i y * p i := sum_comm
      simp only [swap]
      rw [sum_comm]
      apply sum_congr rfl
      intro i _
      rw [pow_two, sum_mul_sum, sum_mul]
      simp only [sum_mul]
    _ ≤ _ := by
      rw [mul_sum]
      apply sum_le_sum
      intro i hi
      apply mul_le_mul_of_nonneg_right _ (hp i).1
      have e : (∑ x ∈ targets, b i x) =
          ((targets.filter (fun x => i ∈ A x)).card : ℝ) := sum_boole _ _
      rw [e, ← Nat.cast_pow, ← Nat.cast_pow]
      exact Nat.cast_le.mpr (Nat.pow_le_pow_left (degree i hi) _)

/-- Passing from an admissible word numerator to a positive integer
seed. Distinct numerators at a common grade give different seeds. -/
theorem seed {a c V q : ℕ} (eq : c ≡ a [MOD 3 ^ q])
    (lo : c < a) (hi : a ≤ 3 ^ q * V) :
    ∃ v : ℕ, 0 < v ∧ v ≤ V ∧ a = 3 ^ q * v + c := by
  obtain ⟨v, hv⟩ := (Nat.modEq_iff_dvd' lo.le).mp eq
  have e : a = 3 ^ q * v + c := by omega
  refine ⟨v, ?_, ?_, e⟩
  · by_contra! h
    rw [show v = 0 by omega, mul_zero] at e
    omega
  · exact Nat.le_of_mul_le_mul_left (show 3 ^ q * v ≤ 3 ^ q * V by omega)
      (Nat.pow_pos (by decide : 0 < 3))

end Collatz.SeedHitVariance

#print axioms Collatz.SeedHitVariance.covariance
#print axioms Collatz.SeedHitVariance.variance
#print axioms Collatz.SeedHitVariance.seed
