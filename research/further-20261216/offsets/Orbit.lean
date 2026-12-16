import Clock

/-! Positive odd orbits and the integer numerator of a prefix. -/
namespace PrefixPower

def A (a : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | j+1 => A a j + a j

def C (a : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | j+1 => 3 * C a j + 2 ^ A a j

structure Path (a x : ℕ → ℕ) : Prop where
  odd : ∀ j, Odd (x j)
  gap : ∀ j, 1 ≤ a j
  step : ∀ j, 2 ^ a j * x (j+1) = 3 * x j + 1

namespace Path
variable {a x : ℕ → ℕ} (p : Path a x)
include p

theorem pos (j : ℕ) : 0 < x j := by
  obtain ⟨k,h⟩ := p.odd j
  omega

theorem clock_ge (j : ℕ) : j ≤ A a j := by
  induction j with
  | zero => exact Nat.zero_le _
  | succ j ih => rw [A]; exact Nat.add_le_add ih (p.gap _)

omit p in
theorem clock_mono {j l : ℕ} (h : j ≤ l) : A a j ≤ A a l := by
  induction l, h using Nat.le_induction with
  | base => exact le_rfl
  | succ l _ ih => rw [A]; omega

theorem identity (j : ℕ) : 2 ^ A a j * x j = 3^j * x 0 + C a j := by
  induction j with
  | zero => simp [A,C]
  | succ j ih =>
    rw [A, pow_add, mul_assoc, p.step, mul_add, mul_one, mul_left_comm, ih, C, pow_succ]
    ring

theorem rise (j : ℕ) : x j ≤ 2 ^ A a j * x 0 := by
  induction j with
  | zero => simp [A]
  | succ j ih =>
    have ht : 2 ≤ 2 ^ a j := by simpa using Nat.pow_le_pow_right (show 0 < 2 by decide) (p.gap j)
    have ht' := Nat.mul_le_mul_right (x (j+1)) ht
    rw [p.step] at ht'
    rw [A, pow_add, mul_comm (2 ^ A a j), mul_assoc]
    exact le_trans (show x (j+1) ≤ 2 * x j by have := p.pos j; omega)
      (Nat.mul_le_mul ht ih)

theorem oddC {j : ℕ} (hj : 0 < j) : Odd (C a j) := by
  induction j with
  | zero => omega
  | succ j ih =>
    cases j with
    | zero => exact ⟨0, by simp [C,A]⟩
    | succ j =>
      have hh := p.clock_ge (j+1)
      obtain ⟨k,hk⟩ := ih (by omega)
      obtain ⟨m,hm⟩ : 2 ∣ 2 ^ A a (j+1) := dvd_pow_self _ (by omega)
      rw [C, hk, hm]
      exact ⟨3*k + 1 + m, by omega⟩

omit p in
private theorem powGap {n : ℕ} (hn : 1 ≤ n) : 2^n + 1 ≤ 3^n := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : n = 0
    · subst n; decide
    have := ih (by omega)
    rw [pow_succ, pow_succ]
    omega

theorem size (j : ℕ) : C a j + 2 ^ A a j ≤ 3 ^ A a j := by
  induction j with
  | zero => simp [C,A]
  | succ j ih =>
    rw [A, C, pow_add, pow_add]
    have ha := p.gap j
    have h3 : 3 ≤ 3 ^ a j := by simpa using Nat.pow_le_pow_right (show 0 < 3 by decide) ha
    have h1 := Nat.mul_le_mul_right (C a j) h3
    have h2 := Nat.mul_le_mul_left (2^A a j) (powGap ha)
    have h3' := Nat.mul_le_mul_right (3^a j) ih
    rw [Nat.mul_add, Nat.mul_one] at h2
    rw [Nat.add_mul, Nat.mul_comm (C a j)] at h3'
    omega

omit p in
theorem between {j l : ℕ} (h : j < l) :
    ∃ B : ℕ, 0 < B ∧ C a l = 3^(l-j) * C a j + 2^A a j * B := by
  induction l, h using Nat.le_induction with
  | base => exact ⟨1, by decide, by simp [C]⟩
  | succ l hl ih =>
    obtain ⟨B,hb,hB⟩ := ih
    obtain ⟨m,hm⟩ := Nat.exists_eq_add_of_le (clock_mono (a:=a) (j:=j) (l:=l) (by omega))
    refine ⟨3*B+2^m, by positivity, ?_⟩
    rw [C, hB, hm, pow_add, show l+1-j=l-j+1 by omega, pow_succ]; ring

end Path
end PrefixPower
