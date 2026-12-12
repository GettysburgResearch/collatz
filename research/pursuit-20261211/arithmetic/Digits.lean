import Octave

/-! A sparse offset and a long gap in the bits of its near-neighbor. -/
namespace Digits
open WordTest

def wt (n : Nat) : Nat :=
  if h : n=0 then 0 else n%2 + wt (n/2)
termination_by n
decreasing_by omega

theorem zero : wt 0 = 0 := by rw [wt]; simp

theorem half (n : Nat) : wt n = n%2 + wt (n/2) := by
  conv => lhs; rw [wt]
  split <;> simp_all [zero]

theorem up (n : Nat) : wt (n+1) ≤ wt n + 1 := by
  by_cases h : n=0
  · rw [h,half 1,show 1/2=0 by rfl]
    omega
  have a := up (n/2)
  rw [half (n+1),half n]
  by_cases d : n%2=0
  · rw [show (n+1)/2=n/2 by omega]
    omega
  · rw [show (n+1)/2=n/2+1 by omega]
    omega
termination_by n
decreasing_by omega

theorem add (x y : Nat) : wt (x+y) ≤ wt x + wt y := by
  by_cases h : x+y=0
  · rw [h,zero]; omega
  have a := add (x/2) (y/2)
  have c := up (x/2+y/2)
  rw [half (x+y),half x,half y]
  by_cases e : x%2+y%2 < 2
  · rw [show (x+y)/2=x/2+y/2 by omega]; omega
  · rw [show (x+y)/2=x/2+y/2+1 by omega]; omega
termination_by x+y
decreasing_by omega

theorem short (n k : Nat) (h : n<2^k) : wt n ≤ k := by
  induction k generalizing n with
  | zero =>
    rw [Nat.pow_zero] at h
    rw [show n=0 by omega,zero]; omega
  | succ k ih =>
    rw [Nat.pow_succ] at h
    have := ih (n/2) (by omega)
    rw [half n]
    omega

theorem borrow (n a k l : Nat) (ha : 0<a) (hb : a≤2^k)
    (e : 2^l ∣ n+a) : l ≤ wt n+k := by
  induction l generalizing n a k with
  | zero => omega
  | succ l ih =>
    obtain ⟨r,hr⟩ := e
    rw [Nat.pow_succ,Nat.mul_right_comm] at hr
    have hp : 2^l ∣ n/2 + (a+1)/2 := ⟨r,by omega⟩
    cases k with
    | zero =>
      rw [Nat.pow_zero] at hb
      have b := ih (n/2) ((a+1)/2) 0 (by omega) (by rw [Nat.pow_zero];omega) hp
      rw [half n]
      omega
    | succ k =>
      rw [Nat.pow_succ] at hb
      have b := ih (n/2) ((a+1)/2) k (by omega) (by omega) hp
      rw [half n]
      omega

theorem sparse (t j q : Nat) (hs : slope t j = 3^q) :
    wt (offset t j) ≤ q*q := by
  induction t generalizing j q with
  | zero => rw [offset,zero]; omega
  | succ t ih =>
    rw [offset]
    have even (n : Nat) : wt (2*n) = wt n := by
      rw [half (2*n),show 2*n%2=0 by omega,show 2*n/2=n by omega]
      omega
    rw [slope] at hs
    rcases (show j%2=0 ∨ j%2=1 by omega) with e|e
    · simp only [e,Nat.pow_zero,Nat.mul_one] at hs
      rw [e,Nat.mul_zero,Nat.add_zero,even]
      exact ih (j/2) q hs
    · rw [e,Nat.pow_one] at hs
      rw [e,Nat.mul_one]
      cases q with
      | zero => rw [Nat.pow_zero] at hs; omega
      | succ q =>
        rw [Nat.pow_succ] at hs
        have h : slope t (j/2)=3^q := by omega
        have u := add (2*offset t (j/2)) (slope t (j/2))
        rw [even] at u
        have p : 3^q < 2^(2*q+1) := by
          rw [Nat.pow_succ,Nat.pow_mul]
          have a := Nat.pow_le_pow_left (by decide : 3≤2^2) q
          have b : 0<3^q := Nat.pow_pos (by decide)
          omega
        have a := short (slope t (j/2)) (2*q+1) (h ▸ p)
        have b := ih (j/2) q h
        rw [Nat.succ_mul q (q+1),Nat.mul_succ q q]
        omega

/-- If a shifted binary prefix is close to the offset from above and
    the integer part of the difference is positive, the prefix has
    few ones and cannot end in an arbitrarily long string of zeros. -/
theorem nearby (t j q p k l : Nat) (hs : slope t j=3^q)
    (hp : 0<p) (hb : p<2^k) (z : 2^l ∣ offset t j + p) :
    wt (offset t j+p) ≤ q*q+k ∧ l ≤ q*q+k := by
  have a := sparse t j q hs
  have b := add (offset t j) p
  have c := short p k hb
  have d := borrow (offset t j) p k l hp (Nat.le_of_lt hb) z
  omega

end Digits

#print axioms Digits.add
#print axioms Digits.borrow
#print axioms Digits.sparse
#print axioms Digits.nearby
