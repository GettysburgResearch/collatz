import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
A path of h shortcut steps and q odd departures from x to z.
The additional index M bounds the states from below.
-/
namespace OrbitMarks

inductive Arm (M x : ℕ) : ℕ → ℕ → ℕ → Prop
  | start (h : M ≤ x) : Arm M x 0 0 x
  | half {h q z y} : Arm M x h q z → 2*y = z → M ≤ y → Arm M x (h+1) q y
  | odd {h q z y} : Arm M x h q z → 2*y = 3*z+1 → M ≤ y → Arm M x (h+1) (q+1) y

theorem slack {M x h q z : ℕ} (a : Arm M x h q z) :
    M ≤ z ∧ ∃ d, 2^h*z = 3^q*x + d ∧
       3*M*d ≤ q*(2^h*z) ∧ (q > 0 → d > 0) := by
  induction a with
  | start h => exact ⟨h, 0, by simp, by simp, by simp⟩
  | @half h q z y _ he hy ih =>
    obtain ⟨_, d, eq, bd, hp⟩ := ih
    have hz : 2^(h+1)*y = 2^h*z := by rw [pow_succ, mul_assoc, he]
    exact ⟨hy, d, hz.trans eq, by rw [hz]; exact bd, hp⟩
  | @odd h q z y _ he hy ih =>
    obtain ⟨hm, d, eq, bd, _⟩ := ih
    have hz : 2^(h+1)*y = 3*(2^h*z) + 2^h := by
      rw [pow_succ, mul_assoc, he]
      ring
    have hm' := Nat.mul_le_mul_left (2^h) hm
    refine ⟨hy, 3*d+2^h, ?_, ?_, ?_⟩
    · rw [hz, eq, pow_succ]
      ring
    · rw [hz]
      calc
        _ = 3*(3*M*d) + 3*(2^h*M) := by ring
        _ ≤ 3*(q*(2^h*z)) + 3*(2^h*z) :=
          Nat.add_le_add (Nat.mul_le_mul_left 3 bd) (Nat.mul_le_mul_left 3 hm')
        _ = (q+1)*(3*(2^h*z)) := by ring
        _ ≤ _ := Nat.mul_le_mul_left _ (Nat.le_add_right _ _)
    · intro _
      have hp : 0 < (2:ℕ)^h := Nat.pow_pos (by decide)
      omega

/-- No coprimality or asymptotic ingredient in the gap inequality.
The shorter leading term below is the one on the x side. -/
theorem gap {M x y h k q r z : ℕ} (a : Arm M x h q z) (b : Arm M y k r z)
    (order : 2^k*(3^q*x) ≤ 2^h*(3^r*y)) :
    3*M*(2^h*(3^r*y) - 2^k*(3^q*x)) ≤ q*(2^(h+k)*z) := by
  obtain ⟨_, d, eq, bd, _⟩ := slack a
  obtain ⟨_, e, er, _, _⟩ := slack b
  have hu : 2^(h+k)*z = 2^k*(3^q*x) + 2^k*d := by
    rw [Nat.add_comm h k, pow_add, mul_assoc, eq, mul_add]
  have hv : 2^(h+k)*z = 2^h*(3^r*y) + 2^h*e := by
    rw [pow_add, mul_assoc, er, mul_add]
  have small : 2^h*(3^r*y) - 2^k*(3^q*x) ≤ 2^k*d := by omega
  calc
    _ ≤ 3*M*(2^k*d) := Nat.mul_le_mul_left _ small
    _ = 2^k*(3*M*d) := by ring
    _ ≤ 2^k*(q*(2^h*z)) := Nat.mul_le_mul_left _ bd
    _ = _ := by rw [pow_add]; ring

/-- The larger leading term dominates the smaller arm's scaled endpoint
within a factor of two once q ≤ M. -/
theorem leadingGap {M x y h k q r z : ℕ} (a : Arm M x h q z) (b : Arm M y k r z)
    (order : 2^k*(3^q*x) ≤ 2^h*(3^r*y)) (few : q ≤ M) :
    2*M*(2^h*(3^r*y) - 2^k*(3^q*x)) ≤ q*(2^h*(3^r*y)) := by
  obtain ⟨_, d, eq, bd, _⟩ := slack a
  have hh := gap a b order
  have hd : 3*M*d ≤ M*(2^h*z) := bd.trans (Nat.mul_le_mul_right _ few)
  by_cases hm : M = 0
  · simp [hm]
  have h3 : 3*d ≤ 2^h*z := by
    exact Nat.le_of_mul_le_mul_left (by rw [← mul_assoc, mul_comm M 3]; exact hd) (by omega : M > 0)
  have ht : 2*(2^(h+k)*z) ≤ 3*(2^h*(3^r*y)) := by
    have ht' : 2*(2^h*z) ≤ 3*(3^q*x) := by omega
    rw [Nat.add_comm h k, pow_add, mul_assoc]
    nlinarith [Nat.mul_le_mul_left (2^k) ht']
  have hmul := Nat.mul_le_mul_left q ht
  generalize 2^h*(3^r*y) - 2^k*(3^q*x) = D at *
  nlinarith

#print axioms slack
#print axioms gap
#print axioms leadingGap
end OrbitMarks
