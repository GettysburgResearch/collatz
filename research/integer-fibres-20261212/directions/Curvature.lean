import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Finite steps in CURVATURE.md. The entropy variables are real
numbers satisfying the displayed coding bound. There is no
formalization of the entropy coding or the limit theorem here.
-/
namespace Collatz.Curvature

/-- If each successive scale loses at least the information
shown (minus an overhead), one scale has low information. -/
theorem decrement (h info : ℕ → ℝ) (n : ℕ)
    (eps cost bound : ℝ) (hh : h 0 ≤ bound) (hn : 0 ≤ h n)
    (hstep : ∀ j < n, h (j+1) + info j ≤ h j + cost)
    (hgap : bound + n * cost < n * eps) :
    ∃ j < n, info j ≤ eps := by
  by_contra hbad
  have hl : ∀ j < n, eps ≤ info j := by
    intro j hj
    exact le_of_not_ge (fun he => hbad ⟨j,hj,he⟩)
  have hind : ∀ k ≤ n, h k + k * eps ≤ bound + k * cost := by
    intro k
    induction k with
    | zero => intro _; simpa using hh
    | succ k ih =>
      intro hk
      have h1 := hstep k hk
      have h2 := hl k hk
      have h3 := ih (Nat.le_of_succ_le hk)
      rw [Nat.cast_succ]
      linarith
  linarith [hind n (le_refl n)]

/-- A stationary tail with the indicated descent and arbitrarily
small far tails must vanish off zero. -/
theorem descent (p : ℕ → ℝ) (nonneg : 0 ≤ p 1)
    (hstep : ∀ k, 0 < k → p k ≤ p (k+1))
    (htail : ∀ ε : ℝ, 0 < ε → ∃ k, 0 < k ∧ p k < ε) : p 1 = 0 := by
  have key : ∀ j, p 1 ≤ p (j+1) := by
    intro j
    induction j with
    | zero => exact le_refl _
    | succ j ih => exact le_trans ih (hstep (j+1) (Nat.succ_pos _))
  apply le_antisymm _ nonneg
  by_contra hh
  obtain ⟨k,hk,hlt⟩ := htail _ (lt_of_not_ge hh)
  cases k with
  | zero => exact Nat.lt_irrefl _ hk
  | succ j => exact (not_lt_of_ge (key j)) hlt

section Ring
variable {K : Type*} [CommRing K]

/-- In (11), w₀ denotes the unnormalized second derivative at t.
g is the input multiplier over the short continuation, u the
output multiplier, and M = 2^r. The normalized identities are
used in a ring in which the required factors are cancellable or
have already been cancelled. -/
theorem direction (w₀ w₁ g u D a a' z rem M invM : K)
    (hinv : invM * M = 1) (hc : u * w₀ = g * w₁)
    (ha : a' - a = M * (w₀*z + rem)) :
    u * D * (a'-a) * invM = (D*g*z)*w₁ + u*D*rem := by
  rw [ha]
  calc
    _ = (D*z*(u*w₀) + u*D*rem)*(invM*M) := by ring
    _ = _ := by rw [hc, hinv]; ring

/-- Two matching scaled slopes and two matching directions
force a zero determinant before the rescaling. -/
theorem obstruction (a b c d u v : K)
    (hu : IsUnit u) (hv : IsUnit v)
    (hab : u*a = v*b) (hcd : u*c = v*d) :
    a*d - b*c = 0 := by
  apply (hu.mul hv).mul_right_inj.mp
  calc
    (u*v)*(a*d - b*c) = (u*a)*(v*d) - (v*b)*(u*c) := by ring
    _ = (u*v)*0 := by rw [hab, hcd]; ring

/-- The first-order Taylor identity for the derivative of a
cubic, including the quadratic error before valuation estimates. -/
theorem cubic (a b c x z : K) :
    (3*a*(x+z)^2 + 2*b*(x+z)+c) - (3*a*x^2+2*b*x+c)
      = (6*a*x + 2*b)*z + 3*a*z^2 := by ring
end Ring

#print axioms decrement
#print axioms descent
#print axioms direction
#print axioms obstruction
#print axioms cubic
end Collatz.Curvature
