import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

/-! A one-dimensional simultaneous residue for all logarithmic
differentials costs at most one power of the common denominator. -/
open Matrix
namespace ArcTangent

variable {ι R : Type*} [DecidableEq ι] [Fintype ι] [CommRing R]

theorem sharedAux (p : R) (B : Matrix ι ι R) (c : ι → R) (s : Finset ι)
    (A : Matrix ι ι R) (u : ι → R) (hs : ∀ i, i ∉ s → u i = 0)
    (ha : ∀ i j, A i j = p * B i j + u i * c j) :
    p ^ (Fintype.card ι - 1) ∣ A.det := by
  induction s using Finset.induction_on generalizing A u with
  | empty =>
    have hz : A = p • B := by
      ext i j
      simp [ha, hs i (Finset.notMem_empty i)]
    rw [hz, det_smul]
    exact dvd_mul_of_dvd_left (pow_dvd_pow p (Nat.sub_le _ _)) _
  | @insert k s hk ih =>
    have hrow : A k = (p • B) k + u k • c := funext (ha k)
    conv_rhs => rw [← updateRow_eq_self A k]
    rw [hrow, det_updateRow_add, det_updateRow_smul]
    apply dvd_add
    · apply ih _ (Function.update u k 0)
      · intro i hi
        by_cases h : i = k
        · simp [h]
        · rw [Function.update_of_ne h]
          exact hs i (by simp [h, hi])
      · intro i j
        by_cases h : i = k
        · subst i
          simp
        · rw [updateRow_ne h, Function.update_of_ne h, ha]
    · have eq : (updateRow A k c).det = (updateRow (p • B) k c).det := by
        apply det_eq_of_forall_row_eq_smul_add_const (Function.update u k 0) k (by simp)
        intro i j
        by_cases h : i = k
        · subst i
          simp
        · simp [h, ha]
      rw [eq, det_updateRow_smul_left]
      exact dvd_mul_of_dvd_right (dvd_mul_right _ _) _

theorem shared (p : R) (A : Matrix ι ι R) (u c : ι → R)
    (h : ∀ i j, p ∣ A i j - u i * c j) :
    p ^ (Fintype.card ι - 1) ∣ A.det := by
  choose B hB using h
  apply sharedAux p (Matrix.of B) c Finset.univ A u (by simp)
  intro i j
  exact (sub_eq_iff_eq_add.mp (hB i j))

#print axioms shared
end ArcTangent
