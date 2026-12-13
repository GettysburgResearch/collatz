import Mathlib.Data.Nat.ModEq
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Tactic.Ring

/-! The elementary extension test after choosing a generator of the finite
multiplicative group. This file does not formalize the finite field. -/
namespace TraceGrid

def geom (q : ℕ) : ℕ → ℕ
  | 0 => 0
  | s + 1 => q * geom q s + 1

theorem geom_eq (q s : ℕ) : q * geom q s + 1 = q^s + geom q s := by
  induction s with
  | zero => simp [geom]
  | succ s ih =>
    rw [geom, pow_succ]
    calc
      _ = q * (q * geom q s + 1) + 1 := rfl
      _ = _ := by rw [show q * (q * geom q s + 1) = q * (q^s + geom q s) by rw [ih]]; ring

theorem geom_mod {q D : ℕ} (h : q ≡ 1 [MOD D]) (s : ℕ) :
    geom q s ≡ s [MOD D] := by
  induction s with
  | zero => exact Nat.ModEq.refl _
  | succ s ih =>
    rw [geom]
    simpa only [one_mul] using (h.mul ih).add (Nat.ModEq.refl 1)

theorem clear (D C s : ℕ) (hD : 0 < D) :
    D ∣ s * C ↔ D / Nat.gcd D C ∣ s := by
  let g := Nat.gcd D C
  have hg : 0 < g := Nat.gcd_pos_of_pos_left C hD
  have h1 : g * (D / g) = D := Nat.mul_div_cancel' (Nat.gcd_dvd_left D C)
  have h2 : g * (C / g) = C := Nat.mul_div_cancel' (Nat.gcd_dvd_right D C)
  have h3 : g * (s * (C / g)) = s * C := by rw [mul_left_comm, h2]
  constructor
  · intro hd
    apply (Nat.coprime_div_gcd_div_gcd hg).dvd_of_dvd_mul_right
    apply Nat.dvd_of_mul_dvd_mul_left hg
    rw [h1, h3]
    exact hd
  · intro hd
    have e := Nat.mul_dvd_mul_left g (dvd_mul_of_dvd_left hd (C / g))
    rw [h1, h3] at e
    exact e

theorem extension_iff {q D : ℕ} (h : q ≡ 1 [MOD D]) (hD : 0 < D) (s C : ℕ) :
    D ∣ geom q s * C ↔ D / Nat.gcd D C ∣ s :=
  ((geom_mod h s).mul_right C).dvd_iff (dvd_refl D) |>.trans (clear D C s hD)

#print axioms extension_iff
#print axioms geom_eq
end TraceGrid
