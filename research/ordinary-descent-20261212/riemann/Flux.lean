import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
Finite balances used in FLUX.md and UNCORRECTED.md.
The last two results are the exact positive-integer logarithmic
identity and its one-sided consequence in TRACE_PHASE.md.
No asymptotic hypothesis about ordinary trajectories is assumed.
-/

namespace Collatz.TraceFlux

open Finset

variable {ι : Type*} [DecidableEq ι]

def push (s : Finset ι) (T : ι → ι) (f : ι → ℝ) (y : ι) : ℝ :=
  ∑ x ∈ s, if T x = y then f x else 0

theorem sum_push {s t : Finset ι} {T : ι → ι}
    (h : ∀ x ∈ s, T x ∈ t) (f : ι → ℝ) :
    ∑ y ∈ t, push s T f y = ∑ x ∈ s, f x := by
  unfold push
  rw [sum_comm]
  refine sum_congr rfl fun x hx ↦ ?_
  rw [sum_ite_eq t (T x) (fun _ ↦ f x), ite_eq_left (h x hx)]

/-- The merge term minus the correction loss accounts for the full
change in a finite energy. The target set may include empty rows. -/
theorem energy_step {s t : Finset ι} {T : ι → ι}
    (h : ∀ x ∈ s, T x ∈ t) (f c : ι → ℝ) (Φ : ℝ → ℝ) :
    (∑ y ∈ t, Φ (push s T (fun x ↦ c x * f x) y)) -
      (∑ x ∈ s, Φ (f x)) =
    (∑ y ∈ t, (Φ (push s T (fun x ↦ c x * f x) y) -
      push s T (fun x ↦ Φ (c x * f x)) y)) -
    ∑ x ∈ s, (Φ (f x) - Φ (c x * f x)) := by
  rw [sum_sub_distrib, sum_sub_distrib, sum_push h]
  ring

/-- Telescoping over finite levels, retaining the deepest generation.
Here A is the row sum of Φ(F) and B is the row sum of Φ(cF). -/
theorem levels (A B : ℕ → ℝ) (n : ℕ) :
    ∑ j ∈ range (n+1), (A j - B (j+1)) =
      A 0 + (∑ j ∈ range n, (A (j+1) - B (j+1))) - B (n+1) := by
  rw [sum_sub_distrib, sum_sub_distrib, sum_range_succ' A,
      sum_range_succ (fun j ↦ B (j+1))]
  ring

omit [DecidableEq ι] in
/-- Exact propagation of cycle-entry weights, for any update with a
designated previous site p(y). -/
theorem cycle_arrival (p : ι → ι) (R I : ℕ → ι → ℝ)
    (h : ∀ n y, R (n+1) y = R n (p y) + I n y) (n : ℕ) (y : ι) :
    R n y = R 0 (p^[n] y) + ∑ j ∈ range n, I j (p^[n-1-j] y) := by
  induction n generalizing y with
  | zero => simp
  | succ n ih =>
    rw [h, ih, Function.iterate_succ_apply, sum_range_succ]
    have he :
        ∑ j ∈ range n, I j (p^[n+1-1-j] y) =
        ∑ j ∈ range n, I j (p^[n-1-j] (p y)) := by
      refine sum_congr rfl fun j hj ↦ ?_
      have := mem_range.mp hj
      rw [show n+1-1-j = (n-1-j)+1 by omega, Function.iterate_succ_apply]
    rw [he, show n+1-1-n = 0 by omega, Function.iterate_zero_apply]
    ring

