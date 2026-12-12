import ClockLift

/-! The arithmetic of the early and intermediate exit tests in GAPS. -/
namespace OrdinaryDescent.ClockLift

theorem unit_persists (L n : ℕ) (r : ℕ → ℕ) (a : ℕ → ℤ)
    (ha : ¬ (3:ℤ)^(r 0) ∣ a 0) :
    ¬ (3:ℤ)^(r 0) ∣ shift L r a (n+1) := by
  intro h
  have hm := (shift_mod L r a n).symm.trans (Int.modEq_zero_iff_dvd.mpr h)
  have hn : (2:ℤ)^(L*n)*a 0 ≡ 2^(L*n)*0 [ZMOD (3:ℤ)^(r 0)] := by simpa
  exact ha (Int.modEq_zero_iff_dvd.mp (cancel_two hn))

/-- With a jump not divisible by the first denominator, a small
starting phase ensures a lower bound on the scaled later phase. -/
theorem after_jump {d : ℤ} {L n : ℕ} {r : ℕ → ℕ} {a x : ℕ → ℤ}
    (hx : Hist d L r a x (n+1)) (ha : ¬ (3:ℤ)^(r 0) ∣ a 0)
    (h : 2*((2:ℤ)^(L*(n+1))*x 0).natAbs < d.natAbs) :
    d.natAbs < 2*((3:ℤ)^(total r (n+1))*x (n+1)).natAbs := by
  have hk := unit_persists L n r a ha
  have hn : shift L r a (n+1) ≠ 0 := fun he => hk (by rw [he]; exact dvd_zero _)
  have hm := Nat.mul_le_mul_left d.natAbs (Int.natAbs_pos.mpr hn)
  have he := Int.natAbs_sub_le ((3:ℤ)^(total r (n+1))*x (n+1))
    ((2:ℤ)^(L*(n+1))*x 0)
  rw [transport hx,add_sub_cancel_left,Int.natAbs_mul] at he
  rw [transport hx]
  omega

theorem cross_three {L v i j : ℕ} {k k' : ℤ} (hv : L ≤ v)
    (hn : ¬ (3:ℤ)^L ∣ k) :
    (2:ℤ)^i*k ≠ 2^j*3^v*k' := by
  intro h
  have hd : (3:ℤ)^L ∣ 2^i*k := h.symm ▸
    (dvd_mul_of_dvd_left (dvd_mul_of_dvd_right (pow_dvd_pow 3 hv) _) k')
  have hm : (2:ℤ)^i*k ≡ 2^i*0 [ZMOD (3:ℤ)^L] := by
    rw [mul_zero]
    exact Int.modEq_zero_iff_dvd.mpr hd
  exact hn (Int.modEq_zero_iff_dvd.mp (cancel_two hm))

/-- Two proposed approximations in the same dyadic interval of
offsets. The hmul hypothesis is the exact cross-multiplication of
the phases after clearing the powers of two. -/
theorem middle {L v i j : ℕ} {k k' X Y d : ℤ}
    (hv : L ≤ v) (hn : ¬ (3:ℤ)^L ∣ k)
    (hmul : 2^i*X = 2^j*3^v*Y)
    (herror : ((2:ℤ)^i*(X-d*k)).natAbs +
       ((2:ℤ)^j*3^v*(Y-d*k')).natAbs < d.natAbs) : False := by
  have h := Int.natAbs_sub_le ((2:ℤ)^i*(X-d*k)) ((2:ℤ)^j*3^v*(Y-d*k'))
  have he : (2:ℤ)^i*(X-d*k) - 2^j*3^v*(Y-d*k') =
      d*(2^j*3^v*k'-2^i*k) := by linear_combination hmul
  rw [he,Int.natAbs_mul] at h
  have hne : 2^j*3^v*k'-2^i*k ≠ 0 :=
    sub_ne_zero.mpr (cross_three hv hn).symm
  have hl := Nat.mul_le_mul_left d.natAbs (Int.natAbs_pos.mpr hne)
  omega

#print axioms unit_persists
#print axioms after_jump
#print axioms cross_three
#print axioms middle
end OrdinaryDescent.ClockLift
