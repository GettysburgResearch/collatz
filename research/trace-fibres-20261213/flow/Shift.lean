import CutClock
import Mathlib.Tactic.LinearCombination

/-! The common binary lift used in TRANSLATE and exact matching of
fractional parts when both time and grade vary in TRANSITION.
All coordinates are integer numerators, including signed differences. -/

namespace TernaryCut

/-- The state difference at a tie is a / 3^l. The common G can
be used at any elapsed v with v + w the available precision,
and at any remaining depth l with s + l the common depth. -/
theorem tieRepresentative {v w s l : ℕ} {G b a : ℤ}
    (hG : b ≡ G * 3^(s+l) [ZMOD (2:ℤ)^(v+w)])
    (ha : b ≡ 2^v * a [ZMOD (3:ℤ)^l]) :
    ∃ e d : ℤ, 2^v * a = b + 3^l * e ∧
      2^v * d = G * 3^s + e ∧ a ≡ 3^l * d [ZMOD (2:ℤ)^w] := by
  obtain ⟨e, he⟩ := Int.modEq_iff_dvd.mp ha
  obtain ⟨z, hz⟩ := Int.modEq_iff_dvd.mp hG
  rw [pow_add, pow_add] at hz
  have eq : (G * 3^s + e) * 3^l = 2^v * (a + 2^w * z) := by
    linear_combination hz - he
  have dv : (2:ℤ)^v ∣ (G * 3^s + e) * 3^l := ⟨_, eq⟩
  have cp : Int.gcd ((2:ℤ)^v) ((3:ℤ)^l) = 1 := by
    rw [Int.gcd_comm]
    exact powerCoprime v l
  obtain ⟨d, hd⟩ := Int.dvd_of_dvd_mul_left_of_gcd_one dv cp
  refine ⟨e, d, by omega, hd.symm, ?_⟩
  rw [hd, mul_assoc] at eq
  have hx := mul_left_cancel₀ (pow_ne_zero v (show (2:ℤ) ≠ 0 by decide)) eq
  rw [Int.modEq_iff_dvd]
  exact ⟨z, by rw [mul_comm ((3:ℤ)^l), hx]; ring⟩

/-- At depth r+b let the base numerator be x, at depth r let
the new numerator be y. Their transported residues agree at
common precision r, with a time difference e. The lift j is
an integer, so y / 3^r = 2^e 3^b (x / 3^(r+b)) + j. -/
theorem cellTransport {r b t e : ℕ} {U x y : ℤ}
    (hx : U ≡ 2^(t+e) * x [ZMOD (3:ℤ)^(r+b)])
    (hy : U ≡ 2^t * y [ZMOD (3:ℤ)^r]) :
    ∃ j : ℤ, y = 2^e * x + 3^r * j ∧
      3^b * y = 2^e * 3^b * x + 3^(r+b) * j := by
  rw [pow_add, pow_add, mul_assoc] at hx
  have h : 2^t * (2^e * x) ≡ 2^t * y [ZMOD (3:ℤ)^r] :=
    (hx.of_dvd (dvd_mul_right _ _)).symm.trans hy
  rw [Int.modEq_iff_dvd, ← mul_sub, mul_comm] at h
  obtain ⟨j, hj⟩ := Int.dvd_of_dvd_mul_left_of_gcd_one h (powerCoprime t r)
  have hy' : y = 2^e * x + 3^r * j := by omega
  exact ⟨j, hy', by rw [hy', pow_add]; ring⟩

#print axioms tieRepresentative
#print axioms cellTransport

end TernaryCut
