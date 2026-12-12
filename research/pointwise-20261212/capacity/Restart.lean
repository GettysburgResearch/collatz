import DelaySpectrum
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Intervals

/-!
Two paths separated by a power-of-two multiple. At the first
possible disagreement the shift has been multiplied by the
corresponding power of three. At any tie a distant change is stable
under an error in the intercepts. Finally we sum overlapping drifts.
-/
namespace Restart
open DelaySpectrum Finset

lemma evolve (x h : ℕ) :
    T (x + 2*h) = T x + 3^(x%2)*h := by
  rcases Nat.mod_two_eq_zero_or_one x with hx|hx
  · have hy : (x+2*h)%2=0 := by omega
    simp only [T, hx, hy, ite_true, pow_zero, one_mul]
    omega
  · have hy : (x+2*h)%2=1 := by omega
    simp only [T, hx, hy, Nat.one_ne_zero, ite_false, pow_one]
    omega

theorem fixed_prefix (x h a : ℕ) :
    count (x+2^a*h) a = count x a ∧
    T^[a] (x+2^a*h) = T^[a] x + 3^(count x a)*h := by
  induction a generalizing h with
  | zero => simp [count]
  | succ a ih =>
    obtain ⟨first,second⟩ := ih (2*h)
    rw [pow_succ,mul_assoc,count,count,first,second]
    rw [show 3^(count x a)*(2*h)=2*(3^(count x a)*h) by ring]
    have eq : (T^[a] x + 2*(3^(count x a)*h))%2 = T^[a] x%2 := by omega
    rw [eq, Function.iterate_succ_apply', second,
        show 3^(count x a)*(2*h)=2*(3^(count x a)*h) by ring,
        Function.iterate_succ_apply', evolve, pow_add]
    constructor
    · rfl
    · ring

theorem translate (x h a b : ℕ) :
    T^[a] (x+2^a*(3^b*h)) = T^[a] x + 3^(b+count x a)*h := by
  rw [(fixed_prefix x (3^b*h) a).2, pow_add]
  ring

def gap (x h r : ℕ) : ℤ := (T^[r] (x+h) : ℤ) - T^[r] x

theorem reset {x h r : ℕ} (tie : count (x+h) r = count x r) (q : ℕ) :
    (2:ℤ)^r * (3^q * gap x h r) - 3^(q+count x r)*h =
        3^q*(err (x+h) r - err x r) := by
  unfold gap err
  push_cast
  rw [tie, pow_add]
  ring

theorem stable {X Y L : ℤ} (old : ∀ n : ℤ, L ≤ 2*|X-2*L*n|)
    (err : 4*|Y-X| ≤ L) : ∀ n : ℤ, L ≤ 4*|Y-2*L*n| := by
  intro n
  have le := abs_add_le (X-Y) (Y-2*L*n)
  rw [sub_add_sub_cancel, abs_sub_comm X Y] at le
  linarith [old n]

theorem overlap {F : ℕ → ℚ} (nn : ∀ i, 0 ≤ F i)
    (mon : Monotone F) (n b : ℕ) :
    ∑ r ∈ range n, (F (r+b) - F r) ≤ b * F (n+b) := by
  have e := sum_range_add F n b
  have d := sum_range_add F b n
  rw [add_comm b n] at d
  have u : ∑ i ∈ range b, F (n+i) ≤ ∑ _i ∈ range b, F (n+b) := by
    apply sum_le_sum
    intro i hi
    apply mon
    have := mem_range.mp hi
    omega
  simp only [sum_const, card_range, nsmul_eq_mul] at u
  have z : 0 ≤ ∑ i ∈ range b, F i := sum_nonneg (fun i _ => nn i)
  simp_rw [add_comm b] at d
  rw [sum_sub_distrib]
  linarith

end Restart
#print axioms Restart.fixed_prefix
#print axioms Restart.translate
#print axioms Restart.reset
#print axioms Restart.stable
#print axioms Restart.overlap
