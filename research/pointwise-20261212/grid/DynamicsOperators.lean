import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
Finite transfer identities in DYNAMICS_OPERATORS.md.

* loss_identity is the finite-state version of (9).
* square_tail checks the two Cauchy estimates underlying (16) at p = 2.
  Z is a finite set of tail sites on a sampled path.  K bounds total
  probability of using one site, summed over targets.  B bounds the
  sum of the auxiliary weights on every such path.

There are no hypotheses about existence of limiting trit densities here.
The infinite-volume limits, packing and probability inputs are separate.
-/

namespace DynamicsOperators
open Finset

section Transfer
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def move (T : ι → ι) (f : ι → ℝ) (y : ι) : ℝ :=
  ∑ x, if T x = y then f x else 0

theorem compose_move (T U : ι → ι) (f : ι → ℝ) (y : ι) :
    move T (move U f) y = move (T ∘ U) f y := by
  unfold move
  have expand (v : ι) : (if T v = y then ∑ x, if U x = v then f x else 0 else 0) =
      ∑ x, if T v = y then if U x = v then f x else 0 else 0 := by
    by_cases h : T v = y <;> simp [h]
  simp_rw [expand]
  rw [sum_comm]
  refine sum_congr rfl fun x _ => ?_
  have h (v : ι) : (if T v = y then if U x = v then f x else 0 else 0) =
      if U x = v then if T v = y then f x else 0 else 0 := by
    split <;> split <;> simp_all
  simp_rw [h]
  simp [sum_ite_eq]

theorem move_sum (T : ι → ι) (f : ℕ → ι → ℝ) (n : ℕ) (y : ι) :
    move T (fun z => ∑ j ∈ range n, f j z) y =
      ∑ j ∈ range n, move T (f j) y := by
  unfold move
  rw [sum_comm (s := range n)]
  refine sum_congr rfl fun x _ => ?_
  by_cases h : T x = y <;> simp [h]

