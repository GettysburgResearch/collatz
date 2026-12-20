import Std

/-!
Finite packing step of LATE §2. For a fixed prefix, d and g, every
admissible offset falls in one of 2n+1 bins. A bin determines the
offset and one residue class of the original launch modulo 3^g.
-/
namespace FirstLate

private theorem pos (d : Nat) : (0 : Int) < 3^d := by
  rw [show (3 : Int) = ((3 : Nat) : Int) by rfl, ← Int.natCast_pow]
  have := Nat.pow_pos (by decide : 0 < 3) (n := d)
  omega

private theorem cancel (d j : Nat) {x : Int} (h : (3 : Int)^d ∣ 2^j*x) :
    (3 : Int)^d ∣ x := by
  rw [Int.mul_comm] at h
  have g := Int.natAbs_dvd_natAbs.mpr h
  rw [Int.natAbs_pow, Int.natAbs_mul, Int.natAbs_pow] at g
  apply Int.natAbs_dvd_natAbs.mp
  rw [Int.natAbs_pow]
  exact ((show Nat.Coprime 3 2 from by decide).pow d j).dvd_of_dvd_mul_right g

structure Entry (n : Int) (j d g : Nat) (num x D : Int) : Prop where
  relation : (3 : Int)^(d+g) ∣ 2^j*(3^d*x+D)-num
  lower : (-n)*3^d ≤ D
  upper : D ≤ n*3^d

variable {n num x y D E : Int} {j d g : Nat}

theorem bin (t : Entry n j d g num x D) :
    -n ≤ D/3^d ∧ D/3^d ≤ n :=
  ⟨Int.le_ediv_of_mul_le (pos d) t.lower, Int.ediv_le_of_le_mul (pos d) t.upper⟩

theorem sameBin (t : Entry n j d g num x D) (s : Entry n j d g num y E)
    (same : D/3^d = E/3^d) :
    D = E ∧ x%3^g = y%3^g := by
  have diff := Int.dvd_sub t.relation s.relation
  rw [show (2 : Int)^j*(3^d*x+D)-num-(2^j*(3^d*y+E)-num) =
      2^j*(3^d*x+D)-2^j*(3^d*y+E) by omega, ← Int.mul_sub] at diff
  have h := cancel (d+g) j diff
  rw [Int.pow_add, show (3 : Int)^d*x+D-(3^d*y+E) = 3^d*(x-y)+(D-E) by
        rw [Int.mul_sub]; omega] at h
  have hv : (3 : Int)^d ∣ D-E := by
    have l := Int.dvd_trans (show (3 : Int)^d ∣ 3^d*3^g from ⟨3^g, rfl⟩) h
    have p := Int.dvd_sub l (show (3 : Int)^d ∣ 3^d*(x-y) from ⟨x-y, rfl⟩)
    rwa [show (3 : Int)^d*(x-y)+(D-E)-3^d*(x-y) = D-E by omega] at p
  have rem := Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr (Int.emod_eq_zero_of_dvd hv)
  have e : D = E := by
    calc
      D = D%3^d+3^d*(D/3^d) := (Int.emod_add_mul_ediv _ _).symm
      _ = E%3^d+3^d*(E/3^d) := by rw [same, rem]
      _ = E := Int.emod_add_mul_ediv _ _
  refine ⟨e, ?_⟩
  rw [e, Int.sub_self, Int.add_zero] at h
  have r := Int.dvd_of_mul_dvd_mul_left (Int.ne_of_gt (pos d)) h
  exact Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr (Int.emod_eq_zero_of_dvd r)

#print axioms bin
#print axioms sameBin

end FirstLate
