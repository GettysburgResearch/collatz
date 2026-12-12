import Mathlib.Data.Nat.ModEq
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
Algebra for TRIPLE_CARRY.md. The log parameter g denotes log2 3.
All log comparisons provided as hypotheses are checked with exact
integer powers in check_triple_carry.py. Entropy arguments and the
finite table are outside these Lean declarations.
-/
namespace Collatz.TripleCarry

def mass (g p q r : ℝ) : ℝ :=
  3*g*(p^2*(q+r)+q^2*(p+r)+r^2*(p+q)) + 6*(1+g)*p*q*r

theorem occupancy (g p q r : ℝ) (s : p+q+r=1) :
    mass g p q r = 3*g*(p*q+p*r+q*r) + (6-3*g)*p*q*r := by
  unfold mass
  have h := congrArg (fun x => 3*g*(p*q+p*r+q*r)*x) s
  linarith only [h]

theorem second (p q r : ℝ) (s : p+q+r=1) :
    p*q+p*r+q*r ≤ 1/3 := by
  have e : (p+q+r)^2=1 := by rw [s]; norm_num
  nlinarith [sq_nonneg (p-q), sq_nonneg (p-r), sq_nonneg (q-r)]

theorem third (p q r : ℝ) (s : p+q+r=1)
    (a : 0 ≤ p) (b : 0 ≤ q) (c : 0 ≤ r) : p*q*r ≤ 1/27 := by
  have h := second p q r s
  have e : (p*q+p*r+q*r)^2 ≤ (1/3:ℝ)^2 :=
    pow_le_pow_left₀ (add_nonneg (add_nonneg (mul_nonneg a b)
      (mul_nonneg a c)) (mul_nonneg b c)) h 2
  have f : p*q*r*(p+q+r)=p*q*r := by rw [s, mul_one]
  nlinarith [sq_nonneg (p*q-p*r), sq_nonneg (p*q-q*r), sq_nonneg (p*r-q*r)]

theorem reference_three (g p q r : ℝ) (s : p+q+r=1)
    (a : 0 ≤ p) (b : 0 ≤ q) (c : 0 ≤ r) (l : 0 ≤ g) (u : g ≤ 2) :
    3*g-mass g p q r ≥ 19*g/9-2/9 := by
  rw [occupancy _ _ _ _ s]
  have h := mul_le_mul_of_nonneg_left (second p q r s) (show 0 ≤ 3*g by linarith)
  have k := mul_le_mul_of_nonneg_left (third p q r s a b c) (show 0 ≤ 6-3*g by linarith)
  linarith

theorem reference_two (g p q : ℝ) (s : p+q=1) (l : 0 ≤ g) :
    3-mass g p q 0 ≥ 3-3*g/4 := by
  rw [occupancy _ _ _ _ (by linarith)]
  have e : (p+q)^2=1 := by rw [s]; norm_num
  have f : p*q ≤ 1/4 := by nlinarith [sq_nonneg (p-q)]
  nlinarith [mul_le_mul_of_nonneg_left f l]

theorem runs (t r v : ℝ) (l : 2*r < t) (u : t < 5*r/2) (a : 0 ≤ v) (b : v < r) :
    v+r < t ∧ t ≤ v+3*r ∧
      (v+2*r < t → (0 ≤ v+3*r-t ∧ v+3*r-t < r ∧ t ≤ (v+3*r-t)+2*r)) ∧
      (t ≤ v+2*r → (0 ≤ v+2*r-t ∧ v+2*r-t < r)) := by
  constructor
  · linarith
  constructor
  · linarith
  constructor <;> intro h <;> refine ⟨?_, ?_⟩ <;> first | linarith | exact ⟨by linarith, by linarith⟩

theorem savings (g A D : ℝ) (lo : 158496/100000 ≤ g) (hi : g ≤ 158497/100000)
    (a : -444/10000 ≤ A) (d : 605/10000 ≤ D) :
    36/10000 < (12*g-19)*A + (8-5*g)*D := by
  have x := mul_le_mul_of_nonneg_left a (show 0 ≤ 12*g-19 by linarith)
  have y := mul_le_mul_of_nonneg_left d (show 0 ≤ 8-5*g by linarith)
  linarith

theorem comparisons :
    (2:ℕ)^1054 < 3^665 ∧ (3:ℕ)^306 < 2^485 ∧
      2^52 * (5480:ℕ)^579 < 5832^579 ∧
      2^253 * (754923495:ℕ)^895 < 918330048^895 := by
  decide +kernel

theorem block_bounds (g a d : ℝ) (lo : 1054/665 ≤ g) (hi : g ≤ 485/306)
    (ha : 52/579 ≤ a) (hd : 253/895 ≤ d) :
    36/10000 < (12*g-19)*(5*g-2*(19*g/9-2/9)-(3-3*g/4)+a)
      + (8-5*g)*(12*g-5*(19*g/9-2/9)-2*(3-3*g/4)+d) := by
  apply savings <;> linarith

theorem lift (q w a b c u v : ℕ)
    (h : 3^q*a+c = 2^w*u) (k : 3^q*b+c = 2^w*v)
    (close : |(b : ℤ)-a| < ((2^w : ℕ) : ℤ)) : a=b := by
  have z : Nat.ModEq (2^w) (3^q*a+c) (3^q*b+c) := by
    rw [h,k]
    change (2^w*u)%(2^w) = (2^w*v)%(2^w)
    simp
  have co := ((show Nat.Coprime 2 3 by decide).pow_left w).pow_right q
  exact (Nat.ModEq.cancel_left_of_coprime co (Nat.ModEq.add_right_cancel
    (Nat.ModEq.refl c) z)).eq_of_abs_lt close

end Collatz.TripleCarry

#print axioms Collatz.TripleCarry.reference_three
#print axioms Collatz.TripleCarry.reference_two
#print axioms Collatz.TripleCarry.runs
#print axioms Collatz.TripleCarry.comparisons
#print axioms Collatz.TripleCarry.block_bounds
#print axioms Collatz.TripleCarry.lift
