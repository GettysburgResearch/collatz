import Minimum
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.Linarith

/-!
Deterministic iteration from THIN_WIDTH §5.

K j is the grade left relative to a line of slope p, and D j
is the logarithm of displacement. The tested lengths m j can be
any positive integers on the active region.
The variable q j denotes the odd count on this chosen interval.
-/
namespace Horizon.ThinWidth
open EvenSquare Minimum

theorem obstruction {p u γ κ c k A B : ℝ} {D K q : ℕ → ℝ} {m : ℕ → ℕ}
    (hp : 0 < p) (hu : u < p) (hg : 0 ≤ γ) (hb : γ ≤ B) (hk : 0 < k)
    (hκ : 0 < κ) (hκ' : κ < 1)
    (hc : 0 < c) (hc' : c = A - u * B - γ * (p - u))
    (hcost : γ * κ * p < c * (1 - κ))
    (hK : K 0 = k) (hD : D 0 ≤ γ * k)
    (dpos : ∀ j, 0 ≤ D j)
    (klow : ∀ j, k - p * j ≤ K j)
    (mlow : ∀ j, κ * k ≤ K j → 0 < m j)
    (shift : ∀ j, K (j + m j) = K j - p * m j + q j)
    (growth : ∀ j, D (j + m j) ≤ D j - A * m j + B * q j) :
    ∃ j : ℕ, (p - u) * j ≤ k ∧ κ * k ≤ K j ∧ D j ≤ γ * K j ∧ u * m j < q j := by
  by_contra! contra
  have hκk : 0 < κ * k := mul_pos hκ hk
  have reach : ∀ n : ℕ, ∃ j : ℕ, n ≤ j ∧ K j + (p-u)*j ≤ k ∧
      κ*k ≤ K j ∧ D j + c*j ≤ γ * K j := by
    intro n
    induction n with
    | zero =>
      refine ⟨0, le_rfl, ?_, ?_, ?_⟩
      · simp [hK]
      · rw [hK]
        exact le_of_lt (by simpa using mul_lt_mul_of_pos_right hκ' hk)
      · simpa [hK] using hD
    | succ n ih =>
      obtain ⟨j,hj,hupper,hactive,hr⟩ := ih
      have hstep : 0 < m j := mlow j hactive
      have hsmall : q j ≤ u * m j :=
        contra j (by linarith) hactive (by linarith [mul_nonneg hc.le (Nat.cast_nonneg (α:=ℝ) j)])
      have hnew : D (j + m j) + c * (j + m j : ℕ) ≤ γ * K (j + m j) := by
        rw [Nat.cast_add, shift]
        have d := mul_nonneg (sub_nonneg.mpr hb) (sub_nonneg.mpr hsmall)
        have ce := congrArg (fun t : ℝ => t * m j) hc'
        linarith [growth j]
      refine ⟨j + m j, by omega, ?_, ?_, hnew⟩
      · rw [Nat.cast_add, shift]
        linarith
      · by_contra! hbad
        have h1 := klow (j + m j)
        have h2 := mul_le_mul_of_nonneg_left (le_of_lt hbad) hg
        have h3 : (1 - κ) * k < p * (j + m j : ℕ) := by linarith
        have h4 : c * (j + m j : ℕ) ≤ γ * (κ * k) := by
          linarith [dpos (j + m j)]
        linarith [mul_lt_mul_of_pos_left h3 hc, mul_le_mul_of_nonneg_left h4 hp.le,
            mul_lt_mul_of_pos_right hcost hk]
  obtain ⟨n, hn⟩ := exists_nat_gt (k / (p-u))
  obtain ⟨j, hj, hupp, hact, _⟩ := reach n
  have hdiv : k / (p-u) < j := lt_of_lt_of_le hn (by exact_mod_cast hj)
  have hgt := (div_lt_iff₀ (sub_pos.mpr hu)).mp hdiv
  linarith

/-- Substitution of the actual shortcut count in the grade equation. -/
theorem ordinary {p u γ κ c k A B : ℝ} (y : ℕ) (D : ℕ → ℝ) (m : ℕ → ℕ)
    (hp : 0 < p) (hu : u < p) (hg : 0 ≤ γ) (hb : γ ≤ B) (hk : 0 < k)
    (hκ : 0 < κ) (hκ' : κ < 1)
    (hc : 0 < c) (hc' : c = A - u * B - γ * (p - u))
    (hcost : γ * κ * p < c * (1 - κ))
    (hD : D 0 ≤ γ * k)
    (dpos : ∀ j, 0 ≤ D j)
    (mlow : ∀ j, κ * k ≤ k + odds y j - p * j → 0 < m j)
    (growth : ∀ j, D (j + m j) ≤ D j - A * m j + B * odds (state y j) (m j)) :
    ∃ j : ℕ, (p-u)*j ≤ k ∧ κ*k ≤ k + odds y j - p*j ∧
        D j ≤ γ * (k + odds y j - p*j) ∧ u * m j < odds (state y j) (m j) := by
  apply obstruction (K := fun j => k + odds y j - p*j)
    (q := fun j => (odds (state y j) (m j) : ℝ)) hp hu hg hb hk hκ hκ' hc hc' hcost
      _ hD dpos _ mlow _ growth
  · simp [odds]
  · intro j
    linarith [Nat.cast_nonneg (α:=ℝ) (odds y j)]
  · intro j
    rw [odds_add, Nat.cast_add, Nat.cast_add]
    ring

#print axioms ordinary

end Horizon.ThinWidth
