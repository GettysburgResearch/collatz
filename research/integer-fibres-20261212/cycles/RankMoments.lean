import Mathlib.Data.Finset.Card
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Finite counting lemmas for RANK_MOMENTS. The analytic input is in the note. -/
namespace Collatz.RankMoments

open Finset

variable {α : Type*}

/-- A residue interval of radius h lifts to multiples of index at most
(n+1)h when n rank terms have coefficients bounded by h. -/
theorem multiple_bound (h p k : ℤ) (n : ℕ) (a x : ℕ → ℤ)
    (hh : 0 ≤ h) (hp : 0 < p)
    (ha : ∀ i < n, |a i| ≤ h) (hx : ∀ i < n, |x i| ≤ p)
    (hd : |(∑ i ∈ range n, a i * x i) - p*k| ≤ h) : |k| ≤ (n+1)*h := by
  have hs : |∑ i ∈ range n, a i * x i| ≤ (n:ℤ) * (h*p) := by
    have aux : (∑ i ∈ range n, |a i * x i|) ≤ ∑ _i ∈ range n, h*p := by
      apply sum_le_sum
      intro i hi
      rw [abs_mul]
      exact mul_le_mul (ha _ (mem_range.mp hi)) (hx _ (mem_range.mp hi))
        (abs_nonneg _) hh
    rw [sum_const,card_range,nsmul_eq_mul] at aux
    exact (abs_sum_le_sum_abs _ _).trans aux
  have h1 := abs_le.mp hs
  have h2 := abs_le.mp hd
  have h3 : h ≤ h*p := by
    simpa using mul_le_mul_of_nonneg_left (show 1 ≤ p by omega) hh
  apply le_of_mul_le_mul_left _ hp
  rw [show p * |k| = |p*k| by rw [abs_mul, abs_of_pos hp]]
  apply abs_le.mpr
  constructor <;> linarith

theorem count_high_degree (s : Finset α) (d : α → ℕ) (D : ℕ) :
    (s.filter (fun x => D < d x)).card * D ≤ ∑ x ∈ s, d x := by
  let t := s.filter fun x => D < d x
  have le : (∑ _x ∈ t, D) ≤ ∑ x ∈ t, d x := by
    exact sum_le_sum fun x hx => (mem_filter.mp hx).2.le
  have le' : (∑ x ∈ t, d x) ≤ ∑ x ∈ s, d x := by
    exact sum_le_sum_of_subset (filter_subset _ _)
  simpa [t] using le.trans le'

/-- A graph with maximum closed degree D on at least n D points
contains an independent n-tuple. Closed neighborhoods include the vertex. -/
theorem separated (bad : α → α → Prop) [DecidableRel bad]
    (refl : ∀ x, bad x x)
    (sym : ∀ x y, bad x y → bad y x)
    (s : Finset α) (n D : ℕ) (hD : 0 < D)
    (hsmall : ∀ x ∈ s, (s.filter (bad x)).card ≤ D)
    (hlarge : n*D ≤ s.card) :
    ∃ t ⊆ s, t.card = n ∧ ∀ x ∈ t, ∀ y ∈ t, bad x y → x = y := by
  classical
  induction n generalizing s with
  | zero => exact ⟨∅, empty_subset _, card_empty, by simp⟩
  | succ n ih =>
    rw [Nat.succ_mul] at hlarge
    obtain ⟨x, hx⟩ := card_pos.mp (show 0 < s.card by omega)
    let u := s.filter (fun y => ¬bad x y)
    have hu : u ⊆ s := filter_subset _ _
    have hsize : n*D ≤ u.card := by
      have hparts := card_filter_add_card_filter_not (s := s) (bad x)
      have hstep := hsmall x hx
      unfold u
      omega
    have small (y : α) (hy : y ∈ u) : (u.filter (bad y)).card ≤ D := by
      exact (card_le_card (filter_subset_filter (bad y) hu)).trans (hsmall y (hu hy))
    obtain ⟨t,ht,htn,htb⟩ := ih u small hsize
    have hxt : x ∉ t := fun hx' => (mem_filter.mp (ht hx')).2 (refl x)
    refine ⟨insert x t, insert_subset hx (Subset.trans ht hu), ?_, ?_⟩
    · rw [card_insert_of_notMem hxt, htn]
    intro y hy z hz hbad
    rcases mem_insert.mp hy with rfl | hyt
    · rcases mem_insert.mp hz with rfl | hz
      · rfl
      · exact ((mem_filter.mp (ht hz)).2 hbad).elim
    · rcases mem_insert.mp hz with rfl | hz
      · exact ((mem_filter.mp (ht hyt)).2 (sym _ _ hbad)).elim
      · exact htb _ hyt _ hz hbad

/-- Pass to a subset of a rich fibre by deleting high-degree vertices.
A single global degree estimate suffices on all surviving classes. -/
theorem thin_rich_fibre (bad : α → α → Prop) [DecidableRel bad]
    (refl : ∀ x, bad x x)
    (sym : ∀ x y, bad x y → bad y x)
    (s f : Finset α) (hf : f ⊆ s) (n D : ℕ) (hD : 0 < D)
    (hlarge : n*D ≤ (f.filter fun x => (s.filter (bad x)).card ≤ D).card) :
    ∃ t ⊆ f, t.card = n ∧ ∀ x ∈ t, ∀ y ∈ t, bad x y → x = y := by
  let v := f.filter fun x => (s.filter (bad x)).card ≤ D
  have hv : v ⊆ f := filter_subset _ _
  have hsmall (x : α) (hx : x ∈ v) : (v.filter (bad x)).card ≤ D :=
    (card_le_card (filter_subset_filter _ (Subset.trans hv hf))).trans (mem_filter.mp hx).2
  obtain ⟨t,ht,htn,htb⟩ := separated bad refl sym v n D hD hsmall hlarge
  exact ⟨t, Subset.trans ht hv, htn, htb⟩

#print axioms multiple_bound
#print axioms count_high_degree
#print axioms separated
#print axioms thin_rich_fibre

end Collatz.RankMoments
