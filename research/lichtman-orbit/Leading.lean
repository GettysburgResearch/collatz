import Mathlib.Data.Nat.Log
import Mathlib.Tactic.Linarith

/-!
Finite identities for the positive shortcut map in LEADING.md.
The limiting signed comparisons and local limit estimates are separate.
-/

namespace OrbitLeading

def T (x : ℕ) := if x % 2 = 0 then x / 2 else (3 * x + 1) / 2

def rank (x : ℕ) := Nat.log 3 x

def lead (x : ℕ) := if x < 2 * 3 ^ rank x then 1 else 0

lemma pos {x : ℕ} (hx : 0 < x) : 0 < T x := by
  unfold T
  split <;> omega

lemma bounds {x : ℕ} (hx : 0 < x) :
    3 ^ rank x ≤ x ∧ x < 3 ^ rank x * 3 := by
  have h := Nat.lt_pow_succ_log_self (b := 3) (by decide) x
  rw [pow_succ] at h
  exact ⟨Nat.pow_log_le_self 3 (by omega), h⟩

lemma unique {x r : ℕ} (h : 3 ^ r ≤ x ∧ x < 3 ^ r * 3) :
    rank x = r :=
  Nat.log_eq_of_pow_le_of_lt_pow h.1 (by rw [pow_succ]; exact h.2)

lemma shifted {x : ℕ} (hx : 0 < x) (r : ℕ) :
    rank (x * 3 ^ r) = rank x + r := by
  obtain ⟨h₁, h₂⟩ := bounds hx
  apply unique
  rw [pow_add, mul_right_comm (3 ^ rank x)]
  exact ⟨Nat.mul_le_mul_right _ h₁, Nat.mul_lt_mul_of_pos_right h₂ (Nat.pow_pos (by decide))⟩

