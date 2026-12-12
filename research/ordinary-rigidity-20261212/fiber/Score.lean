import Rectangle
import Mathlib.Data.Finset.Filter
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# Extreme grade resonance and the mass of a partial family

No probability estimate is assumed in the order lemma. The last inequality
is for every actual family of successful offsets in a finite calculation.
-/

namespace Fibres
open OrdinaryWindow Arrival Finset

def gradeAt (x u m : ℕ) := u + grade m x

def Met (x u y v t : ℕ) : Prop :=
  ∃ k ≤ t, gradeAt x u k = gradeAt y v k

def Joined (x u y v m : ℕ) : Prop :=
  gradeAt x u m = gradeAt y v m ∧ run m x = run m y

def Late (x u y v t m : ℕ) : Prop :=
  Met x u y v t ∧ ¬ Joined x u y v m

theorem ordered_until {x u y v t : ℕ} (huv : u ≤ v) (h : ¬Met x u y v t) :
    gradeAt x u t < gradeAt y v t := by
  have ne : gradeAt x u t ≠ gradeAt y v t := fun ht => h ⟨t,le_rfl,ht⟩
  induction t with
  | zero =>
    simp [gradeAt,grade] at ne ⊢
    omega
  | succ t ih =>
    have h₀ : ¬ Met x u y v t := by
      rintro ⟨k,hk,he⟩
      exact h ⟨k,by omega,he⟩
    have l := ih h₀ (fun ht => h₀ ⟨_,le_rfl,ht⟩)
    unfold gradeAt at l ne ⊢
    rw [(last t x).2,(last t y).2] at ne ⊢
    omega

theorem sandwich {x u y v z w t : ℕ} (hl : u ≤ v) (hr : v ≤ w)
    (h : Met x u z w t) : Met x u y v t ∨ Met y v z w t := by
  obtain ⟨k,hk,e⟩ := h
  by_contra! h
  have l : ¬Met x u y v k := by
    rintro ⟨j,hj,hj'⟩
    exact h.1 ⟨j,hj.trans hk,hj'⟩
  have r : ¬Met y v z w k := by
    rintro ⟨j,hj,hj'⟩
    exact h.2 ⟨j,hj.trans hk,hj'⟩
  exact (lt_trans (ordered_until hl l) (ordered_until hr r)).ne e

/-- Each missed arm after a meeting of the extremes requires one
of three pair delays, also when it shares a starting grade. -/
theorem delay_union {x u y v z w t m : ℕ} (hl : u ≤ v) (hr : v ≤ w)
    (h : Met x u z w t) (miss : ¬ Joined x u y v m) :
    Late x u y v t m ∨ Late y v z w t m ∨ Late x u z w t m := by
  rcases sandwich hl hr h with a | a
  · exact .inl ⟨a,miss⟩
  by_cases b : Joined x u z w m
  · refine .inr (.inl ⟨a,?_⟩)
    intro c
    exact miss ⟨b.1.trans c.1.symm,b.2.trans c.2.symm⟩
  · exact .inr (.inr ⟨h,b⟩)

/-- The active offsets at level i+2. -/
def active (m x i : ℕ) : Finset ℕ :=
  (range (3^i)).filter fun j =>
    ueq m x i j
where ueq (m x i j : ℕ) : Bool :=
  decide (i+2 + grade m (arm x i j) = grade m x ∧
          run m (arm x i j) = run m x)

theorem active_iff (m x i j : ℕ) :
    j ∈ active m x i ↔ j < 3^i ∧ Fuse m x (i+2) (6*j+2) := by
  unfold active
  rw [Finset.mem_filter, Finset.mem_range]
  apply and_congr_right
  intro _
  exact decide_eq_true_iff

noncomputable def score (m x D : ℕ) : ℝ :=
  ∑ i ∈ range D, ((active m x i).card : ℝ) / (3:ℝ)^i

theorem level_weight (m x i : ℕ) :
    ((active m x i).card : ℝ) / 3^i / (9*(x+1:ℝ)) ≤
      ∑ j ∈ active m x i, 1 / (arm x i j : ℝ) := by
  calc
    _ = ∑ _j ∈ active m x i, 1 / ((3:ℝ)^(i+2)*(x+1:ℝ)) := by
      rw [sum_const,nsmul_eq_mul,pow_add]
      field_simp
      ring
    _ ≤ _ := by
      apply sum_le_sum
      intro j hj
      apply one_div_le_one_div_of_le
      · unfold arm
        positivity
      · have r := offset ((active_iff m x i j).mp hj).1
        exact_mod_cast (show arm x i j ≤ 3^(i+2)*(x+1) by
          unfold arm
          rw [Nat.mul_add,Nat.mul_one]; omega)

theorem mass_of_score {m x D : ℕ} (h : (D:ℝ)/2 ≤ score m x D) :
    (D:ℝ) / (18*(x+1:ℝ)) ≤
        ∑ i ∈ range D, ∑ j ∈ active m x i, 1 / (arm x i j : ℝ) := by
  calc
    _ = ((D:ℝ)/2) / (9*(x+1:ℝ)) := by field_simp; ring
    _ ≤ score m x D / (9*(x+1:ℝ)) :=
       div_le_div_of_nonneg_right h (by positivity)
    _ ≤ _ := by
      unfold score
      rw [div_eq_mul_inv,Finset.sum_mul]
      simp_rw [← div_eq_mul_inv]
      exact sum_le_sum (fun i _ => level_weight m x i)

#print axioms ordered_until
#print axioms delay_union
#print axioms active_iff
#print axioms mass_of_score

end Fibres

