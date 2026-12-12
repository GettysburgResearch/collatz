import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
An explicit summation of the band inequalities from §2 of RUNS.md.
These hypotheses concern the numerical counts. Their derivation from
the array of bits is given in the written proof.
-/

namespace Runs

structure Counts (K : ℕ) where
  F : ℝ
  γ : ℝ
  N : ℕ → ℝ
  H : ℕ → ℝ
  S : ℕ → ℝ
  Fnonneg : 0 ≤ F
  rate : 1 ≤ γ ∧ γ ≤ 2
  nonneg : ∀ j, 0 ≤ N j
  tail : ∀ j, 0 ≤ H j
  mono : ∀ j, 1 ≤ j → N (j+1) ≤ N j
  first : N 1 ≤ F
  head : S 1 = F+(γ+2)*N 1
  advance : ∀ j, 1 ≤ j → S (j+1) = S j + (γ*(j+1 : ℕ)+2)*N (j+1)
  shorten : ∀ j, 1 ≤ j → H j = H (j+1) + N (j+1)
  finish : H K = 0
  bands : ∀ j, 1 ≤ j → j ≤ K → (j : ℝ)*(γ*H j - 6*N j - K) ≤ S j

namespace Counts

variable {K : ℕ} (W : Counts K)

def T (j : ℕ) : ℝ := W.S j + W.γ*j*W.H j

private theorem lower (j : ℕ) (hj : 1 ≤ j) :
    (j : ℝ)*(j+1)*W.N j ≤ 2*W.S j ∧ 2*(j : ℝ)*W.N j ≤ W.S j := by
  induction j, hj using Nat.le_induction with
  | base =>
    rw [W.head]
    have e := mul_nonneg (sub_nonneg.mpr W.rate.1) (W.nonneg 1)
    norm_num
    constructor <;> nlinarith [W.Fnonneg, W.nonneg 1]
  | succ j hj ih =>
    have h : (0 : ℝ) ≤ j := Nat.cast_nonneg _
    have h1 := mul_le_mul_of_nonneg_left (W.mono j hj)
      (show 0 ≤ (j : ℝ)*(j+1) by positivity)
    have h2 := mul_le_mul_of_nonneg_left (W.mono j hj)
      (show 0 ≤ 2*(j : ℝ) by positivity)
    have h3 := mul_nonneg (mul_nonneg (sub_nonneg.mpr W.rate.1)
      (show 0 ≤ (j : ℝ)+1 by positivity)) (W.nonneg (j+1))
    have h4 := mul_nonneg h (W.nonneg (j+1))
    rw [W.advance j hj]
    push_cast
    constructor <;> linarith [ih.1, ih.2, W.nonneg (j+1)]

private theorem growth (j : ℕ) (hj : 1 ≤ j) :
    W.T (j+1) = W.T j + W.γ*W.H j + 2*W.N (j+1) := by
  unfold T
  rw [W.advance j hj, W.shorten j hj]
  push_cast
  ring

private theorem first_bound (hK : 1 ≤ K) : W.T 1 ≤ 16*W.F + K := by
  have b := W.bands 1 (by omega) hK
  norm_num at b
  unfold T
  norm_num
  have h := mul_le_mul_of_nonneg_right W.rate.2 (W.nonneg 1)
  linarith [W.head, W.first]

private theorem crude (j : ℕ) (hj : 1 ≤ j) (hK : 1 ≤ K) :
    W.T j ≤ (j : ℝ)*(16*W.F+K) := by
  induction j, hj using Nat.le_induction with
  | base => simpa using W.first_bound hK
  | succ j hj ih =>
    have h : (0 : ℝ) < j := by exact_mod_cast hj
    have h1 := mul_le_mul_of_nonneg_left (W.mono j hj)
      (show 0 ≤ 2*(j : ℝ) by positivity)
    have step : (j : ℝ)*W.T (j+1) ≤ (j+1 : ℝ)*W.T j := by
      rw [W.growth j hj]
      unfold T
      linarith [(W.lower j hj).2]
    apply le_of_mul_le_mul_left _ h
    push_cast
    exact step.trans (by
      rw [mul_left_comm]
      exact mul_le_mul_of_nonneg_left ih (by positivity))

private theorem recurrence (j : ℕ) (hj : 1 ≤ j) (hK : j ≤ K) :
    2*(j : ℝ)^2*W.T (j+1) ≤ (2*(j : ℝ)^2+j+20)*W.T j + K*(j : ℝ)^2 := by
  have h : (0 : ℝ) ≤ j := Nat.cast_nonneg _
  have hn : 0 ≤ (j : ℝ)*W.N j := mul_nonneg h (W.nonneg j)
  have h1 := mul_le_mul_of_nonneg_left (W.bands j hj hK) h
  have h2 := mul_le_mul_of_nonneg_left (W.mono j hj) (sq_nonneg (j : ℝ))
  have h3 := mul_nonneg (mul_nonneg (show 0 ≤ W.γ by linarith [W.rate.1]) h) (W.tail j)
  rw [W.growth j hj]
  unfold T
  linarith [(W.lower j hj).1]

