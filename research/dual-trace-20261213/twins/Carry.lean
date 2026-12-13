import Std

/-! The carry code for SIEVE.md. Frequencies are indexed from zero.
All centers and carries are multiplied by N to avoid division. -/
namespace TwinCarry

def center (N : Nat) (a : Int) : Int :=
  if 2 * (a % N) < (N : Int) then a % N else a % N - N

theorem bounds {N : Nat} (hn : 0 < N) (a : Int) :
    -(N : Int) ≤ 2 * center N a ∧ 2 * center N a < (N : Int) := by
  have h₁ := Int.emod_nonneg a (b := (N : Int)) (by omega)
  have h₂ := Int.emod_lt_of_pos a (b := (N : Int)) (by omega)
  unfold center
  split <;> omega

theorem reduced (N : Nat) (a : Int) :
    center N a % N = a % N := by
  unfold center
  split <;> simp [Int.sub_emod_right]

def orbit (N q b t : Nat) : Nat → Int
  | 0 => center N (↑b * ↑t)
  | j+1 => center N (↑q * orbit N q b t j)

def carry (N q b t j : Nat) : Int :=
  ↑q * orbit N q b t j - orbit N q b t (j+1)

theorem orbitBounds {N : Nat} (hn : 0 < N) (q b t j : Nat) :
    -(N : Int) ≤ 2 * orbit N q b t j ∧ 2 * orbit N q b t j < (N : Int) := by
  cases j <;> rw [orbit] <;> apply bounds hn

theorem multiple (N q b t j : Nat) :
    (N : Int) ∣ carry N q b t j := by
  unfold carry
  rw [Int.dvd_iff_emod_eq_zero, ← Int.emod_eq_emod_iff_emod_sub_eq_zero,
      orbit, reduced]

theorem cancellation {N : Nat} (hn : 0 < N) (q b t j : Nat)
    (h : carry N q b t j ≠ 0) :
    N ≤ 2 * (↑q * orbit N q b t j : Int).natAbs := by
  have hd := Int.natAbs_dvd_natAbs.mpr (multiple N q b t j)
  rw [Int.natAbs_natCast] at hd
  have hmin := Nat.le_of_dvd (Int.natAbs_pos.mpr h) hd
  have := orbitBounds hn q b t (j+1)
  unfold carry at hmin
  omega

theorem expansion {N q b t u K : Nat}
    (h : ∀ j, j < K → carry N q b t j = carry N q b u j) :
    orbit N q b t K - orbit N q b u K =
    (↑(q^K) : Int) * (orbit N q b t 0 - orbit N q b u 0) := by
  induction K with
  | zero => simp
  | succ K ih =>
    have e := h K (by omega)
    unfold carry at e
    rw [Nat.pow_succ, Nat.mul_comm, Int.natCast_mul, Int.mul_assoc, ← ih
        (fun j hj => h j (by omega)), Int.mul_sub]
    omega

theorem injective {N q b t u K : Nat} (ht : t < N) (hu : u < N)
    (hsize : N ≤ q^K) (hcop : Nat.Coprime N b)
    (h : ∀ j, j < K → carry N q b t j = carry N q b u j) : t = u := by
  have hn : 0 < N := by omega
  have ht' := orbitBounds hn q b t K
  have hu' := orbitBounds hn q b u K
  have hl : (orbit N q b t K - orbit N q b u K).natAbs < N := by omega
  rw [expansion h, Int.natAbs_mul, Int.natAbs_natCast] at hl
  have he : orbit N q b t 0 = orbit N q b u 0 := by
    apply Classical.byContradiction
    intro he
    have hp : 1 ≤ (orbit N q b t 0 - orbit N q b u 0).natAbs := by omega
    have := Nat.mul_le_mul_left (q^K) hp
    omega
  rw [orbit, orbit] at he
  have e := congrArg (fun x : Int => x % N) he
  rw [reduced, reduced, Int.emod_eq_emod_iff_emod_sub_eq_zero,
      ← Int.dvd_iff_emod_eq_zero, ← Int.mul_sub,
      ← Int.natAbs_dvd_natAbs, Int.natAbs_mul, Int.natAbs_natCast,
      Int.natAbs_natCast] at e
  have hd := hcop.dvd_of_dvd_mul_left e
  apply Classical.byContradiction
  intro hne
  have := Nat.le_of_dvd (show 0 < ((t : Int) - u).natAbs by omega) hd
  omega

theorem dyadic {q p i t u K : Nat} (hq : 2 ≤ q)
    (hq' : Nat.Coprime 2 q) (hp : Nat.Coprime 2 p)
    (ht : t < 2^K) (hu : u < 2^K)
    (h : ∀ j, j < K →
      carry (2^K) q (p * q^i) t j = carry (2^K) q (p * q^i) u j) :
    t = u :=
  injective ht hu (Nat.pow_le_pow_left hq K)
    ((hp.mul_right (hq'.pow_right i)).pow_left K) h

theorem zeroWord (N q b j : Nat) : carry N q b 0 j = 0 := by
  have hz : ∀ i, orbit N q b 0 i = 0 := by
    intro i
    induction i with
    | zero => simp [orbit, center]
    | succ i ih => rw [orbit, ih]; simp [center]
  simp only [carry, hz, Int.mul_zero, Int.sub_self]

theorem nonresonant {q p i t K : Nat} (hq : 2 ≤ q)
    (hq' : Nat.Coprime 2 q) (hp : Nat.Coprime 2 p)
    (hpos : 0 < t) (ht : t < 2^K) :
    ∃ j, j < K ∧ 2^K ≤ 2 * (↑q * orbit (2^K) q (p * q^i) t j : Int).natAbs := by
  apply Classical.byContradiction
  intro h
  have he : t = 0 := by
    apply dyadic (i := i) hq hq' hp ht (by omega)
    intro j hj
    rw [zeroWord]
    apply Classical.byContradiction
    intro hc
    exact h ⟨j, hj, cancellation (by omega) q (p * q^i) t j hc⟩
  omega

end TwinCarry
