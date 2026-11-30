import Std

/- A self-contained refutation of the custom bounded-clock axiom in the
   outside file pinned in OUTSIDE_CLOSURE_CLAIM_CHECK.md. This file does
   not import that project or assume either of its custom axioms. -/
namespace BoundedClockCounterexample

def step (n : Nat) : Nat :=
  if n % 2 = 0 then n / 2 else 3 * n + 1

def oddSteps : Nat → Nat → Nat
  | 0, _ => 0
  | k + 1, n => (if n % 2 = 1 then 1 else 0) + oddSteps k (step n)

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem bounded_clock_axiom_is_false :
    ¬ (∀ n : Nat, n ≥ 2 ^ 71 → n % 2 = 1 → n % 4 = 3 →
      ∃ k : Nat, k > 0 ∧ k ≤ 200 ∧ oddSteps k n ≤ 44 ∧
        k - oddSteps k n ≥ 71) := by
  intro alleged
  have input : (2 ^ 100 - 1 : Nat) ≥ 2 ^ 71 ∧
      (2 ^ 100 - 1 : Nat) % 2 = 1 ∧
      (2 ^ 100 - 1 : Nat) % 4 = 3 := by decide +kernel
  have finite : ∀ k : Fin 201,
      ¬ (k.val > 0 ∧ oddSteps k.val (2 ^ 100 - 1) ≤ 44 ∧
        k.val - oddSteps k.val (2 ^ 100 - 1) ≥ 71) := by decide +kernel
  obtain ⟨k, positive, cap, odds, evens⟩ :=
    alleged (2 ^ 100 - 1) input.1 input.2.1 input.2.2
  exact finite ⟨k, by omega⟩ ⟨positive, odds, evens⟩

#print axioms bounded_clock_axiom_is_false

end BoundedClockCounterexample
