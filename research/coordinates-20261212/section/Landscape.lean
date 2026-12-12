import Neighbors
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
Finite claims in LANDSCAPE and PALETTE. A first contraction
bounds the offsets for the entire block. At that date the
count is unique. A third grade path must touch a boundary
when the two exterior paths first meet.
-/

namespace Erasure.Linear.Landscape

def P (n y : ℕ) := 3 ^ oddCount n y

def before (k n y : ℕ) := ∀ i < n, 2^i < P i y * 2^k

def stop (k n y : ℕ) := before k n y ∧ P n y * 2^k ≤ 2^n

lemma update (n y : ℕ) : steps T (n+1) y = T (steps T n y) := by
  induction n generalizing y with
  | zero => rfl
  | succ n ih => exact ih (T y)

lemma successor (n y : ℕ) :
    P (n+1) y = P n y * 3^(bit n y) ∧
    2*steps T (n+1) y = 3^(bit n y) * steps T n y + bit n y := by
  constructor
  · rw [P, last, pow_add, P]
  rw [update, bit]
  generalize steps T n y = z
  unfold T
  rcases Nat.mod_two_eq_zero_or_one z with h|h <;> rw [h] <;> simp <;> omega

theorem offset {k n y : ℕ} (h : before k n y) :
    ∃ a, 2^n * steps T n y = P n y*y + a ∧
         3*a ≤ n*P n y*2^k := by
  induction n with
  | zero => exact ⟨0, by simp [P,oddCount,steps], by simp⟩
  | succ n ih =>
    obtain ⟨a,ha,hu⟩ := ih (fun i hi => h i (by omega))
    have hr := h n (by omega)
    obtain ⟨hp,hy⟩ := successor n y
    refine ⟨3^(bit n y)*a + 2^n*bit n y, ?_, ?_⟩
    · rw [pow_succ, mul_assoc, hy, hp]
      rw [mul_add, ← mul_assoc, mul_comm (2^n), mul_assoc, ha]
      ring
    · rw [hp]
      unfold bit
      rcases Nat.mod_two_eq_zero_or_one (steps T n y) with h1|h1 <;>
        rw [h1] <;> linarith [Nat.zero_le (P n y * 2^k)]

theorem window {k n x i : ℕ} (hi : i < 2^k) (h : stop k n (x+i)) :
    P n (x+i)*x ≤ 2^n * steps T n (x+i) ∧
    3*(2^n * steps T n (x+i)) ≤ 3*(P n (x+i)*x) + (n+3)*2^n := by
  obtain ⟨a,ha,hu⟩ := offset h.1
  have h1 := (Nat.mul_le_mul_left (P n (x+i)) hi.le).trans h.2
  have h2 := Nat.mul_le_mul_left n h.2
  rw [ha, mul_add]
  constructor <;> nlinarith

theorem band {k n y : ℕ} (h : stop k n y) :
    P n y * 2^k ≤ 2^n ∧ 2^n < 2*(P n y * 2^k) := by
  refine ⟨h.2,?_⟩
  cases n with
  | zero => have : 0 < (2:ℕ)^k := by positivity
            simp [P,oddCount]
            omega
  | succ n =>
    have hr := h.1 n (by omega)
    rw [pow_succ', (successor n y).1]
    have h1 : P n y ≤ P n y * 3^(bit n y) :=
      Nat.le_mul_of_pos_right _ (by positivity)
    have h2 := Nat.mul_le_mul_right (2^k) h1
    omega

theorem unique {k n y z : ℕ} (hy : stop k n y) (hz : stop k n z) :
    oddCount n y = oddCount n z := by
  have ord (u v : ℕ) (a : stop k n u) (b : stop k n v) :
      oddCount n u ≤ oddCount n v := by
    by_contra! h
    have hg : 3^(oddCount n v + 1) ≤ P n u :=
      Nat.pow_le_pow_right (by decide) h
    rw [pow_succ'] at hg
    have he := Nat.mul_le_mul_right (2^k) hg
    rw [mul_assoc] at he
    have h1 := (band b).2
    unfold P at h1
    have h2 := a.2
    omega
  exact le_antisymm (ord y z hy hz) (ord z y hz hy)

theorem touch (x y z t n : ℕ)
    (lo : oddCount t x ≤ oddCount t y) (hi : oddCount t y ≤ oddCount t z)
    (meet : oddCount (t+n) x = oddCount (t+n) z) :
    ∃ i ≤ n, oddCount (t+i) y = oddCount (t+i) x ∨
             oddCount (t+i) y = oddCount (t+i) z := by
  by_contra! h
  have between (i : ℕ) (h1 : i ≤ n) :
      oddCount (t+i) x < oddCount (t+i) y ∧
      oddCount (t+i) y < oddCount (t+i) z := by
    induction i with
    | zero =>
      have := h 0 (by omega)
      simp only [Nat.add_zero] at *
      omega
    | succ i ih =>
      have := ih (by omega)
      have hb (w : ℕ) : bit (t+i) w ≤ 1 := by unfold bit; omega
      have hh := h (i+1) h1
      rw [← Nat.add_assoc, last, last, last] at hh ⊢
      have := hb x
      have := hb y
      omega
  have := between n (by omega)
  omega

end Erasure.Linear.Landscape
