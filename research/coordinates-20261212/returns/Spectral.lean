import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

open Finset Complex
open scoped ComplexConjugate

/-!
A finite Fourier bound for difference histograms. SPECTRAL.md builds the
Hamming test vectors, applies the inequality and checks the asymptotics.
-/

namespace ReturnSpectrum

variable {V W I : Type*} [Fintype V] [Fintype I]

def transform (χ : V → W → ℂ) (v : V → ℝ) (s : W) :=
  ∑ a, (v a : ℂ) * χ a s

def pairing (χ : V → W → ℂ) (a b : V) (s : W) :=
  (χ a s * conj (χ b s)).re

private theorem realPart_sum (f : I → ℂ) :
    (∑ i, f i).re = ∑ i, (f i).re :=
  map_sum Complex.reAddGroupHom f univ

theorem expansion (χ : V → W → ℂ) (v h : V → ℝ) (Δ : I → W) :
    ∑ i, (transform χ h (Δ i) * conj (transform χ v (Δ i))).re =
    ∑ a, ∑ b, h a * v b * ∑ i, pairing χ a b (Δ i) := by
  unfold transform pairing
  simp only [map_sum, map_mul, conj_ofReal, Finset.sum_mul, Finset.mul_sum, realPart_sum]
  conv_rhs => rw [sum_comm]
  rw [sum_comm]
  apply sum_congr rfl
  intro a _
  rw [sum_comm]
  apply sum_congr rfl
  intro b _
  apply sum_congr rfl
  intro i _
  simp only [Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im]
  ring

theorem parseval [Fintype W] [DecidableEq V] (χ : V → W → ℂ) (v : V → ℝ)
    (orth : ∀ a b, ∑ s, pairing χ a b s = if a = b then (Fintype.card W : ℝ) else 0) :
    ∑ s, Complex.normSq (transform χ v s) = (Fintype.card W : ℝ) * ∑ a, (v a)^2 := by
  have h := expansion χ v v (fun s : W => s)
  simp only [Complex.mul_conj, ofReal_re, orth, mul_ite, mul_zero, Fintype.sum_ite_eq] at h
  rw [h, mul_sum]
  exact sum_congr rfl (fun _ _ => by ring)

theorem lower [DecidableEq V] (χ : V → W → ℂ) (v h : V → ℝ) (Δ : I → W)
    (hv : ∀ a, 0 ≤ v a) (hh : ∀ a, 0 ≤ h a)
    (pos : ∀ a b, 0 ≤ ∑ i, pairing χ a b (Δ i))
    (diag : ∀ a, ∑ i, pairing χ a a (Δ i) = (Fintype.card I : ℝ))
    (d : W → ℝ) (D : ℝ)
    (op : ∀ s, transform χ h s = (↑(D - d s) : ℂ) * transform χ v s) :
    (Fintype.card I : ℝ) * ∑ a, h a * v a ≤
    ∑ i, (D - d (Δ i)) * Complex.normSq (transform χ v (Δ i)) := by
  have hu := expansion χ v h Δ
  simp only [op, mul_assoc, Complex.mul_conj, ← Complex.ofReal_mul, ofReal_re] at hu
  rw [hu, mul_sum]
  apply sum_le_sum
  intro a _
  have e := single_le_sum (s := univ)
    (f := fun b => h a * v b * ∑ i, pairing χ a b (Δ i))
    (fun b _ => mul_nonneg (mul_nonneg (hh a) (hv b)) (pos a b)) (mem_univ a)
  rw [diag] at e
  rw [mul_comm (Fintype.card I : ℝ)]
  simpa only [mul_assoc] using e


def Hist [DecidableEq W] (Δ : I → W) (s : W) : ℝ :=
  ((univ.filter fun i => Δ i = s).card : ℝ)

theorem histogram [Fintype W] [DecidableEq W] (Δ : I → W) (F : W → ℝ) :
    ∑ i, F (Δ i) = ∑ s, Hist Δ s * F s := by
  rw [← Finset.sum_fiberwise univ Δ (fun i => F (Δ i))]
  apply sum_congr rfl
  intro s _
  calc
    _ = ∑ _i ∈ (univ.filter fun i => Δ i = s), F s :=
      sum_congr rfl fun i hi => congrArg F (mem_filter.mp hi).2
    _ = _ := by simp [Hist]

theorem upper [Fintype W] [DecidableEq W] (Δ : I → W) (o : W) (d : W → ℝ)
    (D M B : ℝ) (F : W → ℝ)
    (hD : 0 ≤ D) (hM : 0 ≤ M) (hB : 0 ≤ B)
    (hd : ∀ s, 0 ≤ d s) (hf : ∀ s, 0 ≤ F s)
    (mass : ∀ s, d s ≤ D → Hist Δ s ≤ B + if s = o then M else 0) :
    ∑ i, (D - d (Δ i)) * F (Δ i) ≤
       D * (B * ∑ s, F s) + D * M * F o := by
  rw [histogram Δ (fun s => (D - d s) * F s)]
  have step : ∀ s, Hist Δ s * ((D - d s) * F s) ≤
      D * (B * F s) + (if o = s then D * M * F s else 0) := by
    intro s
    by_cases h : d s ≤ D
    · calc
        _ ≤ (B + if s = o then M else 0) * (D * F s) :=
          mul_le_mul (mass s h) (mul_le_mul_of_nonneg_right (sub_le_self D (hd s)) (hf s))
            (mul_nonneg (sub_nonneg.mpr h) (hf s)) (by split <;> positivity)
        _ = _ := by by_cases e : s = o <;> simp [e, Ne.symm] <;> ring
    · have hmass : 0 ≤ Hist Δ s := by unfold Hist; positivity
      have ha := mul_nonpos_of_nonneg_of_nonpos hmass
        (mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr (le_of_not_ge h)) (hf s))
      apply ha.trans
      have hs := hf s
      split <;> positivity
  have hsum := Finset.sum_le_sum (s := univ) (fun s _ => step s)
  simpa only [sum_add_distrib, Fintype.sum_ite_eq, ← Finset.mul_sum] using hsum

