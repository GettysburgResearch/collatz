import Std

/-!
Integer version of the high-interval bound in SKIP §3. The floor
is imposed only BEFORE the trial date. Main theorem: skipWindow.
No asymptotics, probability assumptions, or real logarithms.
-/
namespace CollatzSkip

def T (x : Nat) : Nat := (3^(x%2)*x + x%2)/2

def state (x : Nat) : Nat → Nat
  | 0 => x
  | i+1 => T (state x i)

def odds (x : Nat) : Nat → Nat
  | 0 => 0
  | i+1 => odds x i + state x i % 2

theorem shortcut (x : Nat) : 2*T x = 3^(x%2)*x+x%2 := by
  unfold T
  rcases (show x%2=0 ∨ x%2=1 by omega) with h|h <;> rw [h] <;> simp <;> omega

theorem bounds (x b C j : Nat)
    (floor : ∀ u, u < j → 2^u * 3^b ≤ C * 3^(odds x u)) :
    3^(odds x j) * (3^b*x) ≤ 3^b * 2^j * state x j ∧
    3^b * 2^j * state x j ≤ 3^(odds x j) * (3^b*x + C*j) := by
  induction j with
  | zero => simp [odds, state]
  | succ j ih =>
    obtain ⟨lo, hi⟩ := ih (fun u h => floor u (by omega))
    let y := state x j
    let a := 3^(y%2)
    have ap : 0 < a := Nat.pow_pos (by decide)
    have fact : 3^b * 2^(j+1) * state x (j+1) =
        a * (3^b * 2^j * state x j) + 2^j * 3^b * (y%2) := by
      change 3^b * 2^(j+1) * T y = a * (3^b * 2^j * y) + _
      have ef : 2*T y = a*y+y%2 := shortcut y
      rw [Nat.pow_succ, ← Nat.mul_assoc, Nat.mul_assoc (3^b * 2^j), ef]
      grind
    have oddpow : 3^(odds x (j+1)) = 3^(odds x j) * a := by
      rw [odds, Nat.pow_add]
    have fee : 2^j * 3^b * (y%2) ≤ C * 3^(odds x j) * a :=
      Nat.mul_le_mul (floor j (by omega)) (by omega)
    rw [fact, oddpow]
    constructor
    · have := Nat.mul_le_mul_left a lo
      calc
        _ = a * (3^(odds x j) * (3^b*x)) := by grind
        _ ≤ _ := Nat.le_trans this (Nat.le_add_right _ _)
    · calc
        _ ≤ a * (3^(odds x j) * (3^b*x + C*j)) + C * 3^(odds x j) * a :=
            Nat.add_le_add (Nat.mul_le_mul_left a hi) fee
        _ = _ := by grind

/-- The guessed count b is the increment relative to the known departure
    state x. The real count is b+g. For g=0 this includes the real state in
    the tested interval. For g>0 the same interval bounds its rescaling. -/
theorem skipWindow (x b r g : Nat) (count : odds x r = b+g)
    (floor : ∀ u, u < r → 2^u * 3^b ≤ 2^r * 3^(odds x u)) :
    3^g * (3^b*x) ≤ 2^r * state x r ∧
    2^r * state x r ≤ 3^g * (3^b*x + 2^r*r) := by
  obtain ⟨lo,hi⟩ := bounds x b (2^r) r floor
  rw [count, Nat.pow_add, Nat.mul_assoc, Nat.mul_assoc] at lo hi
  have hp : 0 < 3^b := Nat.pow_pos (by decide)
  exact ⟨Nat.le_of_mul_le_mul_left lo hp, Nat.le_of_mul_le_mul_left hi hp⟩

end CollatzSkip
