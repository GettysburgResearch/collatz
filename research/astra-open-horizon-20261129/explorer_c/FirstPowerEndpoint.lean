import Std

namespace FirstPowerEndpoint

/-- The reflected odd recurrence, multiplied by the inverse slope from
    the original odd source to the current site. -/
theorem scaled_odd_toll (inverse nextInverse cost d nextD : Rat)
    (grade : 3 * nextInverse = cost * inverse)
    (step : 3 * d = 1 + cost * nextD) :
    3 * (inverse * d - nextInverse * nextD) = inverse := by
  grind

/-- The number of qualifying odd dates in an initial segment. -/
def markedCount (marked : Nat → Bool) : Nat → Nat
  | 0 => 0
  | n + 1 => markedCount marked n + if marked n then 1 else 0

/-- Every qualifying date pays at least one common positive amount from
    the remaining physical defect. Nonqualifying dates may also pay. -/
theorem reflected_overlap (marked : Nat → Bool) (left : Nat → Rat) (charge : Rat)
    (spend : ∀ n, left (n + 1) + (if marked n then charge else 0) ≤ left n)
    (n : Nat) :
    (markedCount marked n : Rat) * charge + left n ≤ left 0 := by
  induction n with
  | zero => simp [markedCount]; grind
  | succ n ih =>
    have out := spend n
    cases step : marked n <;> simp [markedCount, step] at out ⊢ <;> grind

/-- Uniform bound on how many central transfer rows may cover one source.
    All quantities are scaled by the common row radius. -/
theorem row_multiplicity (marked : Nat → Bool) (left : Nat → Rat) (cap : Rat)
    (bounded : left 0 ≤ 6 * cap) (nonneg : ∀ n, 0 ≤ left n)
    (spend : ∀ n, left (n + 1) + (if marked n then 1 else 0) ≤ left n)
    (n : Nat) : (markedCount marked n : Rat) ≤ 6 * cap := by
  have h := reflected_overlap marked left 1 spend n
  have hn := nonneg n
  grind

/-- Residual total mass after repeated subtraction of the same
    Haar fraction from a nonnegative eigenmeasure. -/
theorem residual_mass (mass : Nat → Rat) (fraction : Rat)
    (remove : ∀ n, mass (n + 1) = mass n - fraction * mass n)
    (n : Nat) : mass n = (1 - fraction)^n * mass 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [remove, ih, Rat.pow_succ]
    grind

/-- Multiplying the target-coset probability by its native word weight
    recovers the product of a binary cylinder and its odd conductor. -/
theorem cylinder_cancellation (binarySize ternarySlope modulus source target : Rat)
    (transport : binarySize * source = ternarySlope * target)
    (image : modulus * ternarySlope * target = 1) :
    binarySize * modulus * source = 1 := by grind

#print axioms scaled_odd_toll
#print axioms reflected_overlap
#print axioms row_multiplicity
#print axioms residual_mass
#print axioms cylinder_cancellation

end FirstPowerEndpoint
