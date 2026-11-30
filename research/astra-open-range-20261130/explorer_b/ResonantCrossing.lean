import Std

namespace ResonantCrossing

def step (x : Int) : Int := if x % 2 = 0 then x / 2 else (3*x+1)/2

theorem step_even (u : Int) : step (2*u) = u := by
  unfold step
  have h : (2*u)%2=0 := by omega
  rw [ite_eq_left h]
  omega

theorem step_odd (u : Int) : step (2*u+1) = 3*u+2 := by
  unfold step
  have h : (2*u+1)%2≠0 := by omega
  rw [ite_eq_right h]
  omega

/-- The current slope is 3*s, with s a positive power of three in applications.
    The inputs are the exact even or odd representatives in each of the four cases. -/
theorem offset_identities (s u v : Int) :
    2*(step (2*v)-3*s*step (2*u))=2*v-3*s*(2*u) ∧
    2*(step (2*v+1)-3*s*step (2*u+1))=3*((2*v+1)-3*s*(2*u+1))+1-3*s ∧
    2*(step (2*v)-s*step (2*u+1))=(2*v)-3*s*(2*u+1)-s ∧
    2*(step (2*v+1)-9*s*step (2*u))=3*((2*v+1)-3*s*(2*u))+1 := by
  simp only [step_even, step_odd]
  grind

theorem retained_sign (s u v : Int) (hs : 1≤s) :
    (2*v≤3*s*(2*u) → step (2*v)≤3*s*step (2*u)) ∧
    (2*v+1≤3*s*(2*u+1) → step (2*v+1)≤3*s*step (2*u+1)) ∧
    (2*v≤3*s*(2*u+1) → step (2*v)<s*step (2*u+1)) ∧
    (2*v+1≤3*s*(2*u) → step (2*v+1)≤9*s*step (2*u)) := by
  obtain ⟨h00,h11,h10,h01⟩ := offset_identities s u v
  have h2 : 3*s*(2*u)=2*(3*s*u) := by grind
  constructor
  · omega
  constructor
  · omega
  constructor
  · omega
  · omega

theorem first_equal_slope (u v : Int) (h : 2*v≤3*(2*u+1)) :
    step (2*v)<step (2*u+1) := by
  obtain ⟨_,_,hlt,_⟩ := retained_sign 1 u v (by decide)
  simpa using hlt (by simpa using h)

end ResonantCrossing

#print axioms ResonantCrossing.step_even
#print axioms ResonantCrossing.step_odd
#print axioms ResonantCrossing.offset_identities
#print axioms ResonantCrossing.retained_sign
#print axioms ResonantCrossing.first_equal_slope
