import Std

namespace CollatzEditCover.InverseWordCount

/-- Ordinary number of raw inverse words of the indicated exact length. -/
def count : Nat → Nat → Nat
  | 0, _ => 1
  | k+1, b =>
    count k (2*b) + (if b % 3 = 2 then count k ((2*b-1)/3) else 0)

def fibCap : Nat → Nat
  | 0 => 1
  | 1 => 2
  | k+2 => fibCap (k+1) + fibCap k

theorem cap_mono (k : Nat) : fibCap k ≤ fibCap (k+1) := by
  cases k with
  | zero => decide
  | succ k => rw [fibCap]; omega

/-- Two consecutive full binary branchings cannot follow an even inverse. -/
theorem count_le_cap (k b : Nat) : count k b ≤ fibCap k := by
  induction k using Nat.strongRecOn generalizing b with
  | ind k ih =>
    cases k with
    | zero => simp [count, fibCap]
    | succ k =>
      cases k with
      | zero => simp [count, fibCap]; split <;> omega
      | succ k =>
        by_cases h : b % 3 = 2
        · have he : (2*b) % 3 ≠ 2 := by omega
          have h₁ := ih k (by omega) (2*(2*b))
          have h₂ := ih (k+1) (by omega) ((2*b-1)/3)
          have eqEven : count (k+1) (2*b) = count k (2*(2*b)) := by simp [count, he]
          rw [count, ite_eq_left h, eqEven, fibCap]
          omega
        · have h₁ := ih (k+1) (by omega) (2*b)
          have h₂ := cap_mono (k+1)
          rw [count, ite_eq_right h, Nat.add_zero]
          omega

#print axioms count_le_cap

end CollatzEditCover.InverseWordCount
