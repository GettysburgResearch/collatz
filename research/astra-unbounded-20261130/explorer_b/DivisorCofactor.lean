import Std

namespace DivisorCofactor

theorem sharedCofactors (r s₁ u₁ s₂ u₂ : Nat) (hs₁ : 0 < s₁) (hu₁ : 0 < u₁)
    (hs₂ : 0 < s₂) (hu₂ : 0 < u₂) :
    let n := r * (s₁ * u₁) * (s₂ * u₂)
    n / (s₁ * u₁) = r * (s₂ * u₂) ∧ n / (s₂ * u₂) = r * (s₁ * u₁) := by
  dsimp
  constructor
  · rw [Nat.mul_right_comm]
    exact Nat.mul_div_cancel _ (Nat.mul_pos hs₁ hu₁)
  · exact Nat.mul_div_cancel _ (Nat.mul_pos hs₂ hu₂)

/-- Rational gain identities after clearing the two physical denominators. -/
theorem terminalGain (p q n y b : Nat) (hprod : n = p * q)
    (a₁ a₂ c₁ c₂ : Nat)
    (hn : y * a₁ = n * a₂) (hq : b * c₁ = q * c₂) :
    y * a₁ * c₂ = p * b * c₁ * a₂ := by
  rw [hn, hprod]
  calc p * q * a₂ * c₂ = p * (q * c₂) * a₂ := by ac_rfl
       _ = p * (b * c₁) * a₂ := by rw [hq]
       _ = p * b * c₁ * a₂ := by ac_rfl

theorem firstHalvingWindow (p x : Nat) (hbefore : 2 * p ≤ x) (hafter : x / 2 < 2 * p) :
    p ≤ x / 2 ∧ x / 2 < 2 * p := by omega

theorem alignedMinimum (m a b : Nat) (ha : 0 < a) (hb : 0 < b)
    (hm : 0 < m) (hgain : 3 * (m * (a * b)) < 4 * (a * b)) : m = 1 := by
  have hpos := Nat.mul_pos ha hb
  have hl : (3 * m) * (a * b) < 4 * (a * b) := by simpa [Nat.mul_assoc] using hgain
  have hsmall : 3 * m < 4 := Nat.lt_of_mul_lt_mul_right hl
  omega

#print axioms sharedCofactors
#print axioms terminalGain
#print axioms firstHalvingWindow
#print axioms alignedMinimum
end DivisorCofactor
