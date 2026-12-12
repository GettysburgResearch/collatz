import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-!
Finite arithmetic of ENDPOINT.md. The input is a natural number x and a
number n of shortcut steps. The value y in the note is x+1. No hypothesis
on convergence or escape is used.
-/

namespace Horizon.Endpoint

def step (x : ℕ) := if x % 2 = 0 then x / 2 else (3 * x + 1) / 2

def walk : ℕ → ℕ → ℕ
  | 0, x => x
  | n+1, x => walk n (step x)

def evens : ℕ → ℕ → ℕ
  | 0, _ => 0
  | n+1, x => if x % 2 = 0 then evens n (step x) + 1 else evens n (step x)

/-- The date at distance n back from the shifted endpoint. -/
noncomputable def phase (n x : ℕ) : ℝ := ((2 : ℝ)/3)^n * ((walk n x : ℝ) + 1)

noncomputable def err (n x : ℕ) : ℝ := phase n x - ((x : ℝ) + 1)/3^evens n x

noncomputable def total : ℕ → ℕ → ℝ
  | 0, _ => 0
  | n+1, x => err (n+1) x + total n (step x)

theorem even_step {x : ℕ} (h : x % 2 = 0) :
    2 * (step x + 1) = (x + 1) + 1 := by
  rw [step, ite_eq_left h]
  omega

theorem odd_step {x : ℕ} (h : x % 2 ≠ 0) :
    2 * (step x + 1) = 3 * (x + 1) := by
  rw [step, ite_eq_right h]
  omega

theorem phase_succ (n x : ℕ) :
    phase (n+1) x = (2/3) * phase n (step x) := by
  unfold phase
  rw [walk, pow_succ]
  ring

theorem err_even (n : ℕ) {x : ℕ} (h : x % 2 = 0) :
    err (n+1) x = (2/3) * err n (step x) + 1/3^(evens n (step x)+1) := by
  have h' : (2 : ℝ) * (step x + 1) = (x + 1) + 1 := by exact_mod_cast even_step h
  unfold err
  rw [phase_succ, evens, ite_eq_left h, pow_succ]
  field_simp
  linarith

theorem err_odd (n : ℕ) {x : ℕ} (h : x % 2 ≠ 0) :
    err (n+1) x = (2/3) * err n (step x) := by
  have h' : (2 : ℝ) * (step x + 1) = 3 * (x + 1) := by exact_mod_cast odd_step h
  unfold err
  rw [phase_succ, evens, ite_eq_right h]
  field_simp
  linarith

@[simp] theorem err_zero (x : ℕ) : err 0 x = 0 := by
  simp [err, phase, walk, evens]

theorem err_nonneg (n x : ℕ) : 0 ≤ err n x := by
  induction n generalizing x with
  | zero => simp
  | succ n ih =>
    have hp := ih (step x)
    by_cases h : x % 2 = 0
    · rw [err_even n h]
      positivity
    · rw [err_odd n h]
      positivity

/-- The unspent part of the 3/2 bound is exact. -/
theorem balance (n x : ℕ) :
    2 * total n x + 4 * err n x + 3 / 3 ^ evens n x = 3 := by
  induction n generalizing x with
  | zero => simp [total, evens]
  | succ n ih =>
    have aux := ih (step x)
    rw [total, evens]
    by_cases h : x % 2 = 0
    · rw [ite_eq_left h, err_even n h, pow_succ]
      have eq : (3 : ℝ) / 3 ^ evens n (step x) =
          9 / (3 ^ evens n (step x) * 3) := by field_simp; ring
      rw [eq] at aux
      exact Eq.trans (by ring) aux
    · rw [ite_eq_right h, err_odd n h]
      linarith

theorem total_lt (n x : ℕ) : total n x < 3/2 := by
  have : 0 < (3 : ℝ) / 3 ^ evens n x := by positivity
  linarith [balance n x, err_nonneg n x]


/-- Charge the even dates. At the jth odd date of any run charge only
when the number of later evens exceeds j. The parameter a counts the
previous odd dates in the current run. -/
def charge : ℕ → ℕ → ℕ → ℕ
  | 0, _, _ => 0
  | n+1, x, a =>
    if x % 2 = 0 then 1 + charge n (step x) 0
    else (if a < evens n (step x) then 1 else 0) + charge n (step x) (a+1)

