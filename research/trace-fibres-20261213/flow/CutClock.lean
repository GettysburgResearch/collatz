import Mathlib.Data.Int.ModEq
import Mathlib.Tactic.Ring

/-!
Finite arithmetic behind BLOCK and FLOW. The stochastic estimates
and the assertions about limiting distributions are written mathematics.
-/

namespace TernaryCut

theorem powerCoprime (t r : Nat) :
    Int.gcd ((3:ℤ)^r) ((2:ℤ)^t) = 1 := by
  have h : Nat.Coprime 3 2 := by decide
  change Nat.gcd ((3:ℤ)^r).natAbs ((2:ℤ)^t).natAbs = 1
  rw [Int.natAbs_pow, Int.natAbs_pow]
  exact (h.pow_left r).pow_right t

/-- A common block time preserves the residue of the difference of
the two fresh upper trit choices, up to an invertible power of two. -/
theorem cross {t r l : Nat} {x y a Δ : ℤ}
    (hx : 2^t * x ≡ a [ZMOD (3:ℤ)^(r+l)])
    (hy : 2^t * y ≡ a + 3^r * Δ [ZMOD (3:ℤ)^(r+l)]) :
    ∃ z : ℤ, y - x = 3^r * z ∧ 2^t * z ≡ Δ [ZMOD (3:ℤ)^l] := by
  have hz : 2^t * (y-x) ≡ 3^r * Δ [ZMOD (3:ℤ)^(r+l)] := by
    rw [mul_sub]
    simpa using hy.sub hx
  rw [pow_add] at hz
  have lo : 2^t * (y-x) ≡ 3^r * Δ [ZMOD (3:ℤ)^r] :=
    hz.of_dvd (dvd_mul_right _ _)
  have dv : (3:ℤ)^r ∣ (y-x) * 2^t := by
    rw [mul_comm]
    have := Int.modEq_iff_dvd.mp lo
    obtain ⟨b, hb⟩ := this
    refine ⟨Δ-b, ?_⟩
    rw [mul_sub ((3:ℤ)^r) Δ b]
    omega
  obtain ⟨z, he⟩ := Int.dvd_of_dvd_mul_left_of_gcd_one dv (powerCoprime t r)
  refine ⟨z, he, ?_⟩
  rw [he, mul_left_comm (2^t)] at hz
  rw [Int.modEq_iff_dvd, ← mul_sub] at hz
  exact Int.modEq_iff_dvd.mpr
    ((mul_dvd_mul_iff_left (pow_ne_zero r (show (3:ℤ) ≠ 0 by decide))).mp hz)

/-- An even and an odd step, in the numerator at the remaining depth. -/
theorem numStep {x y : ℤ} {r : Nat}
    (h : 2*y = x ∨ 2*y = x + 3^r) :
    2*y ≡ x [ZMOD (3:ℤ)^r] := by
  rcases h with h | h
  · rw [h]
  · rw [h]
    apply Int.ModEq.symm
    rw [Int.modEq_iff_dvd]
    simp

/-- The aligned Brownian position and exact clock origin after one block. -/
theorem cutArithmetic (d d' l a j q rem : ℤ)
    (β : ℤ) (hβ : β = j - 2*d + l) (t : ℤ) (ht : t = 2*(d-d')) :
    (2*d' - l) - 2*(a-q) = 2*(d-a) + 2*q - t - l ∧
    (2*d' - l) - rem = j - (t+β+rem) := by
  omega

#print axioms cross
#print axioms numStep
#print axioms cutArithmetic

end TernaryCut
