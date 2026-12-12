import Minimum
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Data.Int.ModEq
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
Finite arithmetic of the alternating argument in CORRECTION and RAJCHMAN.

* A common count makes the chronological bits and the low dyadic digits
  of the shortcut intercept equivalent at every prefix length.
* At fixed counts signed sums commute with block composition.
* The two real ends of a block obey a residue equality with no rounding loss.
* Alternating redrawn endpoints telescope modulo the same fixed modulus.
-/
namespace Horizon.Alternating
open Finset EvenSquare

def ones : List Bool → ℕ
  | [] => 0
  | b :: w => ones w + b.toNat

def code : List Bool → ℕ
  | [] => 0
  | b :: w => b.toNat * 3^ones w + 2 * code w

def bits (x : ℕ) : ℕ → List Bool
  | 0 => []
  | n+1 => decide (x % 2 ≠ 0) :: bits (step x) n

theorem bits_length (x n : ℕ) : (bits x n).length = n := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih => simp [bits, ih]

theorem shortcut (x n : ℕ) :
    2^n * state x n = 3^(ones (bits x n)) * x + code (bits x n) := by
  induction n generalizing x with
  | zero => simp [bits, code, ones, state]
  | succ n ih =>
    rw [Minimum.state_first, pow_succ', mul_assoc, ih, bits, ones, code, pow_add]
    have first : 2 * step x =
        3^(decide (x % 2 ≠ 0)).toNat * x + (decide (x % 2 ≠ 0)).toNat := by
      by_cases h : x % 2 = 0
      · simp [step, h]; omega
      · simp [step, h]; omega
    rw [mul_add, mul_left_comm 2 _ (step x), first]
    ring

theorem initial (b : Bool) (w : List Bool) :
    code (b :: w) ≡ b.toNat [MOD 2] := by
  have e : 3^(ones w) ≡ 1 [MOD 2] := by
    simpa using (Nat.ModEq.pow (ones w) (show 3 ≡ 1 [MOD 2] by decide))
  rw [code]
  simpa using (e.mul_left b.toNat).add
    (show 2 * code w ≡ 0 [MOD 2] by simp [Nat.ModEq])

theorem code_prefix {x y : List Bool} {j : ℕ} (hx : j ≤ x.length) (hy : j ≤ y.length)
    (hc : ones x = ones y) :
    code x ≡ code y [MOD 2^j] ↔ x.take j = y.take j := by
  induction j generalizing x y with
  | zero => simp [Nat.ModEq, Nat.mod_one]
  | succ j ih =>
    cases x with
    | nil => simp at hx
    | cons a x =>
      cases y with
      | nil => simp at hy
      | cons b y =>
        simp only [List.length_cons, Nat.succ_le_succ_iff] at hx hy
        have cancel (e : a=b) :
            code (a::x) ≡ code (b::y) [MOD 2^(j+1)] ↔ x.take j = y.take j := by
          subst b
          have h : ones x = ones y := by simp only [ones] at hc; omega
          rw [← ih hx hy h, code, code, h, pow_succ']
          constructor
          · intro u
            exact Nat.ModEq.mul_left_cancel' (by decide : 2 ≠ 0)
              (Nat.ModEq.add_left_cancel (Nat.ModEq.refl _) u)
          · intro u
            exact (Nat.ModEq.mul_left' 2 u).add_left _
        simp only [List.take_succ_cons, List.cons.injEq]
        constructor
        · intro u
          have h : a.toNat ≡ b.toNat [MOD 2] :=
            (initial a x).symm.trans
              ((Nat.ModEq.of_dvd (dvd_pow_self 2 (Nat.succ_ne_zero j)) u).trans (initial b y))
          have e : a=b := by cases a <;> cases b <;> first | rfl | contradiction
          exact ⟨e, (cancel e).mp u⟩
        · rintro ⟨e,h⟩
          exact (cancel e).mpr h

def clock (a : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | n+1 => clock a n + a n

def intercept (B : ℤ) (a : ℕ → ℕ) (u : ℕ → ℤ) : ℕ → ℤ
  | 0 => 0
  | n+1 => 3^(a n) * intercept B a u n + B^n * u n

theorem signed {ι : Type} (s : Finset ι) (c : ι → ℤ) (B : ℤ)
    (a : ℕ → ℕ) (u : ι → ℕ → ℤ) (n : ℕ) :
    intercept B a (fun j => ∑ i ∈ s, c i * u i j) n =
        ∑ i ∈ s, c i * intercept B a (u i) n := by
  induction n with
  | zero => simp [intercept]
  | succ n ih =>
    rw [intercept, ih, mul_sum, mul_sum, ← sum_add_distrib]
    apply sum_congr rfl
    intro i _
    rw [intercept]
    ring

theorem real_block (B : ℤ) (a : ℕ → ℕ) (u : ℕ → ℤ) (R : ℕ → ℝ) {n : ℕ}
    (h : ∀ i < n, (3:ℝ)^(a i) * R i = u i + (B:ℝ) * R (i+1)) :
    (3:ℝ)^(clock a n) * R 0 = (intercept B a u n:ℝ) + (B:ℝ)^n * R n := by
  induction n with
  | zero => simp [clock, intercept]
  | succ n ih =>
    have e := ih (fun i hi => h i (Nat.lt_succ_of_lt hi))
    rw [clock, pow_add, mul_comm ((3:ℝ)^(clock a n)), mul_assoc, e, intercept]
    push_cast
    rw [pow_succ]
    rw [mul_add, mul_left_comm _ _ (R n), h n (Nat.lt_succ_self _)]
    ring

noncomputable def digits (N : ℤ) (x : ℝ) := ⌊(N:ℝ) * Int.fract x⌋

theorem digits_mod (N : ℤ) (x : ℝ) :
    digits N x ≡ ⌊(N:ℝ) * x⌋ [ZMOD N] := by
  have e : (N:ℝ) * x = (N:ℝ) * Int.fract x + ((N * ⌊x⌋:ℤ):ℝ) := by
    push_cast
    rw [← mul_add, Int.fract_add_floor]
  rw [e, Int.floor_add_intCast, digits, Int.modEq_iff_dvd]
  exact ⟨⌊x⌋, by ring⟩

theorem ends {N I : ℤ} {x y : ℝ}
    (h : (N:ℝ) * x = I + (N:ℝ) * y) :
    digits N x ≡ I + digits N y [ZMOD N] := by
  refine (digits_mod N x).trans ?_
  rw [h, Int.floor_intCast_add]
  exact (digits_mod N y).symm.add_left _

theorem real_ends (B : ℤ) (a : ℕ → ℕ) (u : ℕ → ℤ) (R : ℕ → ℝ) {n : ℕ}
    (hb : B ≠ 0)
    (h : ∀ i < n, (3:ℝ)^(a i) * R i = u i + (B:ℝ) * R (i+1)) :
    digits (B^n) ((3:ℝ)^(clock a n) * R 0 / (B:ℝ)^n) ≡
      intercept B a u n + digits (B^n) (R n) [ZMOD B^n] := by
  apply ends
  push_cast
  rw [mul_div_cancel₀ _ (pow_ne_zero _ (by exact_mod_cast hb : (B:ℝ) ≠ 0))]
  exact real_block B a u R h

theorem alternating (N : ℤ) (P P' I I' : ℕ → ℤ) {n : ℕ}
    (h : ∀ i < n, P' i ≡ I i + P i [ZMOD N])
    (h' : ∀ i < n, P' i ≡ I' i + P (i+1) [ZMOD N]) :
    (∑ i ∈ range n, (I i - I' i)) ≡ P n - P 0 [ZMOD N] := by
  induction n with
  | zero => simp [Int.ModEq]
  | succ n ih =>
    have v := ih (fun i hi => h i (Nat.lt_succ_of_lt hi))
                 (fun i hi => h' i (Nat.lt_succ_of_lt hi))
    have w : I n - I' n ≡ P (n+1) - P n [ZMOD N] := by
      have r := (h n (Nat.lt_succ_self n)).symm.trans (h' n (Nat.lt_succ_self n))
      rw [Int.modEq_iff_dvd] at r ⊢
      convert r using 1
      ring
    rw [sum_range_succ]
    convert v.add w using 1
    ring

#print axioms shortcut
#print axioms code_prefix
#print axioms signed
#print axioms real_ends
#print axioms alternating
end Horizon.Alternating
