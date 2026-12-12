import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Data.Int.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
Finite calculations for ORDINARY.md. Exponents of three and
two have different roles. Use a doubled vertical coordinate
to avoid half-integral indices.
-/
namespace OrbitShifts

theorem center {i j B r d p l q q₀ : ℤ}
    (hp : p + d = l + r + B) (hj : j = q+i+q₀) :
    2*q-l = 2*j-p-((2*i-B)+d+(2*q₀-r)) := by
  omega

theorem cost {i j B r d p l q q₀ : ℕ} {H h D e f : ℤ}
    (hp : p + d = l + r + B) (hj : j = q+i+q₀)
    (orbit : 2^B*h = 3^i*H + e)
    (tie : 2^r*D = 3^q₀*h + f) :
    |2^(p+d)*(3^q*D)-2^l*(3^j*H)| ≤
      2^l*(3^(q+q₀)*|e| + 2^B*3^q*|f|) := by
  have ident : 2^(p+d)*(3^q*D)-2^l*(3^j*H) =
      2^l*((3:ℤ)^(q+q₀)*e + 2^B*3^q*f) := by
    rw [hp, hj, pow_add 2 (l+r), pow_add 2 l r, pow_add 3 (q+i),
        pow_add 3 q i, pow_add 3 q q₀, eq_sub_iff_add_eq'.mpr tie.symm,
        eq_sub_iff_add_eq'.mpr orbit.symm]
    ring
  rw [ident, abs_mul, abs_of_nonneg (by positivity : 0 ≤ (2:ℤ)^l)]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  refine (abs_add_le _ _).trans ?_
  rw [abs_mul, abs_mul ((2:ℤ)^B*3^q),
      abs_of_nonneg (by positivity : 0 ≤ (3:ℤ)^(q+q₀)),
      abs_of_nonneg (by positivity : 0 ≤ (2:ℤ)^B*3^q)]

/-- B and B' are the two elapsed clock powers. If B/B' = m/n,
use the single source n*x - m*y, and clock n*B. -/
theorem common {x y z w B B' a u v m n : ℤ}
    (hx : B*z = a*x+u) (hy : B'*w = a*y+v)
    (scale : n*B = m*B') :
    (n*B)*(z-w) = a*(n*x-m*y)+(n*u-m*v) := by
  calc
    _ = n*(B*z)-m*(B'*w) := by rw [← mul_assoc, ← mul_assoc, ← scale]; ring
    _ = _ := by rw [hx,hy]; ring

theorem one_position {x y : ℤ} (hx : x = 1 ∨ x = -1)
    (hy : y = 1 ∨ y = -1) :
    x*y = 1 - 2*(if x=y then (0:ℤ) else 1) := by
  rcases hx with rfl | rfl <;> rcases hy with rfl | rfl <;> decide

end OrbitShifts
#print axioms OrbitShifts.center
#print axioms OrbitShifts.cost
#print axioms OrbitShifts.common
#print axioms OrbitShifts.one_position
