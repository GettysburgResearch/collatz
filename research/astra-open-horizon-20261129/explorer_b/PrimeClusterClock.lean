import Std

namespace CollatzHorizon.PrimeClusterClock

/-- The first coordinate is the running state, and the second collects a grade. -/
def run {α : Type} (step : α → α) (grade : α → Nat) : Nat → α → α × Nat
  | 0, x => (x, 0)
  | t + 1, x =>
    let old := run step grade t x
    (step old.1, old.2 + grade old.1)

/-- A counted merger preserves every later state and total grade at one date. -/
theorem countedExtension {α : Type} (step : α → α) (grade : α → Nat)
    (s j : Nat) (x y : α) (hs : run step grade s x = run step grade s y) :
    run step grade (s+j) x = run step grade (s+j) y := by
  induction j with
  | zero => simpa using hs
  | succ j ih =>
    exact congrArg (fun a : α × Nat => (step a.1, a.2 + grade a.1)) ih

/-- If both paths avoid the stopping set before the bank clock, the complete
landing observation of the second path is the first path's observation. -/
theorem countedFirstLanding {α : Type} (step : α → α) (grade : α → Nat)
    (stop : α → Prop) (s t : Nat) (hsle : s ≤ t) (x y : α)
    (hs : run step grade s x = run step grade s y)
    (hy : ∀ j, j < s → ¬ stop (run step grade j y).1)
    (hx : ∀ j, j < t → ¬ stop (run step grade j x).1)
    (ht : stop (run step grade t x).1) :
    run step grade t y = run step grade t x ∧ stop (run step grade t y).1 ∧
      ∀ j, j < t → ¬ stop (run step grade j y).1 := by
  have hafter (j : Nat) (h : s ≤ j) : run step grade j y = run step grade j x := by
    have e := countedExtension step grade s (j-s) y x hs.symm
    have hj : s+(j-s)=j := by omega
    simpa only [hj] using e
  refine ⟨hafter t hsle, ?_, ?_⟩
  · simpa only [hafter t hsle] using ht
  · intro j hj
    by_cases h : j < s
    · exact hy j h
    · simpa only [hafter j (by omega)] using hx j hj

/-- The full affine numerator of two actual odd preimages. -/
theorem twoOddNumerator (x u y a b : Nat)
    (hx : 3*x+1 = a*u) (hu : 3*u+1 = b*y) :
    9*x+a+3 = (a*b)*y := by
  calc
    9*x+a+3 = 3*(3*x+1)+a := by omega
    _ = 3*(a*u)+a := by rw [hx]
    _ = a*(3*u+1) := by rw [Nat.mul_add, Nat.mul_one]; ac_rfl
    _ = (a*b)*y := by rw [hu, Nat.mul_assoc]

#print axioms twoOddNumerator
#print axioms countedExtension
#print axioms countedFirstLanding

end CollatzHorizon.PrimeClusterClock
