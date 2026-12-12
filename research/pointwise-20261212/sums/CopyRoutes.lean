import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Order.Preorder.Finite

/-!
Ordered assignment in COPY_ROUTES.md.
The columns are the chosen origins and the rows the chosen destinations.
The arithmetic estimate and the Cauchy–Binet expansion are separate.
-/

namespace CopyRoutes

variable {R : Type} [CommRing R] {n : ℕ}

def partialSums (R : Type) [CommRing R] (T E : Fin n → ℕ) :
    Matrix (Fin n) (Fin n) R := Matrix.of fun i j ↦ if E j ≤ T i then 1 else 0

/-- A nonsingular partial sum minor introduces a new origin in each row. -/
theorem fresh {T E : Fin n → ℕ} (ht : Monotone T)
    (hn : (partialSums R T E).det ≠ 0) (i : Fin n) :
    ∃ j, E j ≤ T i ∧ ∀ k, k < i → T k < E j := by
  by_cases h : i.val = 0
  · by_contra! hf
    apply hn
    apply Matrix.det_eq_zero_of_row_eq_zero i
    intro j
    have no : ¬ E j ≤ T i := by
      intro h'
      obtain ⟨k,hk,_⟩ := hf j h'
      omega
    simp [partialSums, no]
  · let k : Fin n := ⟨i.val - 1, by omega⟩
    have hk : k < i := by change i.val - 1 < i.val; omega
    by_contra! hf
    apply hn
    apply Matrix.det_zero_of_row_eq (ne_of_lt hk)
    funext j
    have eq : E j ≤ T k ↔ E j ≤ T i := by
      constructor
      · exact fun hz => le_trans hz (ht hk.le)
      · intro hz
        obtain ⟨l,hl,hl'⟩ := hf j hz
        have hlk : l ≤ k := by change l.val ≤ i.val - 1; omega
        exact le_trans hl' (ht hlk)
    simp only [partialSums, Matrix.of_apply, eq]

/-- Interlacing is in actual cut order, allowing coincident scaled limits. -/
theorem interlace {T E : Fin n → ℕ} (ht : Monotone T) (he : Monotone E)
    (hn : (partialSums R T E).det ≠ 0) :
    ∀ i, E i ≤ T i ∧ ∀ k, k < i → T k < E i := by
  choose f hf using fresh ht hn
  have hm : StrictMono f := by
    intro i j hij
    apply lt_of_not_ge
    intro hji
    exact not_lt.mpr (le_trans (he hji) (hf i).1) ((hf j).2 i hij)
  rw [hm.eq_id] at hf
  exact hf

/-- A selected occurrence matrix sends each row to its own input label.
A nonzero minor uses precisely the given input labels without repetition. -/
theorem distinct_labels {C : Type} {row col : Fin n → C}
    {A : Matrix (Fin n) (Fin n) R}
    (allowed : ∀ i j, A i j ≠ 0 → row i = col j)
    (one : Function.Injective col) (hn : A.det ≠ 0) :
    Function.Injective row ∧ Set.range row = Set.range col := by
  have perm : ∃ σ : Equiv.Perm (Fin n), ∀ i, A (σ i) i ≠ 0 := by
    by_contra! h
    apply hn
    rw [Matrix.det_apply']
    apply Finset.sum_eq_zero
    intro σ _
    obtain ⟨i,hi⟩ := h σ
    rw [Finset.prod_eq_zero (f := fun j => A (σ j) j) (Finset.mem_univ i) hi, mul_zero]
  obtain ⟨σ,hσ⟩ := perm
  have rel (i : Fin n) : row (σ i) = col i := allowed _ _ (hσ i)
  constructor
  · intro i j hij
    obtain ⟨a,rfl⟩ := σ.surjective i
    obtain ⟨b,rfl⟩ := σ.surjective j
    rw [rel, rel] at hij
    exact congrArg σ (one hij)
  · ext x
    constructor
    · rintro ⟨i,rfl⟩
      obtain ⟨a,rfl⟩ := σ.surjective i
      exact ⟨a, (rel a).symm⟩
    · rintro ⟨i,rfl⟩
      exact ⟨σ i, rel i⟩

end CopyRoutes

#print axioms CopyRoutes.fresh
#print axioms CopyRoutes.interlace
#print axioms CopyRoutes.distinct_labels
