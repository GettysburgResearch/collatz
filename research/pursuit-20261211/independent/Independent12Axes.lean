import Std

/-!
Finite certificate for the four successive pairings in Independent12Axes.md.
Weights in the transition and moment inequalities are scaled by 10000.
-/
namespace Independent12.Axes

def support (a : Nat) : List Nat :=
  if a = 2 then [1,2] else [2,7,3,6,5,4]

def modulus (a : Nat) : Nat := if a = 2 then 3 else 9

def conv (a : Nat) : Nat → Nat → Nat
  | 0, r => if r % modulus a = 0 then 1 else 0
  | n+1, r => ((support a).map fun u => conv a n (r+u)).sum

def e (a : Nat) : Nat := if a = 2 then 2 else 6
def f (a : Nat) : Nat := if a = 2 then 2 else 20
def g (a : Nat) : Nat := if a = 2 then 6 else 154

set_option maxHeartbeats 2000000 in
theorem counts :
    conv 2 1 0 = 0 ∧ conv 2 2 0 = e 2 ∧ conv 2 3 0 = f 2 ∧ conv 2 4 0 = g 2 ∧
    conv 3 1 0 = 0 ∧ conv 3 2 0 = e 3 ∧ conv 3 3 0 = f 3 ∧ conv 3 4 0 = g 3 := by
  decide +kernel

def squares (w : List Nat) : Nat := (w.map fun x => x^2).sum

def pairs : List Nat → Nat
  | [] => 0
  | x::xs => x^2 * squares xs + pairs xs

def moment (a v : Nat) (w : List Nat) : Nat :=
  v^4 + 6*e a*v^2*squares w + 4*f a*v*(w.map fun x => x^3).sum +
    g a*(w.map fun x => x^4).sum + 6*(e a)^2*pairs w

def scale : Nat := 10000
def z (a : Nat) : Nat := if a = 2 then 28284 else 51961
def v (a : Nat) : Nat := if a = 2 then 34060 else 62850

def rates (a : Nat) : Nat → List Nat
  | 1 => if a = 2 then [2760] else [1510]
  | 2 => if a = 2 then [3660,2860] else [1980,1550]
  | 3 => if a = 2 then [4650,3630,2940] else [2510,1970,1590]
  | _ => []

def costs (a : Nat) : Nat → List Nat
  | 1 => [scale]
  | 2 => if a = 2 then [12811,scale] else [12746,scale]
  | 3 => if a = 2 then [15855,12363,scale] else [15791,12417,scale]
  | 4 => if a = 2 then [19114,14887,12026,scale] else [19120,15063,12104,scale]
  | _ => []

def stage (a k : Nat) : Bool :=
  (List.range k).all fun i =>
    decide (((costs a k)[i]!)^2 * scale ≤
      (costs a (k+1))[i]! * (rates a k)[i]! * z a)

theorem transition :
    (z 2)^2 ≤ 2^3 * scale^2 ∧ (z 3)^2 ≤ 3^3 * scale^2 ∧
    stage 2 1 = true ∧ stage 2 2 = true ∧ stage 2 3 = true ∧
    stage 3 1 = true ∧ stage 3 2 = true ∧ stage 3 3 = true := by
  decide +kernel

def bound (a : Nat) : Bool :=
  decide (a^90 * scale^32 *
     (moment a scale (rates a 1))^4 *
     (moment a scale (rates a 2))^2 *
      moment a scale (rates a 3) *
      moment a (v a) (costs a 4) ≤ (v a)^64)

theorem four_pairings : bound 2 = true ∧ bound 3 = true := by decide +kernel

set_option exponentiation.threshold 100000 in
set_option maxHeartbeats 5000000 in
theorem rate :
    (v 2)^40000 < 2^(9*7859) * scale^40000 ∧
    (v 3)^40000 < 2^(9*11787) * scale^40000 ∧
    2^15849 < 3^10000 ∧ 3^10000 < 2^15850 ∧
    4150*11787 + 1700*7859 < 3930*15850 ∧
    4151*11787 + 1698*7859 < 3930*15849 := by decide +kernel

#print axioms counts
#print axioms transition
#print axioms four_pairings
#print axioms rate

end Independent12.Axes
