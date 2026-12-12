import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! Finite correlation calculations in Progressions.md. -/
namespace Progressions
open Finset

variable {ι κ : Type*}

/-- One translation that fixes an entire group of factors, even if
the group already involves earlier averaging offsets. -/
theorem invariant (i l d t b : ℤ) :
    i - d*t + d*(l+t) + b = i+d*l+b := by ring

/-- Cauchy step with probability weights and two independent copies
of the translating parameter. -/
theorem eliminate (s : Finset ι) (t : Finset κ)
    (w χ : ι → ℝ) (v : κ → ℝ) (Z : ι → κ → ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hs : ∑ i ∈ s, w i = 1)
    (hc : ∀ i ∈ s, (χ i)^2 ≤ 1) :
    (∑ i ∈ s, w i * χ i * (∑ j ∈ t, v j * Z i j))^2 ≤
      ∑ i ∈ s, w i * (∑ j ∈ t, ∑ k ∈ t, (v j*Z i j)*(v k*Z i k)) := by
  let a (i : ι) := ∑ j ∈ t, v j * Z i j
  let m := ∑ i ∈ s, w i * χ i * a i
  have hi (i : ι) (h : i ∈ s) :
      (2*m)*(w i*χ i*a i) ≤ w i*(a i)^2 + w i*m^2 := by
    have h1 := mul_nonneg (hw i h) (sq_nonneg (a i - m*χ i))
    have h2 := mul_nonneg (mul_nonneg (hw i h) (sq_nonneg m))
      (sub_nonneg.mpr (hc i h))
    linarith only [h1,h2]
  have hh := sum_le_sum hi
  rw [← mul_sum,sum_add_distrib,← sum_mul,hs] at hh
  have he (i : ι) :
      (∑ j ∈ t, ∑ k ∈ t, (v j*Z i j)*(v k*Z i k)) = (a i)^2 := by
    simp_rw [← mul_sum]
    rw [← sum_mul]
    exact (sq _).symm
  simp_rw [he]
  change m^2 ≤ _
  change (2*m)*m ≤ _ at hh
  linarith only [hh]

/-- Interval losses after iteration, with zero loss at the first step. -/
theorem errors {m : ℕ} (B : ℕ → ℝ) (E : ℝ)
    (bounds : ∀ j, 0 ≤ B (j+1) ∧ |B j| ≤ 1) (hE : 0 ≤ E) (init : B 0 ^ 2 ≤ B 1)
    (step : ∀ j, B (j+1)^2 ≤ B (j+2) + 4*E) :
    (B 0)^(2^(m+1)) ≤ B (m+1) + (2^(m+2) - 4)*E := by
  induction m with
  | zero => norm_num; exact init
  | succ m ih =>
    let x := B 0 ^ (2^(m+1))
    let y := B (m+1)
    have hx : x ≤ 1 :=
      (le_abs_self x).trans (by
        unfold x
        rw [abs_pow]
        exact pow_le_one₀ (abs_nonneg _) (bounds 0).2)
    have hy : y ≤ 1 := (le_abs_self _).trans (bounds _).2
    have hxy : 0 ≤ x+y := by
      unfold x
      rw [pow_succ, pow_mul]
      exact add_nonneg (sq_nonneg _) (bounds m).1
    have hsmall : x-y ≤ (2^(m+2)-4)*E := by
      unfold x y
      linarith
    have s₁ := mul_le_mul_of_nonneg_right hsmall hxy
    have s₂ := mul_le_mul_of_nonneg_left (show x+y ≤ 2 by linarith)
        (mul_nonneg (sub_nonneg.mpr (show (4:ℝ) ≤ 2^(m+2) by
          have := pow_le_pow_right₀ (show (1:ℝ) ≤ 2 by norm_num) (show 2 ≤ m+2 by omega)
          norm_num at this
          exact this)) hE)
    have s₃ : y^2 ≤ B (m+1+1)+4*E := step m
    rw [show 2^(m+1+1)=(2:ℕ)^(m+1)*2 by rw [pow_succ],pow_mul]
    change x^2 ≤ _
    rw [show m+1+2=m+2+1 by omega,pow_succ _ (m+2)]
    linarith only [s₁,s₂,s₃]


