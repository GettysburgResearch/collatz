import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
# Distinct-branch product transfer

An index can encode both a first gap and an exact clock. Pick any subset
of ordered pairs (in the application, those with different first gaps).
The estimate is uniform over finite truncations. Only the restricted
products require a power moment. No moment above one of the unrestricted
product is assumed.
-/

noncomputable section
namespace SplitTransfer
open Finset

variable {ι ζ : Type*}

def mass (s : Finset ι) (u : ι → ℝ) := ∑ i ∈ s, u i
def dif (s : Finset ι) (u v : ι → ℝ) := ∑ i ∈ s, |u i - v i|
def cross (a : Finset (ι × ι)) (u : ι → ℝ) :=
  ∑ ij ∈ a, u ij.1 * u ij.2
def err (a : Finset (ι × ι)) (u v : ι → ℝ) :=
  ∑ ij ∈ a, |u ij.1 * u ij.2 - v ij.1 * v ij.2|

lemma small (s : Finset ι) (a : Finset (ι × ι)) (ha : a ⊆ s ×ˢ s)
    {u v : ι → ℝ} (hu : ∀ i, 0 ≤ u i) (hv : ∀ i, 0 ≤ v i) :
    err a u v ≤ dif s u v * (mass s u + mass s v) := by
  unfold err
  refine (sum_le_sum_of_subset_of_nonneg ha (fun _ _ _ => abs_nonneg _)).trans ?_
  rw [sum_product]
  refine (sum_le_sum (fun i _ => sum_le_sum (fun j _ =>
    show |u i * u j - v i * v j| ≤ u i * |u j - v j| + |u i - v i| * v j by
      rw [show u i * u j - v i * v j = u i * (u j - v j) + (u i - v i) * v j by ring]
      refine (abs_add_le _ _).trans_eq ?_
      rw [abs_mul, abs_mul (u i - v i), abs_of_nonneg (hu i), abs_of_nonneg (hv j)]))).trans_eq ?_
  unfold mass dif
  simp only [sum_add_distrib, ← mul_sum, ← sum_mul]
  ring

lemma large (a : Finset (ι × ι)) {u v : ι → ℝ}
    (hu : ∀ i, 0 ≤ u i) (hv : ∀ i, 0 ≤ v i) :
    err a u v ≤ cross a u + cross a v := by
  unfold err cross
  rw [← sum_add_distrib]
  apply sum_le_sum
  intro ij _
  refine (abs_sub _ _).trans_eq ?_
  rw [abs_of_nonneg (mul_nonneg (hu _) (hu _)), abs_of_nonneg (mul_nonneg (hv _) (hv _))]

lemma cut {x t ε : ℝ} (hx : 0 ≤ x) (ht : 0 < t) (hp : 0 < ε) :
    x ≤ t + x ^ (1 + ε) / t ^ ε := by
  by_cases h : x ≤ t
  · exact h.trans (le_add_of_nonneg_right (by positivity))
  refine (show x ≤ x ^ (1 + ε) / t ^ ε from ?_).trans (le_add_of_nonneg_left ht.le)
  rw [le_div_iff₀ (by positivity : 0 < t ^ ε),
      Real.rpow_add_of_nonneg hx (by norm_num) hp.le, Real.rpow_one]
  exact mul_le_mul_of_nonneg_left (Real.rpow_le_rpow ht.le (le_of_not_ge h) hp.le) hx

theorem pointwise (s : Finset ι) (a : Finset (ι × ι)) (ha : a ⊆ s ×ˢ s)
    {u v : ι → ℝ} (hu : ∀ i, 0 ≤ u i) (hv : ∀ i, 0 ≤ v i)
    {B t ε : ℝ} (hB : 0 < B) (ht : 0 < t) (hp : 0 < ε) :
    err a u v ≤
    B * dif s u v + (2*t/B) * (mass s u + mass s v) +
      (cross a u ^ (1+ε) + cross a v ^ (1+ε)) / t ^ ε := by
  have hx : 0 ≤ cross a u := sum_nonneg fun _ _ => mul_nonneg (hu _) (hu _)
  have hy : 0 ≤ cross a v := sum_nonneg fun _ _ => mul_nonneg (hv _) (hv _)
  have hm : 0 ≤ mass s u + mass s v :=
    add_nonneg (sum_nonneg fun i _ => hu i) (sum_nonneg fun i _ => hv i)
  have hd : 0 ≤ dif s u v := sum_nonneg fun _ _ => abs_nonneg _
  by_cases h : mass s u + mass s v ≤ B
  · refine (small s a ha hu hv).trans ?_
    refine (mul_le_mul_of_nonneg_left h hd).trans ?_
    rw [mul_comm (dif s u v)]
    exact (le_add_of_nonneg_right (by positivity)).trans (le_add_of_nonneg_right (by positivity))
  have he : 2*t ≤ 2*t/B * (mass s u + mass s v) := by
    refine le_trans ?_ (mul_le_mul_of_nonneg_left (le_of_not_ge h)
        (show 0 ≤ 2*t/B by positivity))
    rw [div_mul_cancel₀ _ hB.ne']
  rw [add_div]
  linarith only [large a hu hv, cut hx ht hp, cut hy ht hp, he, mul_nonneg hB.le hd]

theorem transfer (s : Finset ι) (a : Finset (ι × ι)) (ha : a ⊆ s ×ˢ s)
    (cells : Finset ζ) (w : ζ → ℝ) (hw : ∀ z, 0 ≤ w z)
    {u v : ζ → ι → ℝ} (hu : ∀ z i, 0 ≤ u z i) (hv : ∀ z i, 0 ≤ v z i)
    {B t ε : ℝ} (hB : 0 < B) (ht : 0 < t) (hp : 0 < ε) :
    (∑ z ∈ cells, w z * err a (u z) (v z)) ≤
    B * (∑ z ∈ cells, w z * dif s (u z) (v z)) +
    (2*t/B) * (∑ z ∈ cells, w z * (mass s (u z) + mass s (v z))) +
    (∑ z ∈ cells, w z * (cross a (u z) ^ (1+ε) + cross a (v z) ^ (1+ε))) / t ^ ε := by
  rw [mul_sum, mul_sum, div_eq_mul_inv (∑ z ∈ cells, w z * (cross a (u z) ^ (1+ε) + cross a (v z) ^ (1+ε))), sum_mul, ← sum_add_distrib, ← sum_add_distrib]
  refine sum_le_sum ?_
  intro z _
  refine (mul_le_mul_of_nonneg_left (pointwise s a ha (hu z) (hv z) hB ht hp) (hw z)).trans_eq ?_
  ring

end SplitTransfer
#print axioms SplitTransfer.small
#print axioms SplitTransfer.large
#print axioms SplitTransfer.cut
#print axioms SplitTransfer.pointwise
#print axioms SplitTransfer.transfer

