import Mathlib.Data.Nat.ModEq
import Mathlib.Tactic.Ring

/-!
The translations of carry digits in NORMAL.md §4. Inputs for modular
inverses are expressed by their congruences. All states and carries are
natural numbers, indexed in the forward direction on both sides.
-/

namespace ReturnNormal

variable {a b x y z A E h l k m C F r u t : ℕ}

theorem highBlock (ha : 0 < a) (e : z ≡ r + a^k * u [MOD a^(k+m)]) :
    z / a^k ≡ r / a^k + u [MOD a^m] := by
  rw [pow_add] at e
  have d := congrArg (fun v => v / a^k) e
  change z % (a^k * a^m) / a^k = (r + a^k * u) % (a^k * a^m) / a^k at d
  rw [Nat.mod_mul_right_div_self, Nat.mod_mul_right_div_self,
    Nat.add_mul_div_left _ _ (pow_pos ha k)] at d
  exact d

private theorem forwardResidue (center : 2^E * y = 3^l * x + F)
    (rep : 3^l * t + F ≡ 0 [MOD 2^E]) : x ≡ t [MOD 2^E] := by
  apply Nat.ModEq.cancel_left_of_coprime
    (((show Nat.Coprime 2 3 by decide).pow_left E).pow_right l)
  apply Nat.ModEq.add_right_cancel (Nat.ModEq.refl F)
  rw [← center]
  exact (show 2^E * y ≡ 0 [MOD 2^E] by simp [Nat.ModEq]).trans rep.symm

private theorem backwardResidue (center : 2^E * y = 3^l * x + F)
    (rep : 2^E * t ≡ F [MOD 3^l]) : y ≡ t [MOD 3^l] := by
  apply Nat.ModEq.cancel_left_of_coprime
    (((show Nat.Coprime 3 2 by decide).pow_left l).pow_right E)
  rw [center]
  exact (show 3^l * x + F ≡ F [MOD 3^l] by simp [Nat.ModEq, Nat.add_mod]).trans rep.symm

/-- Reading a binary block on the left. The known term u uses only
the two clock sums, the lengths, and the central word's residue t. -/
theorem fromLeft (left : 2^A * x = 3^h * z + C) (center : 2^E * y = 3^l * x + F)
    (lo : k ≤ A) (hi : k+m ≤ A+E)
    (rep : 3^l * t + F ≡ 0 [MOD 2^E]) (res : 3^h * r + C ≡ 0 [MOD 2^(k+m)])
    (move : 3^h * u ≡ 2^(A-k) * t [MOD 2^m]) :
    z / 2^k ≡ r / 2^k + u [MOD 2^m] := by
  apply highBlock (by decide)
  apply Nat.ModEq.cancel_left_of_coprime
    (((show Nat.Coprime 2 3 by decide).pow_left (k+m)).pow_right h)
  apply Nat.ModEq.add_right_cancel (Nat.ModEq.refl C)
  have e := (forwardResidue center rep).mul_left' (2^A)
  rw [← pow_add] at e
  have e' := Nat.ModEq.of_dvd (pow_dvd_pow 2 hi) e
  have d := move.mul_left' (2^k)
  rw [← pow_add, ← mul_assoc _ _ t, ← pow_add, Nat.add_sub_of_le lo] at d
  calc
    _ = 2^A * x := left.symm
    _ ≡ 2^k * (3^h * u) [MOD 2^(k+m)] := e'.trans d.symm
    _ = 0 + 2^k * (3^h * u) := (Nat.zero_add _).symm
    _ ≡ 3^h * r + C + 2^k * (3^h * u) [MOD 2^(k+m)] := res.symm.add_right _
    _ = 3^h * (r + 2^k * u) + C := by ring

/-- Reading a ternary block on the right. -/
theorem fromRight (center : 2^E * y = 3^l * x + F) (right : 2^A * z = 3^h * y + C)
    (rep : 2^E * t ≡ F [MOD 3^l]) (res : 2^A * r ≡ C [MOD 3^(h+l)])
    (move : 2^A * u ≡ t [MOD 3^l]) :
    z / 3^h ≡ r / 3^h + u [MOD 3^l] := by
  apply highBlock (by decide)
  apply Nat.ModEq.cancel_left_of_coprime
    (((show Nat.Coprime 3 2 by decide).pow_left (h+l)).pow_right A)
  have d := ((backwardResidue center rep).trans move.symm).mul_left' (3^h)
  rw [← pow_add] at d
  calc
    _ = 3^h * y + C := right
    _ ≡ 3^h * (2^A * u) + 2^A * r [MOD 3^(h+l)] := d.add res.symm
    _ = 2^A * (r + 3^h * u) := by ring

