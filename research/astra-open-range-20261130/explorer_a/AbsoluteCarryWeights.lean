import Std

namespace Collatz.AbsoluteCarryWeights

set_option maxRecDepth 100000
set_option maxHeartbeats 0

structure Block where
  denom : Nat
  dyadic : Nat
  offset : Nat
  lower : Nat
  deriving DecidableEq

def scale : Nat := 1000000

def weight (m : Nat) : Nat :=
  [0, 2604, 1421, 0, 1692, 1609, 0, 1284, 1330,
   0, 2291, 1814, 0, 1628, 1330, 0, 1130, 1435,
   0, 2028, 1886, 0, 1746, 1424, 0, 1000, 1564][m % 27]!

def singleLowers : List Nat :=
  [863537, 606395, 425824, 299023, 209981, 147453, 103545, 72711,
   51059, 35855, 25178, 17680, 12415, 8718, 6122, 4299, 3019]

def doubleLowers : List Nat :=
  [523645, 367715, 258218, 181326, 127331, 89415, 62789, 44092,
   30962, 21742, 15268, 10721, 7528, 5286, 3712]

def blocks : List Block :=
  (singleLowers.zipIdx.map (fun (lo, i) =>
    { denom := 3, dyadic := 2 ^ (i + 2), offset := 1, lower := lo })) ++
  (doubleLowers.zipIdx.map (fun (lo, i) =>
    { denom := 9, dyadic := 2 ^ (i + 5), offset := 2 ^ (i + 4) + 3, lower := lo }))

def powerCheck (b : Block) : Bool :=
  let top := scale ^ 100 * b.denom ^ 51
  let bottom := b.dyadic ^ 51
  decide (b.lower ^ 100 * bottom ≤ top ∧ top < (b.lower + 1) ^ 100 * bottom)

def contribution (m : Nat) (b : Block) : Nat :=
  let num := b.dyadic * m - b.offset
  if num % b.denom = 0 then b.lower * weight (num / b.denom) else 0

def rowCheck (m : Nat) : Bool :=
  m % 3 == 0 || decide (scale * weight m ≤ (blocks.map (contribution m)).sum)

theorem coefficientCertificate : blocks.length = 32 ∧ blocks.all powerCheck = true := by decide
theorem rowCertificate : (List.range 243).all rowCheck = true := by decide

theorem everyUnitRow (m : Nat) (hm : m < 243) (hu : m % 3 ≠ 0) :
    scale * weight m ≤ (blocks.map (contribution m)).sum := by
  have h := List.all_eq_true.mp rowCertificate m (List.mem_range.mpr hm)
  simpa [rowCheck, hu] using h

end Collatz.AbsoluteCarryWeights

#print axioms Collatz.AbsoluteCarryWeights.coefficientCertificate
#print axioms Collatz.AbsoluteCarryWeights.rowCertificate
#print axioms Collatz.AbsoluteCarryWeights.everyUnitRow
