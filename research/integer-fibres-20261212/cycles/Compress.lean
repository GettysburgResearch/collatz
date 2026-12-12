import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith

/-!
The two-norm compression lemma in COMPRESS.md.
Each pair representing a fixed sum has a different left and right endpoint.
The pairs may be coarsened to any bins. Nearby bin sums then carry enough
convolution mass, while the sum of squared weights is exactly conserved.
-/
namespace Boreal.Compress

open Finset
variable {X C E : Type} [Fintype X] [DecidableEq C]

noncomputable def weight (π : X → C) (a : X → ℝ) (c : C) : ℝ :=
  Real.sqrt (∑ x with π x = c, (a x)^2)

theorem conserve [Fintype C] (π : X → C) (a : X → ℝ) :
    (∑ c, (weight π a c)^2) = ∑ x, (a x)^2 := by
  unfold weight
  calc
    _ = ∑ c, ∑ x with π x = c, (a x)^2 := by
      apply sum_congr rfl
      intro c _
      exact Real.sq_sqrt (sum_nonneg fun _ _ => sq_nonneg _)
    _ = _ := sum_fiberwise univ π (fun x => (a x)^2)

lemma projection (π : X → C) (a : X → ℝ) (l : E → X) (hl : Function.Injective l)
    (s : Finset E) (c : C) (h : ∀ z ∈ s, π (l z) = c) :
    (∑ z ∈ s, (a (l z))^2) ≤ ∑ x with π x = c, (a x)^2 := by
  classical
  have h' : s.image l ⊆ univ.filter fun x => π x = c := by
    intro x hx
    obtain ⟨z, hz, rfl⟩ := mem_image.mp hx
    exact mem_filter.mpr ⟨mem_univ _, h z hz⟩
  have h'' := sum_le_sum_of_subset_of_nonneg (f := fun x => (a x)^2) h'
    (fun _ _ _ => sq_nonneg _)
  rwa [sum_image hl.injOn] at h''

theorem compress (π : X → C) (a : X → ℝ) (ha : ∀ x, 0 ≤ a x)
    (l r : E → X) (hl : Function.Injective l) (hr : Function.Injective r)
    (s : Finset E) (good : Finset (C × C))
    (h : ∀ z ∈ s, (π (l z), π (r z)) ∈ good) :
    (∑ z ∈ s, a (l z) * a (r z)) ≤
        ∑ c ∈ good, weight π a c.1 * weight π a c.2 := by
  let key : E → C × C := fun z => (π (l z), π (r z))
  rw [← sum_fiberwise_of_maps_to (g := key) h]
  apply sum_le_sum
  intro c _
  let u := s.filter fun z => key z = c
  have hp : ∀ z ∈ u, π (l z) = c.1 := fun _ hz =>
    congrArg Prod.fst (mem_filter.mp hz).2
  have hq : ∀ z ∈ u, π (r z) = c.2 := fun _ hz =>
    congrArg Prod.snd (mem_filter.mp hz).2
  have nn : 0 ≤ ∑ x with π x = c.1, (a x)^2 :=
    sum_nonneg fun _ _ => sq_nonneg _
  have mm : 0 ≤ ∑ x with π x = c.2, (a x)^2 :=
    sum_nonneg fun _ _ => sq_nonneg _
  unfold weight
  rw [← Real.sqrt_mul nn, Real.le_sqrt
        (sum_nonneg fun _ _ => mul_nonneg (ha _) (ha _)) (mul_nonneg nn mm)]
  exact (sum_mul_sq_le_sq_mul_sq u (fun z => a (l z)) (fun z => a (r z))).trans
    (mul_le_mul (projection π a l hl u c.1 hp) (projection π a r hr u c.2 hq)
       (sum_nonneg fun _ _ => sq_nonneg _) nn)

theorem logBounds : (2:Nat)^15849 < 3^10000 ∧ (3:Nat)^10000 < 2^15850 := by
  decide +kernel

-- Upper bounds after multiplying the exponents by 2.52.
theorem rates (g : ℝ) (_lo : 1.5849 ≤ g) (hi : g ≤ 1.5850) :
    2.52 * ((2*g - 3)*(1.5 - 0.75*g) + (2-g)*(g-1)) < 0.471 * g ∧
    2.52 * ((2*g - 3)*(3.5 - 1.5*g) + (2-g)*(2*g-4/3)) < 1.517 * g := by
  have sq : 0 ≤ (g-1.5849)^2 := sq_nonneg _
  constructor <;> linarith

#print axioms conserve
#print axioms compress
#print axioms logBounds
#print axioms rates

end Boreal.Compress
