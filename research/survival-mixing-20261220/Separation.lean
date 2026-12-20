import Std

/-!
Finite arithmetic in SCALES §2. The geometry selects two unequal centers and
a short transition on each path. No probabilistic or asymptotic assumption
is built into the arithmetic statements. Dates are pair indices.
-/
namespace Survival

structure Center (h : Int) (a b : Nat) (u : Int) : Prop where
  evenPart : (2 : Int)^a ∣ u
  ternary : (3 : Int)^b ∣ u-h
  small : 100 * u.natAbs ≤ 2^a * 3^b

private theorem liftDvd {m n : Nat} {x : Int} (p : Nat) (le : m ≤ n)
    (d : (p : Int)^n ∣ x) : (p : Int)^m ∣ x := by
  apply Int.dvd_trans _ d
  have H := (Int.natCast_dvd_natCast).mpr (Nat.pow_dvd_pow p le)
  simpa using H

private theorem lower {a b : Nat} {x : Int}
    (dx : x ≠ 0) (d2 : (2 : Int)^a ∣ x) (d3 : (3 : Int)^b ∣ x) :
    2^a * 3^b ≤ x.natAbs := by
  apply Nat.le_of_dvd (Int.natAbs_pos.mpr dx)
  apply ((show Nat.Coprime 2 3 from by decide).pow a b).mul_dvd_of_dvd_of_dvd
  · simpa [Int.natAbs_pow] using Int.natAbs_dvd_natAbs.mpr d2
  · simpa [Int.natAbs_pow] using Int.natAbs_dvd_natAbs.mpr d3

theorem overlap {h u v : Int} {a b c : Nat}
    (low : Center h a b u) (high : Center h a c v)
    (bc : b ≤ c) (later : (3 : Int)^c ∣ u-h) : u = v := by
  apply Classical.byContradiction
  intro neq
  have nz : u-v ≠ 0 := by omega
  have tri : (3 : Int)^c ∣ u-v := by
    rw [show u-v = (u-h)-(v-h) by omega]
    exact Int.dvd_sub later high.ternary
  have lb := lower nz (Int.dvd_sub low.evenPart high.evenPart) tri
  have small := Nat.le_trans low.small
    (Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by decide : 0 < 3) bc))
  have small' := high.small
  have pos := Int.natAbs_pos.mpr nz
  have diff := Int.natAbs_sub_le u v
  omega

structure Boundary (h : Int) (N : Nat) (u v : Int) (i j b c : Nat) : Prop where
  ij : i ≤ j
  hj : 2*j ≤ N
  bc : b ≤ c
  growth : c ≤ b + 2*(j-i)
  left : Center h (N-2*i) b u
  right : Center h (N-2*j) c v

variable {h u v : Int} {N i j b c k l d f : Nat}

theorem Boundary.two (t : Boundary h N u v i j b c) :
    (2 : Int)^(N-2*j) ∣ u-v := by
  have := t.ij
  exact Int.dvd_sub (liftDvd 2 (by omega : N-2*j ≤ N-2*i) t.left.evenPart)
    t.right.evenPart

theorem Boundary.three (t : Boundary h N u v i j b c) :
    (3 : Int)^b ∣ u-v := by
  rw [show u-v = (u-h)-(v-h) by omega]
  exact Int.dvd_sub t.left.ternary (liftDvd 3 t.bc t.right.ternary)

theorem Boundary.upper (t : Boundary h N u v i j b c) :
    (u-v).natAbs ≤ 2^(N-2*j) * 3^b * 9^(j-i) := by
  have := t.ij
  have := t.hj
  have left : 100 * u.natAbs ≤ 2^(N-2*j) * 3^b * 9^(j-i) := by
    apply Nat.le_trans t.left.small
    rw [show N-2*i = (N-2*j) + 2*(j-i) by omega, Nat.pow_add, Nat.pow_mul]
    rw [Nat.mul_right_comm]
    exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by decide : 2^2 ≤ 9) _)
  have right : 100 * v.natAbs ≤ 2^(N-2*j) * 3^b * 9^(j-i) := by
    apply Nat.le_trans t.right.small
    have r := Nat.pow_le_pow_right (by decide : 0 < 3) t.growth
    rw [Nat.pow_add, Nat.pow_mul] at r
    rw [Nat.mul_assoc]
    exact Nat.mul_le_mul_left _ r
  have := Int.natAbs_sub_le u v
  omega

theorem pinDate (ne : u ≠ v)
    (t : Boundary h N u v i j b c) (r : Boundary h N u v k l d f) :
    j ≤ l + 2*(j-i) := by
  have lb := lower (by omega : u-v ≠ 0) r.two t.three
  have ub : 2^(N-2*l)*3^b ≤ 2^(N-2*j + 4*(j-i))*3^b := by
    apply Nat.le_trans lb
    apply Nat.le_trans t.upper
    rw [Nat.pow_add, Nat.pow_mul, Nat.mul_right_comm (2^(N-2*j)) ((2^4)^(j-i))]
    exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by decide : 9 ≤ 2^4) _)
  have e := (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp
    (Nat.le_of_mul_le_mul_right ub (Nat.pow_pos (by decide)))
  have h1 := t.hj
  have h2 := r.hj
  omega

theorem pinCount (ne : u ≠ v)
    (t : Boundary h N u v i j b c) (r : Boundary h N u v k l d f) :
    d ≤ b + 2*(j-i) := by
  have lb := lower (by omega : u-v ≠ 0) t.two r.three
  have ub : 2^(N-2*j)*3^d ≤ 2^(N-2*j)*3^(b+2*(j-i)) := by
    apply Nat.le_trans lb
    rw [Nat.pow_add, Nat.pow_mul, ← Nat.mul_assoc]
    exact t.upper
  exact (Nat.pow_le_pow_iff_right (by decide : 1 < 3)).mp
    (Nat.le_of_mul_le_mul_left ub (Nat.pow_pos (by decide)))

/-- The higher tape adds delta to every count. Its base count at k
    cannot be much below that at i since there are two letters per pair. -/
theorem separation {R delta base : Nat} (ne : u ≠ v)
    (t : Boundary h N u v i j b c) (r : Boundary h N u v k l (base+delta) f)
    (step : b ≤ base + 2*(i-k)) (e : 1000*(j-i) ≤ R+1000)
    (e' : 1000*(l-k) ≤ R+1000) (big : 100 ≤ R) (shift : R ≤ delta) : False := by
  have h1 := pinDate ne t r
  have h2 := pinCount ne t r
  have h3 := t.ij
  have h4 := r.ij
  omega

#print axioms overlap
#print axioms separation
end Survival
