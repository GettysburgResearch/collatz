import Std

namespace CollatzEditCover.RandomCutDepth

/-- The cleared physical endpoint interval at depth k and raw total s. -/
def inShell (sourceScale oddDepth rawClock endpoint : Nat) : Prop :=
  3 ^ oddDepth * sourceScale ≤ 2 ^ rawClock * endpoint ∧
  2 ^ rawClock * endpoint ≤ 3 * (3 ^ oddDepth * sourceScale)

/-- Retaining the endpoint and raw clock leaves at most two consecutive
odd depths. The endpoints of the real interval are both allowed. -/
theorem depths_at_most_one_apart {x k j s v : Nat} (hx : 0 < x)
    (hk : inShell x k s v) (hj : inShell x j s v) : j ≤ k + 1 := by
  by_cases h : j ≤ k + 1
  · exact h
  apply False.elim
  have hExp : 3 ^ (k + 2) ≤ (3 : Nat) ^ j :=
    Nat.pow_le_pow_right (by decide) (by omega)
  have hMin := Nat.mul_le_mul_right x hExp
  have hPositive : 0 < 3 ^ k * x := Nat.mul_pos (Nat.pow_pos (by decide)) hx
  have hDouble : 3 ^ (k + 2) * x = 9 * (3 ^ k * x) := by
    rw [Nat.pow_succ, Nat.pow_succ]
    change 3 ^ k * 3 * 3 * x = (3 * 3) * (3 ^ k * x)
    ac_rfl
  rw [hDouble] at hMin
  unfold inShell at hk hj
  omega

/-- A positive affine numerator whose error is bounded by 3^k 2^s
puts the endpoint in the shell whenever the cut is shorter than log₂ X. -/
theorem shell_of_affine {x n k s v carry : Nat}
    (hnLower : x ≤ n) (hnUpper : n ≤ 2*x) (hs : 2^s ≤ x)
    (ha : 2^s * v = 3^k * n + carry) (hc : carry ≤ 3^k * 2^s) :
    inShell x k s v := by
  have hlo := Nat.mul_le_mul_left (3^k) hnLower
  have hhi := Nat.mul_le_mul_left (3^k) hnUpper
  have hcarry := Nat.mul_le_mul_left (3^k) hs
  have hComm : 3^k * (2*x) = 2 * (3^k * x) := by ac_rfl
  rw [hComm] at hhi
  unfold inShell
  omega

/-- A finite sequence of actual odd jumps satisfies this relation, with e
the positive 2-adic valuation of 3y+1 at each jump. Allowing all displayed
solutions of the edge identity only strengthens the next bound. -/
inductive OddSegment (n : Nat) : Nat → Nat → Nat → Prop
  | start : OddSegment n 0 0 n
  | step {k s y e z : Nat} : OddSegment n k s y → 0 < e →
      2^e * z = 3*y + 1 → OddSegment n (k+1) (s+e) z

theorem carry_of_segment {n k s v : Nat} (hw : OddSegment n k s v) :
    ∃ c, 2^s * v = 3^k * n + c ∧ c ≤ 3^k * 2^s := by
  induction hw with
  | start => exact ⟨0, by simp, by simp⟩
  | @step k s y e z previous he hEdge ih =>
    obtain ⟨c, hEq, hc⟩ := ih
    refine ⟨3*c + 2^s, ?_, ?_⟩
    · calc
        2^(s+e) * z = 2^s * (2^e * z) := by rw [Nat.pow_add]; ac_rfl
        _ = 3 * (2^s * y) + 2^s := by rw [hEdge, Nat.mul_add]; simp; ac_rfl
        _ = 3^(k+1) * n + (3*c + 2^s) := by
          rw [hEq, Nat.mul_add, Nat.pow_succ]
          simp only [Nat.add_assoc, Nat.mul_left_comm, Nat.mul_comm]
    · have hBase : 1 ≤ 3^(k+1) := Nat.pow_pos (by decide)
      have hLow := Nat.mul_le_mul_right (2^s) hBase
      simp only [Nat.one_mul] at hLow
      have hPow : (2:Nat)^1 ≤ 2^e := Nat.pow_le_pow_right (by decide) (by omega)
      simp only [Nat.pow_one] at hPow
      have hTwo := Nat.mul_le_mul_right (3^(k+1) * 2^s) hPow
      have hMax : 3 * (3^k * 2^s) = 3^(k+1) * 2^s := by rw [Nat.pow_succ]; ac_rfl
      have hUp := Nat.mul_le_mul_left 3 hc
      rw [hMax] at hUp
      calc
        3*c + 2^s ≤ 2 * (3^(k+1) * 2^s) := by omega
        _ ≤ 2^e * (3^(k+1) * 2^s) := hTwo
        _ = 3^(k+1) * 2^(s+e) := by rw [Nat.pow_add 2 s e]; ac_rfl

theorem shell_of_segment {x n k s v : Nat} (hnLower : x ≤ n)
    (hnUpper : n ≤ 2*x) (hs : 2^s ≤ x) (h : OddSegment n k s v) :
    inShell x k s v := by
  obtain ⟨c, ha, hc⟩ := carry_of_segment h
  exact shell_of_affine hnLower hnUpper hs ha hc

#print axioms shell_of_segment
#print axioms depths_at_most_one_apart
#print axioms shell_of_affine

end CollatzEditCover.RandomCutDepth
