import Std

namespace FixedClock

def step (n : Nat) : Nat :=
  if n % 2 = 0 then n / 2 else (3*n+1) / 2

/-- Minimum over the input and the next h true shortcut states. -/
def observed : Nat → Nat → Nat
  | 0, n => n
  | h+1, n => min n (observed h (step n))

theorem step_positive (n : Nat) (hn : 0 < n) : 0 < step n := by
  unfold step
  split <;> omega

theorem observed_positive (h n : Nat) (hn : 0 < n) : 0 < observed h n := by
  induction h generalizing n with
  | zero => exact hn
  | succ h ih =>
    simp only [observed, Nat.lt_min]
    exact ⟨hn, ih _ (step_positive n hn)⟩

theorem observed_antitone_one (h n : Nat) :
    observed (h+1) n ≤ observed h n := by
  induction h generalizing n with
  | zero => exact Nat.min_le_left _ _
  | succ h ih =>
    simp only [observed]
    have le := ih (step n)
    simp only [observed] at le
    omega

/-- Upward comparison after the exceptional absorbing minimum 1. -/
def passes (i j : Nat) : Prop := i = 1 ∨ i < j

theorem obstruction (i j : Nat) (hi : 1 < i) (hj : j ≤ i) :
    ¬ passes i j := by
  unfold passes
  omega

theorem square_height_implies_pass (i j : Nat) (hi : 0 < i) (h : i*i ≤ j) :
    passes i j := by
  unfold passes
  by_cases e : i = 1
  · exact Or.inl e
  · have lt : 1 < i := by omega
    have mulLt : i * 1 < i * i := Nat.mul_lt_mul_of_pos_left lt hi
    exact Or.inr (Nat.lt_of_lt_of_le (by simpa using mulLt) h)

theorem example_167 :
    observed 40 167 = 5 ∧ observed 80 (167*167) = 91 := by decide +kernel

#print axioms step_positive
#print axioms observed_positive
#print axioms observed_antitone_one
#print axioms obstruction
#print axioms square_height_implies_pass
#print axioms example_167

end FixedClock
