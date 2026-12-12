import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Numerical and algebraic portion of WINDOW.md. The inequalities on
naturals are exact integer comparisons, including the order 6/5 test.
The p-adic Renyi theorem is used only in the written argument.
-/
namespace ThreeFifths.Tilt

-- t = 721/1250, 1 - t = 529/1250.
theorem moment :
    529^6 * (10^6)^5 < 1250^6 * (356332:ℕ)^5 ∧
    3*721^6 * (10^6)^5 < 1250^6 * (643658:ℕ)^5 ∧
    356332 + 643658 < (10:ℕ)^6 := by decide +kernel

set_option exponentiation.threshold 14000 in
set_option maxHeartbeats 1600000 in
theorem logs :
    (1250:ℕ)^5000 < 529^5000 * 2^6203 ∧
    529^10000 * 2^4467 < (721:ℕ)^10000 ∧
    (721:ℕ)^1000 < 529^1000 * 2^447 ∧
    (2:ℕ)^15849 < 3^10000 ∧ (3:ℕ)^5 < 2^8 ∧
    (5:ℕ)^1000 < 3^600 * 2^(400+971) ∧
    (3:ℕ)^500 < 2^793 := by decide +kernel

-- Input interval exponent a, one more round exponent b.
def Next (a : ℚ) := 12406/10000 - 3/5*(4467/10000 + 15849/10000*(1-a)/6)

theorem step (a u m : ℚ) (ha : 96/100 ≤ a) (hb : a ≤ 1)
    (hm : 0 ≤ m) (hc : 3 ≤ 5*u + m) :
    12406/10000 - 4467/10000*u +
        (-(1-a)*(15849/10000)*u + 12/100*(m+5*u-3))/6
          ≤ Next a + 12/100*m := by
  have lo : 0 ≤ 4467/10000 + 15849/10000*(1-a)/6 - (5*12/100)/6 := by linarith
  have hi : 4467/10000 + 15849/10000*(1-a)/6 ≤ 5*12/100 := by linarith
  unfold Next
  linarith only [mul_nonneg lo (sub_nonneg.mpr hc),mul_le_mul_of_nonneg_right hi hm]

theorem rates :
    96/100 < Next (971/1000) ∧ Next (971/1000) < 1 ∧
    96/100 < Next (Next (971/1000)) ∧ Next (Next (971/1000)) < 1 ∧
    Next (Next (Next (971/1000))) < 9675/10000 := by
  unfold Next
  norm_num

#print axioms moment
#print axioms logs
#print axioms step
#print axioms rates
end ThreeFifths.Tilt
