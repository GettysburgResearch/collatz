import Std

/-!
Finite arithmetic for DYNAMICS_GRID.md, §2.  A path supplies the actual
odd states and the exact exponents by a local equality and oddness.
All bounds are in integers after clearing positive denominators.
No assertion about real densities or universal convergence is made.
-/

namespace DynamicsGrid

def clock (g : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => clock g n + g n

def intercept (g : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => 3 * intercept g n + 2 ^ clock g n

structure Path (x g : Nat → Nat) : Prop where
  odd : ∀ n, x n % 2 = 1
  step : ∀ n, 2 ^ g n * x (n+1) = 3 * x n + 1

variable {x g : Nat → Nat}

theorem Path.positive (h : Path x g) (n : Nat) : 1 ≤ x n := by
  have := h.odd n
  omega

theorem Path.affine (h : Path x g) (j : Nat) :
    2 ^ clock g j * x j = 3 ^ j * x 0 + intercept g j := by
  induction j with
  | zero => simp [clock, intercept]
  | succ j ih =>
    rw [clock, Nat.pow_add, Nat.mul_assoc, h.step, Nat.mul_add,
        Nat.mul_one, Nat.mul_left_comm, ih, Nat.mul_add, intercept, Nat.pow_succ]
    rw [← Nat.add_assoc, Nat.mul_comm (3 ^ j) 3, Nat.mul_assoc]

theorem Path.affineLower (h : Path x g) (j : Nat) :
    3 ^ j * x 0 ≤ 2 ^ clock g j * x j := by
  rw [h.affine]
  omega

theorem Path.highBound (h : Path x g) (j : Nat)
    (high : ∀ i, i < j → 3 ≤ x i) :
    3 ^ j * 2 ^ clock g j * x j ≤ 10 ^ j * x 0 := by
  induction j with
  | zero => simp [clock]
  | succ j ih =>
    have loc : 3 * (2 ^ g j * x (j + 1)) ≤ 10 * x j := by
      rw [h.step]
      have := high j (by omega)
      omega
    have prev := ih (fun i hi => high i (by omega))
    calc
      3 ^ (j+1) * 2 ^ clock g (j+1) * x (j+1) =
          (3 ^ j * 2 ^ clock g j) * (3 * (2 ^ g j * x (j+1))) := by
        rw [clock, Nat.pow_add 2, Nat.pow_succ 3]
        ac_rfl
      _ ≤ (3 ^ j * 2 ^ clock g j) * (10 * x j) := Nat.mul_le_mul_left _ loc
      _ = 10 * (3 ^ j * 2 ^ clock g j * x j) := by ac_rfl
      _ ≤ 10 * (10 ^ j * x 0) := Nat.mul_le_mul_left _ prev
      _ = 10 ^ (j+1) * x 0 := by rw [Nat.pow_succ]; ac_rfl

/-- The estimate a_j(x) ≤ x(5/6)^j applies through the first arrival. -/
theorem Path.beforeArrival (h : Path x g) (j : Nat)
    (before : ∀ i, i < j → x i ≠ 1) :
    6 ^ j * 2 ^ clock g j ≤ 5 ^ j * 4 ^ j * x 0 := by
  have high : ∀ i, i < j → 3 ≤ x i := by
    intro i hi
    have := h.odd i
    have := before i hi
    omega
  have upper := h.highBound j high
  have shorter : 3 ^ j * 2 ^ clock g j ≤ 10 ^ j * x 0 := by
    exact Nat.le_trans (Nat.le_mul_of_pos_right _ (h.positive j)) upper
  calc
    6 ^ j * 2 ^ clock g j = 2 ^ j * (3 ^ j * 2 ^ clock g j) := by
      rw [← Nat.mul_assoc, ← Nat.mul_pow]
    _ ≤ 2 ^ j * (10 ^ j * x 0) := Nat.mul_le_mul_left _ shorter
    _ = 5 ^ j * 4 ^ j * x 0 := by
      rw [← Nat.mul_assoc, ← Nat.mul_pow, ← Nat.mul_pow]

theorem Path.unitStep (h : Path x g) (j : Nat) (hit : x j = 1) :
    g j = 2 ∧ x (j+1) = 1 := by
  have eq := h.step j
  rw [hit] at eq
  have := h.odd (j+1)
  match he : g j with
  | 0 => rw [he] at eq; simp at eq; omega
  | 1 => rw [he] at eq; simp at eq; omega
  | 2 => rw [he] at eq; simp at eq; omega
  | a+3 =>
    change g j = a+3 at he
    rw [he, Nat.pow_add, Nat.mul_comm (2^a), Nat.mul_assoc] at eq
    have bad : 8 * (2 ^ a * x (j+1)) = 4 := eq
    omega

/-- Arrival at one freezes the normalized multiplier at every later date. -/
theorem Path.afterArrival (h : Path x g) (k : Nat) (hit : x k = 1) (r : Nat) :
    x (k+r) = 1 ∧ 2 ^ clock g (k+r) = 2 ^ clock g k * 4 ^ r := by
  induction r with
  | zero => simp [hit]
  | succ r ih =>
    have step := h.unitStep (k+r) ih.1
    refine ⟨step.2, ?_⟩
    rw [← Nat.add_assoc, clock, step.1, Nat.pow_add, ih.2, Nat.pow_succ 4,
        Nat.mul_assoc]

#print axioms Path.affine
#print axioms Path.beforeArrival
#print axioms Path.afterArrival

end DynamicsGrid
