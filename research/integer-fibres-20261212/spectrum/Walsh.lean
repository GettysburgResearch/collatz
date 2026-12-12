import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Order.Field.Basic

/-!
Walsh block resampling, duality under composition, and interval
stretching in WALSH.md. All sums and coefficients are unnormalized.
-/
namespace OrbitWalsh
open Finset

variable {ι : Type*} [Fintype ι] [DecidableEq ι]
variable {K : Type*} [CommRing K]

def digit (x a : Bool) : K := if x && a then -1 else 1

def char (x a : ι → Bool) : K := ∏ i, digit (x i) (a i)

def coeff (f : (ι → Bool) → K) (a : ι → Bool) : K :=
  ∑ x, f x * char x a

def redraw (b x y : ι → Bool) (i : ι) : Bool :=
  if b i then y i else x i

def avoid (b a : ι → Bool) : K :=
  if ∀ i, (b i && a i) = false then 1 else 0

private theorem one_digit (x z b : Bool) :
    (∑ y : Bool, if (if b then y else x) = z then (1:K) else 0) =
    ∑ a : Bool, (if (b && a) = false then (1:K) else 0) *
        digit x a * digit z a := by
  cases x <;> cases z <;> cases b <;>
    simp [digit]; ring

theorem kernel (b x z : ι → Bool) :
    (∑ y, if redraw b x y = z then (1:K) else 0) =
    ∑ a, (avoid b a : K) * char x a * char z a := by
  have he := congrArg (fun h : ι → K => ∏ i, h i)
    (funext (fun i => one_digit (K:=K) (x i) (z i) (b i)))
  rw [Fintype.prod_sum, Fintype.prod_sum] at he
  simpa only [redraw, char, avoid, funext_iff, prod_mul_distrib,
    Fintype.prod_boole] using he

theorem projection (b x : ι → Bool) (g : (ι → Bool) → K) :
    ∑ y, g (redraw b x y) =
      ∑ a, (avoid b a : K) * char x a * coeff g a := by
  calc
    _ = ∑ y, ∑ z, (if redraw b x y = z then (1:K) else 0) * g z := by
      simp [ite_mul]
    _ = ∑ z, (∑ y, if redraw b x y = z then (1:K) else 0) * g z := by
      rw [sum_comm]
      simp only [sum_mul]
    _ = ∑ a, ∑ z, (avoid b a : K) * char x a * char z a * g z := by
      simp only [kernel, sum_mul]
      rw [sum_comm]
    _ = _ := by
      simp only [coeff, mul_sum]
      apply sum_congr rfl
      intro a _
      apply sum_congr rfl
      intro z _
      ring

/-- Take g equal to the conjugate of f for the squared spectrum.
Removing the empty character gives the centered version. -/
theorem covariance (b : ι → Bool) (f g : (ι → Bool) → K) :
    ∑ x, ∑ y, f x * g (redraw b x y) =
      ∑ a, (avoid b a : K) * coeff f a * coeff g a := by
  simp_rw [← mul_sum, projection, mul_sum]
  rw [sum_comm]
  simp only [coeff, mul_sum, sum_mul]
  apply sum_congr rfl
  intro a _
  rw [sum_comm]
  apply sum_congr rfl
  intro x _
  apply sum_congr rfl
  intro y _
  ring

section Reverse
variable {α β : Type*} [Fintype α] [Fintype β]

def comp {γ : Type*} [Fintype γ] (P Q : γ → γ → K) (i j : γ) :=
  ∑ k, P i k * Q k j

def Dual (R : α → β → K) (P : α → α → K) (Q : β → β → K) :=
  ∀ x y, ∑ u, P x u * R u y = ∑ v, Q y v * R x v

/-- In particular use R x y = 1_{x < y}. The dual chain
may lose mass. No Markov normalization is needed. -/
theorem reverse_order {R : α → β → K} {P Q : α → α → K}
    {P' Q' : β → β → K} (hp : Dual R P P') (hq : Dual R Q Q') :
    Dual R (comp P Q) (comp Q' P') := by
  intro x y
  simp only [comp, sum_mul, mul_assoc]
  rw [sum_comm, sum_comm (s:=univ) (t:=univ) (f:=fun a b => Q' y b * (P' b a * R x a))]
  simp_rw [← mul_sum, hq _ _, ← hp _ _, mul_sum]
  rw [sum_comm]
  apply sum_congr rfl
  intro i _
  apply sum_congr rfl
  intro j _
  ring
end Reverse

