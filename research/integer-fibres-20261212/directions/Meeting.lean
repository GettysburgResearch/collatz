import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-! Integer decoder and character separation for MEETINGS.md. -/

namespace Collatz.Meeting

/-- Integer update across a letter, after supplying the multipliers of the two
    branches and the common reduced factor in equation (6). -/
theorem update (x y x' y' i j u v u' v' d a b : ℤ)
    (hf : 2*x' = a*x + i) (hg : 2*y' = b*y + j)
    (hu : u'*a = d*u) (hv : v'*b = d*v) :
    2*(u'*x' - v'*y') = d*(u*x - v*y) + u'*i - v'*j := by
  calc
    _ = u'*(2*x') - v'*(2*y') := by ring
    _ = (u'*a)*x - (v'*b)*y + u'*i - v'*j := by rw [hf,hg]; ring
    _ = _ := by rw [hu,hv]; ring

/-- Common word with binary factor M, ternary factor Q and carry c. -/
theorem common (M Q u v x y x' y' c : ℤ)
    (hf : M*x' = Q*x + c) (hg : M*y' = Q*y + c) :
    M*(u*x'-v*y') = Q*(u*x-v*y)+(u-v)*c := by
  calc
    _ = u*(M*x')-v*(M*y') := by ring
    _ = _ := by rw [hf,hg]; ring

/-- For a known final remainder, (start remainder, carry) alternatives
    belong to one lattice line. Divide the ternary factor and coefficient
    difference by their common power of three and supply a Bézout pair. -/
theorem decoder (E F c d w g q a r s : ℤ) (hg : g ≠ 0)
    (hbez : q*r+a*s = 1)
    (h : w = (g*q)*E+(g*a)*c) (h' : w = (g*q)*F+(g*a)*d) :
    ∃ k : ℤ, E-F = a*k ∧ c-d = -q*k := by
  have ht : q*(E-F)+a*(c-d) = 0 := by
    apply mul_left_cancel₀ hg
    linarith only [h,h']
  refine ⟨s*(E-F)-r*(c-d), ?_, ?_⟩
  · linarith only [congrArg (fun z : ℤ => z*(E-F)) hbez,
      congrArg (fun z : ℤ => r*z) ht]
  · linarith only [congrArg (fun z : ℤ => z*(c-d)) hbez,
      congrArg (fun z : ℤ => s*z) ht]

/-- If the two directions span modulo M then a character annihilating
    them both vanishes modulo M. Supply a Bézout pair for the determinant. -/
theorem character (M x y u v a b r s : ℤ)
    (hbez : (x*v-y*u)*r + M*s = 1)
    (h : M ∣ a*x+b*y) (h' : M ∣ a*u+b*v) :
    M ∣ a ∧ M ∣ b := by
  obtain ⟨c,hc⟩ := h
  obtain ⟨d,hd⟩ := h'
  constructor
  · refine ⟨(v*c-y*d)*r+a*s, ?_⟩
    calc
      a = a*((x*v-y*u)*r + M*s) := by rw [hbez,mul_one]
      _ = (v*(a*x+b*y)-y*(a*u+b*v))*r+M*a*s := by ring
      _ = _ := by rw [hc,hd]; ring
  · refine ⟨(x*d-u*c)*r+b*s, ?_⟩
    calc
      b = b*((x*v-y*u)*r + M*s) := by rw [hbez,mul_one]
      _ = (x*(a*u+b*v)-u*(a*x+b*y))*r+M*b*s := by ring
      _ = _ := by rw [hc,hd]; ring

#print axioms update
#print axioms common
#print axioms decoder
#print axioms character
end Collatz.Meeting
