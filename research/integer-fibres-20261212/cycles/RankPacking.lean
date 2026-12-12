import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-! Arithmetic checks for RankPacking.md. -/
namespace RankPacking

def det (a b c d e f g h i : ℝ) :=
  a*(e*i-f*h) + d*(c*h-b*i) + g*(b*f-c*e)

/-- The same proportional parts may be removed from the second and third columns. -/
theorem remove (a b c d e f g h i x y : ℝ) :
    det a b c d e f g h i =
      det a (b-x*a) (c-y*a) d (e-x*d) (f-y*d) g (h-x*g) (i-y*g) := by
  unfold det
  ring

/-- A small determinant with two short columns. -/
theorem vanished (a b c d e f g h i X Y : ℝ) (v : ℤ)
    (ha : |a| ≤ X) (hd : |d| ≤ X) (hg : |g| ≤ X)
    (hb : |b| ≤ Y) (hc : |c| ≤ Y) (he : |e| ≤ Y)
    (hf : |f| ≤ Y) (hh : |h| ≤ Y) (hi : |i| ≤ Y)
    (hint : det a b c d e f g h i = v)
    (hsmall : 6*X*Y^2 < 1) : v = 0 := by
  have hy := (abs_nonneg b).trans hb
  have term {s r t : ℝ} (hs : |s| ≤ X) (hr : |r| ≤ Y) (ht : |t| ≤ Y) :
      |s*r*t| ≤ X*Y^2 := by
    rw [abs_mul, abs_mul, sq, ← mul_assoc]
    apply mul_le_mul (mul_le_mul hs hr (abs_nonneg _) ((abs_nonneg _).trans hs)) ht
    · exact abs_nonneg _
    · exact mul_nonneg ((abs_nonneg _).trans hs) hy
  have h1 := abs_le.mp (term ha he hi)
  have h2 := abs_le.mp (term ha hf hh)
  have h3 := abs_le.mp (term hd hc hh)
  have h4 := abs_le.mp (term hd hb hi)
  have h5 := abs_le.mp (term hg hb hf)
  have h6 := abs_le.mp (term hg hc he)
  unfold det at hint
  have h : |(v:ℝ)| < 1 := by
    rw [abs_lt]
    constructor <;> linarith
  by_contra hn
  have h' : (1:ℝ) ≤ |(v:ℝ)| := by
    rw [← Int.cast_abs, ← Int.cast_one (R := ℝ)]
    exact Int.cast_le.mpr (Int.one_le_abs hn)
  exact (not_lt_of_ge h') h

/-- The neighboring minors form an exact geometric progression. -/
theorem advance {A B x y z t : ℚ} (h : z = B*y-A*x) (k : t = B*z-A*y) :
    y*t-z^2 = A*(x*z-y^2) := by
  rw [k,h]
  ring

/-- The power sum recursion used for primitive quadratic polynomials. -/
theorem traces {a b c x y : ℚ} (hb : a*x+a*y=b) (hc : a*x*(a*y)=a*c)
    (n : ℕ) :
    (a*x)^(n+2)+(a*y)^(n+2) =
    b*((a*x)^(n+1)+(a*y)^(n+1))-a*c*((a*x)^n+(a*y)^n) := by
  rw [← hb, ← hc]
  ring

/-- At a prime dividing both the first and last coefficients, the middle
coefficient in the powered polynomial stays nonzero modulo that prime. -/
theorem primitive {a b c P : ℤ} (s : ℕ → ℤ) (hs : s 1 = b)
    (hr : ∀ n, s (n+2) = b*s (n+1)-a*c*s n) (hp : P ∣ a) (n : ℕ) :
    P ∣ s (n+1)-b^(n+1) := by
  induction n with
  | zero => simp [hs]
  | succ n ih =>
    rw [hr, pow_succ b (n+1)]
    have h := dvd_sub (dvd_mul_of_dvd_right ih b)
      (dvd_mul_of_dvd_left (dvd_mul_of_dvd_left hp c) (s n))
    convert h using 1
    ring

/-- Conjugations remove the leading term in the four-coordinate test. -/
theorem four {q u v w x y x' y' e f g : ℝ} (hu : u=q*x+e)
    (hv : v=q*y+f) (hw : w=q*x*y+g) :
    w-x'*v-y'*u+x'*y'*q = q*(x-x')*(y-y') + g-x'*f-y'*e := by
  rw [hu,hv,hw]
  ring

theorem margins :
    (3:ℕ)^665 > 2^1054 ∧ (3:ℕ)^306 < 2^485 ∧
    ((2-1054/665)*(485/306)+2*(485/306)-3 : ℚ) < 829/1000 ∧
    (3/4 : ℚ) < 1054/665 - 829/1000 ∧
    (37/20*829/1000 : ℚ) < 1054/665 ∧
    ((3/4)/(64*6) : ℚ) = 1/512 ∧
    (5-3*(37/20) : ℚ) < 0 ∧
    (3-37/20+3*(5-3*(37/20)) : ℚ) = -1/2 := by
  refine ⟨by decide +kernel, by decide +kernel, ?_⟩
  norm_num

end RankPacking
#print axioms RankPacking.remove
#print axioms RankPacking.vanished
#print axioms RankPacking.advance
#print axioms RankPacking.traces
#print axioms RankPacking.primitive
#print axioms RankPacking.four
#print axioms RankPacking.margins
