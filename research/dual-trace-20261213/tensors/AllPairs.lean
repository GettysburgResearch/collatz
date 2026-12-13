import Std

/-! Finite arithmetic in ALL_PAIRS.md. The integer matrix and lattice
arguments giving the two divisors of a nonzero minor are written.
Here we check the local divisibilities and the final bound for any
finite list of independent and dependent runs. -/

namespace AllPairs

/-- A signed run projection with homogeneous update (9) starts
divisible by the full power of two. -/
theorem forward (l b : Nat) (x y : Int)
    (h : ((2^b : Nat) : Int)*y = ((3^l : Nat) : Int)*x) :
    ((2^b : Nat) : Int) ∣ x := by
  have hp : Nat.Coprime (2^b) (3^l) :=
    Nat.Coprime.pow b l (by decide : Nat.Coprime 2 3)
  have hd : ((2^b : Nat) : Int) ∣ ((3^l : Nat) : Int)*x := ⟨y,h.symm⟩
  rw [Int.ofNat_dvd_left, Int.natAbs_mul] at hd
  rw [Int.ofNat_dvd_left]
  exact hp.dvd_of_dvd_mul_left hd

/-- Evaluate a relation on the homogeneous direction, after clearing
powers of two and taking absolute values. The valuation on this row
is t+v. Every later row is divisible by at least 3^(t+l). -/
theorem dependent (t l v K m u : Nat)
    (hv : v ≤ K) (hu : Nat.Coprime 3 u)
    (h : 3^(t+l) ∣ 3^t * (3^v*m*u)) :
    3^(l-K) ∣ m := by
  rw [Nat.pow_add] at h
  have h₁ := Nat.dvd_of_mul_dvd_mul_left (Nat.pow_pos (by decide)) h
  have h₂ := (hu.pow_left l).dvd_of_dvd_mul_right h₁
  by_cases hvl : v ≤ l
  · have he : 3^v * 3^(l-v) = 3^l := by
      rw [← Nat.pow_add, Nat.add_sub_of_le hvl]
    rw [← he] at h₂
    have h₃ := Nat.dvd_of_mul_dvd_mul_left (Nat.pow_pos (by decide)) h₂
    exact Nat.dvd_trans (Nat.pow_dvd_pow 3 (by omega : l-K ≤ l-v)) h₃
  · rw [show l-K = 0 by omega, Nat.pow_zero]
    exact Nat.one_dvd _

/-- Independent runs are charged by winding, dependent runs by
their length up to a bounded valuation offset. -/
inductive Run where
  | independent (l b : Nat) (calendar : 3^l ≤ 2*2^b)
  | dependent (l : Nat)

def Run.len : Run → Nat
  | .independent l _ _ => l
  | .dependent l => l

def Run.bin : Run → Nat
  | .independent _ b _ => b
  | .dependent _ => 0

def Run.tri (K : Nat) : Run → Nat
  | .independent .. => 0
  | .dependent l => l-K

theorem localCost (r : Run) (K : Nat) :
    3^r.len ≤ (2*3^K)*(2^r.bin*3^(r.tri K)) := by
  cases r with
  | independent l b h =>
    simp only [Run.len, Run.bin, Run.tri, Nat.pow_zero, Nat.mul_one]
    exact Nat.le_trans h
      (Nat.mul_le_mul_right _ (Nat.le_mul_of_pos_right _ (Nat.pow_pos (by decide))))
  | dependent l =>
    simp only [Run.len, Run.bin, Run.tri, Nat.pow_zero, Nat.one_mul]
    have hl : 3^l ≤ 3^(K+(l-K)) :=
      Nat.pow_le_pow_right (by decide) (by omega)
    rw [Nat.pow_add] at hl
    exact Nat.le_trans hl (Nat.mul_le_mul_right _ (Nat.le_mul_of_pos_left _ (by decide)))

theorem globalCost (rs : List Run) (K : Nat) :
    3^(rs.map Run.len).sum ≤ (2*3^K)^rs.length *
        (2^(rs.map Run.bin).sum * 3^(rs.map (Run.tri K)).sum) := by
  induction rs with
  | nil => simp
  | cons r rs ih =>
    have h := Nat.mul_le_mul (localCost r K) ih
    simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.pow_add, Nat.pow_succ]
    apply Nat.le_trans h
    exact Nat.le_of_eq (by ac_rfl)

theorem determinant (rs : List Run) (K D : Nat) (hd : 0 < D)
    (hi : 2^(rs.map Run.bin).sum ∣ D)
    (hj : 3^(rs.map (Run.tri K)).sum ∣ D) :
    3^(rs.map Run.len).sum ≤ (2*3^K)^rs.length * D := by
  have hp := Nat.Coprime.pow (rs.map Run.bin).sum (rs.map (Run.tri K)).sum
        (by decide : Nat.Coprime 2 3)
  exact Nat.le_trans (globalCost rs K) (Nat.mul_le_mul_left _
      (Nat.le_of_dvd hd (hp.mul_dvd_of_dvd_of_dvd hi hj)))

#print axioms forward
#print axioms dependent
#print axioms globalCost
#print axioms determinant

end AllPairs
