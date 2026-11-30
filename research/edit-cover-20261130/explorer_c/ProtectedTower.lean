import Std

/- A counted shortcut path and the actual smaller power-of-two witness
   attached to any odd source greater than one with a path to one.
   The component classification and universal equivalence are written proofs. -/
namespace ProtectedTower

/-- The parameters are source, raw clock, odd clock, and terminal. -/
inductive Path : Nat → Nat → Nat → Nat → Prop where
  | here (x : Nat) : Path x 0 0 x
  | even {x t q z : Nat} (tail : Path x t q z) :
      Path (2 * x) (t + 1) q z
  | odd {x y t q z : Nat} (edge : 2 * y = 3 * x + 1) (tail : Path y t q z) :
      Path x (t + 1) (q + 1) z

/-- Adding leading even steps preserves the odd clock and terminal. -/
theorem leading_even {x t q z : Nat} (h : Path x t q z) (j : Nat) :
    Path (2^j * x) (j + t) q z := by
  induction j with
  | zero => simpa using h
  | succ j ih =>
      simpa only [Nat.pow_succ, Nat.mul_comm (2^j) 2, Nat.mul_assoc,
        Nat.succ_add, Nat.add_one] using Path.even ih

theorem standard_laps (q : Nat) : Path 1 (2*q) q 1 := by
  induction q with
  | zero => exact Path.here 1
  | succ q ih =>
    have h₂ : Path 2 (2*q+1) q 1 := Path.even ih
    have h₁ := Path.odd (x := 1) (y := 2) (by decide) h₂
    simpa only [Nat.mul_succ, Nat.add_assoc] using h₁

/-- The global weak inequality can be chained after the first strict odd step. -/
theorem path_bound {x t q z : Nat} (h : Path x t q z) :
    2^t * z ≤ 4^q * x := by
  induction h with
  | here => simp
  | even tail ih =>
    calc
      _ = 2 * (2^_ * _) := by simp only [Nat.pow_succ, Nat.mul_comm, Nat.mul_left_comm]
      _ ≤ 2 * (4^_ * _) := Nat.mul_le_mul_left 2 ih
      _ = _ := by simp only [Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc]
  | @odd x y t q z edge tail ih =>
    have step_le : 2*y ≤ 4*x := by omega
    calc
      _ = 2 * (2^t*z) := by simp only [Nat.pow_succ, Nat.mul_comm, Nat.mul_left_comm]
      _ ≤ 2 * (4^q*y) := Nat.mul_le_mul_left 2 ih
      _ = 4^q * (2*y) := by simp only [Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc]
      _ ≤ 4^q * (4*x) := Nat.mul_le_mul_left _ step_le
      _ = _ := by simp only [Nat.pow_succ, Nat.mul_assoc]

theorem first_odd_strict {x y t q z : Nat} (hx : 1 < x)
    (edge : 2*y = 3*x+1) (tail : Path y t q z) :
    2^(t+1) * z < 4^(q+1) * x := by
  have step_lt : 2*y < 4*x := by omega
  calc
    _ = 2 * (2^t*z) := by simp only [Nat.pow_succ, Nat.mul_comm, Nat.mul_left_comm]
    _ ≤ 2 * (4^q*y) := Nat.mul_le_mul_left 2 (path_bound tail)
    _ = 4^q * (2*y) := by simp only [Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc]
    _ < 4^q * (4*x) := Nat.mul_lt_mul_of_pos_left step_lt (Nat.pow_pos (by decide))
    _ = _ := by simp only [Nat.pow_succ, Nat.mul_assoc]

/-- Input is an actual native odd edge followed by any counted path to one.
    The left path starts at a smaller power of two, the right at a
    dyadic lift of the given source. -/
theorem standard_descent {x y t q : Nat} (hx : 1 < x)
    (edge : 2*y = 3*x+1) (tail : Path y t q 1) :
    ∃ j a L Q : Nat, 2^a < 2^j*x ∧
      Path (2^a) L Q 1 ∧ Path (2^j*x) L Q 1 := by
  let Q := q+1
  let T := t+1
  let j := 2*Q
  have hx_path : Path x T Q 1 := Path.odd edge tail
  have source_path := leading_even hx_path j
  have small_path := leading_even (standard_laps Q) T
  have less := first_odd_strict hx edge tail
  refine ⟨j, T, j+T, Q, ?_, ?_, source_path⟩
  · simpa only [Q, T, j, Nat.pow_mul, Nat.mul_one] using less
  · simpa only [j, Nat.mul_one, Nat.add_comm] using small_path

end ProtectedTower
