import Mathlib.Data.Int.GCD
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
Finite arithmetic in CARRY_RESIDUES.md.
A single block input d is the aggregate of all shifted carry digits.
-/
namespace CarryResidues

def block (d : ℕ → ℤ) (j : ℕ) : ℕ → ℤ
  | 0 => 0
  | k+1 => 4 * block d j k + (3:ℤ)^k * d (j+k)

theorem telescope {B d : ℕ → ℤ}
    (h : ∀ i, 3 * B (i+1) = 4 * B i + d i)
    (j k : ℕ) :
    (3:ℤ)^k * B (j+k) = (4:ℤ)^k * B j + block d j k := by
  induction k with
  | zero => simp [block]
  | succ k ih =>
      rw [← Nat.add_assoc, pow_succ, mul_assoc, h, block, pow_succ (4:ℤ)]
      calc
        _ = 4*((3:ℤ)^k * B (j+k)) + 3^k * d (j+k) := by ring
        _ = _ := by rw [ih]; ring

theorem aggregate {T : Finset ℕ} {A e : ℕ → ℤ} (b : ℕ → ℤ)
    (h : ∀ i, 3 * A (i+1) = 4 * A i + e i) (l : ℕ) :
    3*(∑ t ∈ T, b t * A (t+(l+1))) =
      4*(∑ t ∈ T, b t * A (t+l)) + ∑ t ∈ T, b t * e (t+l) := by
  rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun t _ => ?_
  rw [← Nat.add_assoc, mul_left_comm, h]
  ring

theorem bound {d : ℕ → ℤ} {M : ℤ} (h : ∀ i, |d i| ≤ M) (j k : ℕ) :
    |block d j k| ≤ M * (4^k-3^k) := by
  induction k with
  | zero => simp [block]
  | succ k ih =>
      rw [block]
      calc
        _ ≤ |4 * block d j k| + |3^k * d (j+k)| := abs_add_le _ _
        _ = 4 * |block d j k| + 3^k * |d (j+k)| := by
          rw [abs_mul, abs_mul, abs_pow]
          norm_num
        _ ≤ 4 * (M * (4^k-3^k)) + 3^k * M :=
           add_le_add (mul_le_mul_of_nonneg_left ih (by decide))
             (mul_le_mul_of_nonneg_left (h _) (pow_nonneg (by decide) _))
        _ = M * (4^(k+1)-3^(k+1)) := by ring

theorem same_residue {B C d e : ℕ → ℤ}
    (h : ∀ i, 3 * B (i+1) = 4 * B i + d i)
    (g : ∀ i, 3 * C (i+1) = 4 * C i + e i)
    (L : ℕ) (eq : block d 0 L = block e 0 L) :
    (3:ℤ)^L ∣ B 0 - C 0 := by
  have dv : (3:ℤ)^L ∣ 4^L * (B 0 - C 0) := by
    refine ⟨B (0+L) - C (0+L), ?_⟩
    rw [mul_sub, mul_sub, telescope h, telescope g, eq]
    ring
  have dn := Int.natAbs_dvd_natAbs.mpr dv
  rw [Int.natAbs_mul, Int.natAbs_pow, Int.natAbs_pow] at dn
  apply Int.natAbs_dvd_natAbs.mp
  rw [Int.natAbs_pow]
  exact ((by decide : Nat.Coprime 3 4).pow L L).dvd_of_dvd_mul_left dn


theorem append (d : ℕ → ℤ) (j k l : ℕ) :
    block d j (k+l) = 4^l * block d j k + 3^k * block d (j+k) l := by
  induction l with
  | zero => simp [block]
  | succ l ih =>
    change block d j (k+l+1) = _
    rw [block, block, ih, ← Nat.add_assoc j, pow_add]
    ring

/-- A common list of interval lengths may include zero-contribution gaps.
Equal aggregate codes on every interval give the same full code. -/
theorem joined {d e : ℕ → ℤ} {j : ℕ} {lengths : List ℕ}
    (ok : ∀ pre f post, lengths = pre ++ f :: post →
      block d (j + pre.sum) f = block e (j + pre.sum) f) :
    block d j lengths.sum = block e j lengths.sum := by
  induction lengths generalizing j with
  | nil => simp [block]
  | cons w ws ih =>
    have first : block d j w = block e j w := by
      simpa using ok [] w ws rfl
    have rest : block d (j+w) ws.sum = block e (j+w) ws.sum := by
      apply ih
      intro pre f post eq
      simpa [Nat.add_assoc] using ok (w::pre) f post (by simp [eq])
    rw [List.sum_cons, append, append, first, rest]

end CarryResidues
#print axioms CarryResidues.telescope
#print axioms CarryResidues.aggregate
#print axioms CarryResidues.bound
#print axioms CarryResidues.same_residue
#print axioms CarryResidues.append
#print axioms CarryResidues.joined
