import Std

/-!
Finite arithmetic behind the unweighted critical interval.
The arrival counts and asymptotic estimates are external.
-/
namespace Pointwise63.Critical

def T (x : Nat) : Nat := if x % 2 = 0 then x/2 else (3*x+1)/2

def run (x : Nat) : Nat → Nat
  | 0 => x
  | n+1 => T (run x n)

theorem split_run (x t s : Nat) : run x (t+s) = run (run x t) s := by
  induction s with
  | zero => rfl
  | succ s ih => rw [Nat.add_succ,run,ih,run]

theorem cut (x t s : Nat) : run x t ≤ 2^s * run x (t+s) := by
  induction s with
  | zero => simp
  | succ s ih =>
    rw [Nat.pow_succ,Nat.add_succ,run,Nat.mul_assoc]
    apply Nat.le_trans ih
    apply Nat.mul_le_mul_left
    unfold T
    split <;> omega

theorem coast (z e : Nat) : run (2^e*z) e = z := by
  induction e with
  | zero => simp [run]
  | succ e ih =>
    rw [Nat.pow_succ,Nat.add_comm,split_run]
    have h : run (2^e*2*z) 1 = 2^e*z := by
      rw [run,run,Nat.mul_comm (2^e),Nat.mul_assoc]
      unfold T
      split <;> omega
    rw [h,ih]

theorem from_parent {w z k : Nat} (odd : w%2 = 1)
    (link : 3*w+1 = 2^(k+1)*z) : run w (k+1) = z := by
  rw [Nat.add_comm,split_run]
  have h : run w 1 = 2^k*z := by
    rw [run,run]
    unfold T
    rw [link,Nat.pow_succ,Nat.mul_comm (2^k),Nat.mul_assoc]
    split <;> omega
  rw [h,coast]

theorem same_sign {x y z w k t i : Nat} (odd : w%2 = 1)
    (link : 3*w+1 = 2^(k+1)*z)
    (high : run x (t+(k+1)) = z) (low : run y t = w) :
    run x (t+(k+1)+i) % 2 = run y (t+(k+1)+i) % 2 := by
  rw [split_run x _ i, split_run y _ i,high,split_run,low,from_parent odd link]

theorem unique_time {x z t s : Nat} (one : run x t = z)
    (two : run x (t+s) = z)
    (aperiodic : ∀ u : Nat, 0 < u → run z u ≠ z) : s = 0 := by
  rw [split_run,one] at two
  exact Nat.eq_zero_of_not_pos (fun p => aperiodic s p two)

/-- A = 2^e z Y, K = 2^e X, U = 2^e x_high and L = 2^e x_low.
    Multiplication by a further common factor is allowed. -/
theorem separate {A K U L Y : Int} (_pos : 0 < Y) (large : 6*Y ≤ A)
    (left : 3*A - 2*Y < 6*K) (right : 6*K < 3*A - Y)
    (hi : 10*A - Y < 10*U) (hu : U < A)
    (lo : 2*A - 3*Y < 2*L) (lu : L < A-Y) :
    K < L ∧ U < 3*K ∧ Y < 5*(U-2*K) ∧ Y < 5*(2*K-L) := by
  omega

def excess (weight : Int) (odd marked : Bool) : Int :=
  if marked && ((odd && decide (0 < weight)) || (!odd && decide (weight < 0)))
  then weight.natAbs else 0

theorem lower (weight : Int) (odd marked : Bool) :
    -(weight.natAbs : Int) + 2 * excess weight odd marked ≤
      (if odd then weight else -weight) := by
  unfold excess
  cases odd <;> cases marked <;> simp <;> (try split) <;> omega

theorem one_charged {K U L Y : Int} (odd : Bool) (pos : 0 < Y)
    (hi : Y < 5*(U-2*K)) (lo : Y < 5*(2*K-L)) :
    Y < 5*(excess (U-2*K) odd true + excess (L-2*K) odd true) := by
  unfold excess
  cases odd <;> simp <;> split <;> split <;> omega

end Pointwise63.Critical

#print axioms Pointwise63.Critical.cut
#print axioms Pointwise63.Critical.same_sign
#print axioms Pointwise63.Critical.unique_time
#print axioms Pointwise63.Critical.separate
#print axioms Pointwise63.Critical.lower
#print axioms Pointwise63.Critical.one_charged
