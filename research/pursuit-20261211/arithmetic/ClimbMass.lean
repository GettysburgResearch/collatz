import Sibling
import Fiber

/-! Splitting first arrivals at the least state and the power margins. -/
namespace ClimbMass
open Fiber

-- On a suffix beginning at the path minimum v and ending at b,
-- bound 1/v by 3/2 times 3^k/(2^s b). The prefix simultaneously
-- admits the fibre diameter inequality, at that same floor v.
theorem split_at_floor {v X x x' i a a' c c' s k b d : Nat}
    (p : Path v x i a v c) (p' : Path v x' i a' v c')
    (h : Path v v s k b d)
    (hx : X ≤ x ∧ x < 2*X) (hx' : X ≤ x' ∧ x' < 2*X)
    (hp : 0 < v) (hi : i ≤ v) (hs : s ≤ v) :
    v*(x'-x) ≤ i*X ∧ 2*(2^s*b) ≤ 3*(3^k*v) :=
  ⟨diameter p p' hx hx' hi hp, inflation h hs hp⟩

-- Reaching rank ≥ m-D from rank m in m steps with the path staying
-- above that floor forces more than .63 m odd departures.
set_option exponentiation.threshold 3000 in
theorem many {x y m q c D : Nat} (hm : 10000 ≤ m)
    (hd : 5000*D ≤ m) (hx : x < 2^(m+1))
    (h : Path (2^(m-D)) x m q y c)
    (hy : 2^(m-D) ≤ y) (ht : m ≤ 2^(m-D)) : 63*m < 100*q := by
  have a := inflation h ht (Nat.pow_pos (by decide))
  have b := Nat.mul_le_mul_left (2^m) hy
  have d := Nat.mul_le_mul_left (3^q) (Nat.le_of_lt hx)
  rw [Nat.pow_succ] at d
  have e : 2^m ≤ 3^(q+1)*2^D := by
    apply Nat.le_of_mul_le_mul_left _ (Nat.pow_pos (by decide : 0 < 2) (n:=m-D))
    have step : 2^m=2^(m-D)*2^D := by
      rw [← Nat.pow_add,show m-D+D=m by omega]
    have f : 2^m*2^(m-D) ≤ 3^(q+1)*2^m := by
      rw [Nat.pow_succ]; grind
    calc
      _ = 2^m * 2^(m-D) := Nat.mul_comm ..
      _ ≤ _ := Nat.le_trans f (by rw [← Nat.mul_assoc, Nat.mul_comm (2^(m-D)), Nat.mul_assoc, ← step]; exact Nat.le_refl _)
  apply Nat.lt_of_not_ge
  intro le
  have j := Nat.pow_le_pow_left e 1000
  rw [Nat.mul_pow,← Nat.pow_mul,← Nat.pow_mul,← Nat.pow_mul] at j
  have z : 3^((q+1)*1000) ≤ 3^(630*m)*3^1000 := by
    rw [← Nat.pow_add]
    exact Nat.pow_le_pow_right (by decide) (by omega)
  have w : 3^(630*m) ≤ 2^(999*m) := by
    rw [Nat.pow_mul, Nat.pow_mul]
    exact Nat.pow_le_pow_left (by decide +kernel) _
  have u : 3^1000 ≤ 2^2000 := by decide +kernel
  have jj := Nat.le_trans j
    (Nat.mul_le_mul_right _ (Nat.le_trans z (Nat.mul_le_mul w u)))
  rw [←Nat.pow_add,←Nat.pow_add] at jj
  exact Nat.not_le_of_gt
    (Nat.pow_lt_pow_right (by decide : 1 < 2) (by omega)) jj

-- The rarity test on a late suffix is also forced when the
-- whole suffix has already used more than log_3 Y odd steps.
theorem already {k m : Nat} (h : 2^m < 3^k) : 63*m < 100*k := by
  apply Nat.lt_of_not_ge
  intro le
  have j := Nat.pow_le_pow_left (Nat.le_of_lt h) 100
  rw [←Nat.pow_mul, ←Nat.pow_mul] at j
  have hp : 0 < m := by
    by_cases e : k = 0
    · simp [e] at h
    · omega
  have t := Nat.pow_lt_pow_left (by decide +kernel : 3^63 < (2:Nat)^100) (n:=m) (by omega)
  rw [← Nat.pow_mul,←Nat.pow_mul] at t
  exact Nat.not_le_of_gt t (by rw [Nat.mul_comm 100 m]; exact Nat.le_trans j (Nat.pow_le_pow_right (by decide) (by omega)))

set_option exponentiation.threshold 3000 in
theorem margin : 100^1000 < (2:Nat)^951 * 63^630 * 37^370 ∧
    3^11 > (2:Nat)^11*3^4 ∧ 49*94 > (55-10)*100 := by decide +kernel

end ClimbMass
#print axioms ClimbMass.split_at_floor
#print axioms ClimbMass.many
#print axioms ClimbMass.already
#print axioms ClimbMass.margin
