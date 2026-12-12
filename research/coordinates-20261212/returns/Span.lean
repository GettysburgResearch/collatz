import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Algebra.Ring.Int.Parity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
The two-step part of SPAN.md. We work at signed integer numerators x
and z with a common odd denominator q. After the first step from the
upper witness the numerator is m * 2^t * x + u * q. Its next division
count is f. The parameter D in the last theorems scales the span by p.
-/

namespace ReturnSpan

variable {m q t f u e k p A D : ℕ} {x z : ℤ}

/-- When the second division exceeds the residual t bits,
m*u + 1 must have valuation exactly t. -/
theorem second_step (hm : Odd m) (hq : Odd q) (hx : Odd x)
    (h : 2^f * z = (m : ℤ) * (m * 2^t * x + u * q) + q)
    (ht : t < f) : 2^t ∣ m*u+1 ∧ ¬2^(t+1) ∣ m*u+1 := by
  have h1 : (2:ℤ)^(t+1) ∣ 2^t * ((m:ℤ)^2*x) + ↑((m*u+1)*q) := by
    rw [show 2^t * ((m:ℤ)^2*x) + ↑((m*u+1)*q) =
        (m : ℤ) * (m * 2^t * x + u * q) + q by push_cast; ring, ←h]
    exact dvd_mul_of_dvd_left (pow_dvd_pow _ ht) _
  constructor
  · have h2 := dvd_trans (pow_dvd_pow (2:ℤ) (Nat.le_succ t)) h1
    have h3 := (Int.dvd_add_right (dvd_mul_right ((2:ℤ)^t) ((m:ℤ)^2*x))).mp h2
    have h4 : 2^t ∣ (m*u+1)*q := by exact_mod_cast h3
    exact ((Nat.coprime_two_left.mpr hq).pow_left t).dvd_of_dvd_mul_right h4
  · intro hb
    have h2 : (2:ℤ)^(t+1) ∣ ↑((m*u+1)*q) := by
      exact_mod_cast dvd_mul_of_dvd_left hb q
    have h3 := (Int.dvd_add_left h2).mp h1
    rw [pow_succ, mul_dvd_mul_iff_left (by positivity : (2:ℤ)^t ≠ 0)] at h3
    have ho : Odd ((m:ℤ)^2*x) := (hm.natCast.pow).mul hx
    exact Int.not_even_iff_odd.mpr ho (even_iff_two_dvd.mpr h3)


/-- When m is -1 modulo 2^k, the exceptional t must be at least k. -/
theorem lower_t (hm : 2^k ∣ m+1) (hu : 0 < u) (hu' : u < 2^t)
    (hv : 2^t ∣ m*u+1 ∧ ¬2^(t+1) ∣ m*u+1) : k ≤ t := by
  by_contra! hk
  have h1 := dvd_trans (pow_dvd_pow 2 hk.le) hm
  have h2 := Nat.dvd_sub (dvd_mul_of_dvd_left h1 u) hv.1
  rw [show (m+1)*u - (m*u+1) = u-1 by rw [Nat.add_mul, Nat.one_mul]; omega] at h2
  have h3 : u = 1 := by
    by_contra hn
    exact Nat.not_dvd_of_pos_of_lt (show 0 < u-1 by omega) (by omega) h2
  rw [h3, Nat.mul_one] at hv
  exact hv.2 (dvd_trans (pow_dvd_pow 2 hk) hm)

/-- Either a two-step difference reaches 2A, or a one-step difference
reaches A+pk. Here A is the full clock, p the period. -/
theorem span (hm : Odd m) (hq : Odd q) (hx : Odd x)
    (h : 2^f * z = (m : ℤ) * (m * 2^t * x + u * q) + q)
    (hk : 2^k ∣ m+1) (hu : 0 < u) (hu' : u < 2^t)
    (h1 : A+p*t ≤ D) (h2 : 2*A+p*t ≤ D+p*f) :
    min (2*A) (A+p*k) ≤ D := by
  by_cases ht : t < f
  · have ht' := lower_t hk hu hu' (second_step hm hq hx h ht)
    exact le_trans (min_le_right _ _) (le_trans (Nat.add_le_add_left
      (Nat.mul_le_mul_left p ht') A) h1)
  · have hh := Nat.mul_le_mul_left p (show f ≤ t by omega)
    omega



/-- No tuple with e+t < L and 2t < L survives the congruence test. -/
def Certificate (m L : ℕ) : Prop :=
  ∀ t : Fin L, 2*t.val < L → ∀ e : Fin L, 0 < e.val → e.val+t.val < L →
    ∀ u : Fin (2^t.val), 0 < u.val → m ∣ 2^e.val*u.val-1 →
      2^t.val ∣ m*u.val+1 → 2^(t.val+1) ∣ m*u.val+1


theorem certified {L : ℕ} (c : Certificate m L)
    (hm : Odd m) (hq : Odd q) (hx : Odd x)
    (h : 2^f * z = (m : ℤ) * (m * 2^t * x + u * q) + q)
    (he : 0 < e) (hv : m ∣ 2^e*u-1) (hu : 0 < u) (hu' : u < 2^t)
    (h0 : p*(e+t) ≤ D) (h1 : A+p*t ≤ D) (h2 : 2*A+p*t ≤ D+p*f) :
    min (2*A) (p*L) ≤ D := by
  by_contra! hn
  have hf : t < f := by
    by_contra! hft
    have hh := Nat.mul_le_mul_left p hft
    omega
  have ht : 2*t < L := by
    by_contra! htl
    have hh := Nat.mul_le_mul_left p htl
    rw [Nat.mul_left_comm] at hh
    omega
  have het : e+t < L := by
    by_contra! het
    have hh := Nat.mul_le_mul_left p het
    omega
  have hh := second_step hm hq hx h hf
  exact hh.2 (c ⟨t,by omega⟩ ht ⟨e,by omega⟩ he het ⟨u,hu'⟩ hu hv hh.1)

theorem cert3 : Certificate 3 4 := by unfold Certificate; decide
theorem cert5 : Certificate 5 5 := by unfold Certificate; decide
theorem cert7 : Certificate 7 6 := by unfold Certificate; decide
theorem cert9 : Certificate 9 7 := by unfold Certificate; decide
theorem cert11 : Certificate 11 9 := by unfold Certificate; decide

#print axioms span
#print axioms certified
#print axioms cert11

end ReturnSpan
