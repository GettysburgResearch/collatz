import Std

/-!
Finite score arguments for DYNAMICS_SAMPLING.md.
Scores are integer-valued.  In the word application the initial
score is zero and every bit adds either 22 or -13.
The analytic trace inputs and counting estimates are separate.
-/

namespace DynamicsSampling

/-- Last date strictly below a level in a finite prefix. -/
theorem last_below (D : Nat → Int) (b : Int) (h0 : D 0 < b) (t : Nat) :
    ∃ k ≤ t, D k < b ∧ ∀ i, k < i → i ≤ t → b ≤ D i := by
  induction t with
  | zero => exact ⟨0, Nat.le_refl 0, h0, by omega⟩
  | succ t ih =>
    by_cases h : D (t+1) < b
    · exact ⟨t+1, Nat.le_refl _, h, by omega⟩
    obtain ⟨k,hk,hb,hl⟩ := ih
    refine ⟨k, by omega, hb, ?_⟩
    intro i hki hit
    by_cases hi : i ≤ t
    · exact hl i hki hi
    rw [show i = t+1 by omega]
    omega

/--
If a suffix ends at its weak minimum but the whole word ends positive,
some longer suffix is strict with terminal score at most 22.
-/
theorem strict_suffix (D : Nat → Int) (t n : Nat) (htn : t ≤ n)
    (start : D 0 = 0) (jump : ∀ i, i < n → D (i+1) ≤ D i + 22)
    (tail : ∀ i, t ≤ i → i ≤ n → D n ≤ D i) (pos : 0 < D n) :
    ∃ k < t, n - t < n - k ∧ (∀ i, k < i → i ≤ n → D k < D i) ∧
      1 ≤ D n - D k ∧ D n - D k ≤ 22 := by
  obtain ⟨k, hk, hb, hl⟩ := last_below D (D n) (by omega) n
  have hkt : k < t := by
    by_cases hn : k < t
    · exact hn
    have := tail k (by omega) hk
    omega
  have ha := hl (k+1) (by omega) (by omega)
  have hj := jump k (by omega)
  refine ⟨k, hkt, by omega, ?_, by omega, by omega⟩
  intro i hki hin
  have := hl i hki hin
  omega

/--
In forward order a nonpositive initial excursion followed by a
future maximum at a nonpositive total can never exceed its start.
-/
theorem terminal_splice (D : Nat → Int) (a b h : Nat)
    (initial : ∀ i, i ≤ a → D i ≤ 0)
    (maximum : ∀ i, a ≤ i → i ≤ h → D i ≤ D b)
    (nonpositive : D b ≤ 0) : ∀ i, i ≤ h → D i ≤ 0 := by
  intro i hi
  by_cases ha : i ≤ a
  · exact initial i ha
  exact Int.le_trans (maximum i (by omega) hi) nonpositive

/-- A long initial segment of the reversed low-score word is odd-rich. -/
theorem small_score_parity (r q : Nat) (hr : 22 ≤ r)
    (h : 22 * (r : Int) - 35 * (q : Int) < 22) : 3*r < 5*q := by
  omega

/-- Rational form of the multiplier saving for a strict word. -/
theorem strict_multiplier (t j : Nat) (h : 35*j < 22*t) :
    (3^j : Nat)^35 ≤ (3^22)^t ∧ (3^22 : Nat) < 2^35 := by
  constructor
  · rw [← Nat.pow_mul, ← Nat.pow_mul, Nat.mul_comm j]
    exact Nat.pow_le_pow_right (by decide) (by omega)
  · decide

#print axioms strict_suffix
#print axioms terminal_splice
#print axioms small_score_parity
#print axioms strict_multiplier

end DynamicsSampling
