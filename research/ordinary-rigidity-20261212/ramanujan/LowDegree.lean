import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.LinearAlgebra.Pi
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
Finite expectation and orthogonal expansion steps from FLOW.md §1.
R can be any linearly ordered field. A finite probability law gives a
positive normalized expectation E on all functions on its sample space.
This file does not formalize weak convergence or the Collatz estimates.
-/

namespace OrdinaryLowDegree

variable {R Ω ι κ : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R]
variable (E : (Ω → R) →ₗ[R] R)

def Positive : Prop := ∀ f : Ω → R, (∀ x, 0 ≤ f x) → 0 ≤ E f

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem orthogonal_sum (S : Finset κ) (U : κ → Ω → R)
    (ho : ∀ i j, i ≠ j → E (U i * U j) = 0) :
    E ((∑ i ∈ S, U i)^2) = ∑ i ∈ S, E ((U i)^2) := by
  rw [sq, Finset.sum_mul, map_sum]
  apply Finset.sum_congr rfl
  intro i hi
  rw [Finset.mul_sum, map_sum]
  rw [Finset.sum_eq_single_of_mem i hi]
  · rw [sq]
  · intro j _ hj
    exact ho i j (Ne.symm hj)

theorem square_nonneg (hp : Positive E) (f : Ω → R) : 0 ≤ E (f^2) :=
  hp _ (fun x => by rw [Pi.pow_apply]; exact sq_nonneg _)

theorem tail_energy (hp : Positive E) (S : Finset κ) (U : κ → Ω → R)
    (degree : κ → ℕ) (k : ℕ) (ho : ∀ i j, i ≠ j → E (U i * U j) = 0) :
    ((k+1:ℕ):R) * E (((∑ i ∈ S, U i) -
       ∑ i ∈ S with degree i ≤ k, U i)^2)
      ≤ ∑ i ∈ S, (degree i:R) * E ((U i)^2) := by
  have split := Finset.sum_filter_add_sum_filter_not S (fun i => degree i ≤ k) U
  rw [← split, add_sub_cancel_left, orthogonal_sum E _ U ho, Finset.mul_sum]
  apply le_trans _ (Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset (fun i => ¬ degree i ≤ k) S) ?_)
  · apply Finset.sum_le_sum
    intro i hi
    have hd : k+1 ≤ degree i := Nat.lt_of_not_ge (Finset.mem_filter.mp hi).2
    exact mul_le_mul_of_nonneg_right (Nat.cast_le.mpr hd) (square_nonneg E hp _)
  · intro i _ _
    exact mul_nonneg (Nat.cast_nonneg _) (square_nonneg E hp _)

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- If every term in an expanded product factors, so does the product
    of sums. Use the same result on pairwise products for squared norms. -/
theorem expand_factor [DecidableEq ι] (S : Finset ι) (T : Finset κ)
    (U : ι → κ → Ω → R)
    (hf : ∀ p ∈ S.pi (fun _ => T),
       E (∏ i ∈ S.attach, U i.val (p i.val i.property)) =
         ∏ i ∈ S.attach, E (U i.val (p i.val i.property))) :
    E (∏ i ∈ S, ∑ j ∈ T, U i j) = ∏ i ∈ S, E (∑ j ∈ T, U i j) := by
  simp only [map_sum]
  rw [Finset.prod_sum, Finset.prod_sum, map_sum]
  exact Finset.sum_congr rfl hf

