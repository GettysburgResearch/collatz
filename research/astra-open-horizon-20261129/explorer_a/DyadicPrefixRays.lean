import Std

namespace OpenHorizon.DyadicPrefixRays

def step (n : Nat) : Nat :=
  if n % 2 = 0 then n / 2 else (3*n+1)/2

/-- Return the ordinary endpoint and the count of odd departures. -/
def trace : Nat → Nat → Nat × Nat
  | 0, n => (n,0)
  | t+1, n =>
    let p := trace t (step n)
    (p.1, n % 2 + p.2)

theorem traceDouble (t n : Nat) :
    trace (t+1) (2*n) = trace t n := by
  simp [trace, step]

theorem traceTower (t a : Nat) : trace t (2^t*a) = (a,0) := by
  induction t with
  | zero => simp [trace]
  | succ t ih =>
    rw [Nat.pow_succ', Nat.mul_assoc, traceDouble, ih]

theorem oddThirdRay (t a n : Nat) (hn : 3*n+1=2^(t+1)*a) :
    trace (t+1) n = (a,1) := by
  have h : 3*n+1=2*(2^t*a) := by simpa [Nat.pow_succ', Nat.mul_assoc] using hn
  have hp : n % 2 = 1 := by omega
  have hs : step n = 2^t*a := by simp [step, hp, h]
  simp [trace, hp, hs, traceTower]

theorem evenThirdRay (t a n : Nat) (hn : 3*n+2=2^(t+2)*a) :
    trace (t+2) n = (a,1) := by
  have h : 3*n+2=2*(2^(t+1)*a) := by
    calc
      3*n+2 = 2^((t+1)+1)*a := hn
      _ = 2*(2^(t+1)*a) := by rw [Nat.pow_succ', Nat.mul_assoc]
  have he : n=2*(n/2) := by omega
  have ho : 3*(n/2)+1=2^(t+1)*a := by omega
  calc
    trace (t+2) n = trace (t+2) (2*(n/2)) := congrArg (trace (t+2)) he
    _ = trace (t+1) (n/2) := traceDouble (t+1) (n/2)
    _ = (a,1) := oddThirdRay t a (n/2) ho

/-- Each sufficiently late third-denominator prefix has a one-odd witness. -/
theorem thirdRay (t a n : Nat)
    (h : 3*n+1=2^(t+2)*a ∨ 3*n+2=2^(t+2)*a) :
    trace (t+2) n = (a,1) := by
  cases h with
  | inl h => exact oddThirdRay (t+1) a n h
  | inr h => exact evenThirdRay t a n h

/-- Adjacent prefix equations give actual equal-clock, equal-count fusion. -/
theorem thirdRayEdge (t a n m : Nat)
    (hn : 3*n+1=2^(t+2)*a ∨ 3*n+2=2^(t+2)*a)
    (hm : 3*m+1=2^(t+3)*a ∨ 3*m+2=2^(t+3)*a) :
    trace (t+3) (2*n) = trace (t+3) m := by
  rw [traceDouble, thirdRay t a n hn, thirdRay (t+1) a m hm]

#print axioms OpenHorizon.DyadicPrefixRays.traceDouble
#print axioms OpenHorizon.DyadicPrefixRays.traceTower
#print axioms OpenHorizon.DyadicPrefixRays.oddThirdRay
#print axioms OpenHorizon.DyadicPrefixRays.evenThirdRay
#print axioms OpenHorizon.DyadicPrefixRays.thirdRay
#print axioms OpenHorizon.DyadicPrefixRays.thirdRayEdge

end OpenHorizon.DyadicPrefixRays
