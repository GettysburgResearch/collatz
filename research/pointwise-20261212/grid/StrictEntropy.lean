import Mathlib.Data.Finset.Max
import Mathlib.Data.Finset.Prod
import Mathlib.Data.Finset.Card
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! The finite selection and shortening estimates in STRICT_ENTROPY. -/
namespace Collatz.StrictEntropy
open Finset

/-- A second slope, lying strictly between 22/35 and log_3(2). -/
theorem slopes : 22 * 100 < 63 * 35 ∧ (3:ℕ)^63 < 2^100 := by decide

def Level (q : ℕ → ℕ) (l t : ℕ) : Prop :=
  63 * t ≤ 100 * q t + 100 * l ∧
  ∀ u, t < u → 100 * q u + 100 * l < 63 * u

/-- The final crossing has a linear time bound. -/
theorem select (q : ℕ → ℕ) (hs : ∀ u, 35 * q u ≤ 22 * u) (l : ℕ) :
    ∃ t, t ≤ 700 * l ∧ Level q l t := by
  let s := (range (700 * l + 1)).filter fun t => 63 * t ≤ 100 * q t + 100 * l
  have hn : s.Nonempty := by
    refine ⟨0, ?_⟩
    simp [s]
  let t := s.max' hn
  have ht : t ∈ s := s.max'_mem hn
  simp only [s, mem_filter, mem_range] at ht
  refine ⟨t, by omega, ht.2, ?_⟩
  intro u hu
  by_contra! hf
  have hsu := hs u
  have him : u ∈ s := by
    simp only [s, mem_filter, mem_range]
    omega
  exact hu.not_ge (s.le_max' u him)

/-- Positive score in every prefix after the selected date. -/
theorem after_select {q : ℕ → ℕ} {l t : ℕ} (h : Level q l t) {u : ℕ} (hu : t < u) :
    100 * q u + 63 * t < 100 * q t + 63 * u := by
  have := h.2 u hu
  have := h.1
  omega

theorem distinct_levels {q : ℕ → ℕ} (hq : Monotone q)
    {j l t : ℕ} (hj : Level q j t) (hl : Level q l t) : j = l := by
  have : q t ≤ q (t+1) := hq (Nat.le_succ t)
  have a := hj.1
  have b := hl.1
  have c := hj.2 (t+1) (by omega)
  have d := hl.2 (t+1) (by omega)
  omega

lemma date_sep {a b p : ℕ} (h : a < b) (_hp : 0 < p)
    (hm : a % p = b % p) : a + p ≤ b := by
  have za := Nat.mod_add_div a p
  have zb := Nat.mod_add_div b p
  have hdiv : a / p + 1 ≤ b / p := by
    by_contra! hn
    have := Nat.mul_le_mul_left p (show b / p ≤ a / p by omega)
    omega
  have := Nat.mul_le_mul_left p hdiv
  rw [Nat.mul_add, Nat.mul_one] at this
  omega

/-- Nonlong days of any one grade survive for fewer than p steps.
Thus grade plus one residue of the date suffices to encode them. -/
theorem many_grades (s : Finset ℕ) (q : ℕ → ℕ) {p : ℕ} (hp : 0 < p)
    (short : ∀ a ∈ s, ∀ b ∈ s, a + p ≤ b → q a < q b) :
    s.card ≤ (s.image q).card * p := by
  have h : s.card ≤ ((s.image q) ×ˢ (range p)).card := by
    apply card_le_card_of_injOn (fun i => (q i, i % p))
    · intro i hi
      exact mem_product.mpr ⟨mem_image_of_mem q hi, mem_range.mpr (Nat.mod_lt i hp)⟩
    · intro i hi j hj he
      simp only [Prod.mk.injEq] at he
      rcases lt_trichotomy i j with a | a | a
      · exact False.elim ((short i hi j hj (date_sep a hp he.2)).ne he.1)
      · exact a
      · exact False.elim ((short j hj i hi (date_sep a hp he.2.symm)).ne he.1.symm)
  simpa using h

/-- Long suffixes still satisfy the strict test after a short replacement. -/
theorem long_suffix {q u t m s : ℕ} (ht : 0 < t)
    (h : 100 * q ≤ 54 * t) (hm : 100 * m ≤ t)
    (hu : u ≤ q) (hs : t ≤ s + m) : 35 * u < 22 * s := by omega

/-- The mark of the even partner after dropping its first step
is shifted by at most one old slope. -/
theorem shorten {x v Y B A C z : ℝ} (hv : x ≤ v) (hv' : v ≤ x+1)
    (h : Y = B + A*x) (ha : 0 ≤ A) (hc : 1 ≤ C)
    (hit : B-C*A ≤ z ∧ z ≤ B+C*A) :
    (Y-(2*A)*(v/2))-C*(2*A) ≤ z ∧ z ≤ (Y-(2*A)*(v/2))+C*(2*A) := by
  have t := mul_le_mul_of_nonneg_left hv ha
  have u := mul_le_mul_of_nonneg_left hv' ha
  have w := mul_le_mul_of_nonneg_right hc ha
  constructor <;> linarith [hit.1, hit.2]

end Collatz.StrictEntropy
