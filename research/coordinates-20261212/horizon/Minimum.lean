import EvenSquare
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.FieldSimp

/-!
Finite transfer statements for MINIMA.md.

At a fixed target, the largest possible number of odd steps
increases by zero or one when the available time grows by one.
In the latter case it gives a maximizer with unit input at the
previous time. At a minimum of the shortcut multiplier the inverse
prefixes obey (7). The last theorem bounds the diameter of candidate
integer states there by a bound on the delay to geometric growth.
-/

namespace Horizon.Minimum

open EvenSquare Finset

def odds (x n : ℕ) := n - count x n

theorem count_le (x n : ℕ) : count x n ≤ n := by
  induction n with
  | zero => simp [count_zero]
  | succ n ih =>
    rw [count_succ]
    split <;> omega

theorem odds_succ (x n : ℕ) :
    odds x (n+1) = odds x n + if state x n % 2 = 0 then 0 else 1 := by
  have := count_le x n
  unfold odds
  rw [count_succ]
  split <;> omega

theorem odds_add (x n k : ℕ) :
    odds x (n+k) = odds x n + odds (state x n) k := by
  have := count_le x n
  have := count_le (state x n) k
  unfold odds
  rw [count_add]
  omega

theorem odds_first (x n : ℕ) :
    odds x (n+1) = (if x % 2 = 0 then 0 else 1) + odds (step x) n := by
  rw [Nat.add_comm n 1, odds_add, odds_succ x 0]
  by_cases he : x % 2 = 0 <;> simp [odds, state, he]

theorem state_first (x n : ℕ) : state x (n+1) = state (step x) n := by
  rw [Nat.add_comm n 1, state_add]
  rfl

