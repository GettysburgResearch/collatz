import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
Finite assignment and minimum bounds for MINORS and SEPARATE.
The two signs of the row weights are treated separately, with
the negative rows listed in reverse order. The minimum lemma
uses integer costs after clearing denominators.
-/
namespace Collatz.Minors
open Finset

theorem initial (n : ℕ) (s : Finset ℕ) (hs : s.card = n) :
    (∑ i ∈ range n, (i:ℤ)) ≤ ∑ i ∈ s, (i:ℤ) := by
  induction n generalizing s with
  | zero =>
    rw [card_eq_zero.mp hs]
    simp
  | succ n ih =>
    obtain ⟨m, hm, hmax⟩ := exists_max_image s id
      (card_pos.mp (by omega))
    have sub : s ⊆ range (m+1) := by
      intro x hx
      apply mem_range.mpr
      exact Nat.lt_succ_of_le (hmax x hx)
    have h := card_le_card sub
    rw [hs, card_range] at h
    have ih' := ih (s.erase m) (by rw [card_erase_of_mem hm, hs]; omega)
    rw [sum_range_succ, ← sum_erase_add s (fun i => (i:ℤ)) hm]
    exact add_le_add ih' (by omega)

theorem light (n : ℕ) (k : ℕ → ℕ) (inj : Set.InjOn k ↑(range n)) :
    (∑ i ∈ range n, ((n:ℤ)-i)*i) ≤ ∑ i ∈ range n, ((n:ℤ)-i)*k i := by
  induction n with
  | zero => simp
  | succ n ih =>
    have base := ih (Set.InjOn.mono (range_mono n.le_succ) inj)
    have h := initial (n+1) ((range (n+1)).image k)
      ((card_image_iff.mpr inj).trans (card_range _))
    rw [sum_image inj] at h
    have expand (f : ℕ → ℕ) :
        (∑ i ∈ range (n+1), (((n+1:ℕ):ℤ)-i)*f i) =
        (∑ i ∈ range n, ((n:ℤ)-i)*f i) + ∑ i ∈ range (n+1), (f i:ℤ) := by
      rw [sum_range_succ, sum_range_succ (fun i => (f i:ℤ)), ← add_assoc,
          ← sum_add_distrib]
      congr 1
      · refine sum_congr rfl (fun i _ => ?_)
        push_cast
        ring
      · push_cast
        ring
    have e := expand id
    simp only [id_eq] at e
    rw [e, expand k]
    exact add_le_add base h

/-- Difference between the costs of any two choices of distinct
columns on one side of the zero-weight row. -/
theorem width (n M : ℕ) (k l : ℕ → ℕ)
    (hk : Set.InjOn k ↑(range n)) (hl : Set.InjOn l ↑(range n))
    (bound : ∀ i ∈ range n, k i ≤ M) :
    (∑ i ∈ range n, ((n:ℤ)-i)*k i) - (∑ i ∈ range n, ((n:ℤ)-i)*l i) ≤
      ∑ i ∈ range n, ((n:ℤ)-i)*((M:ℤ)-2*i) := by
  have alt : Set.InjOn (fun i => M-k i) ↑(range n) := by
    intro i hi j hj he
    have h₁ := bound i hi
    have h₂ := bound j hj
    apply hk hi hj
    dsimp at he
    omega
  have a := light n _ alt
  have b := light n _ hl
  have e : (∑ i ∈ range n, ((n:ℤ)-i)*((M-k i:ℕ):ℤ)) =
      (∑ i ∈ range n, ((n:ℤ)-i)*M) - ∑ i ∈ range n, ((n:ℤ)-i)*k i := by
    rw [← sum_sub_distrib]
    exact sum_congr rfl (fun i hi => by rw [Nat.cast_sub (bound i hi), mul_sub])
  have g : (∑ i ∈ range n, ((n:ℤ)-i)*((M:ℤ)-2*i)) =
      (∑ i ∈ range n, ((n:ℤ)-i)*M) - 2 * ∑ i ∈ range n, ((n:ℤ)-i)*i := by
    rw [mul_sum, ← sum_sub_distrib]
    exact sum_congr rfl (fun i _ => by ring)
  rw [e] at a
  rw [g]
  linarith only [a,b]

/-- A unique minimum after a tilt within each row forces a
competitor beyond the cutoff. Costs are twice the costs in the
written argument. C is the cutoff and T the scaled tilt. -/
theorem shifted {ι : Type*} (s : Finset ι) (o : ι) (ho : o ∈ s)
    (x h : ι → ℤ) (row : ι → ι → ℤ) (T C A E : ℤ)
    (hC : x o ≤ C) (ht : C ≤ T) (ha : 0 ≤ A)
    (diag : ∀ i ∈ s, x i ≤ C → row i i = h i)
    (exposed : ∀ i ∈ s, x i ≤ C → ∀ j ∈ s, j ≠ i → h j < row i j)
    (cancel : ∀ i ∈ s, x i ≤ C → ∃ j ∈ s, j ≠ i ∧ row i j ≤ row i i)
    (shape : ∀ i ∈ s, x i ≤ C → ∀ j ∈ s, C < x j →
      A * (2*T*x j - (x j)^2 + (x j - x i)^2) ≤ row i j + E) :
    A * (2*T*C - C^2) ≤ h o + E := by
  have mem : o ∈ s.filter (fun i => x i ≤ C) := mem_filter.mpr ⟨ho,hC⟩
  obtain ⟨i, hi, low⟩ := exists_min_image _ h ⟨o,mem⟩
  obtain ⟨si, ci⟩ := mem_filter.mp hi
  obtain ⟨j, sj, ne, cmp⟩ := cancel i si ci
  rw [diag i si ci] at cmp
  have high : C < x j := by
    by_contra! le
    exact (not_lt_of_ge (low j (mem_filter.mpr ⟨sj,le⟩)))
      ((exposed i si ci j sj ne).trans_le cmp)
  have t : 2*T*C-C^2 ≤ 2*T*x j-(x j)^2+(x j-x i)^2 := by
    nlinarith only [sq_nonneg (x i - C),
      mul_nonneg (sub_nonneg.mpr (ci.trans ht)) (sub_nonneg.mpr high.le)]
  exact ((mul_le_mul_of_nonneg_left t ha).trans (shape i si ci j sj high)).trans
      (add_le_add (cmp.trans (low o mem)) (le_refl _))

end Collatz.Minors