theorem small_product (hp : Positive E)
    {f z b : Ω → R} {ε : R} (hε : 0 < ε) (hb : ∀ x, |b x| ≤ 1)
    (hf : E (f^2) ≤ ε^2) (hz : E (z^2) ≤ 1) :
    |E (b * f * z)| ≤ ε := by
  have upper : ∀ w : Ω → R, (∀ x, |w x| ≤ 1) → E (w*f*z) ≤ ε := by
    intro w hw
    have estimate : 0 ≤ E ((f^2 + (ε^2) • (z^2)) - (2*ε) • (w*f*z)) := by
      apply hp
      intro x
      simp only [Pi.sub_apply,Pi.add_apply,Pi.pow_apply,Pi.smul_apply,smul_eq_mul,Pi.mul_apply]
      have hw2 : (w x)^2 ≤ 1 := by
        have := pow_le_pow_left₀ (abs_nonneg (w x)) (hw x) 2
        simpa only [sq_abs,one_pow] using this
      have hh := mul_nonneg (sub_nonneg.mpr hw2) (sq_nonneg (ε * z x))
      nlinarith only [hh, sq_nonneg (f x - ε * w x * z x)]
    rw [map_sub,map_add,map_smul,map_smul,smul_eq_mul,smul_eq_mul] at estimate
    apply le_of_mul_le_mul_left _ hε
    nlinarith only [estimate,hf,mul_le_mul_of_nonneg_left hz (sq_nonneg ε)]
  apply abs_le.mpr
  refine ⟨?_,upper b hb⟩
  have hh := upper (-b) (fun x => by simp [hb x])
  rw [neg_mul,neg_mul,map_neg] at hh
  exact neg_le.mp hh

