import Std

namespace OpenHorizon.PartnerCone

/-- The synchronized inverse edge with reference factor 'reference' and
competing factor 'competitor', both powers of two in the application. -/
structure Edge (reference competitor slope offset nextSlope nextOffset : Nat) : Prop where
  scale : reference * nextSlope = competitor * slope
  affine : 3 * nextOffset + 1 = competitor * offset + nextSlope

/-- One exact denominator-cleared bound for the affine intercept. -/
theorem transferBound
    {reference competitor slope offset nextSlope nextOffset p q : Nat}
    (e : Edge reference competitor slope offset nextSlope nextOffset)
    (h : q * offset ≤ p * slope) :
    (3 * q) * nextOffset ≤ (reference * p + q) * nextSlope := by
  have hab := congrArg (fun z => q * z) e.affine
  have hmul := Nat.mul_le_mul_left competitor h
  have hscale := congrArg (fun z => p * z) e.scale
  simp only [Nat.mul_add, Nat.add_mul, Nat.mul_one] at hab ⊢
  simp only [Nat.mul_comm, Nat.mul_left_comm] at hab hmul hscale ⊢
  omega

theorem singleOne {k u c u' c' : Nat} (e : Edge 2 k u c u' c')
    (h : c ≤ 2 * u) : 3 * c' ≤ 5 * u' := by
  have hs : 1 * c ≤ 2 * u := by simpa using h
  simpa using transferBound e hs

theorem reversedTwoOneOne {k₁ k₂ k₃ u₀ u₁ u₂ u₃ c₀ c₁ c₂ c₃ : Nat}
    (e₁ : Edge 4 k₁ u₀ c₀ u₁ c₁)
    (e₂ : Edge 2 k₂ u₁ c₁ u₂ c₂)
    (e₃ : Edge 2 k₃ u₂ c₂ u₃ c₃)
    (h : c₀ ≤ 2 * u₀) : 9 * c₃ ≤ 17 * u₃ ∧ c₃ ≤ 2 * u₃ := by
  have h₀ : 1 * c₀ ≤ 2 * u₀ := by simpa using h
  have h₁ := transferBound e₁ h₀
  have h₁' : c₁ ≤ 3 * u₁ := by omega
  have h₂ := transferBound (p := 3) (q := 1) e₂ (by simpa using h₁')
  have h₂' : 3 * c₂ ≤ 7 * u₂ := by omega
  have h₃ := transferBound e₃ h₂'
  omega

/-- A nontrivial synchronized state of slope two can touch slope one
during the block only with intercept two; it cannot then retain slope one. -/
theorem temporaryTie {c c' : Nat} (h : c ≤ 4) (odd : c % 2 = 1)
    (e : Edge 4 2 2 c 1 c') :
    c = 3 ∧ c' = 2 ∧ ∀ z, ¬ Edge 2 2 1 c' 1 z := by
  have ha := e.affine
  constructor
  · omega
  constructor
  · omega
  intro z bad
  have hb := bad.affine
  omega

#print axioms OpenHorizon.PartnerCone.transferBound
#print axioms OpenHorizon.PartnerCone.singleOne
#print axioms OpenHorizon.PartnerCone.reversedTwoOneOne
#print axioms OpenHorizon.PartnerCone.temporaryTie

end OpenHorizon.PartnerCone
