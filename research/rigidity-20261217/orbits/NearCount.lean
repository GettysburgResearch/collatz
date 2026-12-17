import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
Exact counting at the strict 19/20 threshold.  The odd offset is
arbitrary.  The parity count and the upper image estimate concern
the shortcut map.  The Fourier input is outside this file.
-/

namespace NearCount

def step (c z : ℕ) : ℕ := if z % 2 = 0 then z / 2 else (3*z + c) / 2

def x (c z : ℕ) : ℕ → ℕ
  | 0 => z
  | n+1 => step c (x c z n)

def q (c z : ℕ) : ℕ → ℕ
  | 0 => 0
  | n+1 => q c z n + x c z n % 2

theorem q_bound (c z n : ℕ) : q c z n ≤ n := by
  induction n with
  | zero => simp [q]
  | succ n ih => rw [q]; omega

theorem lift (c z n j : ℕ) :
    q c (z + 2^n*j) n = q c z n ∧
    x c (z + 2^n*j) n = x c z n + 3^(q c z n)*j := by
  induction n generalizing j with
  | zero => simp [q, x]
  | succ n ih =>
    rw [pow_succ, mul_assoc]
    obtain ⟨hq, hx⟩ := ih (2*j)
    have hp : (x c z n + 3 ^ q c z n * (2*j)) % 2 = x c z n % 2 := by
      rw [mul_left_comm, Nat.add_mul_mod_self_left]
    rw [q, q, x, x, hq, hx, hp]
    constructor
    · rfl
    · unfold step
      rw [hp]
      by_cases he : x c z n % 2 = 0
      · simp only [he, if_true, add_zero]
        rw [mul_left_comm (3 ^ q c z n), Nat.add_mul_div_left _ _ (by decide)]
      · have ho : x c z n % 2 = 1 := by omega
        simp only [one_ne_zero, if_false, ho]
        rw [show 3*(x c z n + 3^q c z n*(2*j)) + c =
              3*x c z n + c + 2*(3^(q c z n+1)*j) by ring,
            Nat.add_mul_div_left _ _ (by decide)]

theorem image_bound (c z n : ℕ) :
    2^n*x c z n + 2^n*c ≤ 3^q c z n*z + 3^n*c := by
  induction n with
  | zero => simp [q, x]
  | succ n ih =>
    rw [q, x]
    by_cases he : x c z n % 2 = 0
    · simp only [step, he, if_true, add_zero]
      have ht : 2 * (x c z n / 2) ≤ x c z n := by omega
      have hu := Nat.mul_le_mul_left (2^n) ht
      have hv := Nat.mul_le_mul_right c (Nat.pow_le_pow_left (show 2 ≤ 3 by decide) n)
      rw [pow_succ, pow_succ]
      linarith [Nat.zero_le (3^n*c)]
    · have ho : x c z n % 2 = 1 := by omega
      simp only [step, one_ne_zero, if_false, ho]
      have ht : 2 * ((3*x c z n+c)/2) ≤ 3*x c z n+c := by omega
      have hu := Nat.mul_le_mul_left (2^n) ht
      rw [pow_succ, pow_succ, pow_succ]
      linarith

def weight (c n z : ℕ) : ℕ := 12 ^ q c z n * 7 ^ (n - q c z n)

theorem next_weight (c z n : ℕ) :
    weight c (n+1) z = weight c n z * (if x c z n % 2 = 0 then 7 else 12) := by
  have hb := q_bound c z n
  unfold weight
  rw [q]
  by_cases he : x c z n % 2 = 0
  · simp only [he, if_true, add_zero]
    rw [show n+1-q c z n = n-q c z n+1 by omega, pow_succ, mul_assoc]
  · have ho : x c z n % 2 = 1 := by omega
    simp only [one_ne_zero, ho, if_false, Nat.add_sub_add_right, pow_succ]
    ring

theorem split_weight (c z n : ℕ) :
    weight c (n+1) z + weight c (n+1) (2^n+z) = weight c n z * 19 := by
  obtain ⟨hq, hx⟩ := lift c z n 1
  rw [mul_one, add_comm z] at hq
  rw [mul_one, mul_one, add_comm z] at hx
  have hw : weight c n (2^n+z) = weight c n z := by simp only [weight, hq]
  have hu : 3^q c z n % 2 = 1 := by rw [Nat.pow_mod]; simp
  rw [next_weight, next_weight, hw, hx, ← mul_add]
  congr 1
  split_ifs <;> omega

