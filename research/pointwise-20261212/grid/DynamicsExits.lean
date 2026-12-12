import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
Finite arguments for DYNAMICS_EXITS.md.

The first-passage, coalescence, and mass estimates here hold for
any function on the naturals. The trace and counting inputs are
separate written results.
-/

namespace DynamicsExits
open Finset

def FirstExit (S : ℕ → ℕ) (x Y n : ℕ) : Prop :=
  Y ≤ S^[n] x ∧ ∀ i < n, S^[i] x < Y

variable {S : ℕ → ℕ} {x z Y n m : ℕ}

theorem unique_time (h : FirstExit S x Y n) (k : FirstExit S x Y m) : n = m := by
  rcases lt_trichotomy n m with hn | he | hg
  · exact absurd h.1 (not_le.mpr (k.2 n hn))
  · exact he
  · exact absurd k.1 (not_le.mpr (h.2 m hg))

theorem no_repeat (h : FirstExit S x Y n) {i j : ℕ} (hij : i < j) (hj : j ≤ n) :
    S^[i] x ≠ S^[j] x := by
  intro he
  have hi := h.2 (n - j + i) (by omega)
  rw [Function.iterate_add_apply, he, ← Function.iterate_add_apply, Nat.sub_add_cancel hj] at hi
  exact absurd h.1 (not_le.mpr hi)

theorem time_bound (h : FirstExit S x Y n) : n ≤ Y := by
  have hm : Set.MapsTo (fun i => S^[i] x) (range n : Set ℕ) (range Y : Set ℕ) := by
    intro i hi
    exact mem_range.mpr (h.2 i (mem_range.mp hi))
  have hi : Set.InjOn (fun i => S^[i] x) (range n : Set ℕ) := by
    intro i hi j hj he
    rcases lt_trichotomy i j with hl | heq | hg
    · exact absurd he (no_repeat h hl (mem_range.mp hj).le)
    · exact heq
    · exact absurd he.symm (no_repeat h hg (mem_range.mp hi).le)
  simpa only [card_range] using card_le_card_of_injOn (t := range Y) _ hm hi

theorem after_cut (h : FirstExit S x Y n) (a : ℕ) (ha : a ≤ n) :
    FirstExit S (S^[a] x) Y (n-a) := by
  constructor
  · rw [← Function.iterate_add_apply, Nat.sub_add_cancel ha]
    exact h.1
  · intro j hj
    rw [← Function.iterate_add_apply]
    exact h.2 (j+a) (by omega)

/-- Actual exit labels agree once both fixed prefixes finish before exit. -/
theorem common_exit (h : FirstExit S x Y n) (k : FirstExit S z Y m)
    (a b : ℕ) (ha : a ≤ n) (hb : b ≤ m) (meet : S^[a] x = S^[b] z) :
    S^[n] x = S^[m] z := by
  have h1 := after_cut h a ha
  rw [meet] at h1
  have he := unique_time h1 (after_cut k b hb)
  calc
    S^[n] x = S^[n-a] (S^[a] x) := by
      rw [← Function.iterate_add_apply, Nat.sub_add_cancel ha]
    _ = S^[m-b] (S^[b] z) := by rw [he, meet]
    _ = S^[m] z := by rw [← Function.iterate_add_apply, Nat.sub_add_cancel hb]

/-- Finite source-by-source estimate for the total variation error in (3).
    Moving an atom is free when the two labels agree and the masses agree. -/
theorem variation (X I : Finset ℕ) (r t : ℕ → ℕ) (a b : ℕ → ℝ)
    (hr : ∀ i ∈ X, r i ∈ I) (ht : ∀ i ∈ X, t i ∈ I) :
    (∑ y ∈ I, |(∑ i ∈ X, if r i = y then a i else 0)
                    - (∑ i ∈ X, if t i = y then b i else 0)|)
      ≤ ∑ i ∈ X, if r i = t i then |a i - b i| else |a i| + |b i| := by
  simp_rw [← sum_sub_distrib]
  refine (sum_le_sum (fun _ _ => abs_sum_le_sum_abs _ _)).trans ?_
  rw [sum_comm]
  apply sum_le_sum
  intro i hi
  by_cases he : r i = t i
  · rw [ite_eq_left he]
    simp only [he, ite_sub_ite, sub_zero, abs_ite, abs_zero]
    rw [sum_ite_eq, ite_eq_left (ht i hi)]
  · rw [ite_eq_right he]
    refine (sum_le_sum (fun _ _ => abs_sub _ _)).trans ?_
    simp only [abs_ite, abs_zero, sum_add_distrib, sum_ite_eq, ite_eq_left (ht i hi),
      ite_eq_left (hr i hi)]
    exact le_rfl

#print axioms unique_time
#print axioms time_bound
#print axioms common_exit
#print axioms variation

end DynamicsExits
