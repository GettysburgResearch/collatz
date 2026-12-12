import Std

namespace DistanceSection

/-- Input tags and output tags in a backward step of winding one.
An odd gap is positive, so the output tag on each path cannot increase. -/
def legal (a b c d : Int) : Prop :=
  1 ≤ a ∧ a ≤ 2 ∧ 1 ≤ b ∧ b ≤ 2 ∧ 1 ≤ c ∧ c ≤ a ∧ 1 ≤ d ∧ d ≤ b

theorem compatible {a b c d : Int} (h : legal a b c d) :
    (b-a ≥ 0 ∧ d-c ≥ 0) ∨ (b-a ≤ 0 ∧ d-c ≤ 0) := by
  unfold legal at h
  omega

/-- A nonzero tag difference at either member of the pair fixes both
tag sequences on the pair, given the two signed differences. -/
theorem forced {a b c d e f g j : Int} (h : legal a b c d)
    (k : legal e f g j) (input : b-a = f-e) (output : d-c = j-g)
    (change : b-a ≠ 0 ∨ d-c ≠ 0) :
    a=e ∧ b=f ∧ c=g ∧ d=j := by
  unfold legal at h k
  omega

theorem no_odd_triple {a b c : Nat}
    (h : a % 2 = 1) (k : b % 2 = 1) (l : c % 2 = 1) (s : a+b=c) :
    False := by omega

#print axioms compatible
#print axioms forced
#print axioms no_odd_triple

end DistanceSection
