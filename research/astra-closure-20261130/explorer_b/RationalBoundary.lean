import Std

namespace RationalBoundary

/-- Doubling the reduced representative r in [0,q) modulo q. -/
def doublePhase (q r : Int) : Int :=
  if 2*r < q then 2*r else 2*r-q

/-- Two consecutive phases in the closed middle third force an endpoint. -/
theorem middle_third (q r : Int)
    (lo : q ≤ 3*r) (hi : 3*r ≤ 2*q)
    (nextLo : q ≤ 3 * doublePhase q r)
    (nextHi : 3 * doublePhase q r ≤ 2*q) :
    3*r = q ∨ 3*r = 2*q := by
  unfold doublePhase at nextLo nextHi
  split at nextLo <;> split at nextHi <;> omega

/-- Numerator map at fixed odd denominator, including signed inputs. -/
def step (q v : Int) : Int :=
  if v%2 = 0 then v/2 else (3*v+q)/2

def run (q : Int) : Nat → Int → Int
  | 0, v => v
  | k+1, v => run q k (step q v)

theorem negative_progress (q v : Int) (odd : q%2 = 1)
    (lo : -q < v) (hi : v < 0) : v < step q v := by
  unfold step
  split <;> omega

theorem crossing_size (q v : Int) (hi : v < 0) (pos : 0 < step q v) :
    2*step q v < q := by
  unfold step at *
  split at pos <;> split <;> omega

/-- A progress bound for the finite signed interval. -/
theorem reaches_nonnegative (q : Int) (odd : q%2 = 1) (k : Nat) (v : Int)
    (lo : -q < v) (bound : -(k : Int) ≤ v) :
    ∃ h ≤ k, 0 ≤ run q h v := by
  induction k generalizing v with
  | zero => exact ⟨0, by decide, by simpa [run] using bound⟩
  | succ k ih =>
    by_cases nonneg : 0 ≤ v
    · exact ⟨0, by omega, nonneg⟩
    · have progress := negative_progress q v odd lo (by omega)
      have nextLo : -q < step q v := by omega
      have nextBound : -(k : Int) ≤ step q v := by omega
      obtain ⟨h, within, doneAt⟩ := ih (step q v) nextLo nextBound
      exact ⟨h+1, by omega, doneAt⟩

/-- The tripled digit is one precisely on two adjacent native ones. -/
def tripleBit (left right : Bool) : Bool := left && right

theorem triple_zero_pair (before after : Bool) :
    tripleBit before false = false ∧ tripleBit false after = false := by
  cases before <;> cases after <;> decide

#print axioms middle_third
#print axioms negative_progress
#print axioms crossing_size
#print axioms reaches_nonnegative
#print axioms triple_zero_pair

end RationalBoundary
