import Mathlib.Data.List.Basic
import Mathlib.Data.Finset.Max
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Finite parts of STRICT_WINDOWS and SEGMENT_GRID.
Words in the cut lemma are outermost first.
-/
namespace Collatz.StrictWindowCut
open Finset

def score : List Bool → ℤ
  | [] => 0
  | b :: w => (if b then -13 else 22) + score w

def strict (w : List Bool) : Prop :=
  ∀ j, 0 < j → j ≤ w.length → 0 < score (w.take j)

def lastAt (B : ℤ) (w : List Bool) (i : ℕ) : Prop :=
  i ≤ w.length ∧ score (w.take i) ≤ B ∧
  ∀ j, i < j → j ≤ w.length → B < score (w.take j)

lemma score_append (a b : List Bool) :
    score (a ++ b) = score a + score b := by
  induction a with
  | nil => simp [score]
  | cons x a ih => simp [score, ih, add_assoc]

lemma score_formula (w : List Bool) :
    score w = 22 * (w.length : ℤ) - 35 * (w.count true : ℤ) := by
  induction w with
  | nil => simp [score]
  | cons x w ih =>
    cases x <;> simp [score, ih] <;> omega

/-- The last visit at or below B has a strict suffix, and its score
is in a fixed half-open interval of length 22. -/
theorem split {B : ℤ} {w : List Bool} (nonneg : 0 ≤ B)
    (sw : strict w) (large : B < score w) :
    ∃ i, i < w.length ∧ lastAt B w i ∧ B - 22 < score (w.take i) ∧
        strict (w.take i) ∧ strict (w.drop i) := by
  let dates := (range (w.length + 1)).filter fun i => score (w.take i) ≤ B
  have nonempty : dates.Nonempty := by
    exact ⟨0, by simp [dates, score, nonneg]⟩
  let i := dates.max' nonempty
  have hi := dates.max'_mem nonempty
  change i ∈ dates at hi
  simp only [dates, mem_filter, mem_range] at hi
  have lt : i < w.length := by
    by_contra! h
    have e := hi.2
    rw [List.take_of_length_le h] at e
    omega
  have later (j : ℕ) (hj : i < j) (hj' : j ≤ w.length) :
      B < score (w.take j) := by
    by_contra! h
    have mem : j ∈ dates := by simp [dates, h]; omega
    exact hj.not_ge (dates.le_max' j mem)
  refine ⟨i, lt, ⟨lt.le, hi.2, later⟩, ?_, ?_, ?_⟩
  · have e := later (i+1) (by omega) (by omega)
    rw [List.take_succ_eq_append_getElem lt, score_append] at e
    cases hb : w[i] <;> simp [score, hb] at e <;> omega
  · intro j hj hj'
    rw [List.length_take] at hj'
    rw [List.take_take, min_eq_left (by omega : j ≤ i)]
    exact sw j hj (by omega)
  · intro j hj hj'
    rw [List.length_drop] at hj'
    have e := later (i+j) (by omega) (by omega)
    rw [List.take_add, score_append] at e
    omega

theorem single_grade {B : ℤ} {w v : List Bool}
    (len : w.length = v.length)
    (hw : B - 22 < score w ∧ score w ≤ B)
    (hv : B - 22 < score v ∧ score v ≤ B) :
    w.count true = v.count true := by
  rw [score_formula, len] at hw
  rw [score_formula] at hv
  omega

/-- One forced zero followed by a freely chosen strict continuation
preserves the last visit. -/
theorem continuation {B : ℤ} {p u : List Bool}
    (sp : strict p) (hp : B - 22 < score p ∧ score p ≤ B)
    (su : strict u) :
    strict (p ++ false :: u) ∧ lastAt B (p ++ false :: u) p.length := by
  have after (j : ℕ) (hj : p.length < j) (hj' : j ≤ (p ++ false :: u).length) :
      0 < score ((p ++ false :: u).take j) ∧ B < score ((p ++ false :: u).take j) := by
    have pos : 0 ≤ score p := by
      by_cases h : 0 < p.length
      · simpa using (sp p.length h le_rfl).le
      · have h' : p = [] := by simpa using h
        simp [h', score]
    let k := j - p.length - 1
    have tail : 0 ≤ score (u.take k) := by
      by_cases h : 0 < k
      · simp only [List.length_append, List.length_cons] at hj'
        exact (su k h (by unfold k; omega)).le
      · rw [show k = 0 by omega]
        simp [score]
    rw [List.take_append, List.take_of_length_le hj.le, score_append,
      show j - p.length = k + 1 by unfold k; omega]
    simp only [List.take_succ_cons, score, Bool.false_eq_true, ↓reduceIte]
    omega
  refine ⟨?_, by simp, ?_, fun j hj hj' => (after j hj hj').2⟩
  · intro j hj hj'
    by_cases h : j ≤ p.length
    · rw [List.take_append_of_le_length h]
      exact sp j hj h
    exact (after j (by omega) hj').1
  · simpa using hp.2

theorem last_unique {B : ℤ} {w : List Bool} {i j : ℕ}
    (hi : lastAt B w i) (hj : lastAt B w j) : i = j := by
  rcases lt_trichotomy i j with lt | eq | gt
  · exact False.elim ((hi.2.2 j lt hj.1).not_ge hj.2.1)
  · exact eq
  · exact False.elim ((hj.2.2 i gt hi.1).not_ge hi.2.1)

theorem disjoint {B : ℤ} {p q u v : List Bool}
    (sp : strict p) (sq : strict q)
    (hp : B - 22 < score p ∧ score p ≤ B)
    (hq : B - 22 < score q ∧ score q ≤ B)
    (su : strict u) (sv : strict v)
    (eq : p ++ false :: u = q ++ false :: v) : p = q := by
  have a := (continuation sp hp su).2
  have b := (continuation sq hq sv).2
  rw [eq] at a
  exact List.append_inj_left eq (last_unique a b)

/-- Counted fusion implies equality at every shifted input, after
clearing the common affine denominator. -/
theorem translated {X h v C D : ℤ} {q : ℕ}
    (fusion : 3^q * X + C = 3^q * (X+h) + D) :
    3^q * v + C = 3^q * (v+h) + D := by
  linarith

/-- The finite common-measure comparison. The label bounds may use
different grades, but a single measure on the test intervals. -/
theorem overlap {ι τ : Type*} [Fintype ι] [Fintype τ]
    (weight : τ → ℝ) (cover : ι → τ → ℝ)
    (mass : ι → ℝ) (B R E : ℝ)
    (hw : ∀ a, 0 ≤ weight a) (hR : 0 ≤ R)
    (localBound : ∀ i, mass i ≤ R * (∑ a, cover i a * weight a) + E)
    (multiplicity : ∀ a, ∑ i, cover i a ≤ B) :
    ∑ i, mass i ≤ R * (B * ∑ a, weight a) + Fintype.card ι * E := by
  refine le_trans (sum_le_sum fun i _ => localBound i) ?_
  rw [sum_add_distrib, ← mul_sum, sum_const, card_univ, nsmul_eq_mul]
  apply add_le_add_left
  apply mul_le_mul_of_nonneg_left _ hR
  rw [sum_comm, mul_sum]
  apply sum_le_sum
  intro a _
  rw [← sum_mul]
  exact mul_le_mul_of_nonneg_right (multiplicity a) (hw a)

end Collatz.StrictWindowCut
#print axioms Collatz.StrictWindowCut.split
#print axioms Collatz.StrictWindowCut.single_grade
#print axioms Collatz.StrictWindowCut.continuation
#print axioms Collatz.StrictWindowCut.last_unique
#print axioms Collatz.StrictWindowCut.disjoint
#print axioms Collatz.StrictWindowCut.translated
#print axioms Collatz.StrictWindowCut.overlap
