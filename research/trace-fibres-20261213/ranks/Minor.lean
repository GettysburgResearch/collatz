import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

/-! The divisibility in RANK §4. One can ignore arbitrary rows,
paying one factor of p for each row ignored. The proof works even
over rings with zero divisors. -/
open Matrix Finset
namespace LandingRank

variable {ι κ R : Type*} [DecidableEq ι] [Fintype ι] [CommRing R]

private theorem rowsOnly (p : R) (B : Matrix ι ι R) (s : Finset ι)
    (A : Matrix ι ι R) (h : ∀ i ∈ s, ∀ j, A i j = p * B i j) :
    p ^ s.card ∣ A.det := by
  induction s using Finset.induction_on generalizing A with
  | empty => simp
  | @insert k s hk ih =>
    have hrow : A k = p • B k := funext (h k (by simp))
    have hd : p ^ s.card ∣ (updateRow A k (B k)).det := by
      apply ih
      intro i hi j
      have hne : i ≠ k := by rintro rfl; contradiction
      rw [updateRow_ne hne, h i (by simp [hi])]
    conv_rhs => rw [← updateRow_eq_self A k]
    rw [hrow, det_updateRow_smul, card_insert_of_notMem hk, pow_succ']
    exact mul_dvd_mul_left _ hd

private theorem removeVector (p : R) (s : Finset ι) (r : ℕ)
    (B : Matrix ι ι R) (v : ι → R)
    (h0 : p ^ (s.card - r) ∣ B.det)
    (h1 : ∀ i ∈ s, p ^ (s.card - (r+1)) ∣ (updateRow B i v).det)
    (l : Finset ι) (hl : l ⊆ s)
    (A : Matrix ι ι R) (u : ι → R) (hu : ∀ i, i ∉ l → u i = 0)
    (ha : ∀ i j, A i j = B i j + u i * v j) :
    p ^ (s.card - (r+1)) ∣ A.det := by
  induction l using Finset.induction_on generalizing A u with
  | empty =>
    have eq : A = B := by
      ext i j
      simp [ha, hu i (notMem_empty i)]
    rw [eq]
    exact dvd_trans (pow_dvd_pow p (by omega : s.card - (r+1) ≤ s.card - r)) h0
  | @insert k l hk ih =>
    have hrow : A k = B k + u k • v := funext (ha k)
    conv_rhs => rw [← updateRow_eq_self A k]
    rw [hrow, det_updateRow_add, det_updateRow_smul]
    apply dvd_add
    · apply ih (by exact fun i hi => hl (mem_insert_of_mem hi)) _ (Function.update u k 0)
      · intro i hi
        by_cases h : i = k
        · simp [h]
        · rw [Function.update_of_ne h]
          exact hu i (by simp [h, hi])
      · intro i j
        by_cases h : i = k
        · subst i
          simp
        · rw [updateRow_ne h, Function.update_of_ne h, ha]
    · have eq : (updateRow A k v).det = (updateRow B k v).det := by
        apply det_eq_of_forall_row_eq_smul_add_const (Function.update u k 0) k (by simp)
        intro i j
        by_cases h : i = k
        · subst i
          simp
        · simp [h, ha]
      rw [eq]
      exact dvd_mul_of_dvd_right (h1 k (hl (by simp))) _

theorem restricted (p : R) (B : Matrix ι ι R) (u : ι → κ → R) (v : κ → ι → R)
    (t : Finset κ) (s : Finset ι) (A : Matrix ι ι R)
    (h : ∀ i ∈ s, ∀ j, A i j = p * B i j + ∑ k ∈ t, u i k * v k j) :
    p ^ (s.card - t.card) ∣ A.det := by
  classical
  induction t using Finset.induction_on generalizing s A with
  | empty =>
    simp only [card_empty, Nat.sub_zero]
    apply rowsOnly p B
    simpa using h
  | @insert k t hk ih =>
    let c : ι → R := fun i => if i ∈ s then u i k else 0
    let D : Matrix ι ι R := Matrix.of (fun i j => A i j - c i * v k j)
    have hd : ∀ i ∈ s, ∀ j, D i j = p * B i j + ∑ l ∈ t, u i l * v l j := by
      intro i hi j
      simp only [D, of_apply, c, ite_eq_left hi, h i hi j, sum_insert hk]
      rw [add_comm (u i k * v k j), ← add_assoc, add_sub_cancel_right]
    rw [card_insert_of_notMem hk]
    apply removeVector p s t.card D (v k) (ih s D hd) _ s (by exact Subset.rfl) A c
    · intro i hi
      simp [c, hi]
    · intro i j
      simp [D]
    · intro i hi
      rw [show s.card - (t.card+1) = (s.erase i).card - t.card by
        rw [card_erase_of_mem hi]; omega]
      apply ih
      intro j hj l
      obtain ⟨hne, hj⟩ := mem_erase.mp hj
      rw [updateRow_ne hne, hd j hj]

theorem minor (p : R) (A B : Matrix ι ι R) (u : ι → κ → R) (v : κ → ι → R)
    (t : Finset κ)
    (h : ∀ i j, A i j = p * B i j + ∑ k ∈ t, u i k * v k j) :
    p ^ (Fintype.card ι - t.card) ∣ A.det := by
  simpa using restricted p B u v t univ A (fun i _ => h i)

#print axioms minor
end LandingRank
