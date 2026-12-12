import Mathlib.Data.Int.GCD
import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Order.Ring.Abs

/-!
Finite arithmetic in FILTERS.md. All slopes, signed residues and
rational affine corrections in the first part have been cleared to
integers with a common positive denominator.
-/

namespace Collatz.Filters
open Finset

theorem small_divisor {m z : ℤ} (h : m ∣ z) (hs : |z| < m) : z = 0 := by
  by_contra hn
  have hz : 0 < |z| := abs_pos.mpr hn
  have h' : m ∣ |z| := by
    rcases abs_choice z with h1 | h1
    · rwa [h1]
    · rwa [h1,dvd_neg]
  exact (not_le.mpr hs) (Int.le_of_dvd hz h')

def defect (d : ℕ) (u : ℕ → ℤ) (z : ℕ → ℕ → ℤ)
    (w : ℕ → ℤ) (k : ℕ) :=
  w k - ∑ j ∈ range d, u j * z k j

theorem defect_step {d k a : ℕ} {u e : ℕ → ℤ}
    {z : ℕ → ℕ → ℤ} {w : ℕ → ℤ}
    (hz : ∀ j < d, 2^a * z (k+1) j = 3 * z k j + e j)
    (hw : 2^a * w (k+1) = 3 * w k + ∑ j ∈ range d, u j * e j) :
    2^a * defect d u z w (k+1) = 3 * defect d u z w k := by
  have hs : 2^a * (∑ j ∈ range d, u j * z (k+1) j) =
      3 * (∑ j ∈ range d, u j * z k j) + ∑ j ∈ range d, u j * e j := by
    rw [mul_sum,mul_sum,← sum_add_distrib]
    apply sum_congr rfl
    intro j hj
    linarith only [congrArg (fun v : ℤ => u j * v) (hz j (mem_range.mp hj))]
  unfold defect
  rw [mul_sub,hw,hs]
  ring

theorem homogeneous (a : ℕ → ℕ) (v : ℕ → ℤ) (n : ℕ)
    (h : ∀ k < n, 2^(a k) * v (k+1) = 3 * v k) :
    2^(∑ k ∈ range n, a k) * v n = 3^n * v 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
      rw [sum_range_succ,pow_add,mul_assoc,h n (by omega),
          mul_left_comm,ih (fun k hk => h k (by omega)),pow_succ]
      ring

/-- Formula (15) on all indices of the interval from the exact
    residue equations and the initial size test. -/
theorem recover (a : ℕ → ℕ) (u : ℕ → ℤ)
    (z e : ℕ → ℕ → ℤ) (w : ℕ → ℤ) (d n : ℕ)
    (hz : ∀ k < n, ∀ j < d, 2^(a k) * z (k+1) j = 3 * z k j + e k j)
    (hw : ∀ k < n, 2^(a k) * w (k+1) = 3*w k + ∑ j ∈ range d, u j * e k j)
    (hs : |defect d u z w 0| < 2^(∑ k ∈ range n, a k)) :
    ∀ k ≤ n, w k = ∑ j ∈ range d, u j * z k j := by
  have h : ∀ k < n, 2^(a k) * defect d u z w (k+1) = 3 * defect d u z w k :=
    fun k hk => defect_step (hz k hk) (hw k hk)
  have co : IsCoprime ((2:ℤ)^(∑ k ∈ range n, a k)) (3^n) :=
    (show IsCoprime (2:ℤ) 3 from ⟨-1,1,by decide⟩).pow
  have hd := co.dvd_of_dvd_mul_left (show
      (2:ℤ)^(∑ k ∈ range n, a k) ∣ 3^n * defect d u z w 0 from
    ⟨_, (homogeneous a _ n h).symm⟩)
  have h0 := small_divisor hd hs
  intro k hk
  have hb := homogeneous a _ k (fun t ht => h t (by omega))
  rw [h0,mul_zero] at hb
  have hk' := (mul_eq_zero.mp hb).resolve_left (pow_ne_zero _ (by decide))
  exact sub_eq_zero.mp hk'

/-- The exponent m is the interval length, and f accounts for
    powers of two after a common denominator was cleared in (18). -/
structure Digit where
  a : ℕ
  m : ℕ
  f : ℕ
  z : ℤ

def ordered : ℕ → List Digit → Prop
  | _, [] => True
  | b, x::xs => b ≤ x.a ∧ |x.z| < (3:ℤ)^x.m ∧ ordered (x.a+x.m) xs

def value : List Digit → ℤ
  | [] => 0
  | x::xs => 3^x.a * (2^x.f * x.z) + value xs

theorem head_factor (xs : List Digit) (b : ℕ) (h : ordered b xs) :
    (3:ℤ)^b ∣ value xs := by
  induction xs generalizing b with
  | nil => exact dvd_zero _
  | cons x xs ih =>
      have h1 : (3:ℤ)^b ∣ 3^x.a := pow_dvd_pow _ h.1
      have h2 : (3:ℤ)^b ∣ 3^(x.a+x.m) := pow_dvd_pow _ (h.1.trans (by omega))
      exact dvd_add (dvd_mul_of_dvd_left h1 _) (h2.trans (ih _ h.2.2))

/-- No nonzero mixed digit difference can solve (18). -/
theorem mixed_unique (xs : List Digit) (b : ℕ)
    (h : ordered b xs) (hv : value xs = 0) :
    ∀ x ∈ xs, x.z = 0 := by
  induction xs generalizing b with
  | nil => simp
  | cons x xs ih =>
      obtain ⟨k,hk⟩ := head_factor xs _ h.2.2
      have h3 : (3:ℤ)^x.a ≠ 0 := pow_ne_zero _ (by decide)
      have hc : 2^x.f * x.z + 3^x.m * k = 0 := by
        apply (mul_eq_zero.mp (show (3:ℤ)^x.a *
            (2^x.f * x.z + 3^x.m * k) = 0 from ?_)).resolve_left h3
        rw [mul_add,← mul_assoc ((3:ℤ)^x.a) (3^x.m),← pow_add,← hk]
        exact hv
      have co : IsCoprime ((3:ℤ)^x.m) (2^x.f) :=
        (show IsCoprime (3:ℤ) 2 from ⟨1,-1,by decide⟩).pow
      have hz : x.z = 0 :=
        small_divisor (co.dvd_of_dvd_mul_left ⟨-k,by linarith only [hc]⟩) h.2.1
      simp only [value,hz,mul_zero,zero_add] at hv
      intro y hy
      rcases List.mem_cons.mp hy with rfl | h'
      · exact hz
      · exact ih _ h.2.2 hv _ h'

#print axioms recover
#print axioms mixed_unique

end Collatz.Filters
