import Mathlib.Data.Rat.Defs
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
Finite steps of ELIMINATION.md. The valuation estimates take
binary orders as inputs, and the elimination step takes actual
evaluated rows. The polynomial construction is separate.
-/
namespace IntegralOrbits.Elimination
open Finset

/-- An index after the local window can lose at most one R per
extra clock unit. The potentially very long earlier tape is absent. -/
theorem tail (u n k L R w j : ℕ) (kn : 0 < k)
    (ru : R ≤ L) (later : n ≤ u)
    (index : j ≤ 1 + u / k) (width : (1 + n / k)*R ≤ w) :
    n*L + j*R ≤ u*L + w := by
  have div : u / k ≤ n / k + (u - n) := by
    have a := Nat.mod_add_div n k
    have b := Nat.mod_lt n kn
    have c := Nat.mul_div_le u k
    by_contra! h
    have z := Nat.mul_le_mul_left k h
    have : (u-n) ≤ k * (u-n) := by
      simpa using Nat.mul_le_mul_right (u-n) (show 1 ≤ k from kn)
    rw [Nat.mul_succ, Nat.mul_add] at z
    omega
  have a : j * R ≤ (1+n/k+(u-n))*R :=
    Nat.mul_le_mul_right R (by omega)
  have b := Nat.mul_le_mul_left (u-n) ru
  rw [Nat.add_mul] at a
  have c : (u-n)*L + n*L = u*L := by
    rw [← Nat.add_mul, Nat.sub_add_cancel later]
  omega

/-- Gap counts and exponent budget. The final comparison has been
multiplied by 2s to avoid fractions. -/
theorem gap (s Z n h : ℕ) (hn : n = 16*s*(Z+1))
    (hh : h+12*(Z+1) = n) :
    4*(s*(n-h)) = 3*n ∧ (2*s+1)*h+2*s*(Z+1) < 2*s*n := by
  have eq : n-h = 12*(Z+1) := by omega
  constructor
  · rw [eq, hn]; ring
  · have price : (2*s+1)*h+2*s*(Z+1)+6*s*(Z+1)+12*(Z+1) = 2*s*n := by
      have e : 2*s*(h+12*(Z+1)) = 2*s*n := congrArg (fun v => 2*s*v) hh
      nlinarith only [hn,hh,e]
    omega

/-- Closing the row norm induction, with U the current bound. -/
theorem norm (n E U : ℕ) (hn : 1 ≤ n) :
    2*n*((4*E*U)^4)*E*U^2 ≤ (8*n*E)^5*U^6 := by
  calc
    _ = 512*n * (E^5*U^6) := by ring
    _ ≤ (32768*n^5) * (E^5*U^6) := by
      apply Nat.mul_le_mul_right
      have h : n ≤ n^5 := by simpa using Nat.pow_le_pow_right hn (show 1 ≤ 5 by decide)
      omega
    _ = _ := by ring

/-- Integer obtained by clearing the odd denominator after the gap. -/
theorem force (p q f v r : ℤ) (m : ℕ)
    (precision : p^m ∣ f) (split : q*f = v+p^m*r)
    (small : v.natAbs < (p^m).natAbs) : v = 0 := by
  apply Int.eq_zero_of_dvd_of_natAbs_lt_natAbs _ small
  have h : p^m ∣ q*f := dvd_mul_of_dvd_right precision q
  rw [split] at h
  simpa using dvd_sub h (dvd_mul_right (p^m) r)

/-- Evaluating the polynomial row update on an arbitrary vector,
including a prefix different from the one that gave the relation. -/
theorem pivot {ι : Type} [DecidableEq ι] (S : Finset ι)
    (c P v : ι → ℚ) (l : ι) (J b : ℚ) (nz : P l ≠ 0)
    (rel : ∑ i ∈ S, c i * P i = 0) (old : ∑ i ∈ S, c i * v i = J*b) :
    (∑ i ∈ S.erase l, c i * (P l*v i-P i*v l)) = (P l*J)*b ∧
      (J ≠ 0 → P l*J ≠ 0) := by
  constructor
  · have he : (∑ i ∈ S.erase l, c i * (P l*v i-P i*v l)) =
        ∑ i ∈ S, c i * (P l*v i-P i*v l) := by
      apply sum_subset (erase_subset _ _)
      intro i hi hni
      have hil : i = l := by
        by_contra h
        exact hni (mem_erase.mpr ⟨h,hi⟩)
      simp [hil]
    rw [he]
    calc
      _ = P l * (∑ i ∈ S, c i*v i) - (∑ i ∈ S, c i*P i)*v l := by
        rw [Finset.mul_sum, Finset.sum_mul, ← sum_sub_distrib]
        apply sum_congr rfl
        intro i _
        ring
      _ = _ := by rw [rel, old]; ring
  · exact mul_ne_zero nz

#print axioms tail
#print axioms gap
#print axioms norm
#print axioms force
#print axioms pivot
end IntegralOrbits.Elimination
