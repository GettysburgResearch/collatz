import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

open Finset Complex
open scoped ComplexConjugate

/-!
Chord counting for repeated differences in RATIONAL.md. The Fourier support
and the cyclotomic field argument in that note are separate written inputs.
-/
namespace ReturnChord

private theorem identity (u v : ℂ) (hu : normSq u = 1) (hv : normSq v = 1) :
    conj (u - v) * (u * v) = v - u := by
  rw [map_sub]
  calc
    _ = u * conj u * v - v * conj v * u := by ring
    _ = _ := by rw [Complex.mul_conj, Complex.mul_conj, hu, hv]; simp

/-- The two orientations of a fixed nonzero chord in the unit circle. -/
theorem chord (u v w z : ℂ)
    (hu : normSq u = 1) (hv : normSq v = 1)
    (hw : normSq w = 1) (hz : normSq z = 1)
    (hne : u ≠ v) (eq : u - v = w - z) :
    (w = u ∧ z = v) ∨ (w = -v ∧ z = -u) := by
  have h0 : conj (u-v) ≠ 0 := (map_ne_zero_iff _ (starRingEnd ℂ).injective).mpr
    (sub_ne_zero.mpr hne)
  have h1 : u*v = w*z := by
    apply mul_left_cancel₀ h0
    rw [identity u v hu hv, eq, identity w z hw hz]
    simpa only [neg_sub] using congrArg Neg.neg eq
  have h2 : (w-u)*(w+v) = 0 := by
    calc
      _ = w * (w-z-(u-v)) + (w*z-u*v) := by ring
      _ = 0 := by rw [eq, h1]; ring
  rcases mul_eq_zero.mp h2 with h|h
  · have e := sub_eq_zero.mp h
    exact Or.inl ⟨e, sub_right_inj.mp (by simpa [e] using eq.symm : u-z = u-v)⟩
  · have e := eq_neg_of_add_eq_zero_left h
    right
    refine ⟨e, ?_⟩
    rw [e] at eq
    calc
      z = (u-v-(-v-z))-u := by ring
      _ = -u := by rw [eq]; ring


/-- Each selected phase labels one prime-power coordinate. An equal-phase
coordinate costs at most the residue count, and any other costs at most two. -/
theorem multiplicity {J I : Type*} [DecidableEq J] [Fintype J]
    (R : J → Type*) [∀ j, Fintype (R j)] [∀ j, DecidableEq (R j)]
    (phase : J → I → ℂ) (encode : ∀ j, ℂ → R j)
    (unit : ∀ j i, normSq (phase j i) = 1)
    (inj : Function.Injective (fun i j => encode j (phase j i)))
    (x y : I) (S : Finset (I × I))
    (eq : ∀ p ∈ S, ∀ j, phase j x - phase j y = phase j p.1 - phase j p.2) :
    S.card ≤ ∏ j, if phase j x = phase j y then Fintype.card (R j) else 2 := by
  let T (j : J) : Finset (R j × R j) :=
    if phase j x = phase j y then
      univ.image (fun r : R j => (r,r))
    else
      {(encode j (phase j x), encode j (phase j y)),
       (encode j (-phase j y), encode j (-phase j x))}
  have ht (j : J) : (T j).card ≤
      if phase j x = phase j y then Fintype.card (R j) else 2 := by
    by_cases he : phase j x = phase j y
    · simp only [T, ite_eq_left he]
      exact (card_image_le).trans_eq card_univ
    · simp only [T, ite_eq_right he]
      exact (card_insert_le _ _).trans_eq (by rw [card_singleton])
  have inT (p : ↥S) (j : J) :
      (encode j (phase j p.val.1), encode j (phase j p.val.2)) ∈ T j := by
    have e := eq _ p.property j
    by_cases he : phase j x = phase j y
    · rw [he, sub_self] at e
      simp only [T, ite_eq_left he, sub_eq_zero.mp e.symm]
      exact mem_image.mpr ⟨_, mem_univ _, rfl⟩
    · simp only [T, ite_eq_right he]
      rcases chord _ _ _ _ (unit j x) (unit j y) (unit j _) (unit j _) he e with h|h
      · simp [h.1, h.2]
      · simp [h.1, h.2]
  let f (p : ↥S) (j : J) : ↥(T j) := ⟨_, inT p j⟩
  have hfinj : Function.Injective f := by
    intro p r e
    apply Subtype.ext
    apply Prod.ext
    · apply inj
      funext j
      exact congrArg (fun g : ∀ j, ↥(T j) => (g j).val.1) e
    · apply inj
      funext j
      exact congrArg (fun g : ∀ j, ↥(T j) => (g j).val.2) e
  have hcard := Fintype.card_le_of_injective f hfinj
  simp only [Fintype.card_pi, Fintype.card_coe] at hcard
  exact hcard.trans (Finset.prod_le_prod (fun j _ => ht j))

/-- Strict exponent margins, with the rate 3117/10000. -/
theorem margins :
    (208 : ℚ)/1000 < 10000/3117-3 ∧
    (193 : ℚ)/100 < 3-10000/(3*3117) ∧
    (5992 : ℚ)/10000 < 1-9*3117/70000 ∧
    (69 : ℚ)/1000 < 10000/(3*3117)-1 := by
  norm_num

#print axioms chord
#print axioms multiplicity
#print axioms margins

end ReturnChord
