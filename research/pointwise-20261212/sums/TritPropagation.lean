import Mathlib.Data.Int.GCD
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Ternary propagation in a reversed shortcut path. An incoming long
inactive stretch presents an integer as a multiple of 3^v plus a
small signed error. The error stays small and nonzero, so that the
higher trits can be read from a pure power of two.
-/
namespace Collatz.TritPropagation

lemma oddPower (j : ℕ) : (3 : ℤ) ^ j % 2 = 1 := by
  induction j with
  | zero => decide
  | succ j ih => rw [pow_succ]; omega

lemma next_ne {s : ℤ} {D B p : ℕ} (hn : s ≠ 0)
    (hd : D % 2 = 1) (hp : p ≤ 1) :
    2*s - (3 : ℤ)^B * D * p ≠ 0 := by
  rcases (show p = 0 ∨ p = 1 by omega) with rfl | rfl
  · simp
    omega
  · have h : ((3 : ℤ)^B * D * (↑(1 : ℕ) : ℤ)) % 2 = 1 := by
      rw [Int.ofNat_one, mul_one, Int.mul_emod, oddPower]
      have : (D : ℤ) % 2 = 1 := by omega
      rw [this]
      decide
    omega

lemma forces_clock {s : ℤ} {v B Z K : ℕ}
    (eq : (3 : ℤ)^B * Z = K * (3 : ℤ)^v + s)
    (nz : s ≠ 0) (sm : s.natAbs < 3 ^ v) :
    B < v ∧ 3 ^ B ≤ s.natAbs := by
  have aux (j : ℕ) (hj : j ≤ B) (hj' : j ≤ v) : 3 ^ j ≤ s.natAbs := by
    have h : (3 : ℤ)^j ∣ s := by
      rw [show s = (3 : ℤ)^B * Z - K * (3 : ℤ)^v by omega]
      exact Int.dvd_sub (dvd_mul_of_dvd_left (pow_dvd_pow _ hj) _)
        (dvd_mul_of_dvd_right (pow_dvd_pow _ hj') _)
    have hab := Int.natAbs_dvd_natAbs.mpr h
    rw [Int.natAbs_pow] at hab
    exact Nat.le_of_dvd (Int.natAbs_pos.mpr nz) hab
  have lt : B < v := by
    by_contra! hn
    exact (not_lt.mpr (aux v hn le_rfl)) sm
  exact ⟨lt, aux B le_rfl lt.le⟩

/-- Here p records odd edges and B their cumulative count. The
smallness assumption at M gives the entire one-sided strip. -/
theorem spread (z p B : ℕ → ℕ) {D v k M : ℕ} {s : ℤ}
    (odd : D % 2 = 1) (nz : s ≠ 0)
    (initial : (D : ℤ)*z 0 = k * (3 : ℤ)^v + s)
    (small : (2 + D)^M * s.natAbs < 3 ^ v)
    (zero : B 0 = 0) (edge : ∀ j < M, p j ≤ 1)
    (clock : ∀ j < M, B (j+1) = B j + p j)
    (step : ∀ j < M, (3 : ℤ)^(p j)*z (j+1) + p j = 2*z j) :
    ∀ j ≤ M, ∃ r : ℤ, r ≠ 0 ∧ B j < v ∧
      r.natAbs ≤ (2 + D)^j * s.natAbs ∧
      (3 : ℤ)^(B j) * (↑(D * z j) : ℤ) = (↑(2^j*k) : ℤ) * 3^v + r := by
  have goal (j : ℕ) (hj : j ≤ M) : (2+D)^j * s.natAbs < 3^v :=
    lt_of_le_of_lt (Nat.mul_le_mul_right _
      (Nat.pow_le_pow_right (by omega : 0 < 2 + D) hj)) small
  intro j
  induction j with
  | zero =>
    intro _
    have sv : s.natAbs < 3^v := by simpa using goal 0 (by omega)
    have hv : 0 < v := by
      by_contra! h
      rw [show v = 0 by omega, pow_zero] at sv
      have := Int.natAbs_pos.mpr nz
      omega
    refine ⟨s, nz, by omega, ?_, ?_⟩
    · simp
    · simpa [zero] using initial
  | succ j ih =>
    intro hj
    have h : j < M := by omega
    obtain ⟨r, rn, _, rs, eq⟩ := ih h.le
    have bd := (forces_clock eq rn (lt_of_le_of_lt rs (goal j h.le))).2
    let w := 2*r - (3 : ℤ)^(B j) * D * p j
    have wn : w ≠ 0 := next_ne rn odd (edge j h)
    have ws : w.natAbs ≤ (2+D)^(j+1) * s.natAbs := by
      unfold w
      apply le_trans (Int.natAbs_sub_le _ _)
      rw [Int.natAbs_mul, Int.natAbs_mul, Int.natAbs_mul, Int.natAbs_pow,
        Int.natAbs_natCast, Int.natAbs_natCast]
      change 2 * r.natAbs + 3 ^ B j * D * p j ≤ _
      calc
        _ ≤ 2 * r.natAbs + r.natAbs * D * 1 :=
          Nat.add_le_add_left (Nat.mul_le_mul (Nat.mul_le_mul_right _ bd) (edge j h)) _
        _ = (2 + D) * r.natAbs := by ring
        _ ≤ (2 + D) * ((2+D)^j * s.natAbs) := Nat.mul_le_mul_left _ rs
        _ = _ := by rw [pow_succ', mul_assoc]
    have we : (3 : ℤ)^(B (j+1)) * (↑(D * z (j+1)) : ℤ) =
        (↑(2^(j+1)*k) : ℤ) * 3^v + w := by
      push_cast at eq ⊢
      unfold w
      rw [clock j h, pow_add, pow_succ 2]
      calc
        _ = (3 : ℤ) ^ B j * D * ((3 : ℤ) ^ p j * z (j+1) + p j) -
            (3 : ℤ) ^ B j * D * p j := by ring
        _ = 2 * ((3 : ℤ) ^ B j * ((D : ℤ) * z j)) - (3 : ℤ) ^ B j * D * p j := by
          rw [step j h]
          ring
        _ = _ := by rw [eq]; ring
    exact ⟨w, wn, (forces_clock we wn (lt_of_le_of_lt ws (goal _ hj))).1, ws, we⟩

/-- Discarding the units trit of the pure multiplier avoids any
ambiguity from subtraction of a negative error. -/
theorem above {Y K B v : ℕ} {r : ℤ} (hv : B ≤ v) (unit : K % 3 ≠ 0)
    (eq : (3 : ℤ)^B * Y = K * (3 : ℤ)^v + r) (sm : r.natAbs < 3 ^ v) :
    Y / 3^(v-B+1) = K / 3 := by
  rw [← Nat.mul_div_mul_left Y _ (Nat.pow_pos (by decide : 0 < 3) : 0 < 3 ^ B),
    ← pow_add, ← add_assoc, Nat.add_sub_of_le hv, pow_succ]
  have lo : 3 * (K / 3) + 1 ≤ K := by omega
  have hi : K + 1 ≤ 3 * (K / 3 + 1) := by omega
  have a := Nat.mul_le_mul_right (3^v) lo
  have b := Nat.mul_le_mul_right (3^v) hi
  rw [Nat.add_mul, Nat.one_mul, mul_comm 3, mul_assoc, mul_comm 3] at a
  rw [Nat.add_mul, Nat.one_mul, mul_comm 3, mul_assoc, mul_comm 3] at b
  have z : (↑(3^B * Y) : ℤ) = (↑(K * 3^v) : ℤ) + r := by
    push_cast
    exact eq
  exact Nat.div_eq_of_lt_le (by omega) (by omega)

end Collatz.TritPropagation
#print axioms Collatz.TritPropagation.spread
#print axioms Collatz.TritPropagation.above
