import Mathlib.Data.Nat.ModEq
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Tactic.Ring

/-! The return multiplier on a grid with an extra factor dividing D. -/
namespace TraceGrid

variable {R D c r : ℕ}

theorem orderExpansion (h : R ≡ 1 + c * D [MOD r*D]) (hr : r ∣ D) (j : ℕ) :
    R^j ≡ 1 + j*c*D [MOD r*D] := by
  induction j with
  | zero => simp [Nat.ModEq]
  | succ j ih =>
    rw [pow_succ]
    apply (ih.mul h).trans
    have hm : r*D ∣ (j*c*c)*(D*D) :=
      dvd_mul_of_dvd_right (Nat.mul_dvd_mul hr (dvd_refl D)) _
    have hz := Nat.modEq_zero_iff_dvd.mpr hm
    calc
      _ = 1 + (j+1)*c*D + (j*c*c)*(D*D) := by ring
      _ ≡ 1 + (j+1)*c*D + 0 [MOD r*D] := hz.add_left _
      _ = _ := Nat.add_zero _

theorem orderReturn (h : R ≡ 1 + c * D [MOD r*D]) (hr : r ∣ D)
    (hD : D ≠ 0) (hc : Nat.Coprime r c) (j a : ℕ) :
    R^j * a ≡ a [MOD r*D] ↔ r ∣ j*a := by
  have hm := (orderExpansion h hr j).mul_right a
  have he : (1+j*c*D)*a = a + (j*a*c)*D := by ring
  rw [he] at hm
  constructor
  · intro hi
    have ht : (j*a*c)*D ≡ 0*D [MOD r*D] := by
      apply Nat.ModEq.add_left_cancel' a
      simpa using (hm.symm.trans hi)
    exact hc.dvd_mul_right.mp (Nat.modEq_zero_iff_dvd.mp
      (Nat.ModEq.mul_right_cancel' hD ht))
  · intro hi
    have ht := (Nat.modEq_zero_iff_dvd.mpr (hc.dvd_mul_right.mpr hi)).mul_right' D
    apply hm.trans
    simpa using ht.add_left a

#print axioms orderExpansion
#print axioms orderReturn
end TraceGrid