theorem lift_even (z n : ℕ) : state (2^n * z) n = z ∧ odds (2^n * z) n = 0 := by
  induction n with
  | zero => simp [state, odds]
  | succ n ih =>
    rw [state_first, odds_first, pow_succ', mul_assoc]
    have he : step (2 * (2^n * z)) = 2^n * z := by simp [step]
    simp [he, ih]

def compatible (z n j : ℕ) := ∃ x, state x n = z ∧ odds x n = j

noncomputable def top (z n : ℕ) : ℕ := by
  classical
  exact Nat.findGreatest (compatible z n) n

theorem top_spec (z n : ℕ) : compatible z n (top z n) := by
  classical
  apply Nat.findGreatest_spec (Nat.zero_le n)
  exact ⟨_, lift_even z n⟩

theorem top_ge {z n x : ℕ} (h : state x n = z) : odds x n ≤ top z n := by
  classical
  exact Nat.le_findGreatest (Nat.sub_le _ _) ⟨x, h, rfl⟩

theorem top_step (z n : ℕ) : top z n ≤ top z (n+1) ∧ top z (n+1) ≤ top z n + 1 := by
  constructor
  · obtain ⟨x,hx,hj⟩ := top_spec z n
    have h : state (2*x) (n+1) = z := by rw [state_first]; simpa [step] using hx
    have bound := top_ge h
    rw [odds_first] at bound
    simpa [step, hj] using bound
  · obtain ⟨x,hx,hj⟩ := top_spec z (n+1)
    rw [state_first] at hx
    have bound := top_ge hx
    rw [odds_first] at hj
    split at hj <;> omega

theorem rise_unit {z n : ℕ} (h : top z n < top z (n+1)) :
    ∃ y, state y n = z ∧ odds y n = top z n ∧ y % 3 = 2 := by
  obtain ⟨x,hx,hj⟩ := top_spec z (n+1)
  rw [state_first] at hx
  have bound := top_ge hx
  rw [odds_first] at hj
  by_cases he : x % 2 = 0
  · rw [ite_eq_left he] at hj
    omega
  · rw [ite_eq_right he] at hj
    refine ⟨step x,hx,by omega,?_⟩
    rw [step, ite_eq_right he]
    omega

noncomputable def factor (x n : ℕ) : ℝ := 3^odds x n / (2:ℝ)^n

theorem pos (x n : ℕ) : 0 < factor x n := by
  unfold factor
  positivity

theorem factor_add (x n k : ℕ) :
    factor x (n+k) = factor x n * factor (state x n) k := by
  unfold factor
  rw [odds_add, pow_add, pow_add]
  ring

theorem inverse_prefix {x s : ℕ} (h : ∀ i, factor x s ≤ factor x i)
    {a b : ℕ} (hs : a+b=s) : 3^odds (state x a) b ≤ 2^b := by
  have hh := h a
  rw [← hs, factor_add] at hh
  have h1 : factor (state x a) b ≤ 1 :=
    (mul_le_mul_iff_right₀ (pos x a)).mp (by simpa using hh)
  unfold factor at h1
  have h2 := (div_le_iff₀ (show 0 < (2:ℝ)^b by positivity)).mp h1
  rw [one_mul] at h2
  exact_mod_cast h2

theorem later {x s : ℕ} (h : ∀ i, factor x s ≤ factor x i) (b : ℕ) :
    1 ≤ factor (state x s) b := by
  have hh := h (s+b)
  rw [factor_add] at hh
  exact (mul_le_mul_iff_right₀ (pos x s)).mp (by simpa using hh)

noncomputable def error (x n : ℕ) : ℝ := (state x n : ℝ) / factor x n - x

theorem error_succ (x n : ℕ) :
    error x (n+1) = error x n +
         if state x n % 2 = 0 then 0 else 1 / (3 * factor x n) := by
  unfold error
  by_cases he : state x n % 2 = 0
  · have hs : 2 * step (state x n) = state x n := by
      rw [step, ite_eq_left he]
      omega
    have hr : (2:ℝ) * step (state x n) = state x n := by exact_mod_cast hs
    rw [ite_eq_left he, state]
    unfold factor
    rw [odds_succ, ite_eq_left he, Nat.add_zero, pow_succ]
    field_simp
    linarith [congrArg (fun z : ℝ => 2^n * z) hr]
  · have hs : 2 * step (state x n) = 3 * state x n + 1 := by
      rw [step, ite_eq_right he]
      omega
    have hr : (2:ℝ) * step (state x n) = 3 * state x n + 1 := by exact_mod_cast hs
    rw [ite_eq_right he, state]
    unfold factor
    rw [odds_succ, ite_eq_right he, pow_succ, pow_succ]
    field_simp
    linarith [congrArg (fun z : ℝ => 2^n * z) hr]

/-- The decay rate r can be any number in (0,1), with an arbitrary delay b. -/
noncomputable def allowance (b : ℕ) (r : ℝ) (n : ℕ) : ℝ :=
  (min b n : ℕ) + (1 - r^(n-b))/(1-r)

theorem allowance_succ {b n : ℕ} {r : ℝ} (hr : r < 1) :
    allowance b r (n+1) =
      allowance b r n + (if n < b then 1 else r^(n-b)) := by
  unfold allowance
  by_cases h : n < b
  · have h1 : n+1 ≤ b := by omega
    rw [ite_eq_left h, min_eq_right h1, min_eq_right h.le,
      Nat.sub_eq_zero_of_le h1, Nat.sub_eq_zero_of_le h.le]
    simp
  · have h1 : b ≤ n := by omega
    rw [ite_eq_right h, min_eq_left (by omega : b ≤ n+1), min_eq_left h1,
      show n+1-b=n-b+1 by omega, pow_succ]
    have hne := ne_of_gt (sub_pos.mpr hr)
    field_simp
    ring

def controlled (x b : ℕ) (r : ℝ) : Prop :=
  (∀ i, 1 ≤ factor x i) ∧ (∀ i, 1 ≤ factor x (b+i) * r^i)

theorem error_bounds {x b : ℕ} {r : ℝ} (hr : r < 1)
    (h : controlled x b r) (n : ℕ) : 0 ≤ error x n ∧ error x n ≤ allowance b r n := by
  induction n with
  | zero => simp [error, factor, odds, state, allowance]
  | succ n ih =>
    have hp := pos x n
    have hp' : 0 < 3 * factor x n := by positivity
    have hu : 1 / (3 * factor x n) ≤ if n < b then 1 else r^(n-b) := by
      by_cases split : n < b
      · rw [ite_eq_left split, div_le_iff₀ hp']
        linarith [h.1 n]
      · have h1 := h.2 (n-b)
        rw [show b+(n-b)=n by omega] at h1
        rw [ite_eq_right split, div_le_iff₀ hp']
        linarith
    rw [error_succ, allowance_succ hr]
    have hlow : 0 ≤ 1 / (3 * factor x n) := by positivity
    by_cases test : state x n % 2 = 0
    · rw [ite_eq_left test]
      exact ⟨by simpa using ih.1, add_le_add ih.2 (hlow.trans hu)⟩
    · rw [ite_eq_right test]
      exact ⟨add_nonneg ih.1 hlow, add_le_add ih.2 hu⟩

theorem allowance_le (b n : ℕ) {r : ℝ} (hr : 0 ≤ r) (hu : r < 1) :
    allowance b r n ≤ b + 1/(1-r) := by
  apply add_le_add
  · exact_mod_cast min_le_left b n
  · exact div_le_div_of_nonneg_right (sub_le_self _ (pow_nonneg hr _))
      (sub_nonneg.mpr hu.le)

/-- Two possible states at the minimum eventually agree, with the same
total odd count to their meeting. The bound is independent of the meeting time. -/
theorem diameter {x y n b : ℕ} {r : ℝ} (hr : 0 ≤ r) (hu : r < 1)
    (hx : controlled x b r) (hy : controlled y b r)
    (meet : state x n = state y n) (grade : odds x n = odds y n) :
    |(x : ℝ) - y| ≤ b + 1/(1-r) := by
  have hx' := error_bounds hu hx n
  have hy' := error_bounds hu hy n
  have ub := allowance_le b n hr hu
  have eq : error y n - error x n = x - (y : ℝ) := by
    unfold error factor
    rw [meet, grade]
    ring
  rw [← eq, abs_le]
  constructor <;> linarith

end Horizon.Minimum
