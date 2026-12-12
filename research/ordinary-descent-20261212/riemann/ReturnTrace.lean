import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
Finite word and occupation identities in RETURN_TRACE.md.
All words are stored first physical parity first, with true for odd.
The return condition is an equality over the naturals. It has no
p-adic sufficiency assumption. The final telescope has an arbitrary
potential on integer count differences.
-/

namespace Collatz.ReturnTrace

abbrev Word := List Bool

def T (x : ℕ) := if x % 2 = 1 then (3*x+1)/2 else x/2

def oddCount (x : ℕ) : ℕ → ℕ
  | 0 => 0
  | t+1 => oddCount x t + T^[t] x % 2

def grade : Word → ℕ
  | [] => 0
  | b :: w => grade w + if b then 1 else 0

def B : Word → ℕ
  | [] => 0
  | b :: w => 2 * B w + if b then 3 ^ grade w else 0

def itinerary (x : ℕ) : ℕ → Word
  | 0 => []
  | t+1 => decide (x % 2 = 1) :: itinerary (T x) t

theorem itinerary_length (x t : ℕ) : (itinerary x t).length = t := by
  induction t generalizing x <;> simp_all [itinerary]

theorem count_succ (x t : ℕ) :
    oddCount x (t+1) = oddCount (T x) t + x % 2 := by
  induction t with
  | zero => simp [oddCount]
  | succ t ih =>
    rw [oddCount, ih, oddCount, Function.iterate_succ_apply]
    omega

theorem itinerary_grade (x t : ℕ) : grade (itinerary x t) = oddCount x t := by
  induction t generalizing x with
  | zero => rfl
  | succ t ih =>
    rw [itinerary, grade, ih, count_succ]
    simp only [decide_eq_true_eq]
    split <;> omega

theorem affine_iff (w : Word) (x y : ℕ) :
    2 ^ w.length * y = 3 ^ grade w * x + B w ↔
    itinerary x w.length = w ∧ T^[w.length] x = y := by
  induction w generalizing x y with
  | nil => simp [itinerary, B, grade, eq_comm]
  | cons b w ih =>
    have odd : 3 ^ grade w % 2 = 1 := by
      rw [Nat.pow_mod]
      simp
    have digit : 3 ^ grade w * x % 2 = x % 2 := by
      rw [Nat.mul_mod, odd, one_mul, Nat.mod_mod]
    simp only [List.length_cons, itinerary, List.cons.injEq, and_assoc,
      Function.iterate_succ_apply, ← ih, Nat.pow_succ, grade, B]
    cases b
    · simp only [Bool.false_eq_true, ↓reduceIte, Nat.add_zero, decide_eq_false_iff_not]
      constructor
      · intro h
        have he : 3 ^ grade w * x % 2 = 0 := by
          have h' : 2 * (2 ^ w.length * y) = 3 ^ grade w * x + 2 * B w := by
            rw [← mul_assoc, Nat.mul_comm 2]
            exact h
          omega
        rw [digit] at he
        have ht : x = 2 * T x := by simp [T, he]; omega
        rw [ht] at h
        refine ⟨by omega, ?_⟩
        nlinarith
      · rintro ⟨he,h⟩
        have ht : x = 2 * T x := by simp only [T, ite_eq_right he]; omega
        rw [ht]
        nlinarith
    · simp only [↓reduceIte, Nat.pow_succ, decide_eq_true_eq]
      constructor
      · intro h
        have ho : 3 ^ grade w * x % 2 = 1 := by
          have h' : 2 * (2 ^ w.length * y) =
              3 * (3 ^ grade w * x) + 2 * B w + 3 ^ grade w := by
            rw [← mul_assoc, Nat.mul_comm 2, h]
            ring
          omega
        rw [digit] at ho
        have ht : 3*x+1 = 2 * T x := by simp only [T, ite_eq_left ho]; omega
        refine ⟨ho, ?_⟩
        nlinarith [congrArg (fun v : ℕ ↦ 3 ^ grade w * v) ht]
      · rintro ⟨ho,h⟩
        have ht : 3*x+1 = 2 * T x := by simp only [T, ite_eq_left ho]; omega
        nlinarith [congrArg (fun v : ℕ ↦ 3 ^ grade w * v) ht]

/-- Divisibility by the full shifted denominator, with prescribed
odd part z of the terminal y. -/
theorem return_iff {w : Word} {n s k z : ℕ}
    (hl : w.length = 2*n) (hg : grade w = n)
    (hk : 3^n * k ≤ 2^s * 4^n) :
    B w = (2^s * 4^n - 3^n * k) * z ↔
      itinerary (k*z) (2*n) = w ∧ T^[2*n] (k*z) = 2^s * z := by
  have h := affine_iff w (k*z) (2^s * z)
  rw [hl, hg, pow_mul, show 2^2 = (4:ℕ) by decide] at h
  rw [← h, Nat.sub_mul]
  have hm := Nat.mul_le_mul_right z hk
  rw [show 4^n * (2^s * z) = 2^s * 4^n * z by ring,
      ← mul_assoc (3^n) k z]
  omega

open Finset

/-- Loss marked by a departure date. -/
theorem marked (c U : ℕ → ℚ) (h₀ : U 0 = 1)
    (h : ∀ t, U (t+1) = c t * U t) (N : ℕ) :
    1 - U N = ∑ t ∈ range N, (1 - c t) * U t := by
  induction N with
  | zero => simp [h₀]
  | succ N ih =>
    rw [sum_range_succ, ← ih, h]
    ring

theorem marked_weight (U V c k K : ℚ)
    (hk : k ≠ 0) (hK : K ≠ 0) (hV : V ≠ 0)
    (h : U * V = k/K) : (1-c) * U / k = (1-c) / (K*V) := by
  have h' := (eq_div_iff hK).mp h
  field_simp
  nlinarith [congrArg (fun v : ℚ ↦ (1-c) * v) h']

def centered (x t : ℕ) : ℤ := 2 * (oddCount x t : ℤ) - t

theorem centered_step (x t : ℕ) :
    centered x (t+1) - centered x t =
      if T^[t] x % 2 = 1 then 1 else -1 := by
  simp only [centered, oddCount, Nat.cast_add, Nat.cast_one]
  split <;> omega

theorem centered_telescope (x N : ℕ) (f : ℤ → ℚ) :
    ∑ t ∈ range N,
      (if T^[t] x % 2 = 1 then f (centered x t + 1) - f (centered x t)
       else f (centered x t - 1) - f (centered x t)) =
      f (centered x N) - f 0 := by
  induction N with
  | zero => simp [centered, oddCount]
  | succ N ih =>
    rw [sum_range_succ, ih]
    have h := centered_step x N
    split at * <;> rename_i h'
    · rw [ite_eq_left h', show centered x (N + 1) = centered x N + 1 by omega]
      ring
    · rw [ite_eq_right h', show centered x (N + 1) = centered x N - 1 by omega]
      ring

#print axioms return_iff
#print axioms itinerary_grade
#print axioms marked
#print axioms marked_weight
#print axioms centered_telescope

end Collatz.ReturnTrace
