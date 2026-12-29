import Std

/- Arithmetic steps in Corners.md. Only positive prices after subtraction
   are considered in 'dominance'. Eliminate logs by cross multiplication.
   The choice of the optimizers and the limit argument are not formalized. -/
namespace Collatz.Corners

theorem dominance {x X d a t : Nat}
    (lo : 2^t * X < 2^a * (3^d * x))
    (hi : 3 * (2^a * (3^d * x)) < 2^t * (3 * X + 1)) :
    a + 2 ≤ t ∧ 2^(t-a) * X < 3^d * x ∧
      3 * (3^d * x - 2^(t-a) * X) < 2^(t-a) := by
  have aux (t X : Nat) : 2^t * (3 * X + 1) = 3 * (2^t * X) + 2^t := by
    rw [Nat.mul_add, Nat.mul_left_comm (2^t) 3, Nat.mul_one]
  rw [aux] at hi
  let y := 3^d * x
  have ht : a ≤ t := by
    apply Classical.byContradiction
    intro h
    have ha : (2:Nat)^a = 2^t * 2^(a-t) := by
      rw [← Nat.pow_add, show t+(a-t)=a by omega]
    rw [ha, Nat.mul_assoc] at lo hi
    have hx : X + 1 ≤ 2^(a-t) * y := by
      apply Classical.byContradiction
      intro he
      have := Nat.mul_le_mul_left (2^t) (show 2^(a-t)*y ≤ X by omega)
      unfold y at this
      omega
    have := Nat.mul_le_mul_left (2^t) hx
    rw [Nat.mul_add, Nat.mul_one] at this
    unfold y at this
    omega
  have ht' : (2:Nat)^t = 2^a * 2^(t-a) := by
    rw [← Nat.pow_add, show a+(t-a)=t by omega]
  rw [ht', Nat.mul_assoc] at lo hi
  have hx : 2^(t-a) * X < y := by
    apply Classical.byContradiction
    intro h
    have := Nat.mul_le_mul_left (2^a) (show y ≤ 2^(t-a)*X by omega)
    unfold y at this
    omega
  have hcut : 3 * y < 3 * (2^(t-a)*X) + 2^(t-a) := by
    apply Classical.byContradiction
    intro h
    have := Nat.mul_le_mul_left (2^a) (Nat.le_of_not_gt h)
    rw [Nat.mul_add, Nat.mul_left_comm (2^a) 3,
        Nat.mul_left_comm (2^a) 3 y] at this
    unfold y at this
    omega
  have hgap : 3 < (2:Nat)^(t-a) := by omega
  have : a+2 ≤ t := by
    apply Classical.byContradiction
    intro h
    have := Nat.pow_le_pow_right (by decide : (2:Nat)>0) (show t-a ≤ 1 by omega)
    omega
  exact ⟨this, hx, by change 3*(y-2^(t-a)*X)<_; omega⟩

theorem beyond_recovery {g s d x X : Nat} (gpos : 1 ≤ g) (dpos : 1 ≤ d)
    (short : s ≤ 4) (before : g + 2 < s)
    (parent : 2^s * X % 3 = 1)
    (resid : 3^d * x = 4*X+1) : False := by
  have hs : s = 4 := by omega
  rw [hs] at parent
  have hp : 3^d = 3 * 3^(d-1) := by
    conv => lhs; rw [show d=1+(d-1) by omega, Nat.pow_add, Nat.pow_one]
  rw [hp, Nat.mul_assoc] at resid
  omega

end Collatz.Corners
