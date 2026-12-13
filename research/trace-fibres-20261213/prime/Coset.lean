import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.Group.Equiv.Defs
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Basic
import Mathlib.Tactic.Ring

/-! The cross-row Fourier identity (3) and exact phase cancellation in
COSETS. Use unnormalized sums. W is a function of the high and low
coefficient blocks, with the leading coefficient omitted from both. -/

namespace PrimeCoset

variable {H V R : Type*} [AddCommGroup H] [Fintype H]
  [AddCommGroup V] [Fintype V] [CommRing R]

theorem cross (a b χ : V → R) (hχ : ∀ x y, χ (x + y) = χ x * χ y) :
    (∑ z, χ (-z) * ∑ g, a g * b (g+z)) =
    (∑ g, a g * χ g) * (∑ v, b v * χ (-v)) := by
  conv_lhs => simp only [Finset.mul_sum]
  rw [Finset.sum_comm, Finset.sum_mul]
  refine Finset.sum_congr rfl ?_
  intro g _
  rw [Finset.mul_sum]
  refine Fintype.sum_equiv (Equiv.addLeft g) _ _ ?_
  intro z
  change χ (-z) * (a g * b (g + z)) = a g * χ g * (b (g+z) * χ (-(g+z)))
  have h : χ (-z) = χ g * χ (-(g+z)) := by rw [← hχ]; simp
  rw [h]
  ring

theorem coefficient (W : H → V → R) (f : H → R) (D : H) (χ : V → R)
    (hχ : ∀ x y, χ (x + y) = χ x * χ y) :
    (∑ z, χ (-z) * ∑ h, f h * ∑ g, W h g * W (h+D) (g+z)) =
    ∑ h, f h * ((∑ g, W h g * χ g) * (∑ v, W (h+D) v * χ (-v))) := by
  conv_lhs => simp only [Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl ?_
  intro h _
  rw [← cross _ _ χ hχ]
  simp only [Finset.mul_sum]
  refine Finset.sum_congr rfl fun z _ => Finset.sum_congr rfl fun g _ => ?_
  ring

theorem subtractPhase (f A B ψ : H → R) (D : H) (c : R)
    (hψ : ∀ x y, ψ (x+y) = ψ x * ψ y) (hf : ∑ h, f h = 0) :
    (∑ h, f h * (A h * B (h+D))) =
    ∑ h, f h * ((A h - ψ (-h) * c) * B (h+D) +
         ψ (-h) * c * (B (h+D) - ψ (h+D) * c)) := by
  calc
    _ = (∑ h, f h * (A h * B (h+D))) - (∑ h, f h) * (ψ D * c^2) := by
      rw [hf, zero_mul, sub_zero]
    _ = _ := by
      rw [Finset.sum_mul, ← Finset.sum_sub_distrib]
      refine Finset.sum_congr rfl ?_
      intro h _
      have hD : ψ D = ψ (-h) * ψ (h+D) := by rw [← hψ]; simp
      rw [hD]
      ring

#print axioms coefficient
#print axioms subtractPhase
end PrimeCoset
