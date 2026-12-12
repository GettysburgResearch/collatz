import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators

/-!
Two finite ingredients in the shifted bands argument.

* `rank_union` obtains the size of a union of intervals from two
  greedy bases of a loopless rank function. Rank submodularity and
  the prefix rank property of the two bases are explicit inputs.
* `forbidden_scales` counts a set of integers when certain orders
  of magnitude cannot occur among its positive differences.

The arithmetic application and its Subspace Theorem step are on paper.
-/

namespace Collatz.ShiftedBands
open Finset

variable {ι : Type*} [DecidableEq ι]

omit [DecidableEq ι] in
lemma layers (b : Finset ι) {f : ι → ℕ} {N : ℕ}
    (ht : ∀ i ∈ b, f i ≤ N) :
    ∑ t ∈ range N, (b.filter (fun i => t < f i)).card =
      ∑ i ∈ b, f i := by
  simp only [card_filter]
  rw [sum_comm]
  apply sum_congr rfl
  intro i hi
  have he : (range N).filter (fun t => t < f i) = range (f i) := by
    ext t
    simp only [mem_filter, mem_range]
    have := ht i hi
    omega
  rw [← card_filter, he, card_range]

/-- Each covered level contributes at least one to the difference
of the two basis weights. Integer endpoints may be translated together
before using this statement. -/
theorem rank_union {s b c : Finset ι} {l u : ι → ℕ} {N : ℕ}
    (rank : Finset ι → ℕ)
    (submod : ∀ a d, rank (a ∪ d) + rank (a ∩ d) ≤ rank a + rank d)
    (live : ∀ a, a.Nonempty → 0 < rank a)
    (bs : b ⊆ s) (cs : c ⊆ s) (cc : c.card = rank s)
    (iv : ∀ i ∈ s, l i ≤ u i) (ht : ∀ i ∈ s, u i ≤ N)
    (high : ∀ t < N,
      (b.filter (fun i => t < u i)).card = rank (s.filter (fun i => t < u i)))
    (low : ∀ t < N,
      (c.filter (fun i => l i ≤ t)).card = rank (s.filter (fun i => l i ≤ t))) :
    ((range N).filter (fun t => ∃ i ∈ s, l i ≤ t ∧ t < u i)).card +
      (∑ i ∈ c, l i) ≤ ∑ i ∈ b, u i := by
  classical
  rw [← layers c (N := N) (fun i hi => (iv i (cs hi)).trans (ht i (cs hi))),
    ← layers b (N := N) (fun i hi => ht i (bs hi)),
    card_filter, ← sum_add_distrib]
  apply sum_le_sum
  intro t ht'
  have ht'' := mem_range.mp ht'
  let a := s.filter (fun i => t < u i)
  let d := s.filter (fun i => l i ≤ t)
  have union : a ∪ d = s := by
    ext i
    simp only [a, d, mem_union, mem_filter]
    constructor
    · rintro (h | h) <;> exact h.1
    · intro hi
      by_cases h : t < u i
      · exact Or.inl ⟨hi, h⟩
      · exact Or.inr ⟨hi, le_trans (iv i hi) (le_of_not_gt h)⟩
  have cap : (if ∃ i ∈ s, l i ≤ t ∧ t < u i then 1 else 0) ≤ rank (a ∩ d) := by
    split
    · next h =>
        obtain ⟨i, hi, il, iu⟩ := h
        exact live _ ⟨i, mem_inter.mpr ⟨mem_filter.mpr ⟨hi, iu⟩, mem_filter.mpr ⟨hi, il⟩⟩⟩
    · exact Nat.zero_le _
  have parts := card_filter_add_card_filter_not (s := c) (fun i => l i ≤ t)
  simp only [not_le] at parts
  rw [low t ht'', cc] at parts
  change rank d + _ = rank s at parts
  have sub := submod a d
  rw [union] at sub
  rw [high t ht'']
  change _ ≤ rank a
  omega

/-- The set can lie in any interval of the given length. If the largest
difference scale is forbidden then its entire diameter halves. -/
theorem forbidden_scales (allowed : ℕ → Bool) (N : ℕ) (s : Finset ℕ)
    (diam : ∀ x ∈ s, ∀ y ∈ s, y < x + 2 ^ N)
    (ok : ∀ x ∈ s, ∀ y ∈ s, x < y → allowed (y - x).log2 = true) :
    s.card ≤ 2 ^ ((range N).filter (fun t => allowed t = true)).card := by
  induction N generalizing s with
  | zero =>
    simp only [range_zero, filter_empty, card_empty, pow_zero]
    apply card_le_one.mpr
    intro a ha b hb
    have hab := diam a ha b hb
    have hba := diam b hb a ha
    simp only [pow_zero] at hab hba
    omega
  | succ n ih =>
    rw [range_add_one, filter_insert]
    by_cases good : allowed n = true
    · rw [ite_eq_left good, card_insert_of_notMem (by simp), pow_succ]
      rcases s.eq_empty_or_nonempty with he | hn
      · simp [he]
      let a := s.min' hn
      have ha : a ∈ s := min'_mem _ _
      have al : ∀ i ∈ s, a ≤ i := fun i hi => min'_le _ _ hi
      let p := fun i => i < a + 2 ^ n
      have split := card_filter_add_card_filter_not (s := s) p
      rw [← split]
      have left := ih (s.filter p) (by
        intro x hx y hy
        have := al x (mem_filter.mp hx).1
        have hy' : y < a + 2 ^ n := (mem_filter.mp hy).2
        omega) (fun x hx y hy => ok x (mem_filter.mp hx).1 y (mem_filter.mp hy).1)
      have right := ih (s.filter (fun i => ¬p i)) (by
        intro x hx y hy
        have := diam a ha y (mem_filter.mp hy).1
        rw [pow_succ] at this
        have hx' : ¬x < a + 2 ^ n := (mem_filter.mp hx).2
        omega) (fun x hx y hy => ok x (mem_filter.mp hx).1 y (mem_filter.mp hy).1)
      omega
    · rw [ite_eq_right good]
      refine ih s ?_ ok
      intro x hx y hy
      have h := diam x hx y hy
      by_contra bad
      have pos : 0 < 2 ^ n := Nat.two_pow_pos _
      have hxy : x < y := by omega
      have nz : y - x ≠ 0 := by omega
      have lo : n ≤ (y - x).log2 := by
        by_contra! lt
        have := (Nat.log2_lt nz).mp lt
        omega
      have hi : (y - x).log2 < n + 1 := (Nat.log2_lt nz).mpr (by omega)
      have he : (y - x).log2 = n := by omega
      exact good (he ▸ ok x hx y hy hxy)

end Collatz.ShiftedBands

#print axioms Collatz.ShiftedBands.rank_union
#print axioms Collatz.ShiftedBands.forbidden_scales