theorem telescope [DecidableEq ι] (hp : Positive E)
    (Y Z : ι → Ω → R) (S : Finset ι) {ε : R} (hε : 0 < ε)
    (hy : ∀ i x, |Y i x| ≤ 1)
    (herr : ∀ i, E ((Y i - Z i)^2) ≤ ε^2)
    (hz : ∀ T : Finset ι, E ((∏ i ∈ T, Z i)^2) ≤ 1)
    (b : Ω → R) (hb : ∀ x, |b x| ≤ 1) :
    |E (b * ∏ i ∈ S, Y i) - E (b * ∏ i ∈ S, Z i)| ≤ (S.card:R) * ε := by
  induction S using Finset.induction_on generalizing b with
  | empty => simp
  | @insert i S hi ih =>
    rw [Finset.prod_insert hi,Finset.prod_insert hi,Finset.card_insert_of_notMem hi]
    have hbi : ∀ x, |(b*Y i) x| ≤ 1 := by
      intro x
      rw [Pi.mul_apply,abs_mul]
      exact (mul_le_mul_of_nonneg_right (hb x) (abs_nonneg _)).trans ((one_mul _).le.trans (hy i x))
    have h := ih (b*Y i) hbi
    have h' := small_product E hp hε hb (herr i) (hz S)
    rw [mul_sub,sub_mul,map_sub] at h'
    rw [← mul_assoc,← mul_assoc,Nat.cast_add,Nat.cast_one,add_mul,one_mul]
    exact (abs_sub_le _ _ _).trans (add_le_add h h')

theorem small_squares [DecidableEq ι] (hp : Positive E) (Z : ι → Ω → R)
    (hz : ∀ i, E ((Z i)^2) ≤ 1) (S : Finset ι)
    (hf : E ((∏ i ∈ S, Z i)^2) = ∏ i ∈ S, E ((Z i)^2)) :
    E ((∏ i ∈ S, Z i)^2) ≤ 1 := by
  rw [hf]
  clear hf
  induction S using Finset.induction_on with
  | empty => simp
  | @insert i S hi ih =>
    rw [Finset.prod_insert hi]
    exact (mul_le_mul_of_nonneg_left ih (square_nonneg E hp _)).trans
      ((mul_one _).le.trans (hz i))

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem square_factor [DecidableEq ι] (S : Finset ι) (T : Finset κ)
    (U : ι → κ → Ω → R)
    (hf : ∀ p ∈ S.pi (fun _ => T ×ˢ T),
       E (∏ i ∈ S.attach, U i.val (p i.val i.property).1 * U i.val (p i.val i.property).2) =
         ∏ i ∈ S.attach, E (U i.val (p i.val i.property).1 * U i.val (p i.val i.property).2)) :
    E ((∏ i ∈ S, ∑ j ∈ T, U i j)^2) = ∏ i ∈ S, E ((∑ j ∈ T, U i j)^2) := by
  rw [← Finset.prod_pow]
  have hsq (i : ι) : (∑ j ∈ T, U i j)^2 =
      ∑ c ∈ T ×ˢ T, U i c.1 * U i c.2 := by
    rw [sq,Finset.sum_product,Finset.sum_mul]
    simp only [Finset.mul_sum]
  simp only [hsq]
  exact expand_factor E S (T ×ˢ T) (fun i c => U i c.1 * U i c.2) hf

/-- Finite bound for tests with orthogonal decompositions. Only products
    of low-degree terms and products of pairs of low-degree terms have to
    factor. The full tests need not be independent in the hypotheses. -/
theorem independence_error [DecidableEq ι] (hp : Positive E) (h1 : E 1 = 1)
    (S : Finset ι) (A : Finset κ) (degree : κ → ℕ) (k : ℕ)
    (T : Finset κ) (hT : T = A.filter (fun j => degree j ≤ k))
    (U : ι → κ → Ω → R) (Y : ι → Ω → R)
    (hY : ∀ i, Y i = ∑ j ∈ A, U i j) (hbound : ∀ i x, |Y i x| ≤ 1)
    (horth : ∀ i j l, j ≠ l → E (U i j * U i l) = 0)
    (hmean : ∀ i j, k < degree j → E (U i j) = 0)
    {ε : R} (hε : 0 < ε)
    (hinf : ∀ i, (∑ j ∈ A, (degree j:R) * E ((U i j)^2)) ≤ ((k+1:ℕ):R) * ε^2)
    (hf : ∀ p ∈ S.pi (fun _ => T),
       E (∏ i ∈ S.attach, U i.val (p i.val i.property)) =
         ∏ i ∈ S.attach, E (U i.val (p i.val i.property)))
    (hf2 : ∀ D : Finset ι, ∀ p ∈ D.pi (fun _ => T ×ˢ T),
       E (∏ i ∈ D.attach, U i.val (p i.val i.property).1 * U i.val (p i.val i.property).2) =
         ∏ i ∈ D.attach, E (U i.val (p i.val i.property).1 * U i.val (p i.val i.property).2)) :
    |E (∏ i ∈ S, Y i) - ∏ i ∈ S, E (Y i)| ≤ (S.card:R)*ε := by
  let Z : ι → Ω → R := fun i => ∑ j ∈ T, U i j
  have htail (i : ι) : E ((Y i - Z i)^2) ≤ ε^2 := by
    dsimp only [Z]
    rw [hY,hT]
    apply le_of_mul_le_mul_left _ (show (0:R) < ((k+1:ℕ):R) from Nat.cast_pos.mpr (Nat.succ_pos _))
    exact (tail_energy E hp A (U i) degree k (horth i)).trans (hinf i)
  have hz (i : ι) : E ((Z i)^2) ≤ 1 := by
    have hy : E ((Y i)^2) ≤ 1 := by
      have h := hp (1 - (Y i)^2) (fun x => by
        have ha := pow_le_pow_left₀ (abs_nonneg _) (hbound i x) 2
        simp only [sq_abs,one_pow] at ha
        simpa only [Pi.sub_apply,Pi.one_apply,Pi.pow_apply] using sub_nonneg.mpr ha)
      rw [map_sub,h1] at h
      exact sub_nonneg.mp h
    dsimp only [Z]
    rw [hY,orthogonal_sum E _ _ (horth i)] at hy
    rw [orthogonal_sum E _ _ (horth i),hT]
    exact (Finset.sum_le_sum_of_subset_of_nonneg
      (Finset.filter_subset (fun j => degree j ≤ k) A)
      (fun j _ _ => square_nonneg E hp (U i j))).trans hy
  have hzs (D : Finset ι) : E ((∏ i ∈ D, Z i)^2) ≤ 1 :=
    small_squares E hp Z hz D (square_factor E D T U (hf2 D))
  have hEZ (i : ι) : E (Z i) = E (Y i) := by
    dsimp only [Z]
    rw [hT,hY,map_sum,map_sum]
    exact Finset.sum_subset (Finset.filter_subset _ _) (fun j hj hj' =>
      hmean i j (lt_of_not_ge (fun h => hj' (Finset.mem_filter.mpr ⟨hj,h⟩))))
  have ht := telescope E hp Y Z S hε hbound htail hzs 1 (fun _ => by simp)
  have hprod : E (∏ i ∈ S, Z i) = ∏ i ∈ S, E (Z i) := expand_factor E S T U hf
  simpa only [one_mul,hprod,hEZ] using ht

#print axioms independence_error
#print axioms tail_energy
#print axioms expand_factor
#print axioms telescope

end OrdinaryLowDegree
