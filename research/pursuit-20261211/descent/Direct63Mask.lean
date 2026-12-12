import Std

/-!
Local fourth and fifth moments of the inverse carry weights, with
denominators suppressed. The first list uses digits 0 and 1, the
second 0, 2 and 5. Pair sums are subtracted from pair sums.
-/
namespace Direct63.Mask

def raw (A : List Nat) (c : Nat) : List Nat :=
  A.flatMap fun x => A.flatMap fun y => A.flatMap fun z => A.map fun w => x+y+c-z-w

def single := [1,4,6,4,1]
def tri := [1,0,2,2,1,8,1,8,8,2,15,2,8,8,1,8,1,2,2,0,1]

theorem hist :
    (List.range 5).map (fun v => (raw [0,1] 2).count v) = single ∧
    (List.range 21).map (fun v => (raw [0,2,5] 10).count v) = tri := by
  decide +kernel

def triangle : Nat → Nat → Nat
  | 0, _ => 1
  | k+1, n =>
    let v := 8*n + 2*2187 + 10
    let z := v/9
    match v%9 with
    | 0 => triangle k z + 2 * triangle k (z-1) + 2 * triangle k (z-2)
    | 1 => 15 * triangle k (z-1)
    | 2 => 2 * triangle k z + 2 * triangle k (z-1) + triangle k (z-2)
    | 3 => 2 * triangle k z + 8 * triangle k (z-1)
    | 4 => triangle k z + 8 * triangle k (z-1)
    | 5 => 8 * triangle k z + triangle k (z-1)
    | 6 => triangle k z + 8 * triangle k (z-1)
    | 7 => 8 * triangle k z + triangle k (z-1)
    | _ => 8 * triangle k z + 2 * triangle k (z-1)

def weight (k n : Nat) :=
  let v := 4*n + 2*2187 + 2
  let z := v/3
  match v%3 with
  | 0 => triangle k z + 4 * triangle k (z-1)
  | 1 => 4 * triangle k z + triangle k (z-1)
  | _ => 6 * triangle k z

def moment (k m : Nat) :=
  ((List.range (3^(2*k+1))).map (fun n => (weight k n)^m)).sum


set_option maxRecDepth 10000 in
set_option maxHeartbeats 40000000 in
theorem moments :
    moment 2 4 = 18905924662802 ∧
    moment 2 5 = 14646700625827386 ∧
    moment 3 4 = 1602750132868123262 ∧
    moment 3 5 = 14979719941659145285146 := by
  decide +kernel

set_option exponentiation.threshold 100000 in
set_option maxHeartbeats 5000000 in
theorem rate :
    (18905924662802 * 14646700625827386^3)^1000 < 1350^19000 * 3^(19*254) ∧
    (1602750132868123262 * 14979719941659145285146^3)^1000 <
         20250^19000 * 3^(19*321) ∧
    3^1000 < 2^1585 ∧
    2481*(173*1585-226*1000) < 120*1000*1000 ∧
    4*2481 > 19*519 := by
  decide +kernel

end Direct63.Mask

#print axioms Direct63.Mask.hist
#print axioms Direct63.Mask.moments
#print axioms Direct63.Mask.rate
