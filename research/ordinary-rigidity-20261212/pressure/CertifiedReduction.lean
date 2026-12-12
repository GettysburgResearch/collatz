import HighSources
import Visits
import OneClock

/-!
# One finite sign test at each date

This is an equivalence conditional on two explicit counting estimates.
Neither the estimates nor the final sign test are asserted here. The
same two estimates also suffice for the coefficient formulation.
-/
namespace CollatzSign
open OrdinaryWindow OrdinaryHardy Finset

theorem reduction (p : HighSources.Progression) (d : Visits.FloorInput) :
    (∀ x : ℕ, 0 < x → ∃ n : ℕ, run n x = 1) ↔
    ∀ ε : ℝ, 0 < ε → ∀ N : ℕ, ∃ n ≥ N,
      -ε * n ≤ ∑ x ∈ Icc 1 (2^n : ℕ),
        (if run n x % 2 = 0 then (1:ℝ) else -1) / (x:ℝ) :=
  OneDate.single_date (HighSources.tail p) (Visits.density d)

theorem coefficients (p : HighSources.Progression) (d : Visits.FloorInput) :
    Converges ↔ Criterion :=
  OrdinaryCharge.equivalence (HighSources.tail p) (Visits.density d)

end CollatzSign

#print axioms CollatzSign.reduction
#print axioms CollatzSign.coefficients

