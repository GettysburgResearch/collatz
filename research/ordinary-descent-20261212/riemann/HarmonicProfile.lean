import Std

/-!
The short-word test at slope 8/5 and depth floor(j/100).
For any positive gap sequence, the terminal product bound
2^(sum gaps) ≤ 2^C * 3^j guarantees many dates with every
backward partial sum below the selected slope.
-/

namespace Collatz.HarmonicProfile

def total (g : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => total g n + g n

def score (g : Nat → Nat) (n : Nat) : Int :=
  8 * (n : Int) - 5 * (total g n : Int)

def peak (g : Nat → Nat) : Nat → Int
  | 0 => 0
  | n+1 => max (peak g n) (score g (n+1))

def count (g : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => count g n + if peak g n < score g (n+1) then 1 else 0

def Short (g : Nat → Nat) (n : Nat) : Prop :=
  ∀ i, i < n → 5 * (total g n - total g i) < 8 * (n-i)

theorem peak_bound (g : Nat → Nat) (n i : Nat) (hi : i ≤ n) :
    score g i ≤ peak g n := by
  induction n with
  | zero =>
    rw [show i = 0 by omega]
    simp [peak, score, total]
  | succ n ih =>
    rw [peak]
    rcases Nat.eq_or_lt_of_le hi with h | h
    · rw [h]
      omega
    · have := ih (by omega); omega

theorem increase_short {g : Nat → Nat} {n : Nat}
    (h : count g n < count g (n+1)) : Short g (n+1) := by
  rw [count] at h
  have hs : peak g n < score g (n+1) := by split at h <;> omega
  intro i hi
  have h' := Int.lt_of_le_of_lt (peak_bound g n i (by omega)) hs
  unfold score at h'
  omega

theorem count_lower (g : Nat → Nat) (hg : ∀ i, 0 < g i) (n : Nat) :
    peak g n ≤ 3 * (count g n : Int) ∧ count g n ≤ n := by
  induction n with
  | zero => simp [peak, count]
  | succ n ih =>
    have ha := peak_bound g n n (Nat.le_refl _)
    have hb : score g (n+1) ≤ score g n + 3 := by
      unfold score
      rw [total]
      have := hg n
      omega
    rw [peak, count]
    split <;> omega

theorem power_bound {n C t : Nat} (h : 2^t ≤ 2^C * 3^n) :
    100*t ≤ 100*C + 159*n := by
  have h₁ := Nat.pow_le_pow_left h 100
  have h₂ := Nat.pow_le_pow_left (by decide +kernel : 3^100 ≤ 2^159) n
  rw [Nat.mul_pow, ← Nat.pow_mul, ← Nat.pow_mul,
    ← Nat.pow_mul 3, Nat.mul_comm n, Nat.pow_mul 3 100 n] at h₁
  have h₃ := Nat.le_trans h₁ (Nat.mul_le_mul_left _ h₂)
  rw [← Nat.pow_mul, ← Nat.pow_add] at h₃
  have := (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp h₃
  omega

theorem many_short_dates (g : Nat → Nat) (hg : ∀ i, 0 < g i)
    {j C : Nat} (h : 2 ^ total g j ≤ 2^C * 3^j) :
    j ≤ 150 * (count g j - count g (j / 100)) + 250 * C := by
  have ha := power_bound h
  have hb := count_lower g hg j
  have hc := count_lower g hg (j/100)
  have hd := peak_bound g j j (Nat.le_refl _)
  unfold score at hd
  omega

#print axioms increase_short
#print axioms power_bound
#print axioms many_short_dates
end Collatz.HarmonicProfile
