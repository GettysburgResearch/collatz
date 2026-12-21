import Std

/-!
Arithmetic for TRACE.md, independent of asymptotic or probabilistic inputs.
Coordinates are natural, centers and frequencies are signed.
-/

namespace CollatzTrace

def Fits (h : Int) (a b : Nat) (u : Int) : Prop :=
  (↑(2^a : Nat) : Int) ∣ u ∧ (↑(3^b : Nat) : Int) ∣ (u-h) ∧
    2 * u.natAbs < 2^a * 3^b

theorem uniqueCenter {h u v : Int} {a b : Nat}
    (hu : Fits h a b u) (hv : Fits h a b v) : u = v := by
  obtain ⟨u₂, u₃, us⟩ := hu
  obtain ⟨v₂, v₃, vs⟩ := hv
  have d₂ := Int.ofNat_dvd_left.mp (Int.dvd_sub u₂ v₂)
  have d₃ := Int.dvd_sub u₃ v₃
  rw [show u - h - (v - h) = u - v by omega] at d₃
  have co : Nat.Coprime (2^a) (3^b) :=
    Nat.Coprime.pow_right b (Nat.Coprime.pow_left a (by decide))
  have div := co.mul_dvd_of_dvd_of_dvd d₂ (Int.ofNat_dvd_left.mp d₃)
  by_cases eq : (u-v).natAbs = 0
  · omega
  · have := Nat.le_of_dvd (by omega : 0 < (u-v).natAbs) div
    omega

theorem weaker {p a b : Nat} {x : Int} (le : a ≤ b)
    (d : (↑(p^b : Nat) : Int) ∣ x) : (↑(p^a : Nat) : Int) ∣ x :=
  Int.ofNat_dvd_left.mpr (Nat.dvd_trans (Nat.pow_dvd_pow p le)
    (Int.ofNat_dvd_left.mp d))

theorem shrink {u v a b : Nat} (le : v ≤ b) (cost : u + 2 * (b - v) ≤ a) :
    2^u * 3^b ≤ 2^a * 3^v := by
  have hl : 3^(b-v) ≤ 2^(2*(b-v)) := by
    rw [Nat.pow_mul]
    exact Nat.pow_le_pow_left (by decide) _
  calc
    _ = 2^u * 3^(b-v) * 3^v := by
      rw [Nat.mul_assoc, ← Nat.pow_add, Nat.sub_add_cancel le]
    _ ≤ 2^u * 2^(2*(b-v)) * 3^v :=
      Nat.mul_le_mul (Nat.mul_le_mul (Nat.le_refl _) hl) (Nat.le_refl _)
    _ ≤ _ := by
      rw [← Nat.pow_add]
      exact Nat.mul_le_mul (Nat.pow_le_pow_right (by decide) cost) (Nat.le_refl _)

/-- The left arrival and right departure can have many other visits between them.
    Only their common center and coordinate slack enter the decoded pivot. -/
theorem recoverPivot {h x candidate : Int} {a b c u v d M : Nat}
    (div : (↑(2^a : Nat) : Int) ∣ x)
    (cong : (↑(3^b : Nat) : Int) ∣ (x-h))
    (bound : 2 * x.natAbs < 2^c * 3^b)
    (span : a = c + 2 * (d - 1))
    (au : u ≤ a) (bv : v ≤ b) (da : a - u < M) (db : b - v < M)
    (scale : M = 1 ∨ 8*M ≤ d)
    (decoded : Fits h u v candidate) : candidate = x := by
  apply uniqueCenter decoded
  refine ⟨weaker au div, weaker bv cong, ?_⟩
  exact Nat.lt_of_lt_of_le bound (shrink bv (by omega))

theorem quiet {g g' modulus next carry : Int}
    (pos : 0 < modulus) (size : next ≤ 9 * modulus)
    (h : 14 * g.natAbs ≤ modulus) (h' : 14 * g'.natAbs ≤ next)
    (step : g' - 4*g = modulus * carry) : carry = 0 := by
  have bound : (g' - 4*g).natAbs < modulus.natAbs := by omega
  have hz := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs
    (show modulus ∣ g' - 4*g from ⟨carry, step⟩) bound
  by_cases hp : carry > 0
  · have := Int.mul_pos pos hp
    omega
  · by_cases hn : carry < 0
    · have := Int.mul_pos pos (show 0 < -carry by omega)
      rw [Int.mul_neg] at this
      omega
    · omega

end CollatzTrace
