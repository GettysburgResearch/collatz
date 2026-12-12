import Std

/-!
A finite obstruction used in the projected equation argument.

Multiply the two tracks by one common odd denominator. The second track
may have signed entries. Interior equations only need to agree modulo two.
The first aligned equation must agree exactly up to a precision specified
in the last theorem. No asymptotic, projection or existence claim is made.
-/

namespace CutProjection

def Odd (x : Int) : Prop := x % 2 = 1

theorem three_odd (n : Nat) : Odd (3^n) := by
  unfold Odd
  induction n with
  | zero => decide
  | succ n ih => rw [Int.pow_succ, Int.mul_emod, ih]; decide

theorem two_even {n : Nat} (p : 0 < n) (z : Int) : (2^n*z)%2 = 0 := by
  cases n with
  | zero => omega
  | succ n =>
    rw [Int.pow_succ, Int.mul_emod, Int.mul_emod (2^n) 2 2]
    simp

/-- Rows of projected states, indexed by the first pair. Each interior
    row has its own clocks. At the end only matching parity is needed. -/
inductive Chain : Int → Int → Prop
  | endAt {x y : Int} (odd : Odd x) (same : (y-x)%2=0) : Chain x y
  | earlier {x y u v : Int} {r a b : Nat} (odd : Odd x)
      (ha : 0 < a) (hb : 0 < b)
      (align : (3^r*(y-x))%2 = (2^b*v-2^a*u)%2)
      (tail : Chain u v) : Chain x y

theorem units {x y : Int} (c : Chain x y) : Odd x ∧ Odd y := by
  cases c with
  | endAt ox e =>
    unfold Odd at *
    omega
  | @earlier x y u v r a b ox ha hb eq _ =>
    have ho := three_odd r
    unfold Odd at *
    rw [Int.mul_emod, ho, Int.sub_emod (2^b*v) (2^a*u),
        two_even hb v, two_even ha u] at eq
    omega

/-- Full equations only need oddness of the first track and positive
    binary clocks to give a witness to the modular obstruction. -/
theorem prepend {x y u v : Int} {r a b : Nat} (h : Odd x)
    (ha : 0 < a) (hb : 0 < b)
    (eq : 3^r*(y-x) = 2^b*v-2^a*u) (tail : Chain u v) : Chain x y :=
  .earlier (r:=r) (a:=a) (b:=b) h ha hb (congrArg (· % 2) eq) tail

theorem exact_counts {x y : Int} {a b : Nat} (c : Chain x y)
    (eq : 2^a*x = 2^b*y) : a=b := by
  obtain ⟨hx,hy⟩ := units c
  have rescue : ∀ s t : Nat, ∀ j k : Int, Odd j →
      2^s*j = 2^t*k → s ≤ t → s=t := by
    intro s t j k hj h le
    obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le le
    rw [hd, Int.pow_add, Int.mul_assoc] at h
    have e := (Int.mul_eq_mul_left_iff (Int.pow_ne_zero (by decide : (2:Int)≠0))).mp h
    by_cases h0 : 0<d
    · unfold Odd at hj
      rw [e, two_even h0] at hj
      contradiction
    · omega
  by_cases ha : a ≤ b
  · exact rescue _ _ _ _ hx eq ha
  · exact (rescue _ _ _ _ hy eq.symm (by omega)).symm

theorem finite_precision {x y : Int} {a b : Nat} (c : Chain x y)
    (eq : (2:Int)^(min a b + 1) ∣ 2^a*x - 2^b*y) : a=b := by
  obtain ⟨hx,hy⟩ := units c
  obtain ⟨z,hz⟩ := eq
  by_cases ha : a ≤ b
  · rw [Nat.min_eq_left ha, Int.pow_succ, Int.mul_assoc] at hz
    have h : 2^a*(x-2*z)=2^b*y := by rw [Int.mul_sub]; omega
    have unit : Odd (x-2*z) := by unfold Odd at *; omega
    exact exact_counts (Chain.endAt unit (by unfold Odd at *; omega)) h
  · rw [Nat.min_eq_right (by omega : b ≤ a), Int.pow_succ, Int.mul_assoc] at hz
    have h : 2^a*x=2^b*(y+2*z) := by rw [Int.mul_add]; omega
    exact exact_counts (Chain.endAt hx (by unfold Odd at *; omega)) h

end CutProjection
#print axioms CutProjection.exact_counts
#print axioms CutProjection.finite_precision
