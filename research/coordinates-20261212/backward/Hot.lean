import Mathlib.Data.Nat.ModEq
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Finset.Max
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
Finite arithmetic in HOT and OVERHANG. D is a decreasing clock.
Use U identically zero for a positive trit conductor, and U = D
for a pure cofactor, ending with D n = 0 in that case.
-/

namespace TritHot

open Finset

/-- Nonzero carries have at least one active endpoint in each model. -/
theorem cold {K e a b : ℤ} (hK : 0 < K)
    (ha : 10*a < K) (ha' : -K < 10*a)
    (hb : 10*b < K) (hb' : -K < 10*b)
    (h : a = 2*b + K*e ∨ 3*a = 2*b + K*e) : e = 0 := by
  rcases lt_trichotomy e 0 with he | he | he
  · have := mul_le_mul_of_nonneg_left (show e ≤ -1 by omega) hK.le
    omega
  · exact he
  · have := mul_le_mul_of_nonneg_left (show 1 ≤ e by omega) hK.le
    omega

theorem cold_drop {K e a b : ℤ} (hK : 0 < K)
    (ha : 10*a < 3*K) (ha' : -3*K < 10*a)
    (hb : 10*b < K) (hb' : -K < 10*b)
    (h : a = 2*b + K*e) : e = 0 := by
  rcases lt_trichotomy e 0 with he | he | he
  · have := mul_le_mul_of_nonneg_left (show e ≤ -1 by omega) hK.le
    omega
  · exact he
  · have := mul_le_mul_of_nonneg_left (show 1 ≤ e by omega) hK.le
    omega

structure Path (n : ℕ) where
  a : ℕ → ℤ
  D : ℕ → ℕ
  U : ℕ → ℕ
  d : ℤ
  e : ℕ → ℤ
  dec : ∀ j < n, U (j+1) ≤ U j
  leD : ∀ j < n, U (j+1) ≤ D (j+1)
  update : ∀ j < n,
    3^(U j-U (j+1))*a j = 2*a (j+1) + d*3^(D (j+1)-U (j+1))*e j

namespace Path

variable {n : ℕ} (p : Path n)

def state (j : ℕ) := 2^j * 3^(p.U j) * p.a j

def jump (j : ℕ) := 2^j * p.d * 3^(p.D (j+1)) * p.e j

theorem increment (j : ℕ) (h : j < n) :
    p.state j - p.state (j+1) = p.jump j := by
  have h1 : (3:ℤ)^(p.U j) =
      3^(p.U (j+1)) * 3^(p.U j-p.U (j+1)) := by
    rw [← pow_add, Nat.add_sub_of_le (p.dec j h)]
  have h2 : (3:ℤ)^(p.D (j+1)) =
      3^(p.U (j+1)) * 3^(p.D (j+1)-p.U (j+1)) := by
    rw [← pow_add, Nat.add_sub_of_le (p.leD j h)]
  rw [state, state, jump, h1, h2, mul_assoc, mul_assoc,
      p.update j h, pow_succ]
  ring

/-- Radix coefficient over the interval of a block.
Here b is the exponent D at its right endpoint. -/
def coeff (w : Finset ℕ) (l b : ℕ) :=
  ∑ j ∈ w, 2^(j-l)*p.e j*3^(p.D (j+1)-b)

theorem factor (w : Finset ℕ) (l b : ℕ)
    (hl : ∀ j ∈ w, l ≤ j) (hb : ∀ j ∈ w, b ≤ p.D (j+1)) :
    (∑ j ∈ w, p.jump j) = 2^l * p.d * 3^b * p.coeff w l b := by
  rw [coeff, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j hj
  have h1 : (2:ℤ)^j = 2^l * 2^(j-l) := by
    rw [← pow_add, Nat.add_sub_of_le (hl j hj)]
  have h2 : (3:ℤ)^p.D (j+1) = 3^b * 3^(p.D (j+1)-b) := by
    rw [← pow_add, Nat.add_sub_of_le (hb j hj)]
  rw [jump, h1, h2]
  ring

/-- Disjoint blocks covering all carries give the exact integer vector. -/
theorem unroll {ι : Type} (s : Finset ι) (w : ι → Finset ℕ)
    (l b : ι → ℕ) (hd : (s : Set ι).PairwiseDisjoint w)
    (hr : s.biUnion w ⊆ Finset.range n)
    (hc : ∀ j < n, j ∉ s.biUnion w → p.e j = 0)
    (hl : ∀ i ∈ s, ∀ j ∈ w i, l i ≤ j)
    (hb : ∀ i ∈ s, ∀ j ∈ w i, b i ≤ p.D (j+1)) :
    p.state 0 = p.state n + ∑ i ∈ s, 2^(l i)*p.d*3^(b i)*p.coeff (w i) (l i) (b i) := by
  have h1 : (∑ j ∈ Finset.range n, p.jump j) = p.state 0 - p.state n := by
    refine Eq.trans ?_ (Finset.sum_range_sub' p.state n)
    exact Finset.sum_congr rfl fun j hj => (p.increment j (mem_range.mp hj)).symm
  have h2 : (∑ j ∈ s.biUnion w, p.jump j) = ∑ j ∈ Finset.range n, p.jump j := by
    exact Finset.sum_subset hr fun j hj hj' => by
      rw [jump, hc j (mem_range.mp hj) hj', mul_zero]
  rw [add_comm, ← sub_eq_iff_eq_add, ← h1, ← h2, Finset.sum_biUnion hd]
  exact Finset.sum_congr rfl fun i hi => p.factor (w i) (l i) (b i) (hl i hi) (hb i hi)

end Path

/-- A separated family 2^l 3^b T cannot satisfy a fixed nonzero relation
when the gap between successive l exceeds the binary size of c*T.
Restrict the family to the terms with nonzero coefficients c. -/
theorem excludes {ι : Type} (s : Finset ι) (hs : s.Nonempty)
    (l b : ι → ℕ) (c T : ι → ℤ)
    (hn : ∀ i ∈ s, c i*T i ≠ 0)
    (hg : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → l i ≤ l j →
              (c i*T i).natAbs < 2^(l j-l i)) :
    (∑ i ∈ s, c i*(2^(l i)*3^(b i)*T i)) ≠ 0 := by
  classical
  let f (i : ι) := c i*(2^(l i)*3^(b i)*T i)
  obtain ⟨i, hi, hmin⟩ := Finset.exists_min_image s l hs
  have hfi : f i ≠ 0 := by
    have he : f i = (2^(l i)*3^(b i))*(c i*T i) := by unfold f; ring
    rw [he]
    exact mul_ne_zero (by positivity) (hn i hi)
  intro h
  have he : (∑ j ∈ s.erase i, f j) + f i = 0 :=
      (Finset.sum_erase_add s f hi).trans h
  by_cases hem : (s.erase i).Nonempty
  · obtain ⟨j,hj,hjmin⟩ := Finset.exists_min_image (s.erase i) l hem
    have ht : (2:ℤ)^(l j) ∣ ∑ a ∈ s.erase i, f a := by
      apply Finset.dvd_sum
      intro a ha
      exact dvd_mul_of_dvd_right
        (dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (pow_dvd_pow _ (hjmin a ha)) _) _) _
    have hf : (2:ℤ)^l j ∣ f i := by
      rw [eq_neg_of_add_eq_zero_right he]
      exact dvd_neg.mpr ht
    have hj' := Finset.mem_of_mem_erase hj
    have hval : (2:ℤ)^l i * 2^(l j-l i) = 2^l j := by
      rw [← pow_add, Nat.add_sub_of_le (hmin j hj')]
    have hprod : f i = (2:ℤ)^l i * (3^b i * (c i*T i)) := by unfold f; ring
    rw [← hval, hprod, mul_dvd_mul_iff_left (by positivity)] at hf
    have hnat := Int.natAbs_dvd_natAbs.mpr hf
    rw [Int.natAbs_pow, Int.natAbs_mul, Int.natAbs_pow] at hnat
    have hc : (2^(l j-l i) : ℕ) ∣ (c i*T i).natAbs :=
      ((show Nat.Coprime 2 3 by decide).pow _ (b i)).dvd_of_dvd_mul_left hnat
    exact (not_le_of_gt (hg i hi j hj' (Ne.symm (Finset.ne_of_mem_erase hj))
              (hmin j hj'))) (Nat.le_of_dvd (Int.natAbs_pos.mpr (hn i hi)) hc)
  · rw [Finset.not_nonempty_iff_eq_empty.mp hem, Finset.sum_empty, zero_add] at he
    exact hfi he

/-- Numerator after reading one block from the outside.
For bits 1 1 0 1, the powers are 8,4,1. -/
theorem swap (v : ℤ) :
    (8 + 3*4 + 9 + 27*v) - (8 + 3*2 + 9 + 27*v) = 6 := by omega

end TritHot
