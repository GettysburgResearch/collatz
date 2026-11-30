import Std

namespace CollatzEditCover.MatchedRunInterior

/-- Along a matched bit the magnitude of the difference doubles on the
left of the endpoint identity. The odd bit also triples the old
difference. Raw source and target states are not bounded here. -/
inductive Trace : List Bool → Nat → Nat → Prop where
  | nil (d : Nat) : Trace [] d d
  | even {w : List Bool} {d e z : Nat} (h : 2*e = d)
      (tail : Trace w e z) : Trace (false :: w) d z
  | odd {w : List Bool} {d e z : Nat} (h : 2*e = 3*d)
      (tail : Trace w e z) : Trace (true :: w) d z

def grade : List Bool → Nat
  | [] => 0
  | false :: w => grade w
  | true :: w => grade w + 1

theorem endIdentity {w : List Bool} {d z : Nat} (h : Trace w d z) :
    2^w.length*z = 3^(grade w)*d := by
  induction h with
  | nil d => simp [grade]
  | @even w d e z he tail ih =>
    simp [grade, Nat.pow_succ]
    have eq := congrArg (fun n : Nat => 2*n) ih
    grind
  | @odd w d e z he tail ih =>
    simp [grade, Nat.pow_succ]
    have eq := congrArg (fun n : Nat => 2*n) ih
    grind

/-- The left endpoint of any remainder carries all its dyadic digits. -/
theorem suffixDivisibility {w : List Bool} {d z : Nat} (h : Trace w d z) :
    2^w.length ∣ d := by
  have cp : Nat.Coprime (2^w.length) (3^(grade w)) :=
    ((show Nat.Coprime 2 3 by decide).pow_left _).pow_right _
  apply cp.dvd_of_dvd_mul_left
  exact ⟨z, (endIdentity h).symm⟩

/-- At an interior clock, the full remaining dyadic power and traversed
ternary power occur simultaneously. The shared nonnegative multiplier
is the initial difference divided by the full dyadic power. -/
theorem interiorFactor {left right : List Bool} {d mid z : Nat}
    (h₁ : Trace left d mid) (h₂ : Trace right mid z) :
    ∃ k : Nat, d = 2^(left.length+right.length)*k ∧
      mid = 2^right.length * 3^(grade left) * k := by
  have h₁' := endIdentity h₁
  obtain ⟨q, hq⟩ := suffixDivisibility h₂
  have eq : 2^(left.length+right.length) * q = 3^(grade left) * d := by
    rw [Nat.pow_add]
    grind
  have cp : Nat.Coprime (2^(left.length+right.length)) (3^(grade left)) :=
    ((show Nat.Coprime 2 3 by decide).pow_left _).pow_right _
  obtain ⟨k, hk⟩ := cp.dvd_of_dvd_mul_left (show 2^(left.length+right.length) ∣
    3^(grade left)*d from ⟨q, eq.symm⟩)
  refine ⟨k, hk, ?_⟩
  have full : 2^left.length*mid =
      2^left.length*(2^right.length*3^(grade left)*k) := by
    rw [h₁', hk, Nat.pow_add]
    ac_rfl
  exact Nat.eq_of_mul_eq_mul_left (Nat.two_pow_pos _) full

#print axioms endIdentity
#print axioms suffixDivisibility
#print axioms interiorFactor

end CollatzEditCover.MatchedRunInterior
