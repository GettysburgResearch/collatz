import Mathlib.Data.Int.ModEq
import Mathlib.Algebra.Prime.Lemmas
import Mathlib.Tactic.Ring

/-!
# Arithmetic of the count message in OUTPUT

Large precision at the terminal site leaves a measurable low-order
integer residue. Its valuation bounds the uncertainty about the
whole block count once a short suffix is specified.
-/

namespace OutputCount

lemma two : Prime (2:ℤ) := by
  refine ⟨by decide, ?_, ?_⟩
  · intro h
    exact (by decide : ¬(2:ℤ) ∣ 1) h.dvd
  · intro a b h
    by_contra bad
    have ha : a ≡ 1 [ZMOD 2] := by unfold Int.ModEq; omega
    have hb : b ≡ 1 [ZMOD 2] := by unfold Int.ModEq; omega
    exact (by decide : ¬ (1:ℤ)*1 ≡ 0 [ZMOD 2])
      ((ha.mul hb).symm.trans h.modEq_zero_int)

/-- Losing t digits is enough to cancel a factor not divisible by 2^t. -/
lemma lose {C : ℤ} {t : ℕ} (hc : ¬(2:ℤ)^t ∣ C) (l : ℕ) (D : ℤ)
    (h : (2:ℤ)^(t+l) ∣ C*D) : (2:ℤ)^l ∣ D := by
  induction l generalizing D with
  | zero => simp
  | succ l ih =>
    have hD : (2:ℤ) ∣ D := by
      by_contra bad
      exact hc (two.pow_dvd_of_dvd_mul_right t bad
        ((pow_dvd_pow _ (show t ≤ t+(l+1) by omega)).trans h))
    obtain ⟨d,rfl⟩ := hD
    rw [Nat.add_succ, pow_succ', mul_left_comm C] at h
    rw [pow_succ']
    exact mul_dvd_mul_left _ (ih d (Int.dvd_of_mul_dvd_mul_left (by decide : (2:ℤ) ≠ 0) h))

/-- Reduction at each power of two for the base 9. -/
lemma order_nine (l n : ℕ) (h : (9:ℤ)^n ≡ 1 [ZMOD 2^(l+3)]) : 2^l ∣ n := by
  induction l generalizing n with
  | zero => simp
  | succ l ih =>
    have hn : 2 ∣ n := by
      have h₄ : (9:ℤ)^n ≡ 1 [ZMOD 16] :=
        h.of_dvd (pow_dvd_pow (2:ℤ) (show 4 ≤ (l+1)+3 by omega))
      by_contra bad
      have e : n = 2*(n/2)+1 := by omega
      rw [e, pow_succ, pow_mul] at h₄
      have hh := (show (9:ℤ)^2 ≡ 1 [ZMOD 16] by decide).pow (n/2)
      rw [one_pow] at hh
      have no := (hh.symm.mul_right 9).trans h₄
      exact (by decide : ¬ (1:ℤ)*9 ≡ 1 [ZMOD 16]) no
    obtain ⟨m,rfl⟩ := hn
    rw [pow_succ']
    apply mul_dvd_mul_left
    apply ih
    have hplus : ¬(2:ℤ)^2 ∣ 9^m + 1 := by
      have he := (show (9:ℤ) ≡ 1 [ZMOD 4] by decide).pow m
      rw [one_pow] at he
      intro hbad
      have no := (he.symm.add_right 1).trans hbad.modEq_zero_int
      exact (by decide : ¬ (1:ℤ)+1 ≡ 0 [ZMOD 4]) no
    have ho := Int.modEq_iff_dvd.mp h.symm
    rw [Nat.mul_comm, pow_mul] at ho
    have hr : (2:ℤ)^(l+3) ∣ 9^m - 1 := by
      obtain ⟨a,ha⟩ : (2:ℤ) ∣ 9^m+1 := by
        have hz := (show (9:ℤ) ≡ 1 [ZMOD 2] by decide).pow m
        rw [one_pow] at hz
        exact Int.modEq_zero_iff_dvd.mp ((hz.add_right 1).trans (by decide))
      have ha' : ¬(2:ℤ) ∣ a := fun d => hplus (by rw [ha,pow_two]; exact mul_dvd_mul_left _ d)
      have hh : (2:ℤ)*2^(l+3) ∣ 2 * (a * (9^m-1)) := by
        rw [← pow_succ', ← mul_assoc, ← ha]
        convert ho using 1; ring
      exact two.pow_dvd_of_dvd_mul_left _ ha'
        (Int.dvd_of_mul_dvd_mul_left (by decide : (2:ℤ) ≠ 0) hh)
    exact (Int.modEq_iff_dvd.mpr hr).symm


/-- A common suffix after multiplying across by the opposite total
forces equality of the two candidate counts. -/
theorem unique_total (C : ℤ) (t l u v : ℕ) (hc : ¬(2:ℤ)^t ∣ C)
    (hu : u < 2^l) (hv : v < 2^l)
    (eq : C * 3^u ≡ C * 3^v [ZMOD 2^(t+(l+3))]) : u = v := by
  have bound : ∀ i j : ℕ, i ≤ j → j < 2^l →
      C * 3^i ≡ C * 3^j [ZMOD 2^(t+(l+3))] → i = j := by
    intro i j hij hj he
    obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le hij
    have hd := Int.modEq_iff_dvd.mp he
    rw [← mul_sub, pow_add (3:ℤ), ← mul_sub_one] at hd
    have lo := lose hc _ _ hd
    have div := two.pow_dvd_of_dvd_mul_left _ (show ¬(2:ℤ) ∣ 3^i from
      fun hh => (by decide : ¬(2:ℤ) ∣ 3) (two.dvd_of_dvd_pow hh)) lo
    have eq3 := (Int.modEq_iff_dvd.mpr div).symm
    have eq9 := eq3.pow 2
    rw [← pow_mul,Nat.mul_comm,pow_mul,one_pow] at eq9
    have hq := order_nine l d eq9
    by_cases hz : d = 0
    · omega
    · have := Nat.le_of_dvd (by omega : 0 < d) hq
      omega
  rcases Nat.le_total u v with h|h
  · exact bound u v h hv eq
  · exact (bound v u h hu eq.symm).symm

/-- Two close predictions in an uninterrupted zero run cannot have
both their rounded integers nonzero modulo 2^t. -/
theorem distinct_prediction (C D : ℤ) (t m q : ℕ) (hm : t ≤ m)
    (hD : ¬ (2:ℤ)^t ∣ D)
    (low : -1 < 2^m*C - 3^q*D) (high : 2^m*C - 3^q*D < 1) : False := by
  have h : 3^q * D = 2^m * C := by omega
  apply hD
  apply two.pow_dvd_of_dvd_mul_left t (show ¬(2:ℤ) ∣ 3^q from
      fun hh => (by decide : ¬(2:ℤ) ∣ 3) (two.dvd_of_dvd_pow hh))
  rw [h]
  exact dvd_mul_of_dvd_left (pow_dvd_pow _ hm) C

#print axioms order_nine
#print axioms unique_total
#print axioms distinct_prediction

end OutputCount

