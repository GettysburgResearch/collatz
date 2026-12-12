import Std

/-!
Difference alphabet for three ranks. Digits for an isolated day are 0,1.
For a two-day letter the alphabet 00,01,11 becomes 0,2,5. A shape is the
pair of outer digits less the middle digit. Costs are hundredths of a bit.
-/
namespace TripleCodes

def shape (x y z : Int) := (x-y,z-y)

def alphabet (a : List Int) (m i : Int) : List (Int × Int) :=
  ((a.flatMap fun x => a.flatMap fun y => a.filterMap fun z =>
    if (x-2*y+z)%m=i then some (shape x y z) else none)).eraseDups

def sizes (a : List Int) (m : Nat) :=
  (List.range m).map fun (i : Nat) => (alphabet a m i).length

theorem single : sizes [0,1] 3 = [1,3,3] := by decide +kernel
theorem paired : sizes [0,2,5] 9 = [1,5,2,3,3,3,3,4,1] := by
  set_option maxRecDepth 6000 in
  set_option maxHeartbeats 2000000 in
  decide +kernel

theorem round_costs :
    2^100 ≤ (2:Nat)^100 ∧ 3^100 ≤ (2:Nat)^159 ∧
    4^100 ≤ (2:Nat)^200 ∧ 5^100 ≤ (2:Nat)^233 ∧
    3^75 ≤ (2:Nat)^119 := by decide +kernel

def cost (x y z : Int) : Nat :=
  [0,233,100,159,159,159,159,200,0][((x-2*y+z)%9).toNat]?.getD 0

def triple (x y z : Int) := cost x y z + cost y x z + cost x z y

theorem classes :
    triple 0 0 0=0 ∧ triple 2 2 2=0 ∧ triple 5 5 5=0 ∧
    triple 0 0 2≤360 ∧ triple 0 0 5≤360 ∧
    triple 0 2 2≤561 ∧ triple 0 5 5≤561 ∧
    triple 2 2 5≤561 ∧ triple 2 5 5≤561 ∧
    triple 0 2 5≤666 := by decide +kernel

-- The contrasts for a paired letter instead of two single letters.
theorem pairs {u v h h' s t x y z a b c : Int}
    (ru : u%9=1) (rv : v%9=2)
    (e : 2*s=3*t+h) (f : h=(v-u)*x-v*y+u*z)
    (g : h'=(v-u)*a-v*b+u*c) :
    (3*s*2+2*h')%9 = ((3*x+2*a)-2*(3*y+2*b)+(3*z+2*c))%9 := by
  have U : u=9*(u/9)+1 := by omega
  have V : v=9*(v/9)+2 := by omega
  have d : 3*s*2+2*h'= ((3*x+2*a)-2*(3*y+2*b)+(3*z+2*c))+
       9*(t+(v/9-u/9)*(3*x+2*a)-v/9*(3*y+2*b)+u/9*(3*z+2*c)) := by
    grind
  rw [d, Int.add_mul_emod_self_left]

-- Homogeneous integer certificate for the cubic inequality, also valid
-- on rational probabilities by clearing the common denominator.
theorem cubic (a n : Int) (ha : 0≤a) (hn : a≤n) :
    720*a*a*(n-a)+1227*a*(n-a)^2+238*(n-a)^3 ≤ 308*n^3 := by
  let z := 25*a-7*n
  let w := 12*z-2*n
  have id : 15625*(308*n^3-(720*a*a*(n-a)+1227*a*(n-a)^2+238*(n-a)^3)) =
     6344*n*n*n+66*w*w*n+5505*z*z*n+6725*z*z*(n-a) := by
    dsimp [z,w]
    grind
  have pn : 0≤n := by omega
  have q (x y k : Int) (py : 0≤y) (pk : 0≤k) : 0≤k*x*x*y := by
    rw [Int.mul_assoc k]
    have h : 0≤x*x := by
      by_cases j : 0≤x
      · exact Int.mul_nonneg j j
      · have r := Int.mul_nonneg (show 0≤ -x by omega) (show 0≤ -x by omega)
        rw [Int.neg_mul_neg] at r
        exact r
    exact Int.mul_nonneg (Int.mul_nonneg pk h) py
  have := q n n 6344 pn (by decide)
  have := q w n 66 pn (by decide)
  have := q z n 5505 pn (by decide)
  have := q z (n-a) 6725 (by omega) (by decide)
  omega

end TripleCodes

#print axioms TripleCodes.single
#print axioms TripleCodes.paired
#print axioms TripleCodes.round_costs
#print axioms TripleCodes.classes
#print axioms TripleCodes.pairs
#print axioms TripleCodes.cubic
