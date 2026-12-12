import Std
/-!
Five shortcut bits form a law on Z/32 by their initial residue.
The two integer calculations below check its fourth additive energy
at two tilts, before and after charging the largest suffix excess.
All denominators are cleared. No floating-point operations are used.
-/
namespace Free

def count : Nat → Nat → Nat
  | 0, _ => 0
  | d+1, a => a%2 + count d (if a%2=0 then a/2 else (3*a+1)/2)

def weight (u a : Nat) : Nat :=
  let h := count 5 a
  u^h * 100000^(5-h)

def convolution (u a : Nat) : Nat :=
  ((List.range 32).map fun i =>
    weight u i * weight u ((a+32-i)%32)).sum

def energy (u : Nat) : Nat :=
  ((List.range 32).map fun a => (convolution u a)^2).sum

set_option maxHeartbeats 6000000 in
theorem moments :
    energy 146608 ≤ 1850312^5*100000^15 ∧
    energy 192947 ≤ 2^5*1850312^5*100000^15 ∧
    3*146608^4 ≤ 192947^4 := by decide +kernel

set_option exponentiation.threshold 30000 in
set_option maxHeartbeats 6000000 in
theorem exponent :
    1850312^10000 < 2^42097*100000^10000 ∧
    146608^20000 > 2^11039*100000^20000 ∧
    3^6309 < 2^10000 ∧
    (42097*20000 - 4*6309*11039)*100000 < 93894*3*10000*20000 := by
  decide +kernel

end Free
#print axioms Free.moments
#print axioms Free.exponent
