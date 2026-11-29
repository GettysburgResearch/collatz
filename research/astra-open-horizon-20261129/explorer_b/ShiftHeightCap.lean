import Std

namespace CollatzHorizon.ShiftHeightCap

/-- Twice the next shifted numerator d(1+x). -/
def edge (d z : Nat) : Bool → Nat
  | false => z + d
  | true => 3 * z

def cost (yb xb : Bool) : Nat :=
  if yb && !xb then 1 else 0

theorem capStep (d x y k : Nat) (yb xb : Bool) (hy : d ≤ y)
    (hk : 1 ≤ k) (bound : y ≤ k*x) :
    edge d y yb ≤ (k*3^(cost yb xb))*edge d x xb := by
  have hd : d ≤ k*d := by
    simpa using Nat.mul_le_mul_right d hk
  cases yb <;> cases xb <;>
    simp only [edge, cost, Bool.not_false, Bool.not_true, Bool.false_and,
      Bool.true_and, Bool.false_eq_true, ite_false, ite_true, Nat.pow_zero,
      Nat.pow_one, Nat.mul_one] <;> grind

/-- The two coordinates obey physical halved edges at every date. -/
inductive Trace (d : Nat) : Nat → Nat → List (Bool × Bool) → Nat → Nat → Prop where
  | nil (x y : Nat) : Trace d x y [] x y
  | cons (x y nx ny X Y : Nat) (yb xb : Bool) (rest : List (Bool × Bool))
      (positive : d ≤ y) (hx : 2*nx = edge d x xb) (hy : 2*ny = edge d y yb)
      (tail : Trace d nx ny rest X Y) : Trace d x y ((yb, xb)::rest) X Y

def costSum : List (Bool × Bool) → Nat
  | [] => 0
  | (yb,xb)::rest => cost yb xb + costSum rest

theorem propagate {d x y X Y : Nat} {w : List (Bool × Bool)}
    (tr : Trace d x y w X Y) (k : Nat) (hk : 1 ≤ k) (hb : y ≤ k*x) :
    Y ≤ (k*3^(costSum w))*X := by
  induction tr generalizing k with
  | nil => simpa [costSum] using hb
  | cons x y nx ny X Y yb xb rest positive hx hy tail ih =>
    have hs := capStep d x y k yb xb positive hk hb
    rw [← hx, ← hy] at hs
    have hb' : ny ≤ (k*3^(cost yb xb))*nx := by
      have he : (k * 3 ^ cost yb xb) * (2 * nx) = 2 * ((k * 3 ^ cost yb xb) * nx) := by
        ac_rfl
      rw [he] at hs
      omega
    have hk' : 1 ≤ k*3^(cost yb xb) := Nat.mul_pos hk (Nat.pow_pos (by decide))
    simpa [costSum, Nat.pow_add, Nat.mul_assoc] using ih _ hk' hb'

#print axioms capStep
#print axioms propagate

end CollatzHorizon.ShiftHeightCap