private theorem comparison {x : ℝ} (hx : 30 ≤ x) :
    (2*x^2+x+20)*Real.sqrt (x-29) ≤ 2*x^2*Real.sqrt (x-28) := by
  have h : 0 ≤ x := by linarith
  apply le_of_sq_le_sq _ (by positivity)
  rw [mul_pow, mul_pow (2*x^2), Real.sq_sqrt (by linarith : 0 ≤ x-29),
      Real.sq_sqrt (by linarith : 0 ≤ x-28)]
  linarith [sq_nonneg x, pow_nonneg h 3]

private theorem refine_bound (j : ℕ) (hj : 30 ≤ j) (hK : j ≤ K) :
    W.T j ≤ 480*W.F*Real.sqrt ((j : ℝ)-29) + 3*K*(j : ℝ) := by
  induction j, hj using Nat.le_induction with
  | base =>
    have h := W.crude 30 (by decide) (by omega)
    norm_num at h ⊢
    linarith [Nat.cast_nonneg (α := ℝ) K]
  | succ j hj ih =>
    have h30 : (30 : ℝ) ≤ j := by exact_mod_cast hj
    have h : (0 : ℝ) < j := by linarith
    have hK' : (0 : ℝ) ≤ K := Nat.cast_nonneg _
    have h1 := mul_le_mul_of_nonneg_left (comparison h30)
      (show 0 ≤ 480*W.F from mul_nonneg (by norm_num) W.Fnonneg)
    have h2 := mul_le_mul_of_nonneg_left (ih (by omega))
      (show 0 ≤ 2*(j : ℝ)^2+j+20 by positivity)
    have h3 := mul_le_mul_of_nonneg_left h30 (mul_nonneg hK' h.le)
    apply le_of_mul_le_mul_left _ (show 0 < 2*(j : ℝ)^2 by positivity)
    push_cast
    rw [show (j : ℝ)+1-29 = (j : ℝ)-28 by ring]
    linarith [W.recurrence j (by omega) (by omega)]

theorem area_bound (hK : 1 ≤ K) :
    W.S K ≤ 480*W.F*Real.sqrt K + 3*(K : ℝ)^2 := by
  have e : W.T K = W.S K := by simp [T, W.finish]
  rw [← e]
  have hf := W.Fnonneg
  by_cases h : 30 ≤ K
  · have h1 := W.refine_bound K h le_rfl
    have h2 := Real.sqrt_le_sqrt (show (K : ℝ) - 29 ≤ K by linarith)
    linarith [mul_le_mul_of_nonneg_left h2 hf]
  · have hlo : (1 : ℝ) ≤ K := by exact_mod_cast hK
    have hhi : (K : ℝ) ≤ 30 := by exact_mod_cast (by omega : K ≤ 30)
    have h1 := Real.one_le_sqrt.mpr hlo
    linarith [W.crude K hK hK, mul_le_mul_of_nonneg_right hhi hf,
      mul_le_mul_of_nonneg_left h1 hf, sq_nonneg (K : ℝ)]

/-- Bound at the small-window scales before restricting larger windows. -/
theorem low_bound (hK : 8 ≤ K) (m : ℕ) (hm : 64*K ≤ m)
    (harea : (m : ℝ)*((K : ℝ)/4-1)-(K : ℝ)^2 ≤ W.S K) :
    (m : ℝ)*Real.sqrt K ≤ 7680*W.F := by
  have h8 : (8 : ℝ) ≤ K := by exact_mod_cast hK
  have h : (0 : ℝ) < K := by linarith
  have h1 : (64 : ℝ)*K ≤ m := by exact_mod_cast hm
  have h2 := mul_le_mul_of_nonneg_left h1 h.le
  have h3 := mul_le_mul_of_nonneg_left h8 (Nat.cast_nonneg (α := ℝ) m)
  apply le_of_mul_le_mul_left _ (Real.sqrt_pos_of_pos h)
  rw [← mul_assoc, mul_comm (Real.sqrt K) (m : ℝ), mul_assoc, ← pow_two,
    Real.sq_sqrt h.le]
  linarith [W.area_bound (by omega)]

end Counts
#print axioms Counts.area_bound
#print axioms Counts.low_bound
end Runs
