import Std

namespace PositivePredecessors

def step (x : Nat) : Nat :=
  if x % 2 = 0 then x / 2 else (3*x+1)/2

/-- The only two possible positive inverse moves for the shortcut map. -/
theorem inverse_branches (x y : Nat) :
    step x = y ↔ x = 2*y ∨ (y % 3 = 2 ∧ x = (2*y-1)/3) := by
  unfold step
  split <;> omega

/-- A ternary-unit current state forces the parity of a doubling gap. -/
theorem gap_residue (y h : Nat) (unit : y % 3 ≠ 0) :
    (2^h * y) % 3 = 2 ↔ h % 2 = (if y % 3 = 1 then 1 else 0) := by
  have powers : ∀ n : Nat, 2^n % 3 = if n % 2 = 0 then 1 else 2 := by
    intro n
    induction n with
    | zero => decide
    | succ n ih =>
      rw [Nat.pow_succ, Nat.mul_mod, ih]
      split <;> split <;> omega
  rw [Nat.mul_mod, powers]
  split <;> split <;> omega

/-- Count every admissible inverse path of a fixed raw length, including its start. -/
def paths : Nat → Nat → Nat
  | 0, _ => 1
  | n+1, y => paths n (2*y) + if y % 3 = 2 then paths n ((2*y-1)/3) else 0

def fibCover : Nat → Nat
  | 0 => 1
  | 1 => 2
  | n+2 => fibCover (n+1) + fibCover n

theorem paths_upper (n y : Nat) : paths n y ≤ fibCover n := by
  induction n using Nat.strongRecOn generalizing y with
  | ind n ih =>
    cases n with
    | zero => simp [paths, fibCover]
    | succ n =>
      cases n with
      | zero =>
        simp only [paths, fibCover]
        split <;> omega
      | succ m =>
        rw [paths, fibCover]
        by_cases e : y % 3 = 2
        · have e' : (2*y) % 3 ≠ 2 := by omega
          rw [ite_eq_left e, paths, ite_eq_right e']
          have h₁ := ih m (by omega) (2*(2*y))
          have h₂ := ih (m+1) (by omega) ((2*y-1)/3)
          omega
        · rw [ite_eq_right e, Nat.add_zero]
          have h := ih (m+1) (by omega) (2*y)
          omega

/-- A sign-sensitive version of the reduced endpoint separation, with
    q*y named Y and q*u and q*x named U and X. -/
theorem endpoint_gap (Y U X D A j : Int) (hU : 0 < U) (hX : 0 < X)
    (hD : 0 < D) (hA : 0 < A) (hu : U = Y + j*D) (hx : X = Y - j*A)
    (h : j ≠ 0) : min D A < Y := by
  by_cases hpos : 0 < j
  · have hmul : (1 : Int)*A ≤ j*A :=
      Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
    have hmin := Int.min_le_right D A
    omega
  · have hmul : j*D ≤ (-1 : Int)*D :=
      Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
    have hmin := Int.min_le_left D A
    omega

#print axioms inverse_branches
#print axioms gap_residue
#print axioms paths_upper
#print axioms endpoint_gap

end PositivePredecessors
