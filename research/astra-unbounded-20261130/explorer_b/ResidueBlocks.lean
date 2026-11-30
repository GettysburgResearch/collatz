import Std

namespace Collatz.Unbounded.ResidueBlocks

def grade : List Bool → Nat
  | [] => 0
  | false :: w => grade w
  | true :: w => grade w + 1

/-- The affine prefix numerator when the earliest step is at the list head. -/
def num : List Bool → Nat
  | [] => 0
  | false :: w => 2 * num w
  | true :: w => 3 ^ grade w + 2 * num w

theorem oddPowThree (k : Nat) : ∃ u : Nat, 3^k = 2*u+1 := by
  induction k with
  | zero => exact ⟨0, by decide⟩
  | succ k ih =>
    obtain ⟨u, hu⟩ := ih
    exact ⟨3*u+1, by rw [Nat.pow_succ, hu]; omega⟩

/-- At a fixed length and grade no two different parity words have one numerator. -/
theorem gradeNumeratorInject {u v : List Bool}
    (hlen : u.length = v.length) (hq : grade u = grade v)
    (hn : num u = num v) : u = v := by
  induction u generalizing v with
  | nil =>
    cases v with
    | nil => rfl
    | cons b v => simp at hlen
  | cons b u ih =>
    cases v with
    | nil => simp at hlen
    | cons c v =>
      simp at hlen
      cases b <;> cases c
      · simp only [grade, num] at hq hn
        have he : num u = num v := by omega
        rw [ih hlen hq he]
      · simp only [num] at hn
        obtain ⟨k,hk⟩ := oddPowThree (grade v)
        omega
      · simp only [num] at hn
        obtain ⟨k,hk⟩ := oddPowThree (grade u)
        omega
      · simp only [grade, num] at hq hn
        have hag : grade u = grade v := by omega
        rw [hag] at hn
        have he : num u = num v := by omega
        rw [ih hlen hag he]

theorem gradeLeLength (w : List Bool) : grade w ≤ w.length := by
  induction w with
  | nil => decide
  | cons b w ih =>
    cases b <;> simp [grade] <;> omega

theorem numeratorRange (w : List Bool) : num w + 2^w.length ≤ 3^w.length := by
  induction w with
  | nil => decide
  | cons b w ih =>
    have hpow : 3 ^ grade w ≤ 3 ^ w.length :=
      Nat.pow_le_pow_right (by decide) (gradeLeLength w)
    cases b <;> simp only [num, List.length_cons, Nat.pow_succ] <;> omega

/-- The ternary translation step after conjugating by z ↦ 3z+c. -/
theorem ternaryTranslation (z h b c : Int) :
    3*(z+h)+c+b = (3*z+c)+(3*h+b) := by omega

#print axioms oddPowThree
#print axioms gradeNumeratorInject
#print axioms numeratorRange
#print axioms ternaryTranslation
end Collatz.Unbounded.ResidueBlocks
