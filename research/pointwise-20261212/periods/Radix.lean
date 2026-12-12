import Mathlib.Data.Int.ModEq
import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
Finite obstruction from an auxiliary polynomial. Q is the large divisor.
The candidate for the value of the digit polynomial is U/V modulo Q.
The other base factor supplies W^d | V and excludes rational roots.
-/
namespace Radix

open Finset

def ev (a : ℕ → ℤ) (B : ℤ) (d : ℕ) : ℤ :=
  ∑ i ∈ range d, a i * B^i

def hom (c : ℕ → ℤ) (U V : ℤ) (h : ℕ) : ℤ :=
  ∑ j ∈ range (h+1), c j * U^j * V^(h-j)

theorem split (a : ℕ → ℤ) (B : ℤ) (d : ℕ) :
    ev a B (d+1) = B * ev (fun i => a (i+1)) B d + a 0 := by
  unfold ev
  rw [sum_range_succ', mul_sum, pow_zero, mul_one]
  congr 1
  apply sum_congr rfl
  intro i _
  rw [pow_succ]
  ring

theorem read_digits {W R : ℤ} {d : ℕ}
    (hw : 1 < W) (hr : IsCoprime W R)
    {a : ℕ → ℤ} (ha : ∀ i < d, |a i| < W)
    (hd : W^d ∣ ev a (W * R) d) :
    ∀ i < d, a i = 0 := by
  induction d generalizing a with
  | zero => intros; omega
  | succ d ih =>
    rw [split, pow_succ'] at hd
    have hw0 : W ≠ 0 := by omega
    have hz : W ∣ a 0 := by
      have hv := (dvd_mul_right W (W^d)).trans hd
      rw [mul_assoc] at hv
      exact (dvd_add_right (dvd_mul_right _ _)).mp hv
    have hz0 := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hz (by
      have := abs_lt.mp (ha 0 (by omega))
      omega)
    rw [hz0, add_zero, mul_assoc] at hd
    have ht := hr.pow_left.dvd_of_dvd_mul_left
      ((Int.mul_dvd_mul_iff_left hw0).mp hd)
    intro i hi
    cases i with
    | zero => exact hz0
    | succ i =>
      exact ih (a := fun t => a (t+1))
             (fun t h => ha (t+1) (by omega)) ht i (by omega)

theorem top_dvd {c : ℕ → ℤ} {U V : ℤ} {h : ℕ}
    (cop : IsCoprime V U) (he : hom c U V h = 0) : V ∣ c h := by
  unfold hom at he
  rw [sum_range_succ, Nat.sub_self, pow_zero, mul_one] at he
  have ht : V ∣ ∑ j ∈ range h, c j * U^j * V^(h-j) := by
    apply dvd_sum
    intro j hj
    have := mem_range.mp hj
    exact dvd_mul_of_dvd_right (dvd_pow_self V (by omega : h-j ≠ 0)) _
  apply (cop.pow_right (n := h)).dvd_of_dvd_mul_right
  rw [show c h * U^h = -(∑ j ∈ range h, c j * U^j * V^(h-j)) from by omega]
  exact dvd_neg.mpr ht

theorem homogenize {c : ℕ → ℤ} {U V Y Q : ℤ} {h : ℕ}
    (he : U ≡ V * Y [ZMOD Q]) (hd : Q ∣ ev c Y (h+1)) :
    Q ∣ hom c U V h := by
  suffices hv : Q ∣ hom c U V h - V^h * ev c Y (h+1) by
    exact (dvd_sub_left (dvd_mul_of_dvd_right hd _)).mp hv
  unfold hom ev
  rw [mul_sum, ← sum_sub_distrib]
  apply dvd_sum
  intro j hj
  have hj' : j ≤ h := Nat.le_of_lt_succ (mem_range.mp hj)
  apply Int.modEq_iff_dvd.mp
  have ht := ((he.symm.pow j).mul_left (c j)).mul_right (V^(h-j))
  rw [show c j * (V * Y)^j * V^(h-j) = V^h * (c j * Y^j) by
    rw [mul_pow]
    calc
      _ = V^j * V^(h-j) * (c j * Y^j) := by ring
      _ = _ := by rw [← pow_add, Nat.add_sub_of_le hj']] at ht
  exact ht

theorem obstruction {a : ℕ → ℕ → ℤ} {h d : ℕ} {W R U V Y Q : ℤ}
    (hw : 1 < W) (hr : IsCoprime W R)
    (cop : IsCoprime V U) (hv : W^d ∣ V)
    (hs : ∀ i < d, |a h i| < W) (hn : ∃ i < d, a h i ≠ 0)
    (he : U ≡ V * Y [ZMOD Q])
    (hp : Q ∣ ev (fun j => ev (a j) (W*R) d) Y (h+1))
    (hu : |hom (fun j => ev (a j) (W*R) d) U V h| < Q) : False := by
  have hd := homogenize he hp
  have hz := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hd (by
    have := abs_lt.mp hu
    omega)
  have ht := top_dvd cop hz
  obtain ⟨i,hi,hne⟩ := hn
  exact hne (read_digits hw hr hs (hv.trans ht) i hi)

#print axioms read_digits
#print axioms top_dvd
#print axioms homogenize
#print axioms obstruction
end Radix
