import Mathlib.Basic.Real.Basic

/-!
A weighted interval estimate for the ternary charge argument.
This file concerns the binary cover, independently of the dynamics or certificate.
-/
namespace BinaryChargeCover

/-- `C m` is the cost of a block covering `2^m` full periods. -/
def cost (C : ℕ → ℝ) (L n : ℕ) : ℝ :=
  ((List.range L).map (fun m ↦ ((n / 2^m % 2 : ℕ) : ℝ) * C m)).sum

lemma cost_succ (C : ℕ → ℝ) (L n : ℕ) :
    cost C (L+1) n =
      ((n % 2 : ℕ) : ℝ) * C 0 + cost (fun m ↦ C (m+1)) L (n/2) := by
  simp only [cost, List.range_succ_eq_map, List.map_cons, List.map_map,
    List.sum_cons, Function.comp_def, pow_zero, Nat.div_one,
    Nat.div_div_eq_div_mul, pow_succ', Nat.succ_eq_add_one]

/-- The estimate for a whole number of periods. No origin is fixed for the blocks. -/
lemma full (mass : ℕ → ℕ → ℝ)
    (empty : ∀ s, mass s 0 = 0)
    (split : ∀ s i j, mass s (i+j) = mass s i + mass (s+i) j)
    (L M s n : ℕ) (C : ℕ → ℝ)
    (block : ∀ m < L, ∀ a, mass a (M * 2^m) ≤ C m)
    (hn : n < 2^L) :
    mass s (M*n) ≤ cost C L n := by
  induction L generalizing M s n C with
  | zero =>
      have nz : n = 0 := by simpa using hn
      simp [cost, nz, empty]
  | succ L ih =>
      have hn' : n/2 < 2^L := by
        rw [Nat.div_lt_iff_lt_mul (by decide : 0 < 2)]
        simpa [pow_succ] using hn
      have shift : ∀ m < L, ∀ a, mass a (M*2 * 2^m) ≤ C (m+1) := by
        intro m hm a
        simpa [pow_succ', Nat.mul_assoc] using block (m+1) (by omega) a
      have digit : mass s (M*(n%2)) ≤ ((n%2 : ℕ) : ℝ) * C 0 := by
        rcases Nat.mod_two_eq_zero_or_one n with hz | hz
        · simp [hz, empty]
        · simpa [hz] using (show mass s (M*2^0) ≤ C 0 from block 0 (by omega) s)
      have hrep : M*n = M*(n%2) + M*2*(n/2) := by
        rw [Nat.mul_assoc M 2, ← Nat.mul_add, Nat.mod_add_div]
      rw [hrep,split,cost_succ]
      exact add_le_add digit (ih (M*2) (s+M*(n%2)) (n/2) (fun m ↦ C (m+1)) shift hn')

/-- A remainder of length strictly below `M` costs at most `R`.
The full block prices have coefficients equal to the individual binary digits
of the quotient, with no separate endpoint terms at those scales. -/
theorem cover (mass : ℕ → ℕ → ℝ)
    (empty : ∀ s, mass s 0 = 0)
    (split : ∀ s i j, mass s (i+j) = mass s i + mass (s+i) j)
    (L M s w : ℕ) (C : ℕ → ℝ) (R : ℝ)
    (block : ∀ m < L, ∀ a, mass a (M * 2^m) ≤ C m)
    (remainder : ∀ a r, r < M → mass a r ≤ R)
    (hM : 0 < M) (hw : w / M < 2^L) :
    mass s w ≤ cost C L (w/M) + R := by
  calc
    mass s w = mass s (M*(w/M)) + mass (s+M*(w/M)) (w%M) := by
      rw [← split, Nat.div_add_mod]
    _ ≤ _ := add_le_add (full mass empty split L M s (w/M) C block hw)
      (remainder _ _ (Nat.mod_lt _ hM))

/-- Identify the stretches on which a digit contributes in the layer integral. -/
theorem digit_one (w M m : ℕ) (hM : 0 < M) :
    w/M/2^m % 2 = 1 ↔
      ∃ j : ℕ, (2*j+1)*(M*2^m) ≤ w ∧ w < (2*j+2)*(M*2^m) := by
  rw [Nat.div_div_eq_div_mul]
  have hp : 0 < M * 2^m := Nat.mul_pos hM (Nat.pow_pos (by decide))
  constructor
  · intro h
    refine ⟨(w/(M*2^m))/2, ?_, ?_⟩
    · rw [← Nat.le_div_iff_mul_le hp]
      omega
    · rw [← Nat.div_lt_iff_lt_mul hp]
      omega
  · rintro ⟨j, hl, hu⟩
    rw [← Nat.le_div_iff_mul_le hp] at hl
    rw [← Nat.div_lt_iff_lt_mul hp] at hu
    omega

end BinaryChargeCover

#print axioms BinaryChargeCover.cover
#print axioms BinaryChargeCover.digit_one
