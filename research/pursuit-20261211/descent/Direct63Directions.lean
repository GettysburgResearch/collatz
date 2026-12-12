import Std

/-!
Finite weighted residue calculations for DIRECTIONS.md.
The weights in this file have been multiplied by 100.
-/

namespace Direct63Directions

def letters (a : Nat) : List Nat :=
  if a = 2 then [0,1,2] else [0,2,7,3,6,5,4]

def modulus (a : Nat) : Nat := if a = 2 then 3 else 9

def premium (a : Nat) : Nat := if a = 2 then 346 else 639

def weight (a d : Nat) := if d = 0 then premium a else 100

/-- Weighted ordered two-letter sums in the corresponding residue group. -/
def pairMass (a r : Nat) : Nat :=
  ((letters a).map fun x =>
    ((letters a).map fun y =>
      if (x+y) % modulus a = r then weight a x * weight a y else 0).sum).sum

/-- The two positive copies have sum r+e and the negative copies have sum r. -/
def moment (a e : Nat) : Nat :=
  ((List.range (modulus a)).map fun r =>
    pairMass a ((r+e)%modulus a) * pairMass a r).sum

def check (a : Nat) : Bool :=
  (List.range (modulus a)).all fun e =>
    decide (a^6 * moment a e * 100^4 ≤ (premium a)^8)

set_option maxHeartbeats 5000000 in
theorem finiteTest : check 2 = true ∧ check 3 = true := by decide +kernel

theorem adaptiveMoment {a e : Nat} (ha : a = 2 ∨ a = 3) (he : e < modulus a) :
    a^6 * moment a e * 100^4 ≤ (premium a)^8 := by
  have ht : check a = true := by
    rcases ha with rfl | rfl
    · exact finiteTest.1
    · exact finiteTest.2
  unfold check at ht
  exact of_decide_eq_true (List.all_eq_true.mp ht e (List.mem_range.mpr he))

set_option exponentiation.threshold 100000 in
set_option maxHeartbeats 5000000 in
theorem rate :
    346^4000 < 2^7164 * 100^4000 ∧
    639^8000 < 2^21411 * 100^8000 ∧
    2^15849 < 3^10000 ∧ 3^10000 < 2^15850 ∧
    1700*7960 + 4151*11895 < 3970*15849 := by decide +kernel

end Direct63Directions

#print axioms Direct63Directions.adaptiveMoment
#print axioms Direct63Directions.rate