#print axioms fromLeft
#print axioms fromRight
end ReturnNormal
namespace ReturnNormal

/-! Height cancellation between the two probes in SHORT_CARRY.md. -/

variable {y z h A C l r u : ℕ}

/-- A shortcut string with h odd departures, clock A and carry C. -/
inductive Shortcut (y : ℕ) : ℕ → ℕ → ℕ → ℕ → Prop where
  | nil : Shortcut y y 0 0 0
  | even {z a h c} : Shortcut y (2*z) a h c → Shortcut y z (a+1) h c
  | odd {z a h c} : Shortcut y (2*z+1) a h c →
      Shortcut y (3*z+2) (a+1) (h+1) (3*c + 2^a)

theorem affine (path : Shortcut y z A h C) :
    2^A * z = 3^h * y + C ∧ C < 2^A * 3^h := by
  induction path with
  | nil => simp
  | @even z a h c _ ih =>
    constructor
    · rw [pow_succ, Nat.mul_assoc, ih.1]
    · have he : 2^(a+1) * 3^h = 2 * (2^a * 3^h) := by ring
      rw [he]
      omega
  | @odd z a h c _ ih =>
    constructor
    · calc
        _ = 3 * (2^a * (2*z+1)) + 2^a := by ring
        _ = _ := by rw [ih.1]; ring
    · have he : 2^(a+1) * 3^(h+1) = 6 * (2^a * 3^h) := by ring
      have hp : 2^a ≤ 2^a * 3^h := Nat.le_mul_of_pos_right _ (Nat.pow_pos (by decide))
      rw [he]
      omega

theorem rounded (path : Shortcut y z A h C) :
    y / 2^A ≤ z / 3^h ∧ z / 3^h ≤ y / 2^A + 1 := by
  have e := affine path
  have two : 0 < 2^A := Nat.pow_pos (by decide)
  have three : 0 < 3^h := Nat.pow_pos (by decide)
  constructor
  · apply (Nat.le_div_iff_mul_le three).mpr
    apply Nat.le_of_mul_le_mul_left _ two
    calc
      _ = 3^h * (y / 2^A * 2^A) := by ring
      _ ≤ 3^h * y := Nat.mul_le_mul_left _ (Nat.div_mul_le_self _ _)
      _ ≤ _ := by rw [e.1]; omega
  · apply Nat.le_of_lt_succ
    apply (Nat.div_lt_iff_lt_mul three).mpr
    apply Nat.lt_of_mul_lt_mul_left (a := 2^A)
    have he : y < (y / 2^A + 1)*2^A :=
      (Nat.div_lt_iff_lt_mul two).mp (Nat.lt_succ_self _)
    calc
      _ = 3^h * y + C := e.1
      _ < 3^h * ((y / 2^A + 1)*2^A) + 2^A * 3^h :=
        Nat.add_lt_add_of_le_of_lt (Nat.mul_le_mul_left _ he.le) e.2
      _ = _ := by rw [Nat.succ_eq_add_one]; ring

theorem trit (path : Shortcut y z A h C)
    (res : 2^A * r ≡ C [MOD 3^(h+l)]) (move : 2^A * u ≡ y [MOD 3^l]) :
    z / 3^h ≡ r / 3^h + u [MOD 3^l] := by
  exact fromRight (x := 0) (E := 0) (F := y) (t := y) (by simp)
    (affine path).1 (by simp; exact Nat.ModEq.refl _) res move

/-- A shorter prefix of clock A and a longer one of clock A+d.
The common starting height disappears from the output relation. -/
theorem eraseHeight {d z' C' h' r' : ℕ}
    (long : Shortcut y z (A+d) h C) (short : Shortcut y z' A h' C')
    (res : 2^(A+d) * r ≡ C [MOD 3^(h+l)])
    (res' : 2^A * r' ≡ C' [MOD 3^(h'+l)])
    (move : 2^(A+d) * u ≡ y [MOD 3^l]) :
    z' / 3^h' + 2^d * (r / 3^h) ≡
      r' / 3^h' + 2^d * (z / 3^h) [MOD 3^l] := by
  have a := trit long res move
  have b := trit short res' (u := 2^d * u) (by rw [← mul_assoc, ← pow_add]; exact move)
  calc
    _ ≡ r' / 3^h' + 2^d*u + 2^d * (r / 3^h) [MOD 3^l] := b.add_right _
    _ = r' / 3^h' + 2^d * (r / 3^h + u) := by ring
    _ ≡ _ [MOD 3^l] := (a.symm.mul_left _).add_left _

#print axioms rounded
#print axioms eraseHeight
end ReturnNormal
