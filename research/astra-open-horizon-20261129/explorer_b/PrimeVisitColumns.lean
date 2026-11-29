import Std

namespace CollatzHorizon.PrimeVisitColumns

/-- A clock segment clears the trajectory denominator and acts by
    q*y = g*x + c. Consecutive segments can have different clocks. -/
structure Segment where
  q : Nat
  g : Nat
  c : Nat

def followedBy (a b : Segment) : Segment :=
  ⟨a.q * b.q, a.g * b.g, b.g * a.c + a.q * b.c⟩

def relates (a : Segment) (x y : Nat) : Prop := a.q * y = a.g * x + a.c

theorem splice (a b : Segment) (x y z : Nat)
    (h : relates a x y) (h' : relates b y z) :
    relates (followedBy a b) x z := by
  unfold relates at *
  change (a.q * b.q) * z = (a.g * b.g) * x + (b.g * a.c + a.q * b.c)
  calc
    _ = a.q * (b.q * z) := by ac_rfl
    _ = a.q * (b.g * y + b.c) := by rw [h']
    _ = b.g * (a.q * y) + a.q * b.c := by grind
    _ = _ := by rw [h]; grind

/-- The two physical states, read as linear forms in the same high
    source integer, have determinant equal to D times a local intercept. -/
theorem localDeterminant (a : Segment) (D x y : Nat) (h : relates a x y) :
    (D * a.q) * y = (D * a.g) * x + D * a.c := by
  unfold relates at h
  calc
    _ = D * (a.q * y) := by ac_rfl
    _ = D * (a.g * x + a.c) := by rw [h]
    _ = _ := by grind

def evenSeg : Segment := ⟨2, 1, 0⟩
def oddSeg : Segment := ⟨2, 3, 1⟩
def fromWord : List Bool → Segment
  | [] => ⟨1, 1, 0⟩
  | false :: bits => followedBy evenSeg (fromWord bits)
  | true :: bits => followedBy oddSeg (fromWord bits)

theorem positiveGradeFactor (w : List Bool) : 0 < (fromWord w).g := by
  induction w with
  | nil => simp [fromWord]
  | cons b w ih =>
    cases b <;> simp [fromWord, followedBy, evenSeg, oddSeg, ih] <;> omega

theorem startsOddNonzero (w : List Bool) : 0 < (fromWord (true :: w)).c := by
  have h := positiveGradeFactor w
  simp [fromWord, followedBy, oddSeg]
  omega

#print axioms splice
#print axioms localDeterminant
#print axioms startsOddNonzero

end CollatzHorizon.PrimeVisitColumns