/-- The intersection test for a stretched interval and one block. -/
theorem stretch {R : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R]
    {z μ a b : R} (hp : 0 < μ) (hμ : μ ≤ 1) (hz : 0 ≤ z)
    (hab : a ≤ b) (hb : b ≤ 1) :
    (∃ t, a ≤ t ∧ t ≤ b ∧ z ≤ t ∧ t ≤ min 1 (z / μ)) ↔ μ*a ≤ z ∧ z ≤ b := by
  constructor
  · rintro ⟨t,ha,hb',ht,h⟩
    have h' : a ≤ z / μ := ha.trans (le_min_iff.mp h).2
    rw [le_div_iff₀ hp, mul_comm] at h'
    exact ⟨h', ht.trans hb'⟩
  · rintro ⟨h,hz'⟩
    have h' := max_le hab hz'
    refine ⟨max a z, le_max_left _ _, h', le_max_right _ _, le_min (h'.trans hb) ?_⟩
    apply max_le
    · rw [le_div_iff₀ hp, mul_comm]
      exact h
    · rw [le_div_iff₀ hp]
      exact (mul_le_mul_of_nonneg_left hμ hz).trans_eq (mul_one z)

#print axioms stretch
#print axioms kernel
#print axioms covariance
#print axioms reverse_order
end OrbitWalsh

namespace OrbitWalsh
open Finset
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
variable {K : Type*} [CommRing K]

def flip (b x : ι → Bool) (i : ι) := xor (b i) (x i)
def size (ι : Type*) [Fintype ι] (K : Type*) [CommRing K] : K := ∏ _ : ι, (2:K)

private theorem one_flip (x z b : Bool) :
    (∑ a : Bool, (digit b a : K) * digit x a * digit z a) =
      2 * (if xor b x = z then (1:K) else 0) := by
  cases x <;> cases z <;> cases b <;> simp [digit] <;> ring

theorem flip_kernel (b x z : ι → Bool) :
    ∑ a, (char b a : K) * char x a * char z a =
      size ι K * (if flip b x = z then 1 else 0) := by
  have he := congrArg (fun h : ι → K => ∏ i, h i)
    (funext (fun i => one_flip (K:=K) (x i) (z i) (b i)))
  rw [Fintype.prod_sum] at he
  simpa only [flip, char, size, funext_iff, prod_mul_distrib,
    Fintype.prod_boole] using he

theorem flip_covariance (b : ι → Bool) (f g : (ι → Bool) → K) :
    ∑ a, (char b a : K) * coeff f a * coeff g a =
      size ι K * ∑ x, f x * g (flip b x) := by
  calc
    _ = ∑ a, ∑ x, ∑ z, char b a * char x a * char z a * (f x * g z) := by
      apply sum_congr rfl
      intro a _
      simp only [coeff, mul_sum, sum_mul]
      rw [sum_comm]
      apply sum_congr rfl
      intro x _
      apply sum_congr rfl
      intro z _
      ring
    _ = ∑ x, ∑ z, (∑ a, char b a * char x a * char z a) * (f x * g z) := by
      rw [sum_comm]
      apply sum_congr rfl
      intro x _
      rw [sum_comm]
      simp only [sum_mul]
    _ = _ := by simp [flip_kernel, mul_ite, ite_mul, mul_sum]

theorem orthogonal (x z : ι → Bool) :
    ∑ a, (char x a : K) * char z a =
      size ι K * (if x = z then 1 else 0) := by
  have h := flip_kernel (K:=K) (fun _ => false) x z
  have hz : ∀ a : ι → Bool, (char (fun _ => false) a : K) = 1 := by
    simp [char, digit]
  have hf : flip (fun _ => false) x = x := by ext i; simp [flip]
  simpa only [hz, one_mul, hf] using h

theorem invert (f : (ι → Bool) → K) (z : ι → Bool) :
    ∑ a, coeff f a * char z a = size ι K * f z := by
  calc
    _ = ∑ x, f x * ∑ a, char x a * char z a := by
      simp only [coeff, sum_mul, mul_sum, mul_assoc]
      rw [sum_comm]
    _ = _ := by simp [orthogonal, mul_ite, mul_comm]

/-- Allow fair digits on s and force the rest to zero. -/
theorem masked_character (s b : ι → Bool) :
    ∑ y, (char (redraw s (fun _ => false) y) b : K) = size ι K * avoid s b := by
  have h (i : ι) :
      (∑ y : Bool, digit (if s i then y else false) (b i) : K) =
        2 * (if (s i && b i) = false then 1 else 0) := by
    cases hs : s i <;> cases hb : b i <;> simp [digit]
  have he := congrArg (fun g : ι → K => ∏ i, g i) (funext h)
  rw [Fintype.prod_sum] at he
  simpa only [redraw, char, size, avoid, prod_mul_distrib, Fintype.prod_boole] using he

#print axioms flip_covariance
#print axioms invert
#print axioms masked_character
end OrbitWalsh
