import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

/-!
Finite steps in RANK_SPREAD.md. The cut argument uses only a normalized,
monotone, submodular rank on finite sets. Rank can be the dimension of
the span of the specified linear forms in the written argument.
-/
namespace Collatz.RankSpread
open Finset

/-- Cancellation of the large physical coordinates in adjacent tests. -/
theorem residual {x y b P P' Q Q' R R' : ℤ}
    (step : b * y = 3 * x + 1)
    (h : R = Q * x - P) (h' : R' = Q' * y - P') :
    3 * Q' * R - b * Q * R' = -3 * Q' * P + b * Q * P' - Q * Q' := by
  rw [h,h']
  linarith only [congrArg (fun t => Q * Q' * t) step]

/-- The scalar gluing step with an exact modulus. -/
theorem glue {x y b P P' Q Q' R R' q : ℤ}
    (step : b * y = 3 * x + 1)
    (h : R = Q * x - P) (h' : R' = Q' * y - P')
    (div : q ∣ R) (div' : q ∣ R')
    (small : |-3 * Q' * P + b * Q * P' - Q * Q'| < q) :
    3 * Q' * R = b * Q * R' := by
  apply sub_eq_zero.mp
  have hd : q ∣ 3 * Q' * R - b * Q * R' :=
    dvd_sub (dvd_mul_of_dvd_right div _) (dvd_mul_of_dvd_right div' _)
  rw [← residual step h h'] at small
  by_contra hn
  have hpos : 0 < |3 * Q' * R - b * Q * R'| := abs_pos.mpr hn
  apply (not_le.mpr small) (Int.le_of_dvd hpos ?_)
  rcases le_total 0 (3 * Q' * R - b * Q * R') with hle | hle
  · rwa [abs_of_nonneg hle]
  · rwa [abs_of_nonpos hle, dvd_neg]

/-- The net gain at 2 after the forward basis weights have been removed.
Here q i is the binary cost through the preceding block, c i the overlap
at the cut just before block i, and D i the cost since that block. -/
theorem binary_gain (n : ℕ) (d : ℤ) (r s c q D t : ℕ → ℤ)
    (start : q 0 = 0) (last : c n = 0)
    (clock : ∀ i < n, q (i+1) = q i + D i + t i)
    (rank : ∀ i < n, s i = r i + c i - c (i+1))
    (full : ∀ i < n, d ≤ r i + c i)
    (length : ∀ i < n, 0 ≤ t i) :
    d * (∑ i ∈ range n, t i) + (∑ i ∈ range n, c i * D i) ≤
      ∑ i ∈ range n, (s i * q (i+1) - r i * (q i + D i)) := by
  let f := fun i => c i * q i
  have hsum : (∑ i ∈ range n, (f (i+1) - f i)) = 0 := by
    rw [sum_range_sub]
    simp [f,last,start]
  rw [← sub_zero (d * _ + _), ← hsum, mul_sum, ← sum_add_distrib, ← sum_sub_distrib]
  apply sum_le_sum
  intro i hi
  have hi' := mem_range.mp hi
  have h := mul_le_mul_of_nonneg_right (full i hi') (length i hi')
  unfold f
  rw [rank i hi', clock i hi']
  linarith only [h]

section Submodularity

variable {E : Type} [DecidableEq E]

structure Rank (E : Type) [DecidableEq E] where
  val : Finset E → ℤ
  zero : val ∅ = 0
  mono : ∀ A B, A ⊆ B → val A ≤ val B
  submod : ∀ A B, val (A ∪ B) + val (A ∩ B) ≤ val A + val B

/-- A rank loss on joining two sublists is at most the loss on
joining their ambient lists. -/
theorem overlap (r : Rank E) (A B U V : Finset E)
    (ha : A ⊆ U) (hb : B ⊆ V) :
    r.val A + r.val B - r.val (A ∪ B) ≤ r.val U + r.val V - r.val (U ∪ V) := by
  have h₁ := r.submod U (A ∪ B)
  have h₂ := r.mono A (U ∩ (A ∪ B)) (subset_inter ha subset_union_left)
  have h₃ := r.submod (U ∪ B) V
  have h₄ := r.mono B ((U ∪ B) ∩ V) (subset_inter subset_union_right hb)
  rw [← union_assoc, union_eq_left.mpr ha] at h₁
  rw [union_assoc, union_eq_right.mpr hb] at h₃
  linarith

def pieces (S : ℕ → Finset E) (i : ℕ) : Finset E :=
  (range i).biUnion S

/-- Join a finite list of selected groups. At each cut the full left
and right lists bound the overlap penalty of the partial selection. -/
theorem join_groups (r : Rank E) (n : ℕ) (S U V : ℕ → Finset E)
    (localRank penalty : ℕ → ℤ)
    (hLocal : ∀ i < n, localRank i ≤ r.val (S i))
    (left : ∀ i < n, pieces S i ⊆ U i)
    (right : ∀ i < n, S i ⊆ V i)
    (loss : ∀ i < n, r.val (U i) + r.val (V i) - r.val (U i ∪ V i) ≤ penalty i) :
    (∑ i ∈ range n, (localRank i - penalty i)) ≤ r.val (pieces S n) := by
  induction n with
  | zero => simp [pieces,r.zero]
  | succ n ih =>
    have h := ih (fun i hi => hLocal i (by omega))
      (fun i hi => left i (by omega)) (fun i hi => right i (by omega))
      (fun i hi => loss i (by omega))
    have ht := Nat.lt_succ_self n
    have hO := (overlap r _ _ _ _ (left n ht) (right n ht)).trans (loss n ht)
    have he : pieces S (n+1) = pieces S n ∪ S n := by
      rw [pieces, range_add_one, biUnion_insert, union_comm]
      rfl
    rw [he, sum_range_succ]
    linarith only [hO, hLocal n ht, h]

end Submodularity

/-- A count of basis elements of weight at most t. Integer weights
are enough for a finite list after shifting the origin and rescaling
rational approximations. -/
def below (w t : ℕ) : ℤ := if w ≤ t then 1 else 0

theorem below_sum (w H : ℕ) (hw : w ≤ H) :
    (∑ t ∈ range H, below w t) = (H : ℤ) - w := by
  have hf : (range H).filter (fun x => x < w) = range w := by
    ext x
    simp only [mem_filter, mem_range]
    omega
  have h : (∑ t ∈ range H, below w t) =
      ∑ t ∈ range H, (1 - (if t < w then 1 else 0) : ℤ) := by
    refine sum_congr rfl ?_
    intro t _
    unfold below
    split <;> split <;> omega
  rw [h, sum_sub_distrib, sum_const, sum_boole, hf, card_range, card_range]
  simp

/-- Integration of the cheap rank bound. For each cut j set l j to the
preceding endpoint weight and u j to the larger of that and the new
difference weight. The weight v is the last endpoint error bound. -/
theorem weight_gain (H v : ℕ) (hv : v ≤ H) (d : ℤ)
    (k n : ℕ) (F G l u : ℕ → ℕ) (c : ℕ → ℤ)
    (hF : ∀ i < k, F i ≤ H) (hG : ∀ i < k, G i ≤ H)
    (hl : ∀ i < n, l i ≤ H) (hu : ∀ i < n, u i ≤ H)
    (bound : ∀ t < H,
      (d - 1) * below v t +
      (∑ i ∈ range n, (d - 1 - c i) * (below (l i) t - below (u i) t)) ≤
      (∑ i ∈ range k, below (G i) t) - (∑ i ∈ range k, below (F i) t)) :
    (d - 1) * ((H : ℤ) - v) +
      (∑ i ∈ range n, (d - 1 - c i) * ((u i : ℤ) - l i)) ≤
      (∑ i ∈ range k, (F i : ℤ)) - (∑ i ∈ range k, (G i : ℤ)) := by
  have hs := sum_le_sum (s := range H) (fun t ht => bound t (mem_range.mp ht))
  rw [sum_add_distrib, ← mul_sum, below_sum v H hv, sum_comm, sum_sub_distrib,
    sum_comm (s := range H) (t := range k), sum_comm (s := range H) (t := range k)] at hs
  have he : (∑ i ∈ range n, ∑ t ∈ range H,
      (d-1-c i) * (below (l i) t - below (u i) t)) =
      ∑ i ∈ range n, (d - 1 - c i) * ((u i : ℤ) - l i) := by
    apply sum_congr rfl
    intro i hi
    rw [← mul_sum, sum_sub_distrib, below_sum _ _ (hl i (mem_range.mp hi)),
      below_sum _ _ (hu i (mem_range.mp hi))]
    ring
  have hf : (∑ i ∈ range k, ∑ t ∈ range H, below (F i) t) =
      (∑ _i ∈ range k, (H : ℤ)) - ∑ i ∈ range k, (F i : ℤ) := by
    rw [← sum_sub_distrib]
    exact sum_congr rfl fun i hi => below_sum _ _ (hF i (mem_range.mp hi))
  have hg : (∑ i ∈ range k, ∑ t ∈ range H, below (G i) t) =
      (∑ _i ∈ range k, (H : ℤ)) - ∑ i ∈ range k, (G i : ℤ) := by
    rw [← sum_sub_distrib]
    exact sum_congr rfl fun i hi => below_sum _ _ (hG i (mem_range.mp hi))
  rw [he,hf,hg] at hs
  linarith

#print axioms glue
#print axioms binary_gain
#print axioms join_groups
#print axioms weight_gain

end Collatz.RankSpread
