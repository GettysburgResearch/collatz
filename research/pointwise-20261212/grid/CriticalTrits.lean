import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
Finite three-symbol identities and the scale recursion of CRITICAL_TRITS.md.
-/

namespace CriticalTrits

/-- Any nonzero cyclic translation on three symbols gives this distance. -/
theorem trit_distance (x y z : ℝ) (mass : x+y+z = 1) :
    (x-y)^2+(y-z)^2+(z-x)^2 =
        3*((x-1/3)^2+(y-1/3)^2+(z-1/3)^2) := by
  rw [show z = 1 - x - y by linarith]
  ring

theorem distinct_mass (x y z M : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) (hz : 0 ≤ z)
    (sx : x ≤ M) (sy : y ≤ M) (sz : z ≤ M) (h : x+y+z = 1) :
    1-M ≤ 2*(x*y+y*z+z*x) := by
  have hm := congrArg (fun v => M * v) h
  have hs := congrArg (fun v => v^2) h
  nlinarith [mul_nonneg hx (sub_nonneg.mpr sx),
    mul_nonneg hy (sub_nonneg.mpr sy), mul_nonneg hz (sub_nonneg.mpr sz)]

/-- Variance identity used after Pinsker. -/
theorem mixture_variance (p q r x y z : ℝ) (h : p+q+r = 1) :
    let m := p*x+q*y+r*z
    p*(x-m)^2+q*(y-m)^2+r*(z-m)^2 =
      p*q*(x-y)^2+q*r*(y-z)^2+r*p*(z-x)^2 := by
  rw [show r = 1 - p - q by linarith]
  dsimp
  ring

/-- The integer ambiguity V and the trit tail reconstruct the whole
normalized prefix, with denominators cleared. -/
theorem recover (b z v tail y : ℤ) (m k : ℕ)
    (hv : 3^m * v = b - 2^k * z)
    (hy : 2^k * y = b + 3^m * tail) :
    2^k * (y-z) = 3^m * (tail+v) := by
  rw [mul_sub, hy, mul_add, hv]
  ring

theorem reciprocal_step (c u v : ℝ) (hu : 0 < u) (hv : 0 < v)
    (hvu : v ≤ u) (hc : 0 ≤ c) (drop : v ≤ u - c*u^2) :
    1/u + c ≤ 1/v := by
  rw [← le_sub_iff_add_le', div_sub_div _ _ hv.ne' hu.ne']
  rw [le_div_iff₀ (by positivity : 0 < v*u)]
  nlinarith [mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hvu hu.le) hc]

theorem geometric_iteration (u : ℕ → ℝ) (c : ℝ) (hc : 0 ≤ c)
    (pos : ∀ n, 0 < u n)
    (drop : ∀ n, u (n+1) ≤ u n - c*(u n)^2) (m : ℕ) :
    1 / u 0 + m*c ≤ 1 / u m := by
  induction m with
  | zero => simp
  | succ m ih =>
    have dec : u (m+1) ≤ u m :=
      (drop m).trans (sub_le_self _ (mul_nonneg hc (sq_nonneg _)))
    have := reciprocal_step _ _ _ (pos m) (pos (m+1)) dec hc (drop m)
    push_cast
    linarith

#print axioms trit_distance
#print axioms mixture_variance
#print axioms recover
#print axioms geometric_iteration

end CriticalTrits
