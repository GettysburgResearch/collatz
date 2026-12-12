import Std

/-!
Finite fourth moments and the exact rational inequalities in AXES.md.
The subspace and counting arguments in that file are separate written proofs.
-/

namespace AxisRates

def singleton : List Nat := [1,2]
def triangle : List Nat := [2,3,4,5,6,7]

def copies (m : Nat) (s : List Nat) : Nat → List Nat
  | 0 => [0]
  | n+1 => (copies m s n).flatMap (fun x => s.map (fun y => (x + y) % m))

def moment (m : Nat) (s : List Nat) (n : Nat) :=
  ((copies m s n).filter (· == 0)).length

theorem localMoments :
    ([1,2,3,4].map (moment 3 singleton) = [0,2,2,6]) ∧
    ([1,2,3,4].map (moment 9 triangle) = [0,6,20,154]) := by
  decide +kernel

/-- Fourth moment for integer weights on zero and the signed axes. -/
def fourth (a v : Nat) (x : List Nat) : Nat :=
  let m₂ := if a == 2 then 2 else 6
  let m₃ := if a == 2 then 2 else 20
  let m₄ := if a == 2 then 6 else 154
  let s₂ := (x.map (· ^ 2)).sum
  let s₃ := (x.map (· ^ 3)).sum
  let s₄ := (x.map (· ^ 4)).sum
  v ^ 4 + 6*v^2*m₂*s₂ + 4*v*m₃*s₃ + m₄*s₄ + 3*m₂^2*(s₂^2 - s₄)

/-- Each stored factor is measured in thousandths. At an intermediate
stage the weight on axis k equals old[k]^2 / (1000 * new[k]). -/
def interim (a z : Nat) (old new : List Nat) : Nat × Nat :=
  let d := new.prod
  let y := (List.zip old new).map (fun (p,q) => p^2 * (d / q))
  (fourth a (z*d) y, (1000*d)^4)

/-- Integer numerators and denominators after three Cauchy splittings. -/
def pressure (a z v : Nat) (A B C : List Nat) : Nat × Nat :=
  let e₁ := interim a z [1000] A
  let e₂ := interim a z (A ++ [1000]) B
  let e₃ := interim a z (B ++ [1000]) C
  let e₄ := fourth a v (C ++ [1000])
  (e₁.1^4 * e₂.1^2 * e₃.1 * e₄, e₁.2^4 * e₂.2^2 * e₃.2 * 1000^4)

def P₂ := pressure 2 2626 3215 [1305] [1639,1251] [2001,1523,1216]
def P₃ := pressure 3 4620 5746 [1313] [1661,1265] [2047,1559,1232]

theorem axisMargin :
    2^39 * 1000^28 ≤ 2626^28 ∧
    3^39 * 1000^28 ≤ 4620^28 ∧
    2626^32 * 1000^32 * P₂.1 < 3215^64 * P₂.2 ∧
    4620^32 * 1000^32 * P₃.1 < 5746^64 * P₃.2 := by
  decide +kernel

set_option exponentiation.threshold 16000 in
theorem rate :
    2^15849 < 3^10000 ∧ 3^200 < 2^317 ∧
    3215^1000 < 2^1685 * 1000^1000 ∧
    5746^1000 < 2^2523 * 1000^1000 ∧
    (1700*1685 + 4151*2523)*7 < 393 * 15849 * 15 := by
  decide +kernel

#print axioms localMoments
#print axioms axisMargin
#print axioms rate

end AxisRates