theorem mass (c n : ℕ) : ∑ z ∈ Finset.range (2^n), weight c n z = 19^n := by
  induction n with
  | zero => simp [weight, q]
  | succ n ih =>
    rw [pow_succ, mul_two, Finset.sum_range_add, ← Finset.sum_add_distrib]
    simp_rw [split_weight]
    rw [← Finset.sum_mul, ih, pow_succ]

def candidates (c n : ℕ) : Finset ℕ :=
  (Finset.range (2^(233*n))).filter fun z => 147*n ≤ q c z (233*n)

def unitCost : ℕ := 12^147 * 7^86

theorem contraction : (3:ℕ)^147 < 2^233 := by decide

theorem gap : ((19:ℕ)^233)^20 < ((2:ℕ)^233)^19 * unitCost^20 := by decide

theorem enters (c z n : ℕ)
    (h : 3^(147*n)*z + 3^(233*n)*c < 2^(233*n)*x c z (233*n)) :
    z % 2^(233*n) ∈ candidates c n := by
  let k := 233*n
  have hq : 147*n ≤ q c z k := by
    by_contra! hd
    have hh := Nat.mul_le_mul_right z (Nat.pow_le_pow_right (by decide : 0 < 3) hd.le)
    have hl := image_bound c z k
    change 3^(147*n)*z + 3^k*c < 2^k*x c z k at h
    omega
  have hr := (lift c (z % 2^k) k (z / 2^k)).1
  rw [Nat.mod_add_div] at hr
  exact Finset.mem_filter.mpr ⟨Finset.mem_range.mpr
    (Nat.mod_lt z (by positivity)), hr ▸ hq⟩

theorem price (c n z : ℕ) (hz : z ∈ candidates c n) :
    unitCost^n ≤ weight c (233*n) z := by
  let t := q c z (233*n)
  have h₁ : 147*n ≤ t := (Finset.mem_filter.mp hz).2
  have h₂ : t ≤ 233*n := q_bound c z (233*n)
  have h₃ := Nat.pow_le_pow_left (show 7 ≤ 12 by decide) (t - 147*n)
  calc
    _ = 12^(147*n) * (7^(t-147*n) * 7^(233*n-t)) := by
      rw [← pow_add, show t-147*n + (233*n-t) = 86*n by omega,
        unitCost, mul_pow, pow_mul, pow_mul]
    _ ≤ 12^(147*n) * (12^(t-147*n) * 7^(233*n-t)) :=
      Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ h₃)
    _ = _ := by rw [← mul_assoc, ← pow_add, Nat.add_sub_of_le h₁]; rfl

theorem count (c n : ℕ) :
    (candidates c n).card * unitCost^n ≤ (19^233)^n := by
  calc
    _ = ∑ _z ∈ candidates c n, unitCost^n := by simp
    _ ≤ ∑ z ∈ candidates c n, weight c (233*n) z :=
      Finset.sum_le_sum fun z hz => price c n z hz
    _ ≤ ∑ z ∈ Finset.range (2^(233*n)), weight c (233*n) z :=
      Finset.sum_le_sum_of_subset (Finset.filter_subset _ _)
    _ = _ := by rw [mass, pow_mul]

theorem packing (c n : ℕ) (hn : 0 < n) :
    (candidates c n).card^20 < (2^(233*n))^19 := by
  have h := Nat.pow_le_pow_left (count c n) 20
  have H := Nat.pow_lt_pow_left gap hn.ne'
  rw [mul_pow, ← pow_mul unitCost n 20, ← pow_mul (19^233 : ℕ) n 20,
    mul_comm n 20, pow_mul unitCost 20 n, pow_mul (19^233 : ℕ) 20 n] at h
  rw [mul_pow] at H
  have s := h.trans_lt H
  rw [pow_mul 2 233 n, ← pow_mul, mul_comm n 19, pow_mul]
  exact Nat.lt_of_mul_lt_mul_right s

#print axioms enters
#print axioms packing

end NearCount
