import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Int.ModEq
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Prod
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

/-!
Finite parts of HALF_ENTROPY.md. Letters in one row have already
been combined to give an affine update with integral offset.
-/
namespace Collatz.HalfEntropy

/-- Recover the upper coordinate at a join of two consecutive records.
Here R is the first odd multiplier and M the second binary denominator. -/
theorem join {R M f t a u A D : ℤ} (hR : 0 < R) (hc : R.gcd M = 1)
    (h : a + M * u = f + R * t)
    (hA : M * A ≡ f [ZMOD R]) (hD : M * D ≡ a [ZMOD R]) :
    ∃ k : ℤ, u = A - D + R * k := by
  have hu : f - a ≡ M * u [ZMOD R] := by
    rw [Int.modEq_iff_dvd]
    exact ⟨t, by linarith⟩
  have hv := (hA.sub hD).trans hu
  rw [← mul_sub] at hv
  have hw := Int.ModEq.cancel_left_div_gcd hR hv
  rw [hc, Nat.cast_one, Int.ediv_one, Int.modEq_iff_dvd] at hw
  obtain ⟨k,hk⟩ := hw
  exact ⟨k, by linarith⟩

/-- The next lower coordinate is an additive projection modulo the
next binary denominator. The second identity is the actual state. -/
theorem edge {M R R' M' a f' a' t' u A D k Y : ℤ}
    (hu : u = A - D + R * k) (hY : Y = a + M * u)
    (h : a' + M' * t' = f' + R' * u) :
    a' ≡ R' * A + (f' - R' * D) + R' * R * k [ZMOD M'] ∧
    Y = a - M * D + M * A + M * R * k := by
  subst u
  constructor
  · rw [Int.modEq_iff_dvd]
    exact ⟨t', by linarith only [h]⟩
  · rw [hY]
    ring

/-- The second projection has a short congruence lift, (8) and (9)
before the application of the Subspace Theorem. -/
theorem collision {M R R' M' f g a b F G D E z w : ℤ}
    (hf : M * f = R' * a + F) (hg : M * g = R' * b + G)
    (hz : M * D - a = R * z) (hw : M * E - b = R * w)
    (hc : f - R' * D ≡ g - R' * E [ZMOD M']) :
    ∃ p : ℤ, G - F = M * M' * p + R * R' * (w - z) := by
  obtain ⟨p,hp⟩ := Int.modEq_iff_dvd.mp hc
  refine ⟨p, ?_⟩
  linarith only [hf, hg, congrArg (fun t => R' * t) hz,
    congrArg (fun t => R' * t) hw, congrArg (fun t => M * t) hp]

/-- Two consecutive offsets determine the first state modulo the product
of the binary denominators when their odd multiplier product is a unit. -/
theorem two_records {M M' R R' x y z x' y' z' F G : ℤ}
    (hp : 0 < M * M') (hc : (M * M').gcd (R * R') = 1)
    (h₁ : M * y = R * x + F) (h₂ : M' * z = R' * y + G)
    (h₃ : M * y' = R * x' + F) (h₄ : M' * z' = R' * y' + G) :
    x ≡ x' [ZMOD M * M'] := by
  have h : R * R' * x ≡ R * R' * x' [ZMOD M * M'] := by
    rw [Int.modEq_iff_dvd]
    refine ⟨z' - z, ?_⟩
    linarith only [congrArg (fun t => R' * t) h₁, congrArg (fun t => M * t) h₂,
      congrArg (fun t => R' * t) h₃, congrArg (fun t => M * t) h₄]
  have h' := Int.ModEq.cancel_left_div_gcd hp h
  rwa [hc, Nat.cast_one, Int.ediv_one] at h'

/-- The finite counting step from (10) to (11), with repetitions allowed.
An index i represents an entire h-tuple from the selected dates. -/
theorem sumsets {ι : Type} (s : Finset ι) (h : ℕ) (hh : 0 < h)
    (Y a A D : ι → ℕ → ℤ) (M R c k : ℤ) (hR : 0 < R)
    (hrow : ∀ i ∈ s, ∀ t < h, Y i t = a i t - M * D i t + M * A i t + M * R * k)
    (hD : ∀ i ∈ s, ∀ t < h, D i t ≡ c * a i t [ZMOD R])
    (hb : ∀ i ∈ s, ∀ t < h, 0 ≤ D i t ∧ D i t < R) :
    (s.image fun i => ∑ t ∈ Finset.range h, Y i t).card ≤
      (s.image fun i => ∑ t ∈ Finset.range h, a i t).card *
      (s.image fun i => ∑ t ∈ Finset.range h, A i t).card * h := by
  let J := Finset.range h
  let α := fun i => ∑ t ∈ J, a i t
  let β := fun i => ∑ t ∈ J, A i t
  let γ := fun i => ∑ t ∈ J, D i t
  let z := fun i => ∑ t ∈ J, Y i t
  let P := (s.image α ×ˢ s.image β) ×ˢ Finset.range h
  let decode := fun p : (ℤ × ℤ) × ℕ =>
    p.1.1 - M * ((c * p.1.1) % R + R * (p.2 : ℤ)) +
      M * p.1.2 + (h : ℤ) * (M * R * k)
  have hin : s.image z ⊆ P.image decode := by
    intro v hv
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hv
    have hγ : γ i ≡ c * α i [ZMOD R] := by
      unfold γ α
      rw [Int.modEq_iff_dvd, Finset.mul_sum, ← Finset.sum_sub_distrib]
      apply Finset.dvd_sum
      intro t ht
      exact Int.modEq_iff_dvd.mp <| hD i hi t (Finset.mem_range.mp ht)
    have h₀ : 0 ≤ γ i := Finset.sum_nonneg fun t ht =>
      (hb i hi t (Finset.mem_range.mp ht)).1
    have h₁ : γ i < (h : ℤ) * R := by
      have hJ : J.Nonempty := ⟨0, Finset.mem_range.mpr hh⟩
      have ht : (∑ t ∈ J, D i t) < ∑ _t ∈ J, R :=
        Finset.sum_lt_sum_of_nonempty hJ fun t hu =>
          (hb i hi t (Finset.mem_range.mp hu)).2
      simpa only [J, γ, Finset.sum_const, Finset.card_range, nsmul_eq_mul] using ht
    let q := γ i / R
    have hq : 0 ≤ q := Int.ediv_nonneg h₀ hR.le
    have hq' : q.toNat < h := (Int.toNat_lt hq).mpr (Int.ediv_lt_of_lt_mul hR h₁)
    refine Finset.mem_image.mpr ⟨((α i, β i), q.toNat), ?_, ?_⟩
    · exact Finset.mem_product.mpr ⟨Finset.mem_product.mpr
        ⟨Finset.mem_image_of_mem α hi, Finset.mem_image_of_mem β hi⟩,
        Finset.mem_range.mpr hq'⟩
    · have hz : z i = α i - M * γ i + M * β i + (h : ℤ) * (M * R * k) := by
        unfold z α β γ
        rw [Finset.sum_congr (s₁ := J) rfl
          (fun t ht => hrow i hi t (Finset.mem_range.mp ht))]
        simp only [J, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum,
          Finset.sum_const, Finset.card_range, nsmul_eq_mul]
        ring
      have hr : (c * α i) % R = γ i % R := hγ.symm
      simp only [decode, Int.toNat_of_nonneg hq, hr, hz]
      rw [show γ i % R + R * q = γ i from Int.emod_add_mul_ediv _ _]
  have hc := (Finset.card_le_card hin).trans Finset.card_image_le
  simpa only [z, P, α, β, J, Finset.card_product, Finset.card_range] using hc

#print axioms join
#print axioms edge
#print axioms collision
#print axioms two_records
#print axioms sumsets

end Collatz.HalfEntropy
