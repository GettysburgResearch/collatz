import Std

/-!
An exact counterexample to one external bounded-clock axiom.

Source inspected: AIDoctrine/CollatzLayerA at
5e27e335c8a1bca3b0cf2f89ee593d7bbe6d08fd,
CollatzLayerA_v8_1_FINAL.lean, `odd_steps_certificate`.

The two definitions below reproduce its unaccelerated map and odd-input
counter. This file neither imports that axiom nor asserts anything
against the Collatz conjecture. All finite arithmetic uses kernel
reduction through `decide`, not `native_decide`.
-/

namespace Collatz.ExternalBoundedClockCounterexample

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def T (n : Nat) : Nat :=
  if n % 2 = 0 then n / 2 else 3 * n + 1

def oddSteps : Nat → Nat → Nat
  | 0, _ => 0
  | k + 1, n => (if n % 2 = 1 then 1 else 0) + oddSteps k (T n)

def witness : Nat := 2 ^ 101 - 1

theorem witness_hypotheses :
    witness ≥ 2 ^ 71 ∧ witness % 2 = 1 ∧ witness % 4 = 3 := by
  decide

theorem no_bounded_clock (k : Fin 201) :
    ¬ (oddSteps k.val witness ≤ 44 ∧ k.val - oddSteps k.val witness ≥ 71) := by
  revert k
  decide

theorem false_bounded_clock_certificate :
    ¬ (∀ n : Nat, n ≥ 2 ^ 71 → n % 2 = 1 → n % 4 = 3 →
      ∃ k : Nat, k > 0 ∧ k ≤ 200 ∧ oddSteps k n ≤ 44 ∧
        k - oddSteps k n ≥ 71) := by
  intro h
  obtain ⟨hsize, hodd, hmod⟩ := witness_hypotheses
  obtain ⟨k, _, hbound, hp, hq⟩ := h witness hsize hodd hmod
  exact no_bounded_clock ⟨k, by omega⟩ ⟨hp, hq⟩

#print axioms witness_hypotheses
#print axioms no_bounded_clock
#print axioms false_bounded_clock_certificate

end Collatz.ExternalBoundedClockCounterexample