/-- Unique maximal translate among the vertices of a cube of
arbitrary dimension. -/
theorem latest [Fintype ι] (A : ι → ℤ) (t : ι → Bool → ℤ)
    (hA : ∀ i, A i ≠ 0) (ht : ∀ i, t i true ≠ t i false) :
    ∃ b : ι → Bool, ∀ c : ι → Bool, c ≠ b →
      (∑ i, A i * t i (c i)) < ∑ i, A i * t i (b i) := by
  let v (i : ι) := A i * t i true
  let w (i : ι) := A i * t i false
  let b (i : ι) := decide (v i > w i)
  have ne (i : ι) : v i ≠ w i := fun h => ht i (mul_left_cancel₀ (hA i) h)
  have le (i : ι) (u : Bool) : A i * t i u ≤ A i * t i (b i) := by
    rcases lt_or_gt_of_ne (ne i) with a|a
    · rw [show b i = false by simp [b,not_lt_of_ge a.le]]
      cases u
      · exact le_rfl
      · exact a.le
    · rw [show b i = true by simp [b,a]]
      cases u
      · exact a.le
      · exact le_rfl
  refine ⟨b,?_⟩
  intro c hc
  have he : ∃ i, c i ≠ b i := by
    by_contra! hh
    exact hc (funext hh)
  obtain ⟨i,hi⟩ := he
  apply sum_lt_sum (fun i _ => le i (c i))
  refine ⟨i,mem_univ _,(le i (c i)).lt_of_ne ?_⟩
  intro eq
  have h := mul_left_cancel₀ (hA i) eq
  cases e : c i <;> cases e' : b i <;> rw [e,e'] at h hi
  · exact hi rfl
  · exact ht i h.symm
  · exact ht i h
  · exact hi rfl

/-- Replacing the indicator at the latest index by the longer
predictor, using only exact conditional means on each fibre. -/
theorem predict [Fintype ι] [Fintype κ] [DecidableEq κ]
    (past : ι → κ) (X : ι → ℝ) (p q b : κ → ℝ)
    (cond : ∀ k, ∑ i ∈ univ.filter (fun i => past i = k), (X i - q k) = 0) :
    (∑ i, (X i - p (past i))*b (past i)) =
      ∑ i, (q (past i)-p (past i))*b (past i) := by
  apply sub_eq_zero.mp
  rw [← sum_sub_distrib]
  have ident (i : ι) : (X i-p (past i))*b (past i) -
      (q (past i)-p (past i))*b (past i) = (X i-q (past i))*b (past i) := by ring
  simp_rw [ident]
  have h : ∀ i ∈ (univ : Finset ι), past i ∈ (univ : Finset κ) :=
    fun i _ => mem_univ _
  rw [← sum_fiberwise_of_maps_to h]
  apply sum_eq_zero
  intro k _
  calc
    _ = ∑ i ∈ univ.filter (fun i => past i = k), (X i - q k)*b k := by
      apply sum_congr rfl
      intro i hi
      rw [(mem_filter.mp hi).2]
    _ = 0 := by rw [← sum_mul, cond, zero_mul]

theorem exponents :
    ((1/3-19/20)/2 : ℚ) = -37/120 ∧ (-37/120 : ℚ) < -1/4 ∧
    (1/4-1/50 : ℚ) = 23/100 ∧ ((23/100)*25 : ℚ) > 2 ∧
    (1/4-1/10 : ℚ) > 0 := by norm_num

#print axioms invariant
#print axioms eliminate
#print axioms errors
#print axioms latest
#print axioms predict
#print axioms exponents
end Progressions
