import Std

namespace CollatzHorizon.SievePredecessors

/-- The integral source attached to a numerator in the coarse ternary row.
The base condition records the congruence at the physical output. -/
theorem rowLedger (slope q b0 z y0 b j : Int)
    (hbase : slope*y0=b0+q*b) :
    slope*(y0+q*j) = q*(b+slope*j-z)+(b0+q*z) := by
  have ht : slope*(q*j)=q*(slope*j) := by ac_rfl
  rw [Int.mul_add, hbase, ht, Int.mul_sub, Int.mul_add]
  omega

/-- The lower vector sieve with two disjoint prime ranges. -/
theorem vectorLower (u0 u1 l0 l1 i0 i1 : Int)
    (hl0 : l0≤i0) (hl1 : l1≤i1) (hu0 : i0≤u0) (hu1 : i1≤u1)
    (hp0 : 0≤u0) (hp1 : 0≤u1) :
    l0*u1+u0*l1-u0*u1 ≤ i0*i1 := by
  have h0 : 0≤(u0-i0)*(u1-i1) := Int.mul_nonneg (by omega) (by omega)
  have h1 : 0≤(i0-l0)*u1 := Int.mul_nonneg (by omega) hp1
  have h2 : 0≤u0*(i1-l1) := Int.mul_nonneg hp0 (by omega)
  simp only [Int.mul_sub, Int.sub_mul] at h0 h1 h2
  omega

#print axioms rowLedger
#print axioms vectorLower

end CollatzHorizon.SievePredecessors
