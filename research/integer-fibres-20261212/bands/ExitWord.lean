import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
Tracking a nonzero dyadic discrepancy from its first release. A cost
is incurred when a homogeneous run has to be interrupted. The abstract
gap inequality is stated with the current index shifted by a constant.
-/

namespace Collatz.ExitWord

theorem retain_odd {a b k w v P : ℤ}
    (ha : a = 2*P*(2*w+1))
    (hv : ∃ z : ℤ, v = 2*z+1)
    (he : 2*b = v*a - 4*P*k) :
    ∃ z : ℤ, b = P*(2*z+1) := by
  obtain ⟨t,ht⟩ := hv
  rw [ha,ht] at he
  refine ⟨2*t*w+t+w-k,?_⟩
  have h : 2*b = 2*(P*(2*(2*t*w+t+w-k)+1)) := by
    linear_combination he
  exact mul_left_cancel₀ (by decide : (2:ℤ) ≠ 0) h

theorem away {a w P : ℤ} (hp : 0 < P) (ha : a = P*(2*w+1)) :
    P ≤ a ∨ a ≤ -P := by
  by_cases h : 0 ≤ w
  · left
    nlinarith
  right
  have : w ≤ -1 := by omega
  nlinarith

theorem gap {M P U V start finish : ℕ} (hm : 0 < M)
    (h₁ : M ≤ P * start)
    (h₂ : U * start = V * finish)
    (h₃ : finish ≤ M) : U ≤ V * P := by
  apply Nat.le_of_mul_le_mul_right _ hm
  calc
    U * M ≤ U * (P * start) := Nat.mul_le_mul_left _ h₁
    _ = P * (U * start) := by ring
    _ = P * (V * finish) := by rw [h₂]
    _ ≤ P * (V * M) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ h₃)
    _ = V * P * M := by ring

theorem exponential {n K : ℕ} (u : ℕ → ℕ)
    (step : ∀ i < n, u (i+1) ≤ K * u i) : u n ≤ K^n * u 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    refine le_trans (step n (Nat.lt_succ_self n)) ?_
    rw [pow_succ', Nat.mul_assoc]
    exact Nat.mul_le_mul_left _ (ih fun i hi => step i (by omega))

#print axioms retain_odd
#print axioms away
#print axioms gap
#print axioms exponential
end Collatz.ExitWord
