import Mathlib.Data.Int.GCD
import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
Finite identities in SHORT_BLOCKS.md. The assumptions on the ranks in
greedy_weight are the dimensions across cuts, written as a sequence p
of prefix count differences. No Diophantine estimates are assumed here.
-/
namespace Collatz.ShortBlocks
open Finset

theorem greedy_weight (n : ℕ) (t l E F p : ℕ → ℤ)
    (hp : p 0 = 0) (hq : p n = 0)
    (rec : ∀ i < n, p (i+1) = p i + E i - F i)
    (cut : ∀ i < n, 1 - F i ≤ p (i+1))
    (pos : ∀ i < n, 0 ≤ p (i+1))
    (len : ∀ i < n, 0 ≤ l i)
    (gap : ∀ i < n, t i + l i ≤ t (i+1)) :
    ∑ i ∈ range n, l i ≤
      ∑ i ∈ range n, F i * (t i + l i) - ∑ i ∈ range n, E i * t i := by
  have step (i : ℕ) (hi : i < n) :
      l i ≤ F i * (t i + l i) - E i * t i
          + (p (i+1)*t (i+1) - p i*t i) := by
    have a := mul_le_mul_of_nonneg_left (gap i hi) (pos i hi)
    have b := mul_le_mul_of_nonneg_right (cut i hi) (len i hi)
    have c := congrArg (fun z => z * t i) (rec i hi)
    nlinarith only [a,b,c]
  have tel : (∑ i ∈ range n, (p (i+1)*t (i+1) - p i*t i)) = 0 := by
    simpa [hp,hq] using sum_range_sub (fun i => p i*t i) n
  have h := Finset.sum_le_sum (s := range n)
    (fun i hi => step i (mem_range.mp hi))
  rw [sum_add_distrib, tel, add_zero, sum_sub_distrib] at h
  exact h

def B (b : ℕ → ℕ) (k : ℕ) := ∑ j ∈ range k, b j

def carry (b : ℕ → ℕ) (e : ℕ → ℤ) : ℕ → ℤ
  | 0 => 0
  | k+1 => 3 * carry b e k + 2^B b k * e k

theorem homogeneous (b : ℕ → ℕ) (y : ℕ → ℤ) (k : ℕ)
    (h : ∀ j < k, 2^b j * y (j+1) = 3*y j) :
    2^B b k * y k = 3^k * y 0 := by
  induction k with
  | zero => simp [B]
  | succ k ih =>
    have e : B b (k+1) = B b k + b k := sum_range_succ _ _
    rw [e, pow_add, mul_assoc, h k (by omega), mul_left_comm,
        ih (fun j hj => h j (by omega)), pow_succ]
    ring

theorem backwards (b : ℕ → ℕ) (e : ℕ → ℤ) (n : ℕ) (h : ℤ)
    (div : (3:ℤ)^n ∣ 2^B b n * h - carry b e n) :
    ∃ y : ℕ → ℤ, y n = h ∧
      ∀ i < n, 2^b i * y (i+1) = 3*y i + e i := by
  induction n generalizing h with
  | zero => exact ⟨fun _ => h, rfl, by simp⟩
  | succ n ih =>
    have d : B b (n+1) = B b n + b n := sum_range_succ _ _
    obtain ⟨w, hw⟩ := div
    rw [d, pow_add, carry, pow_succ] at hw
    have rel : 2^B b n * (2^b n * h - e n) =
        3*(3^n*w + carry b e n) := by linarith only [hw]
    have co : IsCoprime (3:ℤ) (2^B b n) :=
      (show IsCoprime (3:ℤ) 2 from ⟨1,-1, by decide⟩).pow_right
    obtain ⟨v,hv⟩ := co.dvd_of_dvd_mul_left
      (show (3:ℤ) ∣ 2^B b n * (2^b n * h - e n) from ⟨_,rel⟩)
    rw [hv] at rel
    have p : (3:ℤ)^n ∣ 2^B b n * v - carry b e n :=
      ⟨w, by linarith only [rel]⟩
    obtain ⟨y,hy,he⟩ := ih v p
    refine ⟨fun i => if i ≤ n then y i else h, by simp, ?_⟩
    intro i hi
    by_cases g : i=n
    · subst i
      simp only [Nat.not_succ_le_self, ↓reduceIte, le_refl, hy]
      linarith only [hv]
    · simp only [show i+1 ≤ n by omega, show i ≤ n by omega, ↓reduceIte]
      exact he i (by omega)

end Collatz.ShortBlocks

#print axioms Collatz.ShortBlocks.greedy_weight
#print axioms Collatz.ShortBlocks.homogeneous
#print axioms Collatz.ShortBlocks.backwards
