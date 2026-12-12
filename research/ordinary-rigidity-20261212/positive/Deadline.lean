import Fate

/-!
# The pressure test at every finite horizon

No mixing or arrival hypothesis. The integer clock is stopped the first
time the orbit hits 1. Only the proof refers to this stopping rule.
-/

noncomputable section

namespace Deadline
open OneDate OrdinaryWindow OrdinaryCharge Finset Real

def late (x n : ℕ) : Prop := ∀ i < n, run i x ≠ 1

theorem finite_product (x n : ℕ) (hp : 0 < x) (hx : late x n) :
    2^(4*n) * (run n x)^4 ≤ x^4 * 2^(7*grade n x) := by
  induction n generalizing x with
  | zero => simp [run,grade]
  | succ n ih =>
    have hs : 0 < step x := by unfold step; split <;> omega
    have hb := ih (step x) hs (fun i hi => hx (i+1) (by omega))
    have hc := one_bound x hp (hx 0 (by omega))
    rw [run,grade,Nat.mul_add,Nat.mul_add,pow_add,pow_add,Nat.mul_one]
    calc
      _ = 2^4 * (2^(4*n) * (run n (step x))^4) := by ring
      _ ≤ 2^4 * ((step x)^4 * 2^(7*grade n (step x))) :=
          Nat.mul_le_mul_left _ hb
      _ = (2^4 * (step x)^4) * 2^(7*grade n (step x)) := by ring
      _ ≤ (x^4 * 2^(7*(x%2))) * 2^(7*grade n (step x)) :=
          Nat.mul_le_mul_right _ hc
      _ = _ := by ring

theorem late_bias (x n : ℕ) (hp : 0 < x) (hx : late x n) :
    (n:ℝ) ≤ -7 * gain x n + 8 * log x / log 2 := by
  have he : (2:ℕ)^(4*n) ≤ x^4 * 2^(7*grade n x) := by
    have hn := positive n x hp
    exact (Nat.le_mul_of_pos_right _ (show 0 < (run n x)^4 by positivity)).trans
      (finite_product x n hp hx)
  have hr : (2:ℝ)^(4*n) ≤ (x:ℝ)^4 * 2^(7*grade n x) := by exact_mod_cast he
  have hl := Real.log_le_log (by positivity) hr
  rw [log_mul (by positivity) (by positivity),log_pow,log_pow,log_pow] at hl
  push_cast at hl
  rw [grade_gain, ← sub_le_iff_le_add', le_div_iff₀ (log_pos (by norm_num))]
  linarith

def capped (x n t : ℕ) : Prop :=
  t ≤ n ∧ late x t ∧ (t = n ∨ run t x = 1)

theorem cap_exists (x n : ℕ) : ∃ t, capped x n t := by
  by_cases h : ∃ t, t < n ∧ run t x = 1
  · have ht := Nat.find_spec h
    exact ⟨Nat.find h,ht.1.le,
      fun i hi e => Nat.find_min h hi ⟨hi.trans ht.1,e⟩,Or.inr ht.2⟩
  exact ⟨n,le_rfl,fun i hi e => h ⟨i,hi,e⟩,Or.inl rfl⟩

theorem bias_bounds (x n t : ℕ) (hp : 0 < x) (ht : capped x n t) :
    -gain x n ≤ t+1 ∧ (t:ℝ) ≤ -7 * gain x n + 7 + 8 * log x / log 2 := by
  have a := abs_le.mp (gain_abs x t)
  have b := late_bias x t hp ht.2.1
  rcases ht.2.2 with rfl|hr
  · constructor <;> linarith
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le ht.1
  rw [delayed,hr]
  have e := abs_le.mp (std k)
  constructor <;> linarith

def kernel (s : ℝ) (n x : ℕ) := exp (-s * gain x n) / (x:ℝ)^3

def Z (s : ℝ) (n : ℕ) := total (kernel s n) (2^n)

theorem term_le (s : ℝ) (n x : ℕ) (hp : 0 < x) (hx : x ≤ 2^n) :
    kernel s n x ≤ Z s n := by
  exact single_le_sum (f := kernel s n) (fun i _ => by unfold kernel; positivity)
    (mem_Icc.mpr ⟨hp,hx⟩)

theorem finite_lower (s : ℝ) (hs : 0 ≤ s) (n x t : ℕ) (hp : 0 < x)
    (hx : x ≤ 2^n) (ht : capped x n t) :
    s * t ≤ 7 * log (Z s n) + 7*s + (21+8*s/log 2) * log x := by
  have hl := log_le_log (by unfold kernel; positivity) (term_le s n x hp hx)
  rw [kernel, log_div (by positivity) (by positivity), log_exp, log_pow] at hl
  push_cast at hl
  have he := mul_le_mul_of_nonneg_left (bias_bounds x n t hp ht).2 hs
  simp only [div_eq_mul_inv] at he ⊢; linarith

theorem square_sum (N : ℕ) :
    total (fun x => 1/(x:ℝ)^2) N ≤ 2 - 2 / (N+1:ℝ) := by
  induction N with
  | zero => norm_num [total]
  | succ N ih =>
    rw [more]
    push_cast
    have h : (1:ℝ)/(N+1:ℝ)^2 ≤ 2/(N+1:ℝ) - 2/(N+1+1:ℝ) := by
      field_simp
      linarith
    linarith

theorem finite_upper (s : ℝ) (hs : 0 ≤ s) (C : ℝ) (n : ℕ)
    (hclock : ∀ x, 0 < x → x ≤ 2^n → ∀ t, capped x n t → s*t ≤ C + log x) :
    Z s n ≤ 2 * exp (C + s) := by
  have hk : ∀ x ∈ Icc 1 (2^n : ℕ), kernel s n x ≤ exp (C+s) * (1/(x:ℝ)^2) := by
    intro x hx
    obtain ⟨hp,hx⟩ := mem_Icc.mp hx
    have hp' : (0:ℝ) < x := by exact_mod_cast (show 0 < x from hp)
    obtain ⟨t,ht⟩ := cap_exists x n
    have h : -s * gain x n ≤ C + s + log x := by
      linarith [hclock x hp hx t ht, mul_le_mul_of_nonneg_left (bias_bounds x n t hp ht).1 hs]
    have he := exp_le_exp.mpr h
    rw [exp_add (C+s),exp_log hp'] at he
    unfold kernel
    calc
      _ ≤ exp (C+s) * x / (x:ℝ)^3 := div_le_div_of_nonneg_right he (by positivity)
      _ = _ := by field_simp
  refine (sum_le_sum hk).trans ?_
  rw [← mul_sum, mul_comm 2]
  exact mul_le_mul_of_nonneg_left ((square_sum _).trans (sub_le_self _ (by positivity)))
    (by positivity)

end Deadline
#print axioms Deadline.bias_bounds
#print axioms Deadline.finite_lower
#print axioms Deadline.finite_upper
