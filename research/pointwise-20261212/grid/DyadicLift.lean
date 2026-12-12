import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! The finite packing and charge identities in DYADIC_LIFT.
The exponent of the ray weight is b and the gap eigenvalue is 3^(s-b). -/
namespace DyadicLift

theorem powerGap (A n m : ℕ) (ha : 20 ≤ A)
    (hn : 9*A ≤ 10*n+10) (hm : 10*m ≤ 12*A) : 2^m < 3^n := by
  apply (Nat.pow_lt_pow_iff_left (by decide : 17 ≠ 0)).mp
  calc
    (2^m)^17 = 2^(m*17) := (pow_mul 2 m 17).symm
    _ ≤ 2^(24*n) := Nat.pow_le_pow_right (by decide) (by omega)
    _ = (2^24)^n := pow_mul 2 24 n
    _ < (3^17)^n := Nat.pow_lt_pow_left (by decide) (by omega)
    _ = (3^n)^17 := by rw [← pow_mul, ← pow_mul, Nat.mul_comm 17 n]

/-- Two negative labels in the same geometric bin cannot be so close in time.
The labels are written by their magnitudes after reversing the later one. -/
theorem packed (A n m u v : ℕ) (ha : 20 ≤ A)
    (hn : 9*A ≤ 10*n+10) (hm : 10*m ≤ 12*A)
    (hu : u ≤ 2^m) (hv : v ≤ 2^m) (he : u ≡ v [MOD 3^n]) : u = v := by
  have p := powerGap A n m ha hn hm
  change u % _ = v % _ at he
  rwa [Nat.mod_eq_of_lt (lt_of_le_of_lt hu p),
    Nat.mod_eq_of_lt (lt_of_le_of_lt hv p)] at he

theorem contact (j y u : ℕ) (hy : 1 ≤ y)
    (hu : u ≤ 2^j) (h : 3^j ≤ y+u) : y+u ≤ 3*y := by
  cases j with
  | zero => simp at hu; omega
  | succ j =>
    have he := Nat.pow_le_pow_left (by decide : 2 ≤ 3) j
    rw [pow_succ] at h hu
    omega

theorem rpow_swap (x : ℝ) (n : ℕ) (b : ℝ) (hx : 0 ≤ x) :
    (x^n)^b = (x^b)^n := by
  rw [← Real.rpow_natCast_mul hx, ← Real.rpow_mul_natCast hx, mul_comm (n : ℝ)]

theorem source (s b K : ℝ) (j : ℕ) (hk : 0 < K) :
    (K^b)⁻¹ * ((3:ℝ)^(s-b)/3^s)^j = ((3^j*K)^b)⁻¹ := by
  have h3 : (0:ℝ) < 3 := by norm_num
  rw [Real.mul_rpow (by positivity) hk.le, rpow_swap 3 j b h3.le,
    Real.rpow_sub h3, div_right_comm, div_self (Real.rpow_pos_of_pos h3 s).ne',
    one_div, inv_pow]
  ring

/-- The integer part uses a discount that depends only on elapsed time. -/
theorem clock (s b C x v U : ℝ) (i t : ℕ) (hx : 0 < x) (hv : 0 < v)
    (hc : C = 3^i / 2^t) (h : C*x = v*U) :
    ((3:ℝ)^(s-b))⁻¹ ^ i * C^s / v^b =
      (U/x)^b * ((2:ℝ)^(b-s))^t := by
  have h' : U/x = C/v := (div_eq_div_iff hx.ne' hv.ne').mpr (by linarith)
  have h3 : (0:ℝ) < 3 := by norm_num
  have h2 : (0:ℝ) < 2 := by norm_num
  rw [h', Real.div_rpow (by rw [hc]; positivity) hv.le, hc,
    Real.div_rpow (by positivity) (by positivity),
    Real.div_rpow (by positivity) (by positivity),
    rpow_swap 3 i s h3.le, rpow_swap 3 i b h3.le,
    rpow_swap 2 t s h2.le, rpow_swap 2 t b h2.le, Real.rpow_sub h3,
    Real.rpow_sub h2, inv_pow, div_pow, div_pow]
  field_simp

#print axioms packed
#print axioms contact
#print axioms source
#print axioms clock
end DyadicLift
