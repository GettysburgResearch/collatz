import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Data.Fintype.BigOperators
import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
Finite integer obstruction in SAMPLES.md, section 1.
The only data needed are an approximate geometric recurrence on an
interval and upper bounds on the first d entries and the errors.
-/

namespace Horizon.Samples

open Finset

def val (c y : ℕ → ℤ) (d j : ℕ) : ℤ :=
  ∑ i ∈ range d, c i * y (j+i)

theorem abs_sum {f : ℕ → ℤ} {d : ℕ} {M : ℤ} (h : ∀ i < d, |f i| ≤ M) :
    |∑ i ∈ range d, f i| ≤ (d : ℤ) * M := by
  apply le_trans (abs_sum_le_sum_abs _ _)
  simpa [nsmul_eq_mul] using
    (sum_le_card_nsmul (range d) (fun i => |f i|) M fun i hi => h i (mem_range.mp hi))

def digit {d R : ℕ} (a : Fin d → Fin R) (i : ℕ) : ℤ :=
  if h : i < d then (a ⟨i,h⟩).val else 0

theorem digit_bound {d R : ℕ} (a : Fin d → Fin R) {i : ℕ} (h : i < d) :
    0 ≤ digit a i ∧ digit a i < (R : ℤ) := by
  rw [digit, dite_eq_left h]
  have := (a ⟨i,h⟩).isLt
  omega

theorem short_relation {d R Y : ℕ} {y : ℕ → ℤ}
    (size : 2*d*R*Y+1 < R^d)
    (bound : ∀ i < d, |y i| ≤ (Y : ℤ)) :
    ∃ c : ℕ → ℤ, (∀ i < d, |c i| < (R : ℤ)) ∧
       (∃ i < d, c i ≠ 0) ∧ val c y d 0 = 0 := by
  have est (a : Fin d → Fin R) : |val (digit a) y d 0| ≤ ((d * R * Y : ℕ) : ℤ) := by
    rw [val, Nat.cast_mul, Nat.cast_mul, mul_assoc]
    apply abs_sum
    intro i hi
    rw [abs_mul, zero_add]
    have hd := digit_bound a hi
    rw [abs_of_nonneg hd.1]
    exact mul_le_mul hd.2.le (bound i hi) (abs_nonneg _) (by positivity)
  let f : (Fin d → Fin R) → Fin (2*d*R*Y+1) :=
    fun a => ⟨(val (digit a) y d 0 + (d * R * Y : ℕ)).toNat, by
      have h := abs_le.mp (est a)
      rw [mul_assoc 2 d R, mul_assoc 2 (d*R) Y]
      omega⟩
  obtain ⟨a,b,ne,eq⟩ := Fintype.exists_ne_map_eq_of_card_lt f (by
    simpa [Fintype.card_fun] using size)
  refine ⟨fun i => digit a i - digit b i, ?_, ?_, ?_⟩
  · intro i hi
    have ha := digit_bound a hi
    have hb := digit_bound b hi
    change |digit a i - digit b i| < (R : ℤ)
    rw [abs_lt]
    omega
  · by_contra! all
    apply ne
    funext i
    apply Fin.ext
    have e := all i i.isLt
    simp only [digit, dite_eq_left i.isLt, Fin.eta] at e
    omega
  · have h := congrArg Fin.val eq
    simp only [f] at h
    have ha := abs_le.mp (est a)
    have hb := abs_le.mp (est b)
    have v : val (digit a) y d 0 = val (digit b) y d 0 := by omega
    simpa only [val, sub_mul, sum_sub_distrib] using sub_eq_zero.mpr v

theorem small_dvd {a b : ℤ} (h : b ∣ a) (small : |a| < b) : a = 0 := by
  apply Int.eq_zero_of_dvd_of_natAbs_lt_natAbs h
  have := lt_of_lt_of_le small (le_abs_self b)
  rw [Int.abs_eq_natAbs, Int.abs_eq_natAbs] at this
  exact_mod_cast this