theorem loss_identity (T : ι → ι) (c : ι → ℝ) (R F : ℕ → ι → ℝ)
    (h₀ : R 0 = F 0)
    (hR : ∀ n, R (n+1) = move T (R n))
    (hF : ∀ n, F (n+1) = move T (fun z => c z * F n z))
    (n : ℕ) (y : ι) :
    R n y - F n y =
      ∑ i ∈ range n, move (T^[i+1]) (fun z => (1-c z) * F (n-1-i) z) y := by
  induction n generalizing y with
  | zero => simp [h₀]
  | succ n ih =>
    have part : R (n+1) y - F (n+1) y =
        move T (fun z => R n z - F n z) y +
        move T (fun z => (1-c z) * F n z) y := by
      rw [hR, hF]
      unfold move
      rw [← sum_sub_distrib, ← sum_add_distrib]
      refine sum_congr rfl fun x _ => ?_
      by_cases h : T x = y <;> simp [h]
      ring
    rw [part, sum_range_succ']
    simp_rw [ih]
    rw [move_sum]
    congr 1
    · refine sum_congr rfl fun j hj => ?_
      rw [compose_move, show n+1-1-(j+1) = n-1-j by omega]
      rw [Function.iterate_succ' T (j+1)]

end Transfer

section Tail
variable {Y W X : Type*} [DecidableEq X]

omit [DecidableEq X] in
theorem one_path (s : Finset X) (a d : X → ℝ) {B : ℝ}
    (ha : ∀ z ∈ s, 0 < a z) (hB : ∑ z ∈ s, a z ≤ B) :
    (∑ z ∈ s, d z) ^ 2 ≤ B * ∑ z ∈ s, d z ^ 2 / a z := by
  have hn (z) (hz : z ∈ s) : 0 ≤ d z ^ 2 / a z :=
    div_nonneg (sq_nonneg _) (ha z hz).le
  have ht (z) (hz : z ∈ s) : d z ^ 2 ≤ a z * (d z ^ 2 / a z) := by
    rw [mul_div_cancel₀ _ (ha z hz).ne']
  exact (sum_sq_le_sum_mul_sum_of_sq_le_mul s (fun z hz => (ha z hz).le) hn ht).trans
    (mul_le_mul_of_nonneg_right hB (sum_nonneg hn))

theorem average_square (s : Finset W) (p g : W → ℝ)
    (hp : ∀ w ∈ s, 0 ≤ p w) (hm : ∑ w ∈ s, p w = 1) :
    (∑ w ∈ s, p w * g w) ^ 2 ≤ ∑ w ∈ s, p w * (g w)^2 := by
  have hn (w) (hw : w ∈ s) : 0 ≤ p w * g w ^ 2 := mul_nonneg (hp w hw) (sq_nonneg _)
  have ht (w) (_ : w ∈ s) : (p w * g w)^2 ≤ p w * (p w * g w ^ 2) := by
    apply le_of_eq
    ring
  have h := sum_sq_le_sum_mul_sum_of_sq_le_mul s hp hn ht
  rwa [hm, one_mul] at h

theorem square_tail (t : Finset Y) (s : Finset X) (paths : Y → Finset W)
    (Z : Y → W → Finset X) (p : Y → W → ℝ) (a d : X → ℝ) {B K : ℝ}
    (ha : ∀ z ∈ s, 0 < a z) (hB : 0 ≤ B)
    (hp : ∀ y ∈ t, ∀ w ∈ paths y, 0 ≤ p y w)
    (hm : ∀ y ∈ t, ∑ w ∈ paths y, p y w = 1)
    (hs : ∀ y ∈ t, ∀ w ∈ paths y, Z y w ⊆ s)
    (hZ : ∀ y ∈ t, ∀ w ∈ paths y, ∑ z ∈ Z y w, a z ≤ B)
    (hK : ∀ z ∈ s,
      ∑ y ∈ t, ∑ w ∈ paths y, (if z ∈ Z y w then p y w else 0) ≤ K) :
    (∑ y ∈ t, (∑ w ∈ paths y, p y w * ∑ z ∈ Z y w, d z)^2)
      ≤ B * K * ∑ z ∈ s, d z ^ 2 / a z := by
  let cost (z : X) := d z ^ 2 / a z
  let mass (y : Y) (z : X) :=
    ∑ w ∈ paths y, if z ∈ Z y w then p y w else 0
  have localBound (y) (hy : y ∈ t) :
      (∑ w ∈ paths y, p y w * ∑ z ∈ Z y w, d z)^2 ≤
        B * ∑ z ∈ s, mass y z * cost z := by
    refine (average_square (paths y) (p y) (fun w => ∑ z ∈ Z y w, d z)
      (hp y hy) (hm y hy)).trans ?_
    simp only [mass, sum_mul]
    rw [sum_comm (s := s), mul_sum]
    refine sum_le_sum fun w hw => ?_
    refine (mul_le_mul_of_nonneg_left
      (one_path (Z y w) a d (fun z hz => ha z (hs y hy w hw hz)) (hZ y hy w hw))
      (hp y hy w hw)).trans ?_
    have hc : (∑ z ∈ s, (if z ∈ Z y w then p y w else 0) * cost z) =
        p y w * ∑ z ∈ Z y w, cost z := by
      simp only [ite_mul, zero_mul, sum_ite_mem, inter_eq_right.mpr (hs y hy w hw), mul_sum]
    rw [hc]
    change p y w * (B * ∑ z ∈ Z y w, cost z) ≤ B * (p y w * ∑ z ∈ Z y w, cost z)
    exact le_of_eq (by ring)
  refine (sum_le_sum localBound).trans ?_
  rw [← mul_sum, sum_comm, mul_assoc]
  refine mul_le_mul_of_nonneg_left ?_ hB
  rw [mul_sum]
  refine sum_le_sum fun z hz => ?_
  rw [← sum_mul]
  exact mul_le_mul_of_nonneg_right (hK z hz) (div_nonneg (sq_nonneg _) (ha z hz).le)

end Tail

#print axioms loss_identity
#print axioms square_tail

end DynamicsOperators
