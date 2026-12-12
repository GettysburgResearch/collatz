import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
Finite forms of the projection and diagonal recovery in DYADIC_SPECTRUM.md.
The translated list can have arbitrary real weights and offsets. Each scalar
identity for F is summed over thresholds in the application.
-/

namespace DyadicSpectrum
open Finset

section Shift
variable {G ι : Type*} [Fintype G] [AddCommGroup G] [Fintype ι]

def energy (F : G → ℝ) (h : G) : ℝ := ∑ x, (F (x+h) - F x)^2

lemma rebase (F : G → ℝ) (a b : G) :
    ∑ x, (F (x+a) - F (x+b))^2 = energy F (a-b) := by
  unfold energy
  apply Fintype.sum_equiv (Equiv.addRight b)
  intro x
  change _ = (F (x + b + (a - b)) - F (x+b))^2
  rw [show x + b + (a - b) = x+a by abel]

lemma polar (F : G → ℝ) (a b h : G) :
    ∑ x, 2 * (F (x+(a+h)) - F (x+a)) * (F (x+(b+h)) - F (x+b)) =
      energy F (a-b+h) + energy F (a-b-h) - 2 * energy F (a-b) := by
  have e :
      energy F (a-b+h) + energy F (a-b-h) - 2 * energy F (a-b) =
      energy F (a+h-b) + energy F (a-(b+h)) -
        energy F (a+h-(b+h)) - energy F (a-b) := by
    rw [show a+h-b = a-b+h by abel, show a-(b+h) = a-b-h by abel,
      show a+h-(b+h) = a-b by abel]
    ring
  rw [e, ← rebase, ← rebase, ← rebase, ← rebase]
  rw [← sum_add_distrib, ← sum_sub_distrib, ← sum_sub_distrib]
  exact sum_congr rfl fun x _ => by ring

theorem projection (F : G → ℝ) (a : ι → G) (w : ι → ℝ) (h : G) :
    2 * ∑ x, (∑ i, w i * (F (x+(a i+h)) - F (x+a i)))^2 =
    ∑ i, ∑ j, w i * w j *
      (energy F (a i-a j+h) + energy F (a i-a j-h) - 2 * energy F (a i-a j)) := by
  let D (x : G) (i : ι) := F (x+(a i+h)) - F (x+a i)
  have eq (x : G) :
      2 * (∑ i, w i * D x i)^2 = ∑ i, ∑ j, w i * w j * (2 * D x i * D x j) := by
    rw [sq, sum_mul]
    simp_rw [mul_sum]
    apply sum_congr rfl
    intro i _
    exact sum_congr rfl fun j _ => by ring
  change 2 * ∑ x, (∑ i, w i * D x i)^2 = _
  rw [mul_sum]
  simp_rw [eq]
  rw [sum_comm]
  refine sum_congr rfl fun i _ => ?_
  rw [sum_comm]
  refine sum_congr rfl fun j _ => ?_
  rw [← mul_sum]
  exact congrArg (fun z => w i * w j * z) (polar F (a i) (a j) h)
end Shift

section Gram

variable {ι : Type*} [Fintype ι]

def gram (V : ℕ → ℕ → ι → ℝ) (k i j : ℕ) : ℝ :=
  ∑ x, V k i x * V k j x

def Averages (V : ℕ → ℕ → ι → ℝ) : Prop :=
  ∀ k i x, 2 * V k i x = V (k+1) i x + V (k+1) (i+1) x

lemma gram_eq {V : ℕ → ℕ → ι → ℝ} (hV : Averages V) (k i j : ℕ) :
    4 * gram V k i j = gram V (k+1) i j + gram V (k+1) i (j+1)
      + gram V (k+1) (i+1) j + gram V (k+1) (i+1) (j+1) := by
  unfold gram
  rw [mul_sum, ← sum_add_distrib, ← sum_add_distrib, ← sum_add_distrib]
  refine sum_congr rfl fun x _ => ?_
  have h := congrArg₂ (fun a b : ℝ => a*b) (hV k i x) (hV k j x)
  linarith

lemma gram_symm (V : ℕ → ℕ → ι → ℝ) (k i j : ℕ) :
    gram V k i j = gram V k j i := by
  exact sum_congr rfl fun x _ => mul_comm _ _

/-- Exact discrete analogue of covariance recovery from squared norms on a
triangular array. Only rows through K and grades up to the row index matter. -/
theorem diagonal_recovery {V W : ℕ → ℕ → ι → ℝ} (K : ℕ)
    (hV : Averages V) (hW : Averages W)
    (hd : ∀ k ≤ K, ∀ i ≤ k, gram V k i i = gram W k i i)
    (k i j : ℕ) (hk : k ≤ K) (hi : i ≤ k) (hj : j ≤ k) :
    gram V k i j = gram W k i j := by
  suffices aux : ∀ d k i j : ℕ, k ≤ K → i ≤ j → j ≤ k → j-i ≤ d →
      gram V k i j = gram W k i j by
    rcases le_total i j with h|h
    · exact aux k k i j hk h hj (by omega)
    · rw [gram_symm V, gram_symm W]
      exact aux k k j i hk h hi (by omega)
  intro d
  induction d with
  | zero =>
    intro k i j hk hi hj h
    obtain rfl : i = j := by omega
    exact hd k hk i hj
  | succ d ih =>
    intro k i j hk hi hj h
    rcases hi.eq_or_lt with e|l
    · subst j
      exact hd k hk i hj
    cases k with
    | zero => omega
    | succ k =>
      cases j with
      | zero => omega
      | succ j =>
        have a := gram_eq hV k i j
        have b := gram_eq hW k i j
        have c := ih k i j (by omega) (by omega) (by omega) (by omega)
        have e := ih (k+1) i j hk (by omega) (by omega) (by omega)
        have f := ih (k+1) (i+1) (j+1) hk (by omega) hj (by omega)
        by_cases eij : i = j
        · subst j
          rw [gram_symm V (k+1) (i+1) i] at a
          rw [gram_symm W (k+1) (i+1) i] at b
          linarith
        · have g := ih (k+1) (i+1) j hk (by omega) (by omega) (by omega)
          linarith
end Gram

#print axioms projection
#print axioms diagonal_recovery

end DyadicSpectrum
