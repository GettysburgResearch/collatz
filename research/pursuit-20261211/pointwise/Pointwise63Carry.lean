import Std

/-!
Finite pieces of Pointwise63Carry.md. The external C++ calculation supplies
the concrete potential. The connection to the Fourier argument is written.
-/
namespace Pointwise63.Carry
set_option exponentiation.threshold 8000
set_option maxRecDepth 12000

/-- The parity gate and the divisibility after one column of a signed sum. -/
theorem column (k : Nat) (d delta x : Int)
    (h : (2 : Int) ^ (k + 1) ∣ d + delta + 2*x) :
    2 ∣ d + delta ∧ (2 : Int)^k ∣ (d + delta)/2 + x := by
  obtain ⟨q,hq⟩ := h
  rw [Int.pow_succ] at hq
  have he : d + delta = 2 * ((2 : Int)^k * q - x) := by grind
  constructor
  · exact ⟨_, he⟩
  · refine ⟨q, ?_⟩
    rw [he]
    omega

/-- Two choices of the lifted residue differ only in the top bit. -/
theorem two_lifts (d : Int) :
    d % 16 = d % 8 ∨ d % 16 = d % 8 + 8 := by omega

/-- A representative of each summand modulo 16 suffices after halving. -/
theorem residual (d delta u : Int) :
    u*((d + delta)/2) % 8 = u*((d % 16 + delta % 16)/2) % 8 := by
  have hh : (d + delta)/2 = (d % 16 + delta % 16)/2 + 8*(d/16+delta/16) := by omega
  rw [hh]
  have h : u*((d%16+delta%16)/2 + 8*(d/16+delta/16)) =
      u*((d%16+delta%16)/2) + u*(d/16+delta/16)*8 := by grind
  rw [h, Int.add_mul_emod_self_right]

/-- Sum of weighted continuation values. Repeated children are allowed. -/
def mass {S : Type} (f : S → Nat) : List (Nat × S) → Nat
  | [] => 0
  | (u,s) :: es => u * f s + mass f es

theorem mass_bound {S : Type} (f g : S → Nat) (b : Nat)
    (h : ∀ s, f s ≤ g s * b) (es : List (Nat × S)) :
    mass f es ≤ mass g es * b := by
  induction es with
  | nil => simp [mass]
  | cons e es ih =>
    rcases e with ⟨u,s⟩
    simp only [mass, Nat.add_mul, Nat.mul_assoc]
    exact Nat.add_le_add (Nat.mul_le_mul_left _ (h s)) ih

/-- A continuation may select any row certified by its potential. -/
theorem iterate_bound {S : Type} (V : S → Nat) (Z : Nat → S → Nat)
    (c : Nat) (base : ∀ s, Z 0 s ≤ V s)
    (step : ∀ n s, ∃ es : List (Nat × S),
        Z (n+1) s ≤ mass (Z n) es ∧ mass V es ≤ V s * c) :
    ∀ n s, Z n s ≤ V s * c^n := by
  intro n
  induction n with
  | zero => simpa using base
  | succ n ih =>
    intro s
    obtain ⟨es,hm,hv⟩ := step n s
    refine Nat.le_trans hm (Nat.le_trans (mass_bound _ _ _ ih es) ?_)
    rw [Nat.pow_succ, Nat.mul_comm (c^n), ← Nat.mul_assoc]
    exact Nat.mul_le_mul_right _ hv

/-- Rational bounds on the logarithms in the final exponent computation. -/
theorem log_gates :
    3^306 < 2^485 ∧ 2^2098 < 15^537 ∧ 1599^717 < 2^7631 ∧
    15^827 < 2^3231 ∧ 3^200 < 2^317 ∧ 2^3 < 3^2 := by
  decide

/-- The exponent estimate, cleared of all denominators. -/
theorem exponent_gate :
    let D := 717 * 4 * 485 * 537 * 827 * 5 * 800
    40568 * 7631 * (D/(717*4)) + 3231 * (D/827) +
      12 * (D/5) + 317 * (D/800) <
    7949 * D + 40568 * 306 * 2098 * (D/(485*537)) := by decide

theorem margins :
    (317 * (2 * 10000 * 5 + 3) < 10568 * 200 * 3 * 5) ∧
    (585 * 40568 < 30000 * 1000) ∧
    (20 * 42000 * 40568 = 34077120000) := by decide

#print axioms column
#print axioms residual
#print axioms iterate_bound
#print axioms log_gates
#print axioms exponent_gate
end Pointwise63.Carry
