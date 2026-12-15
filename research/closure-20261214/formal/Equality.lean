import Std

/-!
The finite model in EQUALITY.md. Reverse time, from an odd
arrival to the previous odd departure. Entropy and stationarity
arguments are outside Lean.
-/
namespace Collatz.Gaps.Equality

abbrev Cell := Fin 6
abbrev Node := Cell × Bool

def units : List Cell := List.finRange 6

def nodes : List Node :=
  units.flatMap fun c => [(c,false), (c,true)]

def residue (c : Cell) : Nat := c.val + c.val / 2 + 1

def gap (x : Node) : Nat :=
  match residue x.1 with
  | 1 => if x.2 then 4 else 2
  | 2 => if x.2 then 1 else 3
  | 4 => 2
  | 5 => 3
  | 7 => 4
  | _ => 1

def flag (x : Node) : Bool :=
  if residue x.1 = 4 then !x.2 else x.2

def legal (x : Node) (c : Cell) : Bool :=
  (2^gap x * residue x.1) % 9 == (3 * residue c + 1) % 9

def edge (x y : Node) : Bool :=
  legal x y.1 && flag x == y.2

theorem data :
    units.map residue = [1,2,4,5,7,8] ∧
    nodes.length = 12 ∧
    nodes.Nodup ∧
    nodes.map gap = [2,4,3,1,2,2,3,3,4,4,1,1] ∧
    (nodes.map gap).sum = 30 := by
  decide

theorem balanced :
    (nodes.all fun x =>
      ((nodes.filter (edge x)).length == 3) &&
      ((nodes.filter fun y => edge y x).length == 3)) = true := by
  decide

theorem eachFlag :
    (units.all fun c => [false,true].all fun s =>
      ((units.filter fun d => legal (d,s) c).length == 3)) = true := by
  decide

def twoSteps (x z : Node) : Bool :=
  nodes.any fun y => edge x y && edge y z

def fourSteps (x z : Node) : Bool :=
  nodes.any fun y => twoSteps x y && twoSteps y z

set_option maxHeartbeats 2000000 in
theorem mixing :
    (nodes.all fun x => nodes.all fun y => fourSteps x y) = true := by
  decide +kernel

def visits : List (Nat × Bool) :=
  nodes.flatMap fun x =>
    (List.range (gap x)).map fun j =>
      (2^j * residue x.1 % 9, j+1 == gap x)

theorem tower :
    (units.map fun c =>
      (visits.filter fun v => v.1 == residue c).length) =
        [6,8,4,4,2,6] ∧
    (units.map fun c =>
      (visits.filter fun v => v.1 == residue c && v.2).length) =
        [0,6,0,0,0,6] := by
  decide

end Collatz.Gaps.Equality
