import Landing
import Mathlib.Tactic.LinearCombination

/-! Distinct word offsets at fixed grade and length, and linearization
of the multiplicative and quadratic phases of CURVATURE. -/

namespace TritPhase

def ones : List Bool → ℕ
  | [] => 0
  | false :: w => ones w
  | true :: w => ones w + 1

def C : List Bool → ℤ
  | [] => 0
  | false :: w => 2 * C w
  | true :: w => 3 ^ ones w + 2 * C w

theorem distinct {u v : List Bool} (hl : u.length = v.length)
    (ho : ones u = ones v) (he : C u = C v) : u = v := by
  induction u generalizing v with
  | nil => simpa using hl.symm
  | cons x u ih =>
    cases v with
    | nil => simp at hl
    | cons y v =>
      have ou := Exchange.oddPower (ones u)
      have ov := Exchange.oddPower (ones v)
      cases x <;> cases y <;> simp only [List.length_cons, Nat.succ.injEq,
        ones, C, List.cons.injEq] at *
      · exact ⟨trivial, ih hl ho (by omega)⟩
      · omega
      · omega
      · rw [ho] at he
        exact ⟨trivial, ih hl ho (by omega)⟩

variable {D M : ℤ}

theorem principal (hd : M ∣ D) (x y : ℤ) :
    (1 + D*x) * (1 + D*y) ≡ 1 + D*(x+y) [ZMOD D*M] := by
  obtain ⟨k, hk⟩ := hd
  apply Int.modEq_iff_dvd.mpr
  exact ⟨-k*x*y, by rw [hk]; ring⟩

theorem linearize {u a : ℤ} (ha : u*a ≡ 1 [ZMOD M]) (c : ℤ) :
    u - D*c ≡ u*(1 + D*(-a*c)) [ZMOD D*M] := by
  obtain ⟨k, hk⟩ := Int.modEq_iff_dvd.mp ha
  exact Int.modEq_iff_dvd.mpr ⟨c*k, by linear_combination D*c*hk⟩

theorem quadratic (hd : M ∣ D) (u j h c : ℤ) :
    h*(u-D*c)^2 + j*(u-D*c) ≡
    h*u^2 + j*u - D*c*(2*h*u+j) [ZMOD D*M] := by
  obtain ⟨k, hk⟩ := hd
  exact Int.modEq_iff_dvd.mpr ⟨-h*k*c^2, by rw [hk]; ring⟩

theorem injective {u v a b κ t j : ℤ}
    (ha : u*a ≡ 1 [ZMOD M]) (hb : v*b ≡ 1 [ZMOD M])
    (hκ : κ*t ≡ 1 [ZMOD M])
    (h : j+κ*a ≡ j+κ*b [ZMOD M]) : u ≡ v [ZMOD M] := by
  have hab : a ≡ b [ZMOD M] := by
    calc
      a = 1*a := (one_mul _).symm
      _ ≡ κ*t*a [ZMOD M] := hκ.symm.mul_right a
      _ = (j+κ*a)*t - j*t := by ring
      _ ≡ (j+κ*b)*t - j*t [ZMOD M] := (h.mul_right t).sub (Int.ModEq.refl _)
      _ = κ*t*b := by ring
      _ ≡ 1*b [ZMOD M] := hκ.mul_right b
      _ = b := one_mul _
  calc
    u = 1*u := (one_mul _).symm
    _ ≡ v*b*u [ZMOD M] := hb.symm.mul_right u
    _ ≡ v*a*u [ZMOD M] := (hab.symm.mul_left v).mul_right u
    _ = u*a*v := by ring
    _ ≡ 1*v [ZMOD M] := ha.mul_right v
    _ = v := one_mul _

#print axioms distinct
#print axioms principal
#print axioms linearize
#print axioms quadratic
#print axioms injective
end TritPhase