theorem support [DecidableEq V] (χ : V → W → ℂ) (v : V → ℝ) (o : W)
    (one : ∀ a, χ a o = 1) (S : Finset V) (hs : ∀ a, a ∉ S → v a = 0) :
    Complex.normSq (transform χ v o) ≤ (S.card : ℝ) * ∑ a, (v a)^2 := by
  have h1 : ∑ a, v a = ∑ a ∈ S, v a :=
    (sum_subset (subset_univ S) (fun a _ ha => hs a ha)).symm
  have h2 : ∑ a, (v a)^2 = ∑ a ∈ S, (v a)^2 :=
    (sum_subset (subset_univ S) (fun a _ ha => by simp [hs a ha])).symm
  have ht : transform χ v o = ((∑ a, v a : ℝ) : ℂ) := by
    simp [transform, one, ofReal_sum]
  rw [ht, normSq_ofReal, h1, h2]
  simpa only [one_mul, one_pow, sum_const, nsmul_eq_mul, mul_one, ← sq] using
    Finset.sum_mul_sq_le_sq_mul_sq S (fun _ => (1 : ℝ)) v


omit [Fintype V] in
theorem gram_pos (χ : V → W → ℂ) (Δ : I × I → W) (phase : V → I → ℂ)
    (diff : ∀ a i j, χ a (Δ (i,j)) = phase a i * conj (phase a j)) (a b : V) :
    0 ≤ ∑ p, pairing χ a b (Δ p) := by
  let z := fun i => phase a i * conj (phase b i)
  have h : ∀ i j, pairing χ a b (Δ (i,j)) = (z i * conj (z j)).re := by
    intro i j
    unfold pairing z
    simp only [diff, map_mul, starRingEnd_self_apply]
    ring_nf
  rw [Fintype.sum_prod_type]
  simp only [h, ← realPart_sum, ← Finset.mul_sum, ← Finset.sum_mul, ← map_sum,
      Complex.mul_conj, ofReal_re]
  exact Complex.normSq_nonneg _

/-- Finite test with any Fourier transform obeying the stated character identities. -/
theorem spectral [Fintype W] [DecidableEq W] [DecidableEq V]
    (χ : V → W → ℂ) (Δ : I × I → W) (phase : V → I → ℂ) (o : W)
    (one : ∀ a, χ a o = 1)
    (orth : ∀ a b, ∑ s, pairing χ a b s = if a = b then (Fintype.card W : ℝ) else 0)
    (diff : ∀ a i j, χ a (Δ (i,j)) = phase a i * conj (phase a j))
    (unit : ∀ a s, Complex.normSq (χ a s) = 1)
    (v h : V → ℝ) (S : Finset V) (hs : ∀ a, a ∉ S → v a = 0)
    (hv : ∀ a, 0 ≤ v a) (hh : ∀ a, 0 ≤ h a) (nz : 0 < ∑ a, (v a)^2)
    (d : W → ℝ) (D ε B : ℝ) (hd : ∀ s, 0 ≤ d s) (hD : 0 ≤ D) (hB : 0 ≤ B)
    (op : ∀ s, transform χ h s = (↑(D - d s) : ℂ) * transform χ v s)
    (margin : ε * ∑ a, (v a)^2 ≤ ∑ a, h a * v a)
    (mass : ∀ s, d s ≤ D →
       Hist Δ s ≤ B + if s = o then (Fintype.card I : ℝ) else 0) :
    (Fintype.card I : ℝ)^2 * ε ≤
       D * (B * (Fintype.card W : ℝ) + (Fintype.card I : ℝ) * S.card) := by
  have diag : ∀ a, ∑ i, pairing χ a a (Δ i) = (Fintype.card (I × I) : ℝ) := by
    intro a
    simp [pairing, Complex.mul_conj, unit]
  have lo := lower χ v h Δ hv hh (gram_pos χ Δ phase diff) diag d D op
  have up := upper Δ o d D (Fintype.card I : ℝ) B
    (fun s => Complex.normSq (transform χ v s)) hD (by positivity) hB hd
    (fun _ => normSq_nonneg _) mass
  have h1 := (mul_le_mul_of_nonneg_left margin (by positivity :
    0 ≤ (Fintype.card (I × I) : ℝ))).trans (lo.trans up)
  rw [parseval χ v orth, Fintype.card_prod, Nat.cast_mul] at h1
  have h2 := mul_le_mul_of_nonneg_left (support χ v o one S hs)
    (by positivity : 0 ≤ D * (Fintype.card I : ℝ))
  apply (mul_le_mul_iff_left₀ nz).mp
  linarith

set_option exponentiation.threshold 200000 in
theorem constants :
    2^158496 < 3^100000 ∧ 3^100000 < 2^158497 ∧
    (30^30)^100 < 2^633 * (29^29)^100 ∧
    (15^15 * 2^4)^1000 < 2^16551 * (4^4 * 11^11)^1000 ∧
    (5385:ℕ)^2 < 29*1000^2 ∧
    (938065:ℕ)^2 < 88*100000^2 ∧
    (2*158497-300000)*2110 + (200000-158496)*11034 < 3117*158496 ∧
    (2*158497-300000)*132050*100000 + (200000-158496)*116086*158497 <
      3117*2*158496*10*100000 := by
  decide +kernel

#print axioms spectral
#print axioms constants

end ReturnSpectrum
