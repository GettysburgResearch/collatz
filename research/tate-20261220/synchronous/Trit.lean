import synchronous.Bridge

/-! A deterministic obstruction to smaller ancestors at a later clock. -/
open IncomingClock
namespace Synchronous

theorem shift (d v b : ℕ) :
    E d (v + 2^d*b) = E d v + 3^Q d v*b ∧ Q d (v+2^d*b) = Q d v := by
  induction b with
  | zero => simp
  | succ b ih =>
    rw [Nat.mul_succ,←Nat.add_assoc,(liftEq d _).1,(liftEq d _).2,ih.1,ih.2,Nat.mul_succ]
    exact ⟨by omega,rfl⟩

theorem cycleValue (v d : ℕ) (hv : v = 1 ∨ v = 2) : E d v = 1 ∨ E d v = 2 := by
  induction d generalizing v with
  | zero => exact hv
  | succ d ih =>
    rw [E]
    apply ih
    rcases hv with rfl|rfl
    · exact Or.inr rfl
    · exact Or.inl rfl

theorem tritObstacle {d z y a j b : ℕ} (h : 3^a*b+3^j = 3^j*y)
    (hz : z < y) (ha : Q d z = a)
    (lo : 3^j*y ≤ E d z) (hi : E d z < 3^j*(y+2)) (ne : E d z ≠ y+1) : False := by
  have hj : 0 < 3^j := by positivity
  have hp : 0 < 3^a := by positivity
  have lt : 2^d*b ≤ z := by
    by_contra! l
    have q := below d b z l
    rw [ha] at q
    omega
  obtain ⟨v,hv⟩ := Nat.exists_eq_add_of_le lt
  rw [Nat.add_comm] at hv
  subst z
  rw [(shift d v b).2] at ha
  rw [(shift d v b).1,ha] at lo hi ne
  rw [Nat.mul_add] at hi
  have e1 : 3^j ≤ E d v := by omega
  have e2 : E d v < 3*3^j := by omega
  have pv : 0 < v := by
    by_contra! hh
    have ev : E d v = 0 := by
      have : v = 2^d*0 := by rw [Nat.mul_zero]; omega
      rw [this,(evenClock d 0).1]
    omega
  have k : 2^d*3^j < 3^a := by
    have l : 2^d*b < y-1 := by omega
    have q := Nat.mul_lt_mul_of_pos_left l hp
    have add : 3^j*(y-1) = 3^a*b := by
      rw [Nat.mul_sub,Nat.mul_one]
      omega
    have l' : 2^d*3^j*(y-1) < 3^a*(y-1) := by
      rw [Nat.mul_assoc,add,Nat.mul_left_comm]
      exact q
    exact Nat.lt_of_mul_lt_mul_right l'
  have lin := linear d v
  rw [ha] at lin
  have small : v < 3 := by
    have l := Nat.mul_lt_mul_of_pos_left e2 (show 0 < 2^d by positivity)
    rw [Nat.mul_left_comm] at l
    have m := (lin.trans_lt l).trans (Nat.mul_lt_mul_of_pos_left k (by decide))
    rw [Nat.mul_comm 3 (3^a)] at m
    exact Nat.lt_of_mul_lt_mul_left m
  have val := cycleValue v d (by omega)
  have zero : j = 0 := by
    by_contra! l
    have a' : 3 ≤ 3^j := show 3^1 ≤ 3^j from Nat.pow_le_pow_right (by decide) (by omega)
    omega
  subst j
  simp only [pow_zero,one_mul,mul_one] at h k
  have eq : E d v = 1 := by omega
  rw [eq,mul_one] at lin
  have g := Nat.mul_le_mul_left (3^a) (show 1 ≤ v from pv)
  rw [mul_one] at g
  omega

theorem extraOdds {n y L s d z : ℕ} (hy : y = 3^L*s+1) (c : AllCapped n y)
    (a : Close n y) (ho : y%2 = 1) (diff : E n (y+1) ≠ E n y)
    (hz : z < y) (e : E (d+n) z = E n y) :
    Q n y + L < Q (d+n) z := by
  rw [(splitClock d n z).1] at e
  rw [(splitClock d n z).2]
  have le := maxAll c a ho diff e
  obtain ⟨j,hj⟩ := Nat.exists_eq_add_of_le le
  have low := c _ e le
  unfold Synchronous.L at low
  rw [hj,pow_add,Nat.mul_assoc] at low
  have up := linear n (E d z)
  rw [e] at up
  have high := up.trans_lt a
  rw [hj,pow_add,Nat.mul_assoc] at high
  have ne : E d z ≠ y+1 := by intro h; rw [h] at e; exact diff e
  by_contra! l
  obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le (show Q d z ≤ j+L by omega)
  apply tritObstacle (d:=d) (a:=Q d z) (j:=j) (b:=3^k*s) _ hz rfl
    (Nat.le_of_mul_le_mul_left low (by positivity)) (Nat.lt_of_mul_lt_mul_left high) ne
  rw [← Nat.mul_assoc,← pow_add,← hk,hy,pow_add,Nat.mul_add,Nat.mul_one,Nat.mul_assoc]

#print axioms extraOdds
end Synchronous