/-- A leading 1 removes one trit. An odd input adds one. -/
theorem step {x : ℕ} (hx : 0 < x) :
    rank (T x) + lead x = rank x + x % 2 := by
  obtain ⟨h₁, h₂⟩ := bounds hx
  rw [← shifted (pos hx)]
  apply unique
  rw [pow_add]
  unfold lead T
  by_cases e : x % 2 = 0
  · simp only [e, ite_true, pow_zero, mul_one]
    split <;> simp only [pow_zero, pow_one, mul_one] <;> omega
  · have e' : x % 2 = 1 := by omega
    simp only [e', ite_eq_right (by decide : ¬ (1 : ℕ) = 0), pow_one]
    split <;> simp only [pow_zero, pow_one, mul_one] <;> omega

lemma powerShape (r : ℕ) : 3 ^ r = 1 ∨ ∃ k : ℕ, 3 ^ r = 3 * k := by
  cases r with
  | zero => exact Or.inl rfl
  | succ r => exact Or.inr ⟨3 ^ r, by rw [pow_succ, mul_comm]⟩

lemma scale {x : ℕ} (hx : 0 < x) :
    3 ^ rank (T x) * 3 ^ lead x = 3 ^ rank x * 3 ^ (x % 2) := by
  rw [← pow_add, ← pow_add, step hx]

lemma pairAux (x a b : ℕ) (h₁ : a ≤ x) (h₂ : x < a * 3)
    (hs : a = 1 ∨ ∃ k : ℕ, a = 3 * k)
    (ht : b * (if x < 2*a then 3 else 1) =
      a * (if x % 2 = 0 then 1 else 3)) :
    (if x < 2*a then 1 else 0) + (if T x < 2*b then 1 else 0) =
      if 3 ≤ x ∧ 3*x < 4*a then 2 else 1 := by
  unfold T
  by_cases e : x % 2 = 0 <;> by_cases f : x < 2*a <;>
    simp only [e, f, ite_true, ite_false, mul_one] at ht ⊢ <;>
    rcases hs with h | ⟨k,h⟩ <;> split_ifs <;> omega

/-- Consecutive leading 2s never occur. Two leading 1s are
equivalent to the initial ternary prefix 10. -/
theorem pair {x : ℕ} (hx : 0 < x) :
    lead x + lead (T x) =
      if 3 ≤ x ∧ 3*x < 4*3 ^ rank x then 2 else 1 := by
  obtain ⟨h₁, h₂⟩ := bounds hx
  apply pairAux x (3 ^ rank x) (3 ^ rank (T x)) h₁ h₂ (powerShape _)
  have hs := scale hx
  unfold lead at hs
  have e : x % 2 = 0 ∨ x % 2 = 1 := by omega
  rcases e with e | e <;> rw [e] at hs ⊢ <;>
    split_ifs at hs ⊢ <;> simp_all

def Y (x : ℕ) : ℕ → ℕ
  | 0 => x
  | n+1 => T (Y x n)

def Q (x : ℕ) : ℕ → ℕ
  | 0 => 0
  | n+1 => Q x n + Y x n % 2

def L (x : ℕ) : ℕ → ℕ
  | 0 => 0
  | n+1 => L x n + lead (Y x n)

def K (x m : ℕ) : ℤ :=
  (L x (2*m) : ℤ) - m - rank x

lemma posY {x : ℕ} (hx : 0 < x) (n : ℕ) : 0 < Y x n := by
  induction n with
  | zero => exact hx
  | succ n ih => exact pos ih

theorem balance {x : ℕ} (hx : 0 < x) (n : ℕ) :
    L x n + rank (Y x n) = Q x n + rank x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have h := step (posY hx n)
    simp only [Y, L, Q]
    omega

lemma unit (x n : ℕ) (hq : 0 < Q x n) : Y x n % 3 ≠ 0 := by
  induction n with
  | zero => simp only [Q] at hq; omega
  | succ n ih =>
    simp only [Q] at hq
    simp only [Y, T]
    split <;> omega

theorem jump {x : ℕ} (hx : 0 < x) (m : ℕ) :
    K x (m+1) - K x m =
      if 3 ≤ Y x (2*m) ∧ 3 * Y x (2*m) < 4 * 3 ^ rank (Y x (2*m))
        then 1 else 0 := by
  have h := pair (posY hx (2*m))
  unfold K
  rw [show 2 * (m+1) = 2*m+1+1 by omega]
  simp only [L, Y]
  split_ifs at h ⊢ <;> omega

theorem monotone {x : ℕ} (hx : 0 < x) {m n : ℕ} (h : m ≤ n) :
    K x m ≤ K x n := by
  induction n, h using Nat.le_induction with
  | base => exact le_rfl
  | succ n _ ih =>
    have hj := jump hx n
    split at hj <;> omega

lemma openBand {y q l : ℕ} (hy : 0 < y) (hl : 0 < l)
    (hu : 0 < q → y % 3 ≠ 0) :
    (q = rank y + l ∧ 3 ≤ y ∧ 3*y < 4*3 ^ rank y) ↔
    (3 ^ q < y * 3 ^ l ∧ 3 * (y * 3 ^ l) < 4 * 3 ^ q) := by
  constructor
  · rintro ⟨e,h₁,h₂⟩
    have hy' := (bounds hy).1
    have hne := hu (by omega)
    have hs : 3 ^ rank y < y := by
      rcases powerShape (rank y) with h | ⟨k,h⟩ <;> omega
    rw [e, pow_add, ← mul_assoc 3 y, ← mul_assoc 4]
    have hp : 0 < 3 ^ l := Nat.pow_pos (by decide)
    exact ⟨Nat.mul_lt_mul_of_pos_right hs hp, Nat.mul_lt_mul_of_pos_right h₂ hp⟩
  · rintro ⟨h₁,h₂⟩
    have hq : rank (y * 3 ^ l) = q :=
      unique ⟨le_of_lt h₁, by omega⟩
    rw [shifted hy] at hq
    rw [← hq, pow_add, ← mul_assoc 3 y, ← mul_assoc 4] at h₂
    rw [← hq, pow_add] at h₁
    have h₃ := Nat.lt_of_mul_lt_mul_right h₁
    have h₄ := Nat.lt_of_mul_lt_mul_right h₂
    rcases powerShape (rank y) with h | ⟨k,h⟩ <;> omega

/-- Open shell equals first crossing, using only integer arithmetic.
The two shell bounds are multiplied through by the positive powers
of two and three. -/
theorem crossing {x : ℕ} (hx : 0 < x) (m h : ℕ) (hl : 0 < m + h) :
    (K x m = h ∧ K x (m+1) = (h:ℤ) + 1) ↔
    (3 ^ Q x (2*m) < Y x (2*m) * 3 ^ (m+h) ∧
      3 * (Y x (2*m) * 3 ^ (m+h)) < 4 * 3 ^ Q x (2*m)) := by
  rw [← openBand (posY hx (2*m)) hl (unit x (2*m))]
  have hb := balance hx (2*m)
  have hj := jump hx m
  have he : K x m = h ↔ Q x (2*m) = rank (Y x (2*m)) + (m + h) := by
    unfold K
    omega
  split_ifs at hj <;> omega

end OrbitLeading
