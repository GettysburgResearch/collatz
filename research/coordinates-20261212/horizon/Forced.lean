import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Tactic.Ring

/-!
Integer arithmetic of the forced jump test in ALL.md.

D i is the scaled discrepancy Δ_i. The clock exponent at i is t i,
the signed label is a i, the digit modulus is Q, and b is the
prime different from the base prime of Q. Statements concern
finite prefixes. No probabilistic hypotheses are used.
-/
namespace Horizon.Forced

def count (t : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | n+1 => count t n + t n

def offset (Q b : ℤ) (t : ℕ → ℕ) (a : ℕ → ℤ) : ℕ → ℤ
  | 0 => 0
  | n+1 => b^(t n) * offset Q b t a n + Q^n * a n

def Path (Q b : ℤ) (t : ℕ → ℕ) (a D : ℕ → ℤ) (n : ℕ) : Prop :=
  ∀ i < n, Q * D (i+1) = b^(t i) * D i - a i

/-- Derive the one-step discrepancy identity from the scaled representatives. -/
theorem next {Q b κ Y Y' D D' a : ℤ} {i u t : ℕ} (hQ : Q ≠ 0)
    (initial : κ * b^u = Y + Q^i * D)
    (final : κ * b^(u+t) = Y' + Q^(i+1) * D')
    (label : Y' = b^t * Y + Q^i * a) :
    Q * D' = b^t * D - a := by
  apply mul_left_cancel₀ (pow_ne_zero i hQ)
  calc
    Q^i * (Q * D') = κ * b^(u+t) - Y' := by rw [final]; ring
    _ = b^t * (κ * b^u) - Y' := by rw [pow_add]; ring
    _ = Q^i * (b^t * D - a) := by rw [initial, label]; ring

/-- Clear denominators in the label sum. -/
theorem expand {Q b : ℤ} {t : ℕ → ℕ} {a D : ℕ → ℤ} {n : ℕ}
    (h : Path Q b t a D n) :
    b^(count t n) * D 0 = offset Q b t a n + Q^n * D n := by
  induction n with
  | zero => simp [offset, count]
  | succ n ih =>
    have r := ih (fun i hi => h i (Nat.lt_succ_of_lt hi))
    calc
      b^(count t (n+1)) * D 0 = b^(t n) * (b^(count t n) * D 0) := by
        rw [count, pow_add]; ring
      _ = b^(t n) * (offset Q b t a n + Q^n * D n) := by rw [r]
      _ = offset Q b t a (n+1) + Q^(n+1) * D (n+1) := by
        rw [offset, pow_succ, mul_assoc, h n (Nat.lt_succ_self n)]
        ring

theorem zero_offset {Q b : ℤ} {t : ℕ → ℕ} {a : ℕ → ℤ} {n : ℕ}
    (h : ∀ i < n, a i = 0) : offset Q b t a n = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [offset, ih (fun i hi => h i (Nat.lt_succ_of_lt hi)), h n (Nat.lt_succ_self n)]
    ring

/-- Before the next clock, a nondivisible discrepancy forces a nonzero label. -/
theorem forced {Q b D D' a : ℤ} {t : ℕ} (cop : IsCoprime Q b)
    (step : Q * D' = b^t * D - a) (test : ¬ Q ∣ D) : a ≠ 0 := by
  intro h
  apply test
  apply (show IsCoprime Q (b^t) from cop.pow_right).dvd_of_dvd_mul_left
  exact ⟨D', by rw [step, h, sub_zero]⟩

/-- A zero run through n letters ending at a forced jump has predictable
length, the exact exponent of Q dividing D 0. -/
theorem gap {Q b : ℤ} {t : ℕ → ℕ} {a D : ℕ → ℤ} {n : ℕ}
    (cop : IsCoprime Q b) (hQ : Q ≠ 0)
    (h : Path Q b t a D n) (z : ∀ i < n, a i = 0) (test : ¬ Q ∣ D n) :
    ∃ w : ℤ, D 0 = Q^n * w ∧ (¬ Q ∣ w) ∧ D n = b^(count t n) * w := by
  have r := expand h
  rw [zero_offset z, zero_add] at r
  have div : Q^n ∣ D 0 :=
    (show IsCoprime (Q^n) (b^(count t n)) from cop.pow).dvd_of_dvd_mul_left
      ⟨D n, r⟩
  obtain ⟨w, hw⟩ := div
  have v : D n = b^(count t n) * w := by
    apply mul_left_cancel₀ (pow_ne_zero n hQ)
    rw [← r, hw]; ring
  refine ⟨w, hw, ?_, v⟩
  intro bad
  apply test
  rw [v]
  exact bad.mul_left _

/-- The cleared identity in the look-ahead window in ALL (8). -/
theorem lookahead {Q b w : ℤ} {t : ℕ → ℕ} {a D : ℕ → ℤ} {P u : ℕ}
    (h : Path Q b t a D P) (start : D 0 = b^u * w) :
    b^(count t P) * b^u * w = offset Q b t a P + Q^P * D P := by
  rw [← expand h, start, mul_assoc]

/-- Two admissible clock totals on the preceding gap, with the same
subsequent clocks and labels, satisfy the same power congruence. -/
theorem same_labels {Q b w : ℤ} {t : ℕ → ℕ} {a D E : ℕ → ℤ} {P u v : ℕ}
    (cop : IsCoprime Q b)
    (h : Path Q b t a D P) (h' : Path Q b t a E P)
    (start : D 0 = b^u * w) (start' : E 0 = b^v * w) :
    Q^P ∣ (b^u - b^v) * w := by
  apply (show IsCoprime (Q^P) (b^(count t P)) from cop.pow).dvd_of_dvd_mul_left
  refine ⟨D P - E P, ?_⟩
  calc
    b^(count t P) * ((b^u - b^v) * w)
        = b^(count t P) * b^u * w - b^(count t P) * b^v * w := by ring
    _ = Q^P * (D P - E P) := by
      rw [lookahead h start, lookahead h' start']
      ring

theorem binary : IsCoprime (4 : ℤ) 3 := ⟨1, -1, rfl⟩
theorem ternary : IsCoprime (9 : ℤ) 2 := ⟨1, -4, rfl⟩

end Horizon.Forced
