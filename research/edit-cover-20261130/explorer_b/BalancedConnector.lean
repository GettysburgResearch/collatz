import Std

namespace CollatzEditCover.BalancedConnector

/-- The second coordinate is a scaled count of ones in a column of shifts. -/
abbrev Column := Bool × Int

def error (total : Int) : List Column → Int
  | [] => 0
  | (b, k) :: cols => (if b then total - k else k) + error total cols

def variation (center : Int) : List Column → Int
  | [] => 0
  | (_, k) :: cols => max (k-center) (center-k) + variation center cols

def multiplicity (b : Bool) : List Column → Int
  | [] => 0
  | (b', _) :: cols => (if b = b' then 1 else 0) + multiplicity b cols

/-- Total mismatch over all shifts, controlled by their moving column means.
Multiplying a rational center by a common denominator leaves integer inputs here. -/
theorem error_le_center (total center : Int) (cols : List Column) :
    error total cols ≤ multiplicity false cols * center +
      multiplicity true cols * (total-center) + variation center cols := by
  induction cols with
  | nil => simp [error, multiplicity, variation]
  | cons entry cols ih =>
    rcases entry with ⟨b, k⟩
    have hp : k-center ≤ max (k-center) (center-k) := Int.le_max_left _ _
    have hn : center-k ≤ max (k-center) (center-k) := Int.le_max_right _ _
    cases b <;> simp [error, multiplicity, variation, Int.add_mul] <;> omega

/-- Equation (2) before dividing by the common shift count, with L/2 equal
to either multiplicity of a balanced connector. -/
theorem balanced_error (total center : Int) (cols : List Column)
    (h : multiplicity false cols = multiplicity true cols) :
    error total cols ≤ multiplicity true cols * total + variation center cols := by
  have he := error_le_center total center cols
  rw [h, Int.mul_sub] at he
  omega

#print axioms error_le_center
#print axioms balanced_error

end CollatzEditCover.BalancedConnector
