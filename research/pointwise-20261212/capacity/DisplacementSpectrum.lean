import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
Finite statements in DISPLACEMENT_SPECTRUM.md.
The threshold representation works for any finite list of bounded counts.
The convolution estimate is on a finite additive group, so that one may use
a cyclic group with period larger than all binomial supports in question.
-/

namespace DisplacementSpectrum

open Finset

def cut (q i : ℕ) : ℝ := if i < q then 1 else 0

lemma cut_sum {q n : ℕ} (h : q ≤ n) : ∑ i ∈ range n, cut q i = q := by
  induction n with
  | zero => simp [Nat.eq_zero_of_le_zero h]
  | succ n ih =>
    rw [sum_range_succ]
    rcases h.eq_or_lt with e | l
    · subst q
      have w : ∑ i ∈ range n, cut (n+1) i = ∑ _ ∈ range n, (1:ℝ) := by
        exact sum_congr rfl fun i hi => ite_eq_left (by have := mem_range.mp hi; omega)
      rw [w]
      simp [cut]
    · rw [ih (by omega)]
      simp [cut, show ¬ n < q by omega]

theorem count_distance {q r n : ℕ} (hq : q ≤ n) (hr : r ≤ n) :
    |(q:ℝ)-r| = ∑ i ∈ range n, (cut q i - cut r i)^2 := by
  have eq : ∀ i, (cut q i - cut r i)^2 =
      cut q i + cut r i - 2 * cut (min q r) i := by
    intro i
    unfold cut
    simp only [lt_min_iff]
    split_ifs <;> first | omega | ring
  simp_rw [eq]
  rw [sum_sub_distrib, sum_add_distrib, ← mul_sum, cut_sum hq, cut_sum hr,
    cut_sum (le_trans (min_le_left q r) hq)]
  rcases le_total q r with l|l
  · rw [min_eq_left l, abs_of_nonpos (sub_nonpos.mpr (Nat.cast_le.mpr l))]
    ring
  · rw [min_eq_right l, abs_of_nonneg (sub_nonneg.mpr (Nat.cast_le.mpr l))]
    ring

variable {ι : Type*} [Fintype ι]

lemma centered_sq (c x : ι → ℝ) (hc : ∑ i, c i = 0) :
    ∑ i, ∑ j, c i * c j * (x i - x j)^2 = -2 * (∑ i, c i * x i)^2 := by
  have eq : ∀ i j, c i * c j * (x i - x j)^2 =
      c i * (c j * (x j)^2) + (c i * (x i)^2) * c j -
        2 * (c i * x i) * (c j * x j) := by intros; ring
  simp_rw [eq, sum_sub_distrib, sum_add_distrib]
  simp only [← mul_sum, hc, mul_zero, sum_const_zero, add_zero]
  rw [← sum_mul, hc, zero_mul, ← sum_mul, ← mul_sum]
  ring

theorem centered_distance (c : ι → ℝ) (q : ι → ℕ) (n : ℕ)
    (hc : ∑ i, c i = 0) (hq : ∀ i, q i ≤ n) :
    ∑ i, ∑ j, c i * c j * |(q i:ℝ)-q j| =
      -2 * ∑ k ∈ range n, (∑ i, c i * cut (q i) k)^2 := by
  simp_rw [fun i j => count_distance (hq i) (hq j), mul_sum]
  conv_lhs =>
    enter [2, i]
    rw [sum_comm]
  rw [sum_comm]
  apply sum_congr rfl
  intro k _
  exact centered_sq c (fun i => cut (q i) k) hc

variable [AddCommGroup ι]

def conv (f g : ι → ℝ) (i : ι) := ∑ j, f j * g (i-j)

def diff (u : ι) (f : ι → ℝ) (i : ι) := f (i+u) - f i

noncomputable def pair (u : ι) (f : ι → ℝ) (i : ι) := (f (i+u) + 2*f i + f (i-u))/4

lemma diff_right (u : ι) (f g : ι → ℝ) :
    diff u (conv f g) = conv f (diff u g) := by
  funext i
  simp only [diff, conv, mul_sub, sum_sub_distrib]
  congr 1
  apply sum_congr rfl
  intro j _
  rw [add_sub_right_comm]

lemma diff_left (u : ι) (f g : ι → ℝ) :
    diff u (conv f g) = conv (diff u f) g := by
  funext i
  simp only [diff, conv, sub_mul, sum_sub_distrib]
  congr 1
  symm
  apply Fintype.sum_equiv (Equiv.addRight u)
  intro j
  simp

lemma conv_bound (f g : ι → ℝ) :
    ∑ i, |conv f g i| ≤ (∑ j, |f j|) * (∑ k, |g k|) := by
  refine le_trans (sum_le_sum fun i _ => abs_sum_le_sum_abs (fun j => f j * g (i-j)) _) ?_
  simp_rw [abs_mul]
  rw [sum_comm, sum_mul]
  refine le_of_eq (sum_congr rfl ?_)
  intro j _
  rw [← mul_sum]
  congr 1
  exact (Equiv.subRight j).sum_comp (fun k => |g k|)

theorem centered_pair (u : ι) (f g : ι → ℝ) :
    4 * (∑ i, |pair u (conv f g) i - conv f g i|) ≤
      (∑ i, |diff u f i|) * (∑ i, |diff (-u) g i|) := by
  have eq : ∀ i, 4 * |pair u (conv f g) i - conv f g i| =
      |conv (diff u f) (diff (-u) g) i| := by
    intro i
    rw [← diff_left, ← diff_right, ← abs_of_pos (show (0:ℝ) < 4 by norm_num), ← abs_mul]
    rw [← abs_neg (diff u _ i)]
    congr 1
    simp only [pair, diff, add_sub_cancel_right, ← sub_eq_add_neg]
    ring
  rw [mul_sum]
  simp_rw [eq]
  exact conv_bound _ _

#print axioms count_distance
#print axioms centered_distance
#print axioms centered_pair

end DisplacementSpectrum
