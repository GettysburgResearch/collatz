import Std

/-!
A rational packing bound.  On positive denominators at most D the map
p/q ↦ floor(D² p/q) separates distinct fractions. The span of the
indices in an interval of width W/B is at most floor(D² W/B)+1.
-/
namespace Direct63.ClusterBins

structure Fraction where
  num : Nat
  den : Nat

def bin (D : Nat) (a : Fraction) := (D*D*a.num)/a.den

def small (D : Nat) (a : Fraction) := 0 < a.den ∧ a.den ≤ D

theorem sandwich (D : Nat) (a : Fraction) (h : small D a) :
    bin D a * a.den ≤ D*D*a.num ∧ D*D*a.num < (bin D a+1)*a.den := by
  constructor
  · exact Nat.div_mul_le_self _ _
  · exact (Nat.div_lt_iff_lt_mul h.1).mp (Nat.lt_succ_self _)

theorem increasing (D : Nat) (a b : Fraction) (ha : small D a) (hb : small D b)
    (h : a.num*b.den < b.num*a.den) : bin D a < bin D b := by
  apply Nat.lt_of_not_ge
  intro hh
  have c := Nat.mul_le_mul ha.2 hb.2
  have e := Nat.mul_le_mul_left (D*D) h
  have x := Nat.mul_le_mul_right b.den (sandwich D a ha).1
  have y := Nat.mul_lt_mul_of_pos_right (sandwich D b hb).2 ha.1
  have z := Nat.mul_le_mul_right (a.den*b.den) hh
  rw [Nat.mul_succ] at e
  grind

theorem injective (D : Nat) (a b : Fraction) (ha : small D a) (hb : small D b)
    (h : bin D a = bin D b) : a.num*b.den = b.num*a.den := by
  rcases Nat.lt_trichotomy (a.num*b.den) (b.num*a.den) with l | e | g
  · have := increasing D a b ha hb l
    omega
  · exact e
  · have := increasing D b a hb ha g
    omega

theorem span (D W B : Nat) (a b : Fraction) (ha : small D a) (hb : small D b)
    (hB : 0 < B)
    (h : B*(b.num*a.den) ≤ B*(a.num*b.den) + W*(a.den*b.den)) :
    bin D b ≤ bin D a + (D*D*W)/B + 1 := by
  apply Nat.le_of_not_gt
  intro neg
  have e := Nat.mul_le_mul_left (D*D) h
  have x := Nat.mul_lt_mul_of_pos_right (sandwich D a ha).2 (Nat.mul_pos hB hb.1)
  have y := Nat.mul_le_mul_right (B*a.den) (sandwich D b hb).1
  have z := Nat.mul_le_mul_right (B*a.den*b.den) neg
  have f := (Nat.div_lt_iff_lt_mul hB).mp (Nat.lt_succ_self ((D*D*W)/B))
  have g := Nat.mul_lt_mul_of_pos_right f (Nat.mul_pos ha.1 hb.1)
  grind

end Direct63.ClusterBins

#print axioms Direct63.ClusterBins.injective
#print axioms Direct63.ClusterBins.span
