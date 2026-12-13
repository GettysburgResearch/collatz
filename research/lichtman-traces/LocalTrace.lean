import Separation
import TraceEight
import Mathlib.FieldTheory.Finite.Trace
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.IntervalCases

/-!
Exact identification of the mod-seven test as an absolute trace,
and a finite independence theorem for arbitrary simple spectra.
-/

namespace TraceEight
open Finset
variable {K : Type*} [Field K] [CharP K 2]

theorem bit_formula (a : K) (ha : a^3 = a + 1) (n : ℕ) :
    a^n + (a^n)^2 + (a^n)^4 = (bit n : K) := by
  have ht : (2:K) = 0 := by simpa using CharP.cast_eq_zero K 2
  have h7 : a^7 = 1 := by
    linear_combination (a^4+a^2+a+1) * ha + (a^2+a) * ht
  have hn : a^n = a^(n%7) := by
    calc
      _ = a^(n%7 + 7*(n/7)) := by rw [Nat.mod_add_div]
      _ = _ := by rw [pow_add, pow_mul, h7, one_pow, mul_one]
  rw [hn]
  have hr : n%7 < 7 := Nat.mod_lt _ (by decide)
  unfold bit
  generalize n%7 = j at *
  interval_cases j
  · norm_num
    linear_combination (0) * ha + (1) * ht
  · norm_num
    linear_combination (a) * ha + (a^2 + a) * ht
  · norm_num
    linear_combination (a^5 + a^3 + a^2 + 2*a + 2) * ha + (2*a^2 + 2*a + 1) * ht
  · norm_num
    linear_combination (a^9 + a^7 + a^6 + a^5 + 2*a^4 + 3*a^3 + 3*a^2 + 5*a + 7) * ha + (4*a^2 + 6*a + 3) * ht
  · norm_num
    linear_combination (a^13 + a^11 + a^10 + a^9 + 2*a^8 + 2*a^7 + 3*a^6 + 5*a^5 + 5*a^4 + 8*a^3 + 10*a^2 + 14*a + 18) * ha + (12*a^2 + 16*a + 9) * ht
  · norm_num
    linear_combination (a^17 + a^15 + a^14 + a^13 + 2*a^12 + 2*a^11 + 3*a^10 + 4*a^9 + 5*a^8 + 8*a^7 + 9*a^6 + 13*a^5 + 17*a^4 + 22*a^3 + 31*a^2 + 39*a + 53) * ha + (35*a^2 + 46*a + 26) * ht
  · norm_num
    linear_combination (a^21 + a^19 + a^18 + a^17 + 2*a^16 + 2*a^15 + 3*a^14 + 4*a^13 + 5*a^12 + 7*a^11 + 9*a^10 + 13*a^9 + 16*a^8 + 22*a^7 + 29*a^6 + 38*a^5 + 51*a^4 + 68*a^3 + 89*a^2 + 119*a + 157) * ha + (104*a^2 + 138*a + 78) * ht

theorem bit_trace [Finite K] [Algebra (ZMod 2) K] (a : K) (ha : a^3 = a + 1)
    (hd : Module.finrank (ZMod 2) K = 3) (n : ℕ) :
    algebraMap (ZMod 2) K (Algebra.trace (ZMod 2) K (a^n)) = (bit n : K) := by
  rw [FiniteField.algebraMap_trace_eq_sum_pow, hd, Nat.card_eq_fintype_card, ZMod.card]
  simpa [sum_range_succ] using bit_formula a ha n

lemma zip (j : ℕ) : T (T (T (8*j+4))) = T (T (T (8*j+5))) := by
  unfold T
  split_ifs <;> omega

lemma pow8_inj {x y : K} (h : x^8 = y^8) : x = y := by
  have hh := sub_pow_char_pow (p:=2) x y 3
  have hz : (x-y)^8 = 0 := by rw [show 8 = 2^3 by decide, hh, sub_eq_zero]; exact h
  exact sub_eq_zero.mp (eq_zero_of_pow_eq_zero hz)

variable {ι : Type*} [Fintype ι]

/-- A d-term sum of pure powers matching on d prescribed pairs is constant. -/
theorem simple (a b : ι → K) (ha : Function.Injective a)
    (hn : ∀ i, a i ≠ 0) (J : ℕ)
    (hm : ∀ j < Fintype.card ι, (∑ i, b i * a i ^ (8*(J+j)+4)) =
            (∑ i, b i * a i ^ (8*(J+j)+5))) :
    ∀ i, a i ≠ 1 → b i = 0 := by
  classical
  intro d hd
  let x := fun i => a i ^ 8
  let p := fun i => b i * a i ^ (8*J+4) * (1-a i)
  let C := (univ.erase d).image x
  have hC : x d ∉ C := by
    intro h
    obtain ⟨i,hi,he⟩ := mem_image.mp h
    exact (mem_erase.mp hi).1 (ha (pow8_inj he))
  have hm' : ∀ j ≤ C.card, ∑ i, x i ^ j * p i = 0 := by
    intro j hj
    have hcard : C.card < Fintype.card ι :=
      lt_of_le_of_lt card_image_le (card_lt_card (erase_ssubset (mem_univ d)))
    have hz := sub_eq_zero.mpr (hm j (lt_of_le_of_lt hj hcard))
    rw [← sum_sub_distrib] at hz
    refine Eq.trans ?_ hz
    apply sum_congr rfl
    intro i _
    unfold x p
    ring
  have hpd : p d = 0 := by
    apply TraceSeparation.isolate d x C hC p _ hm'
    exact fun i hi hh => False.elim (hh (mem_image_of_mem x (mem_erase.mpr ⟨hi, mem_univ i⟩)))
  exact (mul_eq_zero.mp ((mul_eq_zero.mp hpd).resolve_right (sub_ne_zero.mpr (Ne.symm hd)))).resolve_right
    (pow_ne_zero _ (hn d))

theorem invariant_pairs (f : ℕ → K) (hf : ∀ x, 0 < x → f (T x) = f x)
    (a b : ι → K) (ha : Function.Injective a) (hn : ∀ i, a i ≠ 0) (J : ℕ)
    (hm : ∀ j < Fintype.card ι, ∀ r : ℕ, 4 ≤ r → r ≤ 5 →
             (∑ i, b i * a i ^ (8*(J+j)+r)) = f (8*(J+j)+r)) :
    ∀ i, a i ≠ 1 → b i = 0 := by
  apply simple a b ha hn J
  intro j hj
  rw [hm j hj 4 (by decide) (by decide), hm j hj 5 (by decide) (by decide)]
  have hh (x : ℕ) (h : 0 < x) : f x = f (T (T (T x))) := by
    rw [hf _ (positive (positive h)), hf _ (positive h), hf _ h]
  rw [hh (8*(J+j)+4) (by omega), hh (8*(J+j)+5) (by omega), zip]

#print axioms bit_trace
#print axioms invariant_pairs
end TraceEight
