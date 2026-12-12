import Std

/-!
Divisibility in the two coordinates at a smooth branch of the cycle
denominator. The written argument identifies the local parameters and
the numerator. This file works with integral coefficients in those
parameters. It requires no polynomial or analytic libraries.
-/
namespace CycleJet

/-- The rows of a truncated Taylor expansion satisfy
    (d + Z) * Y = b, starting in the constant column. -/
def Row (d b : Int) (n : Nat) : Prop :=
  ∃ y : Nat → Int, d * y 0 = b ∧ ∀ i, i < n → d * y (i+1) + y i = 0

theorem row_iff (d b : Int) (n : Nat) :
    Row d b n ↔ d ^ (n+1) ∣ b := by
  induction n generalizing b with
  | zero =>
    simp only [Row, Nat.zero_add, Int.pow_one]
    constructor
    · rintro ⟨y, h, _⟩
      exact ⟨y 0, h.symm⟩
    · rintro ⟨z, h⟩
      exact ⟨fun _ => z, h.symm, by intro i hi; omega⟩
  | succ n ih =>
    constructor
    · rintro ⟨y, h, s⟩
      have r : Row d (-(y 0)) n :=
        ⟨fun i => y (i+1), by have eq := s 0 (by omega); change d * y (0+1) = -y 0; omega,
          fun i hi => s (i+1) (by omega)⟩
      have m := Int.dvd_neg.mp ((ih _).mp r)
      rw [← h, Int.pow_succ, Int.mul_comm (d ^ (n+1))]
      exact Int.mul_dvd_mul_left d m
    · rintro ⟨z, hz⟩
      rw [Int.pow_succ, Int.mul_comm (d ^ (n+1)), Int.mul_assoc] at hz
      obtain ⟨y, hy, s⟩ := (ih (-(d ^ (n+1) * z))).mpr
        (Int.dvd_neg.mpr (Int.dvd_mul_right ..))
      let y' : Nat → Int
        | 0 => d ^ (n+1) * z
        | i+1 => y i
      refine ⟨y', hz.symm, ?_⟩
      intro i hi
      cases i with
      | zero => change d * y 0 + d ^ (n+1) * z = 0; omega
      | succ j => exact s j (by omega)

/-- Columns of total degree at most k after clearing c. -/
def Through (d c : Int) (b : Nat → Int) (k : Nat) : Prop :=
  ∀ r, r ≤ k → Row d (c * b r) (k-r)

theorem through_iff (d c : Int) (b : Nat → Int) (k : Nat) :
    Through d c b k ↔ ∀ r, r ≤ k → d ^ (k-r+1) ∣ c * b r := by
  simp only [Through, row_iff]

/-- Beyond the degree bound, every additional order demands one
    further full factor of d in the common denominator. -/
theorem advance {d : Int} (hd : d ≠ 0) (b : Nat → Int) (k : Nat)
    (finite : ∀ i, k < i → b i = 0) (c : Int) :
    Through d (d*c) b (k+1) ↔ Through d c b k := by
  rw [through_iff, through_iff]
  constructor
  · intro h r hr
    have e := h r (by omega)
    rw [show k+1-r+1 = (k-r+1)+1 by omega, Int.pow_succ,
      Int.mul_comm (d ^ (k-r+1)), Int.mul_assoc] at e
    exact (Int.mul_dvd_mul_iff_left hd).mp e
  · intro h r hr
    by_cases le : r ≤ k
    · rw [show k+1-r+1 = (k-r+1)+1 by omega, Int.pow_succ,
        Int.mul_comm (d ^ (k-r+1)), Int.mul_assoc]
      exact Int.mul_dvd_mul_left d (h r le)
    · rw [finite r (by omega), Int.mul_zero]
      exact Int.dvd_zero _

/-- Unconditional growth from a nonzero top coefficient. -/
theorem top_factor {d c : Int} {b : Nat → Int} {k m : Nat}
    (hb : b m = 1) (hm : m ≤ k) (h : Through d c b k) :
    d ^ (k-m+1) ∣ c := by
  have f := (through_iff ..).mp h m hm
  rwa [hb, Int.mul_one] at f

#print axioms row_iff
#print axioms through_iff
#print axioms advance
#print axioms top_factor
end CycleJet
