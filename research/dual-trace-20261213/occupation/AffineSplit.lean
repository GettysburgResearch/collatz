import Std

/-!
The numerator phase after removing an outer block still has the
full denominator. This file also checks the pairing behind (8) of
ALL_COUNTS, for an arbitrary odd translation of the top bit.
-/
namespace Collatz.AffineSplit

def ones : List Bool → Nat
  | [] => 0
  | b::bs => b.toNat + ones bs

def num : List Bool → Nat
  | [] => 0
  | b::bs => 2^bs.length * b.toNat + 3^b.toNat * num bs

theorem append (w v : List Bool) :
    num (w ++ v) = 2^v.length * num w + 3^(ones w) * num v := by
  induction w with
  | nil => simp [num, ones]
  | cons b w ih =>
    simp only [List.cons_append, num, List.length_append, Nat.pow_add, ih, ones]
    grind

/-- Both contributions are over the denominator 2^(|w|+|v|). -/
theorem weighted (w v : List Bool) (a : Nat) :
    a * num (w ++ v) =
      2^v.length * (a * num w) + (3^(ones w) * a) * num v := by
  rw [append]
  grind

/-- Dropping the length of the outer word in the child denominator
would multiply its contribution by 2^|w| on the original grid. -/
theorem short_denominator_fails :
    num ([false] ++ [true]) % 4 ≠
      (2 * num [false] + 2 * 3^ones [false] * num [true]) % 4 := by decide

def step (x : Nat) := if x % 2 = 0 then x/2 else 3*(x/2)+2
def count : Nat → Nat → Nat
  | 0, _ => 0
  | n+1, x => x%2 + count n (step x)

theorem adjacent (n x m : Nat) :
    count (n+1) (x + (2*m+1)*2^n) + 1 = count (n+1) x ∨
    count (n+1) (x + (2*m+1)*2^n) = count (n+1) x + 1 := by
  induction n generalizing x m with
  | zero =>
    simp only [count, Nat.pow_zero, Nat.mul_one, Nat.add_zero]
    omega
  | succ n ih =>
    have e : x + (2*m+1)*2^(n+1) = x + 2*((2*m+1)*2^n) := by
      rw [Nat.pow_succ]
      grind
    rw [e]
    have line (u : Nat) : count (n+1+1) u = u%2 + count (n+1) (step u) := rfl
    simp only [line]
    have a : (x + 2*((2*m+1)*2^n)) % 2 = x%2 := by omega
    have b : (x + 2*((2*m+1)*2^n)) / 2 = x/2 + (2*m+1)*2^n := by omega
    rw [a]
    unfold step
    rw [a,b]
    split
    · have h := ih (x/2) m
      omega
    · have h := ih (3*(x/2)+2) (3*m+1)
      have r : 3*(x/2 + (2*m+1)*2^n)+2 =
             3*(x/2)+2 + (2*(3*m+1)+1)*2^n := by grind
      rw [r]
      omega

end Collatz.AffineSplit