theorem propagate {d R A B M m : ℕ} {y c : ℕ → ℤ}
    (small : d * R * M < B)
    (err : ∀ i, i+1 < m+d → |(B : ℤ) * y (i+1) - A * y i| ≤ (M : ℤ))
    (bound : ∀ i < d, |c i| < (R : ℤ)) (zero : val c y d 0 = 0) :
    val c y d m = 0 := by
  suffices ∀ j ≤ m, val c y d j = 0 by exact this m le_rfl
  intro j
  induction j with
  | zero => exact fun _ => zero
  | succ j ih =>
    intro hj
    have prev := ih (by omega)
    have step : |(B : ℤ) * val c y d (j+1) - (A : ℤ) * val c y d j| ≤
        ((d*R*M : ℕ) : ℤ) := by
      rw [val, val, mul_sum, mul_sum, ← sum_sub_distrib, Nat.cast_mul,
        Nat.cast_mul, mul_assoc (d : ℤ)]
      apply abs_sum
      intro i hi
      have t := err (j+i) (by omega)
      rw [show j+1+i = j+i+1 by omega]
      rw [show (B : ℤ) * (c i * y (j+i+1)) - A * (c i * y (j+i)) =
        c i * (B * y (j+i+1) - A * y (j+i)) by ring, abs_mul]
      exact mul_le_mul (bound i hi).le t (abs_nonneg _) (by positivity)
    rw [prev, mul_zero, sub_zero] at step
    have lt : ((d*R*M : ℕ) : ℤ) < (B : ℤ) := by exact_mod_cast small
    have nz : (B : ℤ) ≠ 0 := by omega
    exact (mul_eq_zero.mp (small_dvd (dvd_mul_right _ _) (step.trans_lt lt))).resolve_left nz

def pol (c : ℕ → ℤ) (A B d : ℕ) : ℤ :=
  ∑ i ∈ range d, (A : ℤ)^i * c i * (B : ℤ)^(d-i)

theorem pol_dvd (c : ℕ → ℤ) (A B d : ℕ) : (B : ℤ) ∣ pol c A B d := by
  apply dvd_sum
  intro i hi
  have := mem_range.mp hi
  exact (dvd_pow_self (B : ℤ) (show d-i ≠ 0 by omega)).mul_left _

theorem pol_coeff {d A B : ℕ} {c : ℕ → ℤ}
    (cop : IsCoprime (B : ℤ) (A : ℤ)) (pos : B ≠ 0)
    (bound : ∀ i < d, |c i| < (B : ℤ)) (zero : pol c A B d = 0) :
    ∀ i < d, c i = 0 := by
  induction d with
  | zero => omega
  | succ d ih =>
    have expand : pol c A B (d+1) =
        (pol c A B d + (A : ℤ)^d * c d) * B := by
      rw [pol, sum_range_succ, pol, add_mul, sum_mul]
      congr 1
      · apply sum_congr rfl
        intro i hi
        have := mem_range.mp hi
        rw [show d+1-i = d-i+1 by omega, pow_succ]
        ring
      · simp
    rw [expand] at zero
    have z := (mul_eq_zero.mp zero).resolve_right (by exact_mod_cast pos)
    have div : (B : ℤ) ∣ (A : ℤ)^d * c d := by
      rw [eq_neg_of_add_eq_zero_right z]
      exact dvd_neg.mpr (pol_dvd _ _ _ _)
    have cd := small_dvd (cop.pow_right.dvd_of_dvd_mul_left div)
      (bound d (Nat.lt_succ_self _))
    rw [cd, mul_zero, add_zero] at z
    intro i hi
    by_cases h : i = d
    · exact h ▸ cd
    exact ih (fun k hk => bound k (by omega)) z i (by omega)

