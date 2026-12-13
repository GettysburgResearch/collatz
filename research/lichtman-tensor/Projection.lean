import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
Finite part of the projection step of README §2, AXES §2 and TAIL §2.
The kernel for the free variables is an autocorrelation. We avoid
Fourier analysis by displaying the two translates in a Gram form.
The arithmetic list theorem and the asymptotic entropy counts are
outside the scope of this file.
-/

namespace FoldedProjection

open Finset

variable {G I J : Type*} [AddCommGroup G] [Fintype G] [Fintype I] [Fintype J]

/-- Unnormalized autocorrelation on a finite abelian group. -/
def corr (k : G → ℝ) (t : G) : ℝ := ∑ z, k z * k (z+t)

/-- An indexed sum of translates. Repeated images under a are allowed. -/
def smooth (k : G → ℝ) (a : I → G) (w : I → ℝ) (z : G) : ℝ :=
  ∑ i, w i * k (z-a i)

/-- The two chosen groups of variables a and b enter with opposite
signs. The translate t can be fixed arbitrarily. -/
def count (k : G → ℝ) (a : I → G) (w : I → ℝ)
    (b : J → G) (v : J → ℝ) (t : G) : ℝ :=
  ∑ i, ∑ j, w i * v j * corr k (t + a i - b j)

theorem gram (k : G → ℝ) (a : I → G) (w : I → ℝ)
    (b : J → G) (v : J → ℝ) (t : G) :
    count k a w b v t = ∑ z, smooth k a w z * smooth k b v (z+t) := by
  unfold count smooth corr
  simp only [sum_mul, mul_sum]
  rw [sum_comm (s := (univ : Finset I))]
  rw [sum_comm (s := (univ : Finset G))]
  apply sum_congr rfl
  intro j _
  rw [sum_comm (s := (univ : Finset G))]
  apply sum_congr rfl
  intro i _
  apply Fintype.sum_equiv (Equiv.addRight (a i))
  intro z
  change _ = w i * k (z+a i-a i) * (v j * k (z+a i+t-b j))
  rw [add_sub_cancel_right, show z+a i+t-b j = z+(t+a i-b j) by abel]
  ring

theorem diagonal (k : G → ℝ) (a : I → G) (w : I → ℝ) (t : G) :
    count k a w a w 0 = ∑ z, smooth k a w (z+t) ^ 2 := by
  rw [gram]
  simp only [add_zero, ← sq]
  symm
  exact Equiv.sum_comp (Equiv.addRight t) (fun z => smooth k a w z ^ 2)

/-- Once squared, each factor has a signed copy of just one selected
group, the other group frozen at zero, and no translate. -/
theorem project (k : G → ℝ) (a : I → G) (w : I → ℝ)
    (b : J → G) (v : J → ℝ) (t : G) :
    count k a w b v t ^ 2 ≤ count k a w a w 0 * count k b v b v 0 := by
  rw [gram, diagonal k a w 0, diagonal k b v t]
  simp only [add_zero]
  exact sum_mul_sq_le_sq_mul_sq univ (smooth k a w) (fun z => smooth k b v (z+t))

/-- Unnormalized convolution. -/
def conv (f g : G → ℝ) (t : G) : ℝ := ∑ x, f x * g (t-x)

/-- Independent free variables may be padded and convolved in advance. -/
theorem corr_conv (f g : G → ℝ) (t : G) :
    corr (conv f g) t = conv (corr f) (corr g) t := by
  change (∑ z, smooth g id f z * smooth g id f (z+t)) = _
  rw [← gram]
  unfold count conv
  simp only [corr, sum_mul, id_eq]
  rw [sum_comm (s := (univ : Finset G)) (t := (univ : Finset G))
        (f := fun x i => f i * f (i+x) * ∑ z, g z * g (z+(t-x)))]
  apply sum_congr rfl
  intro i _
  symm
  apply Fintype.sum_equiv (Equiv.addLeft i)
  intro x
  change _ = f i * f (i+x) * ∑ z, g z * g (z+(t+i-(i+x)))
  rw [show t+i-(i+x) = t-x by abel]

/-- Even block envelopes give ordinary convolutions at a signed copy. -/
theorem corr_even (f : G → ℝ) (h : ∀ z, f (-z) = f z) (t : G) :
    corr f t = conv f f t := by
  unfold corr conv
  apply Fintype.sum_equiv (Equiv.neg G)
  intro z
  change _ = f (-z) * f (t- -z)
  rw [h, sub_neg_eq_add, add_comm t]

/-- The Cauchy split preserves the prescribed width exactly before
rounding the two parts at block ends. -/
theorem width (Z T r u t : ℝ) (h : t * (1+u) = 2*r) :
    (Z+t*T/2) + u*(t*T/2) = Z + r*T := by
  linarith only [congrArg (fun x => x*T) h]

end FoldedProjection
