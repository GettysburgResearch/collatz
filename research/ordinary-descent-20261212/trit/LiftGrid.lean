import Carry
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! Identification of the initial frequency in LIFTS at the level
of integer grids. At a vertex of denominator D, x = r/D. -/
namespace OrdinaryDescent.Trit.Grid

/-- Small phases at both ends force a zero lift carry. -/
theorem black {r s z : ℤ} {D M Q : ℕ} (hD : 0 < D) (hM : 0 < M)
    (hr : 4*(M+Q)*r.natAbs ≤ D)
    (hs : 4*(M+Q)*s.natAbs ≤ D*Q)
    (hh : s = M*r + D*z) : z = 0 := by
  have hq : 4*s.natAbs ≤ D := by
    apply Nat.le_of_mul_le_mul_left _ (show 0 < M+Q by omega)
    nlinarith
  have ht := Int.natAbs_sub_le s ((M:ℤ)*r)
  rw [Int.natAbs_mul,Int.natAbs_natCast,
      show s-(M:ℤ)*r = (D:ℤ)*z by rw [hh]; ring,Int.natAbs_mul,Int.natAbs_natCast] at ht
  by_contra hn
  have h1 : 1 ≤ z.natAbs := Int.natAbs_pos.mpr hn
  have hh1 := Nat.mul_le_mul_left D h1
  rw [mul_one] at hh1
  have hnq := Nat.zero_le (Q * r.natAbs)
  nlinarith

/-- Each step below may be one lift edge, or a whole zero-carry
segment with its multiplication compressed to a single clock sum. -/
inductive Together : ℕ → ℤ → ℤ → ℤ → ℤ → Prop
  | start (a b : ℤ) : Together 0 a b a b
  | push {L : ℕ} {a b u v : ℤ} (k : ℕ) (w : ℤ)
      (h : Together L a b u v) :
      Together (L+k) a b (2^k*u+w) (2^k*v+w)

theorem Together.difference {L : ℕ} {a b u v : ℤ}
    (h : Together L a b u v) :
    u-v = (2:ℤ)^L * (a-b) := by
  induction h with
  | start => simp
  | @push L a b u v k w h ih =>
    rw [pow_add]
    linear_combination 2^k*ih

theorem Together.exact {L : ℕ} {a b u v : ℤ}
    (h : Together L a b u v) (hs : u.natAbs+v.natAbs < 2^L) :
    a = b := by
  have h1 := Int.natAbs_sub_le u v
  rw [h.difference, Int.natAbs_mul, Int.natAbs_pow, show (2:ℤ).natAbs=2 by decide] at h1
  by_contra hn
  have h2 : 1 ≤ (a-b).natAbs := Int.natAbs_pos.mpr (sub_ne_zero.mpr hn)
  have h3 := Nat.mul_le_mul_left (2^L) h2
  rw [mul_one] at h3
  omega

/-- From equal edge descriptions on a sufficiently expanding interval
and the initial clock, recover the numerator even if d is composite. -/
theorem identify {L K : ℕ} {a b u v j k : ℤ} {d : ℕ}
    (hd : Nat.Coprime 2 d)
    (h : Together L a b u v) (hs : u.natAbs+v.natAbs < 2^L)
    (ha : a ≡ 2^K*j [ZMOD (d:ℤ)]) (hb : b ≡ 2^K*k [ZMOD (d:ℤ)])
    (hj : 0 ≤ j) (hj' : j < d) (hk : 0 ≤ k) (hk' : k < d) :
    j = k := by
  have inv : ∃ w : ℤ, (2:ℤ)^K*w ≡ 1 [ZMOD (d:ℤ)] := by
    simpa using Int.mod_coprime (hd.pow_left K)
  obtain ⟨w,hw⟩ := inv
  rw [h.exact hs] at ha
  have hm := (cancel_unit hw (ha.symm.trans hb)).eq
  rwa [Int.emod_eq_of_lt hj hj',Int.emod_eq_of_lt hk hk'] at hm

#print axioms black
#print axioms Together.difference
#print axioms Together.exact
#print axioms identify
end OrdinaryDescent.Trit.Grid