theorem delayed_err {d A B M m : ℕ} {y : ℕ → ℤ}
    (ba : B ≤ A)
    (err : ∀ i, i+1 < m+d → |(B : ℤ) * y (i+1) - A * y i| ≤ (M : ℤ))
    {i : ℕ} (h : i < d) :
    |(B : ℤ)^i * y (m+i) - (A : ℤ)^i * y m| ≤
      (i : ℤ) * M * (A : ℤ)^i := by
  induction i with
  | zero => simp
  | succ i ih =>
    have prev := ih (by omega)
    have now := err (m+i) (by omega)
    have lt : (B : ℤ)^i ≤ (A : ℤ)^i := by exact_mod_cast Nat.pow_le_pow_left ba i
    have a1 : (1 : ℤ) ≤ (A : ℤ) ∨ A = 0 := by omega
    rcases a1 with a1 | a0
    · rw [show (B : ℤ)^(i+1) * y (m+(i+1)) - (A : ℤ)^(i+1) * y m =
        B^i * (B * y (m+i+1) - A * y (m+i)) +
        A * (B^i * y (m+i) - A^i * y m) by
          rw [show m+(i+1) = m+i+1 by omega]
          ring]
      apply le_trans (abs_add_le _ _)
      rw [abs_mul, abs_mul (A : ℤ), abs_of_nonneg (show 0 ≤ (B : ℤ)^i by positivity),
        abs_of_nonneg (show 0 ≤ (A : ℤ) by positivity)]
      have lt' := lt.trans (le_mul_of_one_le_left (by positivity) a1)
      apply le_trans (add_le_add (mul_le_mul lt' now (abs_nonneg _) (by positivity))
        (mul_le_mul_of_nonneg_left prev (by positivity)))
      push_cast
      exact le_of_eq (by ring)
    · have b0 : B = 0 := by omega
      simp [b0, a0]

theorem late {d R A B M m : ℕ} {y c : ℕ → ℤ}
    (ba : B ≤ A)
    (err : ∀ i, i+1 < m+d → |(B : ℤ) * y (i+1) - A * y i| ≤ (M : ℤ))
    (bound : ∀ i < d, |c i| < (R : ℤ)) (zero : val c y d m = 0) :
    |pol c A B d * y m| ≤ ((d^2 * R * M * A^d : ℕ) : ℤ) := by
  have identity : pol c A B d * y m =
      ∑ i ∈ range d, (B : ℤ)^(d-i) * c i * (A^i * y m - B^i * y (m+i)) := by
    rw [← sub_zero (pol c A B d * y m),
        ← show (B : ℤ)^d * val c y d m = 0 by rw [zero, mul_zero],
        pol, val, sum_mul, mul_sum, ← sum_sub_distrib]
    apply sum_congr rfl
    intro i hi
    have le := (mem_range.mp hi).le
    rw [show (B : ℤ)^d = (B : ℤ)^(d-i) * B^i by
      rw [← pow_add, Nat.sub_add_cancel le]]
    ring
  have count : ((d^2 * R * M * A^d : ℕ) : ℤ) =
      (d : ℤ) * ((d : ℤ) * R * M * (A : ℤ)^d) := by push_cast; ring
  rw [identity, count]
  apply abs_sum
  intro i hi
  rw [abs_mul, abs_mul, abs_of_nonneg (show 0 ≤ (B : ℤ)^(d-i) by positivity),
      abs_sub_comm]
  have first : (B : ℤ)^(d-i) ≤ (A : ℤ)^(d-i) :=
    by exact_mod_cast Nat.pow_le_pow_left ba _
  have second := delayed_err ba err hi
  apply le_trans (mul_le_mul (mul_le_mul first (bound i hi).le (abs_nonneg _)
    (by positivity)) second (abs_nonneg _) (by positivity))
  rw [show (A : ℤ)^(d-i) * R * ((i : ℤ) * M * (A : ℤ)^i) =
        (i : ℤ) * R * M * ((A : ℤ)^(d-i) * A^i) by ring,
      ← pow_add, Nat.sub_add_cancel hi.le]
  have h' : (i : ℤ) ≤ (d : ℤ) := by omega
  exact mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right h' (by positivity))
      (by positivity)) (by positivity)

/-- SAMPLES (3) implies SAMPLES (4) on the stated finite range. -/
theorem obstruction {d R A B M m Y : ℕ} {y : ℕ → ℤ}
    (cop : IsCoprime (B : ℤ) (A : ℤ)) (ba : B ≤ A)
    (err : ∀ i, i+1 < m+d → |(B : ℤ) * y (i+1) - A * y i| ≤ (M : ℤ))
    (small : d * R * M < B) (rb : R ≤ B)
    (size : 2*d*R*Y+1 < R^d) (bound : ∀ i < d, |y i| ≤ (Y : ℤ)) :
    |y m| ≤ ((d^2 * R * M * A^d : ℕ) : ℤ) := by
  obtain ⟨c,cb,⟨i,hi,ne⟩,z⟩ := short_relation size bound
  have nz : pol c A B d ≠ 0 := by
    intro bad
    exact ne (pol_coeff cop (by omega) (fun j hj =>
      (cb j hj).trans_le (by exact_mod_cast rb)) bad i hi)
  have v := late ba err cb (propagate small err cb z)
  rw [abs_mul] at v
  apply le_trans _ v
  have pos : (1 : ℤ) ≤ |pol c A B d| := by
    have := abs_pos.mpr nz
    omega
  exact le_mul_of_one_le_left (abs_nonneg _) pos

end Horizon.Samples
