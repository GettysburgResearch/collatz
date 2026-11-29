import Std

namespace CollatzHorizon.SignedPeriodicCaps

/-- Three times the previous magnitude numerator for a negative orbit. -/
def negReverse (d z : Nat) : Bool → Nat
  | false => 6*z
  | true => 2*z+d

/-- Only a reverse even numerator above a reverse odd comparator costs 3. -/
def backCost (yb xb : Bool) : Nat :=
  if !yb && xb then 3 else 1

theorem negativeReverseCap (d x y k : Nat) (yb xb : Bool) (hd : d ≤ x)
    (hk : 1 ≤ k) (hb : y ≤ k*x) :
    negReverse d y yb ≤ (k*backCost yb xb)*negReverse d x xb := by
  have hd' : d ≤ k*d := by simpa using Nat.mul_le_mul_right d hk
  have hdx : d ≤ k*x := by
    have h := Nat.mul_le_mul_right x hk
    omega
  cases yb <;> cases xb <;> simp [negReverse, backCost] <;> grind

/-- Twice the next shifted negative magnitude and positive height. -/
def negFwd (d z : Nat) : Bool → Nat
  | false => z-d
  | true => 3*z

def posFwd (d z : Nat) : Bool → Nat
  | false => z+d
  | true => 3*z

def fwdCost (yb xb : Bool) : Nat :=
  if yb && !xb then 3 else 1

theorem negativePositiveCap (d x y k : Nat) (yb xb : Bool) (hb : y ≤ k*x) :
    negFwd d y yb ≤ (k*fwdCost yb xb)*posFwd d x xb := by
  cases yb <;> cases xb <;> simp [negFwd, posFwd, fwdCost] <;> grind

#print axioms negativeReverseCap
#print axioms negativePositiveCap

end CollatzHorizon.SignedPeriodicCaps
