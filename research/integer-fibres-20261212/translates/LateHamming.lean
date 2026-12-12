import Translate

/-!
Two deterministic inputs to the late Hamming-distance test.
The branch comparison concerns both possible next offsets at a jump.
-/
namespace Boreal

lemma fourth_step (x : ℕ) (hx : 2 < x) :
    (2*T x)^4 ≤ 2^(7*(x%2))*x^4 := by
  rcases Nat.mod_two_eq_zero_or_one x with h|h
  · have e : 2*T x = x := by unfold T; split <;> omega
    rw [e,h]
    simp
  · have e : 3*(2*T x) ≤ 10*x := by unfold T; split <;> omega
    have b := Nat.pow_le_pow_left e 4
    rw [mul_pow 3, mul_pow 10] at b
    rw [h, Nat.mul_one]
    omega

lemma fourth_bound {x k : ℕ} (hs : 2 < T^[k] x) :
    (2^k*T^[k] x)^4 ≤ 2^(7*q x k) * x^4 := by
  induction k generalizing x with
  | zero => simp [q]
  | succ k ih =>
    have hx : 2 < x := by
      by_contra! h
      exact Nat.not_le.mpr hs (stay _ h)
    rw [Function.iterate_succ_apply] at hs
    rw [Function.iterate_succ_apply, q, Nat.mul_add, pow_add (2:ℕ) (7*q (T x) k),
      pow_succ (2:ℕ) k, mul_comm (2^k), mul_assoc, mul_pow]
    refine (Nat.mul_le_mul_left (2^4) (ih hs)).trans ?_
    convert Nat.mul_le_mul_left (2^(7*q (T x) k)) (fourth_step x hx) using 1 <;> ring

theorem late_gap (m x : ℕ) (hm : 0 < m) (hx : x ≤ 2^m)
    (hs : 2 < T^[24*m] x) :
    q 1 (24*m) + m < q x (24*m) ∧ q x (24*m) ≤ 24*m := by
  have a := (lap (x:=1) (by decide) (by decide) (12*m)).2
  rw [show 2*(12*m)=24*m by omega] at a
  have b : 2^(24*m) ≤ 2^(24*m)*T^[24*m] x := Nat.le_mul_of_pos_right _ (by omega)
  have c := (Nat.pow_le_pow_left b 4).trans (fourth_bound hs)
  have d := c.trans (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hx 4))
  rw [← pow_mul, ← pow_mul, ← pow_add, Nat.pow_le_pow_iff_right (by decide : 1 < 2)] at d
  have e (u k : ℕ) : q u k ≤ k := by
    induction k generalizing u with
    | zero => simp [q]
    | succ k ih => rw [q]; have := ih (T u); omega
  exact ⟨by omega, e x _⟩

lemma threeEven (d : ℕ) : ((3:ℤ)^(2*d)) % 8 = 1 := by
  induction d with
  | zero => decide
  | succ d ih =>
    rw [Nat.mul_succ,pow_add, show (3:ℤ)^2 = 9 by decide]
    omega

theorem jump_offsets {d : ℕ} {u v c : ℤ}
    (hu : 2*u = 3*c+1)
    (hv : 2*v = c-3^d) :
    (¬ 4 ∣ u ∨ ¬ 4 ∣ v) ∧ ((d+1)%2=0 → (¬ 2 ∣ u ∨ ¬ 2 ∣ v)) := by
  have E : 2*u-6*v = 1+3^(d+1) := by rw [pow_succ]; omega
  rcases Nat.mod_two_eq_zero_or_one (d+1) with h|h
  · have p := threeEven ((d+1)/2)
    rw [show 2*((d+1)/2)=d+1 by omega] at p
    omega
  · have p : ((3:ℤ)^(d+1))%8 = 3 := by
      have a := threeEven (d/2)
      rw [show 2*(d/2)=d by omega] at a
      rw [pow_succ]
      omega
    omega

#print axioms late_gap
#print axioms jump_offsets
end Boreal
