import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Arithmetic of consecutive quiet blocks in MASK. Frequencies may
be taken positive since the opposite sign conjugates the mask. -/
namespace CriticalMask

theorem roundLink (x y : ℝ) (a b : ℕ) (u : ℕ) (hu : u = 1 ∨ u = 3)
    (hx : |x-a| ≤ 1/100) (hy : |y-b| ≤ 1/100)
    (hxy : u*y = 2*x) : u*b = 2*a := by
  have ha := abs_le.mp hx
  have hb := abs_le.mp hy
  by_contra h
  rcases Nat.lt_or_gt_of_ne h with hlt | hgt
  · have he : ((u : ℝ)*b + 1) ≤ 2*a := by exact_mod_cast Nat.succ_le_of_lt hlt
    rcases hu with rfl | rfl <;> norm_num at * <;> linarith
  · have he : (2:ℝ)*a + 1 ≤ u*b := by exact_mod_cast Nat.succ_le_of_lt hgt
    rcases hu with rfl | rfl <;> norm_num at * <;> linarith

theorem telescope (z q : ℕ → ℕ) (B : ℕ) (hq : q 0 = 0)
    (n : ℕ) (h : ∀ i < n, 3^(q (i+1)) * z (i+1) = 2^B * (3^q i * z i)) :
    3^q n * z n = 2^(B*n) * z 0 := by
  induction n with
  | zero => simp [hq]
  | succ n ih =>
    rw [h n (Nat.lt_succ_self n), ih (fun i hi => h i (by omega)), Nat.mul_succ, pow_add]
    ring

theorem quietBlock (x : ℕ → ℝ) (z l : ℕ → ℕ)
    (n : ℕ) (hl : l 0 = 0) (hinc : ∀ i < n, l (i+1) = l i ∨ l (i+1) = l i + 1)
    (hx : ∀ i ≤ n, |x i - z i| ≤ 1/100)
    (hstep : ∀ i < n, (3:ℝ)^(l (i+1) - l i) * x (i+1) = 2*x i)
    : 3^(l n+1) * (4*z n) = 2^(n+2) * (3*z 0) := by
  have ht : ∀ i < n, 3^(l (i+1)) * z (i+1) = 2^1 * (3^l i * z i) := by
    intro i hi
    have hle : l i ≤ l (i+1) := by have := hinc i hi; omega
    have hv : 3^(l (i+1) - l i) = 1 ∨ 3^(l (i+1) - l i) = (3:ℕ) := by
      rcases hinc i hi with h | h <;> simp [h]
    have hs := roundLink _ _ _ _ _ hv (hx i (by omega)) (hx (i+1) hi) (by simpa using hstep i hi)
    calc
      _ = 3^l i * (3^(l (i+1) - l i) * z (i+1)) := by
        rw [← mul_assoc, ← pow_add, Nat.add_sub_of_le hle]
      _ = _ := by rw [hs]; ring
  have hs := telescope z l 1 hl n ht
  rw [one_mul] at hs
  calc
    _ = 12*(3^l n * z n) := by rw [pow_succ]; ring
    _ = _ := by rw [hs, pow_add]; ring

theorem quietCost (z q : ℕ → ℕ) (B : ℕ) (hq : q 0 = 0)
    (n : ℕ) (h : ∀ i < n, 3^(q (i+1)) * z (i+1) = 2^B * (3^q i * z i))
    (hz : 0 < z 0) : 3^q n ≤ z 0 := by
  have hc : Nat.Coprime (3^q n) (2^(B*n)) :=
    ((show Nat.Coprime 3 2 by decide).pow_left _).pow_right _
  have hd : 3^q n ∣ 2^(B*n) * z 0 := ⟨z n, (telescope _ _ _ hq n h).symm⟩
  exact Nat.le_of_dvd hz (hc.dvd_mul_left.mp hd)

#print axioms quietBlock
#print axioms quietCost
end CriticalMask
