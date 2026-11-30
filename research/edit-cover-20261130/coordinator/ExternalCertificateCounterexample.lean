import Std

/-! A finite, unconditional refutation of the supplied bounded-clock axiom
in AIDoctrine/CollatzLayerA at commit 5e27e335c8a1bca3b0cf2f89ee593d7bbe6d08fd.
This file does not import that project or any of its assumptions. -/

namespace CollatzEditCover.ExternalCertificateCounterexample

def ordinaryStep (n : Nat) : Nat :=
  if n % 2 = 0 then n / 2 else 3*n + 1

def oddDepartures : Nat → Nat → Nat
  | 0, _ => 0
  | k+1, n => (if n % 2 = 1 then 1 else 0) +
      oddDepartures k (ordinaryStep n)

def suppliedSource : Nat := 2^101 - 1

set_option maxRecDepth 10000
set_option maxHeartbeats 0

theorem source_hypotheses :
    2^71 ≤ suppliedSource ∧ suppliedSource % 2 = 1 ∧
      suppliedSource % 4 = 3 := by decide

private theorem finite_counterexample :
    ∀ k : Fin 201, ¬ (oddDepartures k.val suppliedSource ≤ 44 ∧
      71 ≤ k.val - oddDepartures k.val suppliedSource) := by decide

theorem bounded_clock_certificate_false :
    ¬ ∃ k : Nat, 0 < k ∧ k ≤ 200 ∧
      oddDepartures k suppliedSource ≤ 44 ∧
      71 ≤ k - oddDepartures k suppliedSource := by
  rintro ⟨k, _, hk, hp, hq⟩
  exact finite_counterexample ⟨k, by omega⟩ ⟨hp, hq⟩

#print axioms source_hypotheses
#print axioms bounded_clock_certificate_false

end CollatzEditCover.ExternalCertificateCounterexample
