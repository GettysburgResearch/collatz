import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Tactic.Ring

/-!
Reverse clock arithmetic used in REVERSE.md.
Here the reverse clock and label at index 0 are those of the
terminal jump. M clears all real phase denominators on this segment.
-/

namespace Horizon.Reverse

def count (t : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | j+1 => count t j + t j

def num (Q b : ℤ) (t : ℕ → ℕ) (a : ℕ → ℤ) : ℕ → ℤ
  | 0 => 0
  | j+1 => Q * num Q b t a j + b^(count t j) * a j

/-- Reverse phase identity with all phases on the integer scale M. -/
theorem expand {Q b M : ℤ} {t : ℕ → ℕ} {a X : ℕ → ℤ} {j : ℕ}
    (h : ∀ i < j, Q * X i = b^(t i) * X (i+1) + M * a i) :
    M * num Q b t a j = Q^j * X 0 - b^(count t j) * X j := by
  induction j with
  | zero => simp [num, count]
  | succ j ih =>
    have r := ih (fun i hi => h i (Nat.lt_succ_of_lt hi))
    calc
      M * num Q b t a (j+1) =
          Q * (M * num Q b t a j) + b^(count t j) * (M * a j) := by
            rw [num]
            ring
      _ = Q^(j+1) * X 0 - b^(count t j) *
            (Q * X j - M * a j) := by rw [r, pow_succ]; ring
      _ = Q^(j+1) * X 0 - b^(count t (j+1)) * X (j+1) := by
            rw [h j (Nat.lt_succ_self j), count, pow_add]
            ring

theorem count_mono (t : ℕ → ℕ) {i j : ℕ} (h : i ≤ j) :
    count t i ≤ count t j := by
  induction j, h using Nat.le_induction with
  | base => exact le_rfl
  | succ j _ ih => rw [count]; omega

/-- Every initial reverse segment determines the scaled final numerator
modulo the power of b observed on that segment. -/
theorem tail (Q b : ℤ) (t : ℕ → ℕ) (a : ℕ → ℤ) {j m : ℕ} (h : j ≤ m) :
    b^(count t j) ∣ num Q b t a m - Q^(m-j) * num Q b t a j := by
  induction m, h using Nat.le_induction with
  | base => simp
  | succ m h ih =>
    have step : m+1-j = (m-j)+1 := by omega
    rw [num, step, pow_succ]
    have r : b^(count t j) ∣ b^(count t m) :=
      pow_dvd_pow b (count_mono t h)
    convert (ih.mul_left Q).add (r.mul_right (a m)) using 1
    ring

/-- When the terminal label is nonzero and strictly smaller than its
clock multiplier in magnitude, no nonempty reverse numerator vanishes. -/
theorem nonzero {Q b : ℤ} {t : ℕ → ℕ} {a : ℕ → ℤ} {j : ℕ}
    (cop : IsCoprime Q b) (test : ¬ b^(t 0) ∣ a 0) (hj : 1 ≤ j) :
    ¬ b^(t 0) ∣ num Q b t a j := by
  have ht := tail Q b t a hj
  simp only [num, count, zero_add, pow_zero, one_mul, mul_zero] at ht
  intro hz
  apply test
  apply (show IsCoprime (b^(t 0)) (Q^(j-1)) from cop.symm.pow).dvd_of_dvd_mul_left
  simpa using hz.sub ht

theorem num_ne_zero {Q b : ℤ} {t : ℕ → ℕ} {a : ℕ → ℤ} {j : ℕ}
    (cop : IsCoprime Q b) (test : ¬ b^(t 0) ∣ a 0) (hj : 1 ≤ j) :
    num Q b t a j ≠ 0 := by
  intro z
  apply nonzero cop test hj
  rw [z]
  exact dvd_zero _

/-- Two paths with the same reduced numerator must satisfy the
two-list congruence in REVERSE (4), with the unit denominators cleared.
The observed reverse segment lengths j and k may differ. -/
theorem compare {Q b N : ℤ} {t u : ℕ → ℕ} {a c : ℕ → ℤ}
    {j k m n e f L : ℕ}
    (cop : IsCoprime Q b)
    (left : num Q b t a m = - b^e * N)
    (right : num Q b u c n = - b^f * N)
    (hj : j ≤ m) (hk : k ≤ n) (order : n-k ≤ m-j)
    (lj : L ≤ count t j) (lk : L ≤ count u k) :
    b^L ∣ b^f * Q^((m-j)-(n-k)) * num Q b t a j - b^e * num Q b u c k := by
  have r := (pow_dvd_pow b lj).trans (tail Q b t a hj)
  have s := (pow_dvd_pow b lk).trans (tail Q b u c hk)
  apply (show IsCoprime (b^L) (Q^(n-k)) from cop.symm.pow).dvd_of_dvd_mul_left
  have v := (s.mul_left (b^e)).sub (r.mul_left (b^f))
  rw [left, right] at v
  have split : Q^(m-j) = Q^(n-k) * Q^((m-j)-(n-k)) := by
    rw [← pow_add, Nat.add_sub_of_le order]
  rw [split] at v
  convert v using 1
  ring

/-- A complete cut has nonzero discrepancy whenever the extra power
of Q already dominates the other scaled numerator. -/
theorem dominates {Q b : ℤ} {t : ℕ → ℕ} {a : ℕ → ℤ}
    {j f h : ℕ} {Y : ℤ}
    (cop : IsCoprime Q b) (nz : a 0 ≠ 0)
    (small : (a 0).natAbs < (b^(t 0)).natAbs) (hj : 1 ≤ j)
    (big : Y.natAbs < (Q^h).natAbs) (bpos : b ≠ 0) :
    b^f * Q^h * num Q b t a j - Y ≠ 0 := by
  have test : ¬ b^(t 0) ∣ a 0 :=
    fun d => nz (Int.eq_zero_of_dvd_of_natAbs_lt_natAbs d small)
  have hQ : Q^h ≠ 0 := by
    apply Int.natAbs_ne_zero.mp
    omega
  apply sub_ne_zero.mpr
  intro eq
  have div : Q^h ∣ Y := by
    rw [← eq]
    exact (dvd_mul_left _ _).mul_right _
  have z := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs div big
  exact (mul_ne_zero (mul_ne_zero (pow_ne_zero f bpos) hQ)
    (num_ne_zero cop test hj)) (eq.trans z)

end Horizon.Reverse
