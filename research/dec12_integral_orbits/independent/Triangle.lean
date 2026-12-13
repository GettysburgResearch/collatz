import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.RingTheory.Coprime.Basic
import Mathlib.Data.Int.ModEq

/-!
Finite algebra from TRIANGLE.md. The adelic Subspace Theorem,
entropy bounds and limiting arguments are used only in writing.
-/

namespace IntegralOrbits.Triangle

/-- In the collision equation, the dyadic factor from a fixed
middle word can be removed. Here P = P₀ * P₁. -/
theorem collision (P₀ P₁ H N Q d h k c v Δ : ℤ)
    (h0 : P₀ ≠ 0) (hc : IsCoprime P₀ (H*Q))
    (aff : (P₀*P₁)*c = H*v + P₀*Δ)
    (cc : c = H*d-N*h) (cv : v = (P₀*P₁)*d-Q*k) :
    ∃ j : ℤ, k = P₀*j ∧ H*Q*j-P₁*N*h = Δ := by
  rw [cc, cv] at aff
  have eq : H*Q*k = P₀ * (Δ+P₁*N*h) := by linarith only [aff]
  obtain ⟨j, hj⟩ := hc.dvd_of_dvd_mul_left (show P₀ ∣ H*Q*k from ⟨_, eq⟩)
  refine ⟨j, hj, mul_left_cancel₀ h0 ?_⟩
  rw [hj] at eq
  linarith only [eq]

/-- Reduction to one additive relation. The quotient j may be huge,
but varies over a short interval when Y does. -/
theorem wrap (Y b c Q N : ℤ) :
    (((Y+b)%N)-(b-c))%N = ((Y+c)%Q + Q*((Y+c)/Q))%N := by
  rw [Int.emod_add_mul_ediv]
  have he : Y+c = Y+b-(b-c) := by ring
  conv => rhs; rw [he]
  rw [Int.sub_emod, Int.emod_emod, ← Int.sub_emod]

/-- Arithmetic in the last step of the binary entropy argument.
The quantities satisfy d ≤ G + t, with t² ≤ 2J. -/
theorem gain {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (d G g J t : K) (hd : d ≤ 1) (hg : 0 ≤ g) (hG : g ≤ G)
    (hJ : t*t ≤ 2*J) (hb : d ≤ G+t) :
    2*g + (max (d-g) 0)^2 ≤ 2*(G+J) := by
  have hn : 0 ≤ J := by linarith only [hJ, mul_self_nonneg t]
  by_cases h : d ≤ g
  · rw [max_eq_right (sub_nonpos.mpr h)]
    linarith
  rw [max_eq_left (sub_nonneg.mpr (not_le.mp h).le)]
  by_cases h' : d ≤ G
  · have h1 : d-g ≤ 1 := by linarith
    have h2 := mul_le_mul_of_nonneg_left h1 (sub_nonneg.mpr (not_le.mp h).le)
    linarith only [h2,hn,hG,h']
  have h1 : 0 ≤ 2-2*d+G+g := by linarith
  have h2 := mul_nonneg h1 (sub_nonneg.mpr hG)
  have h3 := sub_nonneg.mpr (not_le.mp h').le
  have h4 : d-G ≤ t := by linarith
  have h5 := mul_self_le_mul_self h3 h4
  linarith only [hJ,h2,h5]

#print axioms collision
#print axioms wrap
#print axioms gain

end IntegralOrbits.Triangle
