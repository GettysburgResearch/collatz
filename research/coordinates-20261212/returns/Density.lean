import Std

/-!
Finite inequalities for DENSITY.md. Count configurations ending at
the largest grade among the preceding n paths by x. A singleton,
when present, is followed by a winding-one pair.
-/

namespace ReturnDensity

theorem pair (n x : Int) (lo : 3*n ≤ 5*x) (hi : x ≤ n) :
    5*(5*n-2*x) ≤ 19*n ∧
    3*(5*n-2*x) ≤ 5*(3*n-x) ∧
    5*(3*n-x)-2*n ≤ 10*n ∧
    3*(5*(3*n-x)-2*n) ≤ 5*(3*(3*n-x)-n) := by omega

-- In the two-level case k columns occupy the lower level.
theorem cross (k : Int) :
    k*(128-k) ≤ 4096 := by
  have h : 0 ≤ (k-64)*(k-64) := by
    by_cases hk : 0 ≤ k-64
    · exact Int.mul_nonneg hk hk
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  rw [Int.sub_mul, Int.mul_sub, Int.mul_sub] at h
  rw [Int.mul_sub, Int.mul_comm k 128]
  rw [Int.mul_comm k 64] at h
  omega

set_option exponentiation.threshold 200000 in
theorem constants :
    2^158496 < 3^100000 ∧ 3^100000 < 2^158497 ∧
    13^1000 < 2^3701 ∧
    5^1000 < 3^1000 * 2^737 ∧ 6^1000 < 5^1000 * 2^264 ∧
    19^10000 < 5^10000 * 2^19261 ∧ 10^1000 < 2^3322 ∧
    41503^2 > 172*10000000 ∧
    828*10000000 + 737*41504*100 + 58497*16994 + 264*11604*100 <
      1266*10000000 ∧
    828*1000+737*201 < 977*1000 ∧
    58497*111604 < 653*10000000 ∧
    1266+828 < 4*525 ∧
    2*1266*653 < 525*(653+2*1266) ∧
    24512*19261+16994*33220 < 1037*1000000 ∧
    1041*4096 < 525*(128*127/2) ∧
    332*3005 < 1000000 ∧ 525*100000 < 332*158496 := by
  decide +kernel

#print axioms pair
#print axioms cross
#print axioms constants

end ReturnDensity
