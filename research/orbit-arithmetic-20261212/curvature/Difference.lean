import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! A trit of an arbitrarily high finite difference reads two endpoint tags. -/
namespace CollatzDifference

def diff : ℕ → (ℕ → ℤ) → ℕ → ℤ
  | 0, f, i => f i
  | n+1, f, i => diff n f (i+1) - diff n f i

theorem diff_add (m n : ℕ) (f : ℕ → ℤ) (i : ℕ) :
    diff (m+n) f i = diff n (diff m f) i := by
  induction n generalizing i with
  | zero => rfl
  | succ n ih => rw [← Nat.add_assoc, diff, diff, ih, ih]

theorem frobenius (k : ℕ) (f : ℕ → ℤ) (i : ℕ) :
    3 ∣ diff (3^k) f i - (f (i + 3^k) - f i) := by
  induction k generalizing f i with
  | zero => simp [diff]
  | succ k ih =>
    set m := 3 ^ k
    have p1 := ih (diff m (diff m f)) i
    have p2 := ih (diff m f) (i+m)
    have p3 := ih (diff m f) i
    have p4 := ih f (i+m+m)
    have p5 := ih f (i+m)
    have p6 := ih f i
    rw [pow_succ, show 3^k * 3 = m + m + m by unfold m; omega,
      diff_add, show diff (m + m) f = diff m (diff m f) from funext (diff_add m m f),
      show i + (m+m+m) = i+m+m+m by omega]
    omega

theorem transfer (n i : ℕ) (x y c : ℕ → ℤ) (a : ℤ)
    (step : ∀ j, i ≤ j → j ≤ i+n → a * y j = 3 * x j + c j) :
    a * diff n y i = 3 * diff n x i + diff n c i := by
  induction n generalizing i with
  | zero => exact step i le_rfl le_rfl
  | succ n ih =>
    simp only [diff, mul_sub]
    rw [ih (i+1) (by intro j hj hk; apply step j <;> omega),
      ih i (by intro j hj hk; apply step j <;> omega)]
    ring

theorem read_trit (k i : ℕ) (x y c : ℕ → ℤ) (a : ℤ)
    (step : ∀ j, i ≤ j → j ≤ i+3^k → a * y j = 3 * x j + c j) :
    3 ∣ a * diff (3^k) y i - (c (i+3^k) - c i) := by
  rw [transfer _ i x y c a step]
  have := frobenius k c i
  omega

theorem size_bound (n i : ℕ) (x : ℕ → ℤ) (s r e : ℝ)
    (approx : ∀ j, i ≤ j → j ≤ i+n → |(x j : ℝ) - s * r ^ j| ≤ e) :
    |(diff n x i : ℝ) - s * r ^ i * (r-1)^n| ≤ 2^n * e := by
  induction n generalizing i with
  | zero => simpa [diff] using approx i le_rfl le_rfl
  | succ n ih =>
    have left := ih (i+1) (by intro j hj hk; apply approx j <;> omega)
    have right := ih i (by intro j hj hk; apply approx j <;> omega)
    rw [diff, Int.cast_sub, show s * r ^ i * (r-1)^(n+1) =
        s * r ^ (i+1) * (r-1)^n - s * r ^ i * (r-1)^n by ring,
        sub_sub_sub_comm]
    exact (abs_sub _ _).trans ((add_le_add left right).trans (le_of_eq (by ring)))

theorem small_value (n : ℕ) (x : ℕ → ℤ) (s r e : ℝ)
    (approx : ∀ j, j ≤ n → |(x j : ℝ) - s * r ^ j| ≤ e) :
    |(diff n x 0 : ℝ)| ≤ |s| * |r-1|^n + 2^n * e := by
  have h := size_bound n 0 x s r e (by intro j _ hj; exact approx j (by omega))
  simp only [pow_zero, mul_one] at h
  calc
    _ = |s * (r-1)^n + ((diff n x 0 : ℝ) - s * (r-1)^n)| := by ring_nf
    _ ≤ _ := (abs_add_le _ _).trans (add_le_add (le_of_eq (by rw [abs_mul, abs_pow])) h)

#print axioms frobenius
#print axioms read_trit
#print axioms small_value
end CollatzDifference
