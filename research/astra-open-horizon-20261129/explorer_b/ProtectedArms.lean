import Std

namespace CollatzHorizon.ProtectedArms

/-- A word of genuine raw shortcut edges. True marks an odd departure. -/
inductive Path : List Bool → Nat → Nat → Prop where
  | nil (x : Nat) : Path [] x x
  | even {w : List Bool} {x y z : Nat}
      (edge : x = 2*y) (tail : Path w y z) : Path (false :: w) x z
  | odd {w : List Bool} {x y z : Nat} (parity : x%2 = 1)
      (edge : 3*x+1 = 2*y) (tail : Path w y z) : Path (true :: w) x z

def odds : List Bool → Nat
  | [] => 0
  | false :: w => odds w
  | true :: w => odds w + 1

/-- Changing the common target by exactly the full ternary conductor
lifts the original source with its whole parity word. -/
theorem lift {w : List Bool} {x y : Nat} (p : Path w x y) (d : Nat) :
    Path w (x + 2^w.length*d) (y + 3^(odds w)*d) := by
  induction p generalizing d with
  | nil x => simpa [odds] using Path.nil (x+d)
  | @even w x m z edge _ ih =>
    apply Path.even (y := m + 2^w.length*d)
    · simp only [List.length_cons, Nat.pow_succ]
      rw [edge]
      grind
    · exact ih d
  | @odd w x m z parity edge _ ih =>
    apply Path.odd (y := m + 2^w.length*(3*d))
    · simp only [List.length_cons, Nat.pow_succ]
      have he : (2^w.length * 2)*d = 2*(2^w.length*d) := by ac_rfl
      rw [he]
      omega
    · simp only [List.length_cons, Nat.pow_succ]
      grind
    · simpa only [odds, Nat.pow_succ, Nat.mul_assoc] using ih (3*d)

/-- The lower source cannot move by a fraction of a full binary period. -/
theorem distinct_lift_cost (t d : Nat) (hd : 0 < d) :
    2^t ≤ 2^t*d := by
  simpa using Nat.mul_le_mul_left (2^t) (show 1 ≤ d by omega)

/-- A one-letter odd inverse root, including the exact physical halving clock. -/
theorem single_parent {e b a : Nat} (h : 3*a+1 = 2^(e+1)*b)
    (hodd : a%2=1) : Path (true :: List.replicate e false) a b := by
  have halves (t z : Nat) : Path (List.replicate t false) (2^t*z) z := by
    induction t with
    | zero => simp [Path.nil]
    | succ t ih =>
      rw [List.replicate_succ]
      apply Path.even _ ih
      rw [Nat.pow_succ]
      ac_rfl
  apply Path.odd hodd (y := 2^e*b) _ (halves e b)
  rw [h, Nat.pow_succ]
  ac_rfl

#print axioms lift
#print axioms distinct_lift_cost
#print axioms single_parent

end CollatzHorizon.ProtectedArms
