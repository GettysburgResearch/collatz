import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Basic.Real.Basic

/-! Real carry expansion and the integer code in CLOCK_MATCH.md. -/

namespace Collatz.ClockMatch

/-- Equation (9) with denominators cleared. Use F,G,H for the binary
    factors on [0,a), [a,b), [b,t), and p,q for the last two
    ternary factors. W is the fixed-constant and second-output term. -/
theorem expansion (E F G H u p q C X Z W Cb Ct : ℤ)
    (hb : Cb = p*C + F*X) (ht : Ct = q*Cb + F*G*Z)
    (he : F*G*H*E = u*Ct + W) :
    F*G*H*E = F*(u*q)*X + u*F*G*Z + (u*q*p)*C + W := by
  rw [he,ht,hb]
  ring

/-- Distinct integer multiples are separated by at least the step. -/
theorem lattice (P : ℝ) (hp : 0 < P) (m n : ℤ)
    (h : |P*((m:ℝ)-n)| < P) : m = n := by
  obtain ⟨hl,hr⟩ := abs_lt.mp h
  rcases lt_trichotomy m n with hmn | hmn | hmn
  · have hi : m+1 ≤ n := by omega
    have hj : (m:ℝ)+1 ≤ n := by exact_mod_cast hi
    nlinarith only [hl,hj,hp]
  · exact hmn
  · have hi : n+1 ≤ m := by omega
    have hj : (n:ℝ)+1 ≤ m := by exact_mod_cast hi
    nlinarith only [hr,hj,hp]

/-- A fixed later contribution Z and an approximate congruence as in
    (10) give both a unique lattice point and a short uncertainty interval. -/
theorem width (M R c X Y Z ε : ℝ) (k j : ℤ) (hm : 0 < M)
    (hs : |c| * R + 2*ε < M) (hr : |X-Y| ≤ R)
    (hx : |c*X + Z - M*k| ≤ ε) (hy : |c*Y + Z - M*j| ≤ ε) :
    k = j ∧ |c| * |X-Y| ≤ 2*ε := by
  have hd : |c*(X-Y)| ≤ |c| * R :=
    (abs_mul c _).le.trans (mul_le_mul_of_nonneg_left hr (abs_nonneg _))
  obtain ⟨hl,hu⟩ := abs_le.mp hd
  obtain ⟨hxl,hxu⟩ := abs_le.mp hx
  obtain ⟨hyl,hyu⟩ := abs_le.mp hy
  have hk : k = j := by
    apply lattice M hm
    rw [abs_lt]
    constructor <;> linarith
  subst j
  refine ⟨rfl, ?_⟩
  rw [← abs_mul, abs_le]
  constructor <;> linarith

/-- It suffices to give the carry sum modulo a shorter positive integer
    P whenever the uncertainty is below P. -/
theorem decoder (M R c Z ε : ℝ) (k j X Y P : ℤ) (hm : 0 < M)
    (hs : |c| * R + 2*ε < M) (hr : |(X:ℝ)-Y| ≤ R)
    (hx : |c*X + Z - M*k| ≤ ε) (hy : |c*Y + Z - M*j| ≤ ε)
    (hp : 0 < P) (hsep : 2*ε < |c| * P) (hcode : P ∣ X-Y) : X = Y := by
  have h := (width M R c X Y Z ε k j hm hs hr hx hy).2
  have hsmall : |(X:ℝ)-Y| < P := by
    by_contra! h'
    exact (not_lt_of_ge (mul_le_mul_of_nonneg_left h' (abs_nonneg c)))
      (lt_of_le_of_lt h hsep)
  obtain ⟨w, hw⟩ := hcode
  have he : (X:ℝ)-Y = P*w := by exact_mod_cast hw
  rw [he] at hsmall
  have hz : w = 0 := by
    apply lattice P (by exact_mod_cast hp) w 0
    simpa using hsmall
  rw [hz,mul_zero] at hw
  exact sub_eq_zero.mp hw

#print axioms expansion
#print axioms lattice
#print axioms width
#print axioms decoder
end Collatz.ClockMatch
