import Std

namespace CollatzHorizon.SparsePowerParity

/-- Chronological words are accumulated by appending the most recent bit. -/
inductive ClearedTrace (start : Int) : Nat → Nat → Nat → Int → Prop where
  | nil : ClearedTrace start 0 0 0 start
  | even {t q D x : _} (prior : ClearedTrace start t q D x) (y : Int)
      (edge : 2*y=x) : ClearedTrace start (t+1) q D y
  | odd {t q D x : _} (prior : ClearedTrace start t q D x) (y : Int)
      (edge : 2*y=3*x+1) : ClearedTrace start (t+1) (q+1) (3*D+2^t) y

theorem affine {n t q D x} (w : ClearedTrace n t q D x) :
    (2:Int)^t*x = (3:Int)^q*n + D := by
  induction w with
  | nil => simp
  | @even t q D x prior y hy ih =>
    rw [Int.pow_succ, Int.mul_assoc, hy, ih]
  | @odd t q D x prior y hy ih =>
    rw [Int.pow_succ, Int.mul_assoc, hy, Int.pow_succ]
    push_cast
    grind

theorem interceptBound {n t q D x} (w : ClearedTrace n t q D x) :
    D + 2^t ≤ 3^t := by
  induction w with
  | nil => decide
  | even _ _ _ ih => simp only [Nat.pow_succ]; omega
  | odd _ _ _ ih => simp only [Nat.pow_succ]; omega

theorem sparseResidual {A g B : Int} {k t q D : Nat} {x : Int}
    (w : ClearedTrace (A*g^k+B) t q D x) (d p : Int) :
    2^t*(d*x-p) =
      (d*3^q*A)*g^k + (d*(3^q*B+D) - 2^t*p) := by
  have h := affine w
  grind

#print axioms affine
#print axioms interceptBound
#print axioms sparseResidual

end CollatzHorizon.SparsePowerParity
