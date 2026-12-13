import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Finset.Max
import Mathlib.Tactic.Abel

/-!
Deterministic parts of POWER §2. In logarithms to the base two,
rotation by j adds the image of j in the finite angle group.
The decoder uses multiplicities on a finite label alphabet.
-/

namespace CorrectionSampling.Power

open Finset

theorem shifted {G : Type*} [AddCommGroup G] (rot : ℤ →+ G)
    (u w : G) (s t i k : ℤ) :
    u - rot (s+i) = w - rot (t+k) ↔
      ∃! j : ℤ, w = u + rot j ∧ t-s-j = i-k := by
  constructor
  · intro he
    refine ⟨t+k-(s+i), ⟨?_, by omega⟩, ?_⟩
    · rw [map_sub]
      calc
        w = (w - rot (t+k)) + rot (t+k) := by abel
        _ = u + (rot (t+k) - rot (s+i)) := by rw [← he]; abel
    · rintro j ⟨_,hj⟩
      omega
  · rintro ⟨j,⟨hw,hj⟩,_⟩
    rw [hw, show j = t+k-(s+i) by omega, map_sub]
    abel

variable {A B : Type*} [DecidableEq B]

def errors (labels : Finset B) (counts : B → ℕ) (guess : B) : ℕ :=
  ∑ b ∈ labels.erase guess, counts b

def incompatible (labels : Finset B) (counts : B → ℕ) : ℕ :=
  ∑ b ∈ labels, counts b * errors labels counts b

theorem one_cell (labels : Finset B) (counts : B → ℕ)
    {a : B} (ha : a ∈ labels) (hm : ∀ b ∈ labels, counts b ≤ counts a) :
    errors labels counts a ^ 2 ≤ incompatible labels counts := by
  have h : ∀ b ∈ labels, errors labels counts a ≤ errors labels counts b := by
    intro b hb
    have e := labels.sum_erase_add counts ha
    have f := labels.sum_erase_add counts hb
    have g := hm b hb
    unfold errors
    omega
  calc
    _ = (∑ b ∈ labels.erase a, counts b) * errors labels counts a := by rw [sq]; rfl
    _ ≤ (∑ b ∈ labels, counts b) * errors labels counts a := by
      apply Nat.mul_le_mul_right
      exact sum_le_sum_of_subset (erase_subset a labels)
    _ ≤ incompatible labels counts := by
      rw [Finset.sum_mul]
      exact sum_le_sum fun b hb => Nat.mul_le_mul_left _ (h b hb)

theorem decoder (obs : Finset A) (labels : Finset B) (h : labels.Nonempty)
    (counts : A → B → ℕ) :
    ∃ guess : A → B, (∀ a, guess a ∈ labels) ∧
      (∑ a ∈ obs, errors labels (counts a) (guess a)) ^ 2
          ≤ obs.card * ∑ a ∈ obs, incompatible labels (counts a) := by
  choose guess hmem hmax using fun a => labels.exists_max_image (counts a) h
  refine ⟨guess,hmem,?_⟩
  have cs := obs.sum_mul_sq_le_sq_mul_sq (fun _ => (1:ℕ))
    (fun a => errors labels (counts a) (guess a))
  simp at cs
  exact cs.trans (Nat.mul_le_mul_left _ <| sum_le_sum fun a _ =>
    one_cell labels (counts a) (hmem a) (hmax a))

#print axioms shifted
#print axioms decoder
end CorrectionSampling.Power