/-- A finite list of positive masses cannot saturate its quadratic
bound when it has two positive entries. Escape can be represented
as a nonnegative unlisted part of the total. -/
theorem quadratic_gap (s : Finset ι) (w : ι → ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) {a b : ι}
    (ha : a ∈ s) (hb : b ∈ s) (hab : a ≠ b)
    {M : ℝ} (hm : ∑ i ∈ s, w i ≤ M) :
    (∑ i ∈ s, w i ^ 2) + 2 * w a * w b ≤ M ^ 2 := by
  have he : ∀ i ∈ s.erase a, 0 ≤ w i :=
    fun i hi ↦ hw i (mem_of_mem_erase hi)
  let v := ∑ i ∈ s.erase a, w i
  have h₁ : w b ≤ v := single_le_sum he (mem_erase.mpr ⟨hab.symm,hb⟩)
  have h₂ : ∑ i ∈ s.erase a, w i ^ 2 ≤ v ^ 2 := by
    calc
      _ ≤ ∑ i ∈ s.erase a, v * w i := by
        refine sum_le_sum fun i hi ↦ ?_
        rw [sq]
        exact mul_le_mul_of_nonneg_right (single_le_sum he hi) (he i hi)
      _ = v^2 := by rw [← mul_sum, sq]
  have h₃ : (w a + v) ^ 2 ≤ M ^ 2 := by
    unfold v
    rw [add_sum_erase s w ha]
    exact pow_le_pow_left₀ (sum_nonneg hw) hm 2
  have h₄ := mul_le_mul_of_nonneg_left h₁ (hw a ha)
  rw [← add_sum_erase s (fun i ↦ w i ^ 2) ha]
  nlinarith

noncomputable def ell (x : ℕ) : ℝ := Real.log (1 + 1 / (3 * (x:ℝ)))
noncomputable def drift : ℝ := 2 * Real.log 2 - Real.log 3

/-- The exact division-count identity on a finite positive segment
with prescribed gaps. -/
theorem division_log (x g : ℕ → ℕ) {n : ℕ}
    (hx : ∀ i, i ≤ n → 0 < x i)
    (hs : ∀ i, i < n → 2 ^ g i * x (i+1) = 3 * x i + 1) :
    Real.log 2 * (((∑ i ∈ range n, g i : ℕ) : ℝ) - 2*n) =
      (∑ i ∈ range n, ell (x i)) +
      Real.log (x 0) - n * drift - Real.log (x n) := by
  have he : ∀ i ∈ range n,
      Real.log 2 * ((g i : ℝ) - 2) =
      ell (x i) + (Real.log (x i) - Real.log (x (i+1))) - drift := by
    intro i hi
    have hl := mem_range.mp hi
    have hx₁ : 0 < (x i : ℝ) := by exact_mod_cast hx i (by omega)
    have hx₂ : 0 < (x (i+1) : ℝ) := by exact_mod_cast hx (i+1) (by omega)
    have h : (2:ℝ)^g i * x (i+1) = (3*x i+1 : ℝ) := by exact_mod_cast hs i hl
    have hz : (3:ℝ) * x i ≠ 0 := by positivity
    have hplus : 1 + 1 / (3 * (x i:ℝ)) =
        (2^g i * x (i+1)) / (3*x i) := by
      rw [h, add_div, div_self hz]
    rw [ell, drift, hplus, Real.log_div (by positivity) hz,
      Real.log_mul (by positivity) hx₂.ne', Real.log_pow,
      Real.log_mul (by positivity) hx₁.ne']
    ring
  have hh := sum_congr (s₁ := range n) rfl he
  rw [← mul_sum, sum_sub_distrib, sum_sub_distrib, sum_add_distrib,
      sum_range_sub' (fun i ↦ Real.log (x i))] at hh
  simp only [sum_const, card_range, nsmul_eq_mul, Nat.cast_sum] at hh ⊢
  linarith

theorem division_upper (x g : ℕ → ℕ) {n : ℕ}
    (hx : ∀ i, i ≤ n → 0 < x i)
    (hs : ∀ i, i < n → 2 ^ g i * x (i+1) = 3 * x i + 1) :
    Real.log 2 * (((∑ i ∈ range n, g i : ℕ) : ℝ) - 2*n) ≤
      (∑ i ∈ range n, ell (x i)) + Real.log (x 0) - n * drift := by
  rw [division_log x g hx hs]
  apply sub_le_self
  exact Real.log_nonneg (by exact_mod_cast hx n (Nat.le_refl _))

#print axioms sum_push
#print axioms energy_step
#print axioms levels
#print axioms cycle_arrival
#print axioms quadratic_gap
#print axioms division_log
#print axioms division_upper

end Collatz.TraceFlux

