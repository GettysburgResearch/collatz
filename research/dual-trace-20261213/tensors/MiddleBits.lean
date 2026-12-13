import Std

/-! Arithmetic steps for MIDDLE_BITS.md. Analytic bounds, choice of
dates and the limiting statement are written arguments. -/

namespace MiddleBits

/-- Probe a rational folded height x/d at modulus B*V, reading B bins. -/
def probe (x d V B : Nat) : Nat := x / (d*V) % B

/-- Equality of bins puts the normalized difference near a multiple of
the modulus. Both denominators have been cleared. -/
theorem close (x d y f V B : Nat) (hd : d > 0) (hf : f > 0) (hv : V > 0)
    (e : probe x d V B = probe y f V B) :
    ∃ z : Int, ((x : Int)*f - (y : Int)*d - z*(B*V*d*f : Nat)).natAbs < V*d*f := by
  let r := x % (d*V)
  let s := y % (f*V)
  let j := x / (d*V) / B
  let k := y / (f*V) / B
  let bin := probe x d V B
  have xeq : x = r + (d*V)*(bin+B*j) := by
    unfold r bin probe j
    rw [Nat.mod_add_div, Nat.mod_add_div]
  have yeq : y = s + (f*V)*(bin+B*k) := by
    unfold bin
    rw [e]
    unfold s probe k
    rw [Nat.mod_add_div, Nat.mod_add_div]
  have hr : r*f < V*d*f := by
    rw [Nat.mul_comm V d]
    exact Nat.mul_lt_mul_of_pos_right (Nat.mod_lt _ (Nat.mul_pos hd hv)) hf
  have hs : s*d < V*d*f := by
    rw [show V*d*f = f*V*d by grind]
    exact Nat.mul_lt_mul_of_pos_right (Nat.mod_lt _ (Nat.mul_pos hf hv)) hd
  refine ⟨(j : Int)-k, ?_⟩
  have rel : (x : Int)*f - (y : Int)*d - ((j : Int)-k)*(B*V*d*f : Nat)
       = ((r*f : Nat) : Int) - (s*d : Nat) := by
    rw [xeq, yeq]
    simp only [Int.natCast_add, Int.natCast_mul]
    grind
  rw [rel]
  omega

/-- If the same low launch bits and a single bounded relation agree,
at most one launch remains in that interval. -/
theorem unique (x y v t q : Int) (R : Nat)
    (v0 : v ≠ 0) (large : 2*R ≤ q.natAbs)
    (lo : x % q = y % q)
    (hx : (v*x+t).natAbs < R) (hy : (v*y+t).natAbs < R) : x = y := by
  have dvd := Int.dvd_of_emod_eq_zero (Int.emod_eq_emod_iff_emod_sub_eq_zero.mp lo)
  have h : q ∣ v*(x-y) := Int.dvd_mul_of_dvd_right dvd
  have hs := Int.natAbs_sub_le (v*x+t) (v*y+t)
  rw [show v*x+t-(v*y+t) = v*(x-y) by grind] at hs
  have e : v*(x-y) = 0 :=
    Int.natAbs_eq_zero.mp (Nat.eq_zero_of_dvd_of_lt (Int.natAbs_dvd_natAbs.mpr h) (by omega))
  have he := Int.eq_of_mul_eq_mul_left v0 (show v*(x-y) = v*0 by simpa using e)
  omega

/-- Within one half of the launch interval, distinct candidates at
separation R also have separated folded-weight comparisons. -/
theorem weights (S R x y u v : Int)
    (lo : S ≤ x ∧ S ≤ y) (hi : x < 2*S ∧ y < 2*S)
    (half : (2*x < 3*S) = (2*y < 3*S))
    (sep : R ≤ (x-y).natAbs) (small : 2*R ≤ S)
    (hu : u = 1 ∨ u = 2 ∨ u = 4) (hv : v = 1 ∨ v = 2 ∨ v = 4) :
    R ≤ (u*x-v*y).natAbs := by
  have h : (2*x < 3*S ∧ 2*y < 3*S) ∨ (3*S ≤ 2*x ∧ 3*S ≤ 2*y) := by
    by_cases t : 2*x < 3*S
    · exact Or.inl ⟨t, half.mp t⟩
    · have u' : ¬ 2*y < 3*S := fun h => t (half.mpr h)
      omega
  rcases hu with rfl|rfl|rfl <;> rcases hv with rfl|rfl|rfl <;> omega

#print axioms close
#print axioms unique
#print axioms weights

end MiddleBits
