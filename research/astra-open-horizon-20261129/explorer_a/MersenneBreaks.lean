import DyadicPrefixRays

namespace OpenHorizon.MersenneBreaks

open OpenHorizon.DyadicPrefixRays

def fused (x y : Nat) : Prop := ∃ t, trace t x = trace t y

private def extra (p : Nat × Nat) : Nat × Nat := (p.1, 1 + p.2)

theorem traceAfter (t x : Nat) :
    trace (t+1) x = (step (trace t x).1, (trace t x).2 + (trace t x).1 % 2) := by
  induction t generalizing x with
  | zero => simp [trace, Nat.add_comm]
  | succ t ih =>
    change ((trace (t+1) (step x)).1, x%2 + (trace (t+1) (step x)).2) = _
    rw [ih]
    simp [trace, Nat.add_assoc]

private theorem extend (t x y : Nat) (h : trace t x = trace t y) :
    trace (t+1) x = trace (t+1) y := by
  rw [traceAfter, traceAfter, h]

theorem pairLeft (t d : Nat) (hd : 0<d) :
    trace (t+2) (4*d-2) = extra (trace (t+1) (6*d-2)) := by
  have h1 : step (4*d-2) = 2*d-1 := by unfold step; split <;> omega
  have h2 : step (2*d-1) = 3*d-1 := by unfold step; split <;> omega
  have h3 : step (6*d-2) = 3*d-1 := by unfold step; split <;> omega
  have b1 : (4*d-2)%2 = 0 := by omega
  have b2 : (2*d-1)%2 = 1 := by omega
  have b3 : (6*d-2)%2 = 0 := by omega
  simp [trace, h1, h2, h3, b1, b2, b3, extra]

theorem pairRight (t d : Nat) (hd : 0<d) :
    trace (t+2) (4*d-1) = extra (trace (t+1) (6*d-1)) := by
  have h1 : step (4*d-1) = 6*d-1 := by unfold step; split <;> omega
  have b1 : (4*d-1)%2 = 1 := by omega
  change ((trace (t+1) (step (4*d-1))).1,
      (4*d-1)%2 + (trace (t+1) (step (4*d-1))).2) = _
  rw [h1, b1]
  rfl

private theorem extraInjective {p q : Nat × Nat} (h : extra p = extra q) : p = q := by
  cases p with
  | mk a b =>
    cases q with
    | mk c d =>
      simpa [extra] using h

/-- A swap of one 2 for one 3 in the shifted center preserves the unrestricted
    positive-integer fusion decision, including witnesses at either initial date. -/
theorem shiftLadder (d : Nat) (hd : 0<d) :
    fused (4*d-2) (4*d-1) ↔ fused (6*d-2) (6*d-1) := by
  constructor
  · rintro ⟨t, h⟩
    have h' := extend (t+1) _ _ (extend t _ _ h)
    rw [pairLeft t d hd, pairRight t d hd] at h'
    exact ⟨t+1, extraInjective h'⟩
  · rintro ⟨t, h⟩
    refine ⟨t+2, ?_⟩
    rw [pairLeft t d hd, pairRight t d hd]
    exact congrArg extra (extend t _ _ h)

#print axioms OpenHorizon.MersenneBreaks.traceAfter
#print axioms OpenHorizon.MersenneBreaks.pairLeft
#print axioms OpenHorizon.MersenneBreaks.pairRight
#print axioms OpenHorizon.MersenneBreaks.shiftLadder

end OpenHorizon.MersenneBreaks
