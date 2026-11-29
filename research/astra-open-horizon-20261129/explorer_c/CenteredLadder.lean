import Std

namespace CenteredLadder

def shifted (m : Nat) : Nat :=
  if m % 2 = 0 then 3 * m / 2 else (m+1)/2

def iter (f : Nat → Nat) : Nat → Nat → Nat
  | 0, n => n
  | k+1, n => iter f k (f n)

theorem shifted_even (m : Nat) : shifted (2*m) = 3*m := by
  simp [shifted, Nat.mul_left_comm]

/-- Simultaneous halving and tripling gives the exact finite valuation
    ladder underlying every centered Gibbs weight, without probabilities. -/
theorem shifted_ladder (k m : Nat) :
    iter shifted k (2^k*m) = 3^k*m := by
  induction k generalizing m with
  | zero => simp [iter]
  | succ k ih =>
    rw [Nat.pow_succ, Nat.mul_right_comm (2^k) 2 m, Nat.mul_comm _ 2]
    rw [iter, shifted_even, Nat.mul_left_comm 3 (2^k), ih]
    simp [Nat.pow_succ, Nat.mul_assoc]

#print axioms shifted_even
#print axioms shifted_ladder

end CenteredLadder