theorem charge_aux (n x a : ℕ) :
    2 * charge n x a ≤ evens n x * (evens n x + 1) + 2 * (evens n x - a) := by
  induction n generalizing x a with
  | zero => simp [charge, evens]
  | succ n ih =>
    rw [charge, evens]
    by_cases h : x % 2 = 0
    · rw [ite_eq_left h, ite_eq_left h]
      have hh := ih (step x) 0
      rw [Nat.sub_zero] at hh
      have aux : (evens n (step x) + 1) * (evens n (step x) + 1 + 1) =
          evens n (step x) * (evens n (step x) + 1) + 2 * evens n (step x) + 2 := by ring
      rw [aux]
      omega
    · rw [ite_eq_right h, ite_eq_right h]
      have hh := ih (step x) (a+1)
      split <;> omega

theorem charge_le (n x : ℕ) :
    2 * charge n x 0 ≤ evens n x * (evens n x + 3) := by
  have h := charge_aux n x 0
  rw [Nat.sub_zero] at h
  exact le_trans h (le_of_eq (by ring))

theorem odd_power {x a : ℕ} (h : x % 2 ≠ 0) (ha : 3 ^ a ∣ x + 1) :
    3 ^ (a+1) ∣ step x + 1 := by
  apply Nat.Coprime.dvd_of_dvd_mul_left ((show Nat.Coprime 3 2 by decide).pow_left (a+1))
  rw [odd_step h, pow_succ']
  exact Nat.mul_dvd_mul_left _ ha

/-- Any capped cost, at most L times the overshoot over each natural k.
Examples are twice the distance to the integers and the negative base-4
logarithm of the Fourier mask. -/
structure Test (F : ℝ → ℝ) (L : ℝ) : Prop where
  pos : 0 < L
  cap : ∀ u, F u ≤ 1
  slope : ∀ u, ∀ k : ℕ, ↑k ≤ u → F u ≤ L * (u - k)

noncomputable def pay (F : ℝ → ℝ) : ℕ → ℕ → ℝ
  | 0, _ => 0
  | n+1, x => F (phase (n+1) x) + pay F n (step x)

variable {F : ℝ → ℝ} {L : ℝ}

theorem small_payment (hf : Test F L) {n x : ℕ} (h : 3 ^ evens n x ∣ x + 1) :
    F (phase n x) ≤ L * err n x := by
  obtain ⟨k, hk⟩ := h
  have e : (x : ℝ) + 1 = (3 : ℝ) ^ evens n x * k := by exact_mod_cast hk
  have e' : ((x : ℝ) + 1) / 3 ^ evens n x = ↑k := by
    rw [e]
    field_simp
  have hp := err_nonneg n x
  rw [err, e'] at hp ⊢
  exact hf.slope _ k (by linarith)

theorem pay_aux (hf : Test F L) (n x a : ℕ) (ha : 3 ^ a ∣ x + 1) :
    pay F n x ≤ charge n x a + L * total n x := by
  induction n generalizing x a with
  | zero => simp [pay, charge, total]
  | succ n ih =>
    have hL := mul_nonneg (le_of_lt hf.pos) (err_nonneg (n+1) x)
    have hc := hf.cap (phase (n+1) x)
    rw [pay, charge, total]
    by_cases h : x % 2 = 0
    · have hnext := ih (step x) 0 (by simp)
      rw [ite_eq_left h, Nat.cast_add, Nat.cast_one]
      linarith
    · have hnext := ih (step x) (a+1) (odd_power h ha)
      rw [ite_eq_right h, Nat.cast_add]
      by_cases hlt : a < evens n (step x)
      · rw [ite_eq_left hlt, Nat.cast_one]
        linarith
      · rw [ite_eq_right hlt, Nat.cast_zero]
        have hd : 3 ^ evens (n+1) x ∣ x + 1 := by
          rw [evens, ite_eq_right h]
          exact dvd_trans (pow_dvd_pow _ (by omega)) ha
        linarith [small_payment hf hd]

theorem pay_lt (hf : Test F L) (n x : ℕ) :
    pay F n x < charge n x 0 + L * (3/2) := by
  have h := pay_aux hf n x 0 (by simp)
  have ht := mul_lt_mul_of_pos_left (total_lt n x) hf.pos
  linarith

#print axioms balance
#print axioms charge_le
#print axioms pay_lt

end Horizon.Endpoint
