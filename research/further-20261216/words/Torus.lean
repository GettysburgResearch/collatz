import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-!
Quantitative terminal contradictions for TORUS.md and DIAGONAL.md.
The variables are limiting weights. The assumptions permit singleton
primes of total normalized weight up to 1/1000. No geometric theorem
is assumed as a Lean axiom.
-/
namespace FourTorus

set_option maxHeartbeats 3000000

theorem contradictions
    (d δ e s₁ s₂ s₃ D J t₀ t₁₂ t₁₃ t₂₃ u₁ u₂ u₃ L₁ L₂ L₃ K M τ : ℝ)
    (hd : d = 3691/10000) (hδ : δ = 3*d-1) (he : e ≤ 1/1000)
    (hs₁ : 0 ≤ s₁) (hs₂ : 0 ≤ s₂) (hs₃ : 0 ≤ s₃)
    (hD : 0 ≤ D) (hJ : 0 ≤ J)
    (total : s₁+s₂+s₃+D+J ≤ δ+e)
    (ht₀ : 0 ≤ t₀) (ht₁₂ : 0 ≤ t₁₂)
    (hu₁ : 0 ≤ u₁) (hu₂ : 0 ≤ u₂) (hu₃ : 0 ≤ u₃)
    (hu₂' : u₂ ≤ J+e) (hu₃' : u₃ ≤ J+e)
    (hL₁ : L₁ = d-s₁-D+t₁₂+t₁₃+t₀+u₁)
    (hL₂ : L₂ = d-s₂-D+t₁₂+t₂₃+t₀+u₂)
    (hL₃ : L₃ = d-s₃-D+t₁₃+t₂₃+t₀+u₃)
    (hτ : 0 ≤ τ) (g12 : t₁₂+t₀ ≤ L₂-L₁+τ)
    (g23 : t₂₃+t₀ ≤ L₃-L₂+s₃)
    (hK : (1-d)*L₁ ≤ K)
    (abcR : K ≤ t₁₂+t₁₃+t₂₃+t₀+D+J+e)
    (abcQ : K+M ≤ d-s₃+t₁₂+t₀+J+e)
    (extra : K+(1-d)*L₂+M ≤ d+t₁₂+t₁₃+t₂₃+t₀+J+e)
    (casesM : L₁-s₃ ≤ K+M ∨ (d*(L₃-L₁) ≤ s₁ ∧ d*(L₃-L₂) ≤ s₂-τ)) :
    False := by
  subst δ
  subst d
  rcases casesM with h | ⟨h₁,h₂⟩
  · have q : t₁₃+u₁ ≤ s₁+D+J+e := by linarith only [h,abcQ,hL₁]
    have a : t₂₃ ≤ s₁+s₂+D+2*J+2*e := by
      linarith only [q, hu₃', hL₃,hL₂,g23,ht₀,ht₁₂,hu₁,hu₂]
    linarith only [h, extra,hL₁,hL₂,total,he,hs₁,hs₂,hs₃,hD,hJ,ht₀,ht₁₂,hu₁,hu₂,a]
  · have q : 2*t₁₂ ≤ s₁+τ+u₃-u₁ := by
      linarith only [g12,g23,hL₃,hL₁,ht₀]
    linarith only [q,h₁,h₂,g12,g23,hL₁,hL₂,hL₃,hK,abcR,hu₂',hu₁,hu₃,
      total,he,hs₁,hs₂,hs₃,hD,hJ,ht₀,hτ]

#print axioms contradictions
end FourTorus
