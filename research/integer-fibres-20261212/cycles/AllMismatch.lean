import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
Finite checks for AllMismatch.md. Compare the shifted minimum search
in Winding.lean. Here the minimum is chosen before the fundamental
tag is known, and either parity can occur.
-/
namespace AllMismatch
open Finset

/-- After the known powers of two are removed, one odd coefficient
fixes the fundamental tag by parity. -/
theorem read_tag {ι : Type*} [Fintype ι] (d : ℕ) (j : ι)
    (x y a : ι → ℤ) (c c' : ℤ)
    (hx : x j % 2 = c % 2) (hy : y j % 2 = c' % 2)
    (hc : c = 1 ∨ c = 2) (hc' : c' = 1 ∨ c' = 2)
    (ha : ∃ v : ℤ, a j = 2^d * (2*v+1))
    (he : ∀ k ≠ j, (2:ℤ)^(d+1) ∣ a k)
    (hs : ∑ k, a k * x k = ∑ k, a k * y k) : c = c' := by
  classical
  let term (k : ι) := a k * (x k-y k)
  have ht : ∑ k, term k = 0 := by
    simp only [term, mul_sub, sum_sub_distrib, hs, sub_self]
  have hl : (2:ℤ)^(d+1) ∣ ∑ k ∈ univ.erase j, term k := by
    apply Finset.dvd_sum
    intro k hk
    exact dvd_mul_of_dvd_left (he k (mem_erase.mp hk).1) _
  obtain ⟨u,hu⟩ := hl
  obtain ⟨v,hv⟩ := ha
  rw [← add_sum_erase _ term (mem_univ j), hu, pow_succ] at ht
  dsimp only [term] at ht
  rw [hv] at ht
  have h : (2*v+1)*(x j - y j) + 2*u = 0 := by
    apply mul_left_cancel₀ (a := (2:ℤ)^d) (pow_ne_zero _ (by decide))
    rw [mul_zero, mul_add, ← mul_assoc, ← mul_assoc]
    exact ht
  have hxy : x j - y j = 2*(-u - v*(x j-y j)) := by linarith
  omega

/-- Recover both sides of the known tag by comparison bits. -/
theorem read_all {m j : ℕ} (f g : ℕ → ℤ)
    (hf : ∀ i, i ≤ m → (f i = 1 ∨ f i = 2))
    (hg : ∀ i, i ≤ m → (g i = 1 ∨ g i = 2))
    (hb : ∀ i, i < m → (f i = f (i+1) ↔ g i = g (i+1)))
    (hj : j ≤ m) (he : f j = g j) : ∀ i, i ≤ m → f i = g i := by
  have hstep (i : ℕ) (hi : i < m) : f i = g i ↔ f (i+1) = g (i+1) := by
    have h1 := hf i hi.le
    have h2 := hg i hi.le
    have h3 := hf (i+1) hi
    have h4 := hg (i+1) hi
    have h5 := hb i hi
    omega
  have hz : f 0 = g 0 := by
    induction j with
    | zero => exact he
    | succ j ih => exact ih (by omega) ((hstep j hj).mpr he)
  intro i hi
  induction i with
  | zero => exact hz
  | succ i ih => exact (hstep i hi).mp (ih (by omega))

/-- The comparison bit is detected by the tag difference modulo
any m ≥ 2. -/
theorem detects (c d m : ℤ) (hc : c = 1 ∨ c = 2)
    (hd : d = 1 ∨ d = 2) (hm : 2 ≤ m) : m ∣ c-d ↔ c = d := by
  constructor
  · intro h
    obtain ⟨v,hv⟩ := h
    by_cases h0 : v = 0
    · rw [h0, mul_zero] at hv
      omega
    rcases lt_or_gt_of_ne h0 with hneg|hpos
    · have hy : m*v ≤ 2*(-1) := by
        have h1 : m*v ≤ m*(-1) := by
          exact mul_le_mul_of_nonneg_left (by omega) (by omega)
        omega
      omega
    · have hy : 2 ≤ m*v := by
        have h1 : m*1 ≤ m*v := mul_le_mul_of_nonneg_left (by omega) (by omega)
        omega
      omega
  · intro h
    rw [h, sub_self]
    exact dvd_zero _

/-- Tracking a native-difference tape is enough once an initial
residue and the two calendar words are known. -/
theorem track {n : ℕ} (m : ℤ) (f g : ℕ → ℤ)
    (hz : m ∣ f 0 - g 0)
    (h : ∀ i, i < n → m ∣ (f (i+1)-f i)-(g (i+1)-g i)) :
    ∀ i, i ≤ n → m ∣ f i - g i := by
  intro i hi
  induction i with
  | zero => exact hz
  | succ i ih =>
    have e := dvd_add (ih (by omega)) (h i hi)
    convert e using 1
    ring

/-- A transfer matrix missing one of the four binary transitions.
The other three choices of the missing edge just permute x,y
or the two output coordinates. -/
theorem missing_edge (x y : ℤ) :
    2500*((x+y)^2+x^2) ≤ 6561*(x^2+y^2) := by
  have h : 0 ≤ (1561*x-2500*y)^2+89221*y^2 := by
    exact add_nonneg (sq_nonneg _) (mul_nonneg (by decide) (sq_nonneg _))
  linarith

theorem free_edge (x y : ℤ) : (x+y)^2+(x+y)^2 ≤ 4*(x^2+y^2) := by
  linarith [sq_nonneg (x-y)]

theorem constants :
    (3:ℕ)^665 > 2^1054 ∧ (3:ℕ)^306 < 2^485 ∧
    (81:ℕ)^10 < 2^7 * 50^10 ∧
    (1+2/3 : ℚ) < 9/5 ∧ (1+2/2 : ℚ) < 51/25 ∧
    ((2-1054/665)*(485/306)+2*(485/306)-3 : ℚ) < 83/100 ∧
    (2*(2-1054/665)*(7/10)+2*(485/306)-3 : ℚ) < 752/1000 ∧
    (83/100*(9/5) : ℚ) < 98/100*(1054/665) ∧
    (752/1000*(51/25) : ℚ) < 98/100*(1054/665) ∧
    (196621+3-2 : ℕ) < 2^18 ∧
    (98/100+2^19/2^25 : ℚ) < 1 := by
  refine ⟨by decide +kernel, by decide +kernel, ?_⟩
  norm_num

end AllMismatch
