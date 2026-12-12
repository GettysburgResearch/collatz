import Mathlib.Data.Int.GCD
import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Algebra.Order.Ring.Abs

/-!
Finite ingredients in PROJECTORS.md. The balanced integer filter is
constructed for any exponent list satisfying the size bound in (12).
-/

namespace Collatz.Projectors
open Finset

theorem signed_step (k : ℕ) (w : ℤ) :
    ∃ u v : ℤ, |u| ≤ 1 ∧ 2^k * u + 3*v = w := by
  have h : IsCoprime ((2:ℤ)^k) 3 :=
    (show IsCoprime (2:ℤ) 3 from ⟨-1,1,by decide⟩).pow_left
  obtain ⟨a,b,hab⟩ := h
  let t := a*w+1
  refine ⟨t%3-1, b*w+2^k*(t/3), ?_, ?_⟩
  · rw [abs_le]
    omega
  · have he : t%3-1 = a*w-3*(t/3) := by
      have hh := Int.emod_add_mul_ediv t 3
      dsimp [t] at hh ⊢
      linarith
    rw [he]
    linarith only [congrArg (fun z : ℤ => z*w) hab]

theorem signed_prefix (d : ℕ → ℕ) (R : ℕ) :
    ∃ (u : ℕ → ℤ) (w : ℤ), (∀ j < R, |u j| ≤ 1) ∧
      (∑ j ∈ range R, 3^j * 2^(d j) * u j) + 3^R*w = 1 := by
  induction R with
  | zero => exact ⟨0,1,by simp,by simp⟩
  | succ R ih =>
      obtain ⟨u,w,hu,hw⟩ := ih
      obtain ⟨a,v,ha,hv⟩ := signed_step (d R) w
      let f (j : ℕ) := if j = R then a else u j
      refine ⟨f,v,?_,?_⟩
      · intro j hj
        dsimp [f]
        split
        · exact ha
        · exact hu j (by omega)
      · have hs : (∑ j ∈ range R, 3^j * 2^(d j) * f j) =
            ∑ j ∈ range R, 3^j * 2^(d j) * u j := by
          apply sum_congr rfl
          intro j hj
          simp only [f, (mem_range.mp hj).ne, ↓reduceIte]
        rw [sum_range_succ, hs, show f R = a by simp [f], pow_succ]
        rw [← hv] at hw
        linarith only [hw]

/-- Put d j = F_R - F_j. This also bounds the possibly larger
    coefficient at the final date. -/
theorem signed_filter (R : ℕ) (d : ℕ → ℕ)
    (hsize : ∀ j < R, (3:ℤ)^j * 2^(d j) ≤ 2*3^R) :
    ∃ (u : ℕ → ℤ) (w : ℤ), (∀ j < R, |u j| ≤ 1) ∧
      |w| ≤ 1+2*(R:ℤ) ∧
      (∑ j ∈ range R, 3^j * 2^(d j) * u j) + 3^R*w = 1 := by
  obtain ⟨u,w,hu,hw⟩ := signed_prefix d R
  refine ⟨u,w,hu,?_,hw⟩
  have hp : 0 < (3:ℤ)^R := pow_pos (by decide) R
  have hs : |∑ j ∈ range R, 3^j * 2^(d j) * u j| ≤
      (R:ℤ)*(2*3^R) := by
    calc
      _ ≤ ∑ j ∈ range R, |3^j * 2^(d j) * u j| := abs_sum_le_sum_abs _ _
      _ ≤ ∑ _j ∈ range R, (2:ℤ)*3^R := by
        apply sum_le_sum
        intro j hj
        have hj' := mem_range.mp hj
        have hz : 0 ≤ (3:ℤ)^j * 2^(d j) :=
          (mul_pos (pow_pos (by decide) _) (pow_pos (by decide) _)).le
        rw [abs_mul, abs_of_nonneg hz]
        exact (mul_le_mul_of_nonneg_left (hu j hj') hz).trans
          (by simpa only [mul_one] using hsize j hj')
      _ = _ := by simp
  apply le_of_mul_le_mul_left _ hp
  have hh : (3:ℤ)^R * w = 1 - ∑ j ∈ range R, 3^j * 2^(d j) * u j := by
    linarith only [hw]
  rw [← abs_of_pos hp, ← abs_mul, hh, abs_of_pos hp]
  refine (abs_sub _ _).trans ?_
  rw [abs_one]
  linarith only [hs, (show (1:ℤ) ≤ 3^R by omega)]

theorem common_lift {b b' d d' : ℕ} {Y Y' c : ℤ}
    (h : 2^b' * Y' = 3*Y+c) (clock : b+d' = b'+d) :
    2^b * (2^d' * Y') = 3*(2^d * Y) + 2^d*c := by
  rw [← mul_assoc, ← pow_add, clock, pow_add]
  linarith only [congrArg (fun z : ℤ => z*2^d) h]

theorem projected_step (R b : ℕ) (u Z Z' U : ℕ → ℤ)
    (h : ∀ j < R, 2^b * Z' j = 3*Z j+U j) :
    2^b * (∑ j ∈ range R, u j*Z' j) =
       3*(∑ j ∈ range R, u j*Z j) + ∑ j ∈ range R, u j*U j := by
  rw [mul_sum, mul_sum, ← sum_add_distrib]
  apply sum_congr rfl
  intro j hj
  linarith only [congrArg (fun z : ℤ => z*u j) (h j (mem_range.mp hj))]

def B (b : ℕ → ℕ) (n : ℕ) := ∑ i ∈ range n, b i

def carry (b : ℕ → ℕ) (e : ℕ → ℤ) : ℕ → ℤ
  | 0 => 0
  | n+1 => 3*carry b e n + 2^B b n * e n

theorem block (b : ℕ → ℕ) (M V : ℕ → ℤ) (n : ℕ)
    (h : ∀ i < n, 2^b i * M (i+1) = 3*M i + V i) :
    2^B b n * M n = 3^n * M 0 + carry b V n := by
  induction n with
  | zero => simp [B,carry]
  | succ n ih =>
    have e : B b (n+1) = B b n + b n := sum_range_succ _ _
    rw [e, pow_add, mul_assoc, h n (by omega), mul_add,
        mul_left_comm, ih (fun i hi => h i (by omega)), carry, pow_succ]
    ring

/-- Equal aggregate carries give the left divisibility even when
    interior tag errors do not vanish. -/
theorem equal_carry (b : ℕ → ℕ) (M V M' V' : ℕ → ℤ) (n : ℕ)
    (h : ∀ i < n, 2^b i * M (i+1) = 3*M i + V i)
    (h' : ∀ i < n, 2^b i * M' (i+1) = 3*M' i + V' i)
    (hc : carry b V n = carry b V' n) :
    (2:ℤ)^B b n ∣ M 0 - M' 0 := by
  have co : IsCoprime ((2:ℤ)^B b n) (3^n) :=
    (show IsCoprime (2:ℤ) 3 from ⟨-1,1,by decide⟩).pow
  apply co.dvd_of_dvd_mul_left
  exact ⟨M n - M' n, by linarith only [block b M V n h, block b M' V' n h',hc]⟩

#print axioms signed_filter
#print axioms common_lift
#print axioms projected_step
#print axioms block
#print axioms equal_carry

end Collatz.Projectors
