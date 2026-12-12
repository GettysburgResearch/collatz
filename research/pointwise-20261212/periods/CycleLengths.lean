import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! Counting primitive shortcut periods by their odd-count slopes.
The small-gap inputs are grouped by distinct reduced slopes. The weight
of a slope is the number of distinct multiples occurring on that slope.
No value of the irrationality measure is hard-coded.
-/

namespace Collatz.CycleLengths
open Finset
variable {ι : Type*} [DecidableEq ι]

theorem pack (S : Finset ι) (a w : ι → ℝ) (H : ℝ) (hH : 0 ≤ H)
    (lo : ∀ i ∈ S, 0 ≤ a i) (hi : ∀ i ∈ S, a i + w i ≤ H)
    (step : ∀ i ∈ S, ∀ j ∈ S, i ≠ j → a i ≤ a j → a i + w i ≤ a j) :
    ∑ i ∈ S, w i ≤ H := by
  by_cases h : S.Nonempty
  · obtain ⟨j,hj,hm⟩ := S.exists_max_image a h
    have aux := pack (S.erase j) a w (a j) (lo j hj)
      (fun i hi' => lo i (mem_of_mem_erase hi'))
      (fun i hi' => step i (mem_of_mem_erase hi') j hj (mem_erase.mp hi').1
        (hm i (mem_of_mem_erase hi')))
      (fun i hi' k hk => step i (mem_of_mem_erase hi') k (mem_of_mem_erase hk))
    rw [sum_erase_eq_sub hj] at aux
    linarith [hi j hj]
  · rw [not_nonempty_iff_eq_empty.mp h, sum_empty]
    exact hH
termination_by S.card
decreasing_by exact card_erase_lt_of_mem hj

/-- Total weight in a family with at least two distinct angles. -/
theorem many (S : Finset ι) (u w : ι → ℝ) (C : ℝ) (hC : 0 ≤ C)
    (rangeU : ∀ i ∈ S, 0 ≤ u i ∧ u i ≤ C)
    (big : ∀ i ∈ S, 1 ≤ w i)
    (sep : ∀ i ∈ S, ∀ j ∈ S, i ≠ j → w i * w j ≤ |u i - u j|)
    (h : 1 < S.card) :
    ∑ i ∈ S, w i ≤ 2*C := by
  have gap (i : ι) (hi : i ∈ S) (j : ι) (hj : j ∈ S) (hn : i ≠ j) :
      w i ≤ |u i - u j| :=
    (le_mul_of_one_le_right (by linarith [big i hi]) (big j hj)).trans (sep i hi j hj hn)
  refine pack S u w _ (by positivity) (fun i hi => (rangeU i hi).1) ?_ ?_
  · intro i hi
    obtain ⟨j,hj⟩ := card_pos.mp (show 0 < (S.erase i).card by
      rw [card_erase_of_mem hi]; omega)
    obtain ⟨hn,hj'⟩ := mem_erase.mp hj
    have hw : |u i - u j| ≤ C := by
      exact abs_le.mpr (by constructor <;> linarith [(rangeU i hi).1, (rangeU i hi).2,
        (rangeU j hj').1, (rangeU j hj').2])
    linarith [gap i hi j hj' hn.symm, (rangeU i hi).2]
  · intro i hi j hj hn hu
    have hw := gap i hi j hj hn
    rw [abs_of_nonpos (by linarith : u i - u j ≤ 0)] at hw
    linarith

noncomputable def angle (P h x y : ℝ) := 4 * P * h * (P*y / (h*x + P*y))

theorem angle_range {P h x y : ℝ} (hP : 0 < P) (hh : 0 < h)
    (hx : 0 < x) (hy : 0 < y) :
    0 ≤ angle P h x y ∧ angle P h x y ≤ 4*P*h := by
  unfold angle
  refine ⟨by positivity, mul_le_of_le_one_right (by positivity) ?_⟩
  exact (div_le_one (by positivity)).mpr (le_add_of_nonneg_left (by positivity))

theorem angle_gap {P h x y X Y k l : ℝ} (hP : 0 < P) (hh : 0 < h)
    (hx : 0 < x) (hy : 0 < y) (hX : 0 < X) (hY : 0 < Y)
    (_hk : 1 ≤ k) (hl : 1 ≤ l)
    (h1 : k*x ≤ P) (h2 : k*y ≤ h) (h3 : l*X ≤ P) (h4 : l*Y ≤ h)
    (hdet : 1 ≤ |y*X - Y*x|) :
    k*l ≤ |angle P h x y - angle P h X Y| := by
  have b1 : k*(h*x + P*y) ≤ 2*h*P := by
    linarith only [mul_le_mul_of_nonneg_left h1 hh.le, mul_le_mul_of_nonneg_left h2 hP.le]
  have b2 : l*(h*X + P*Y) ≤ 2*h*P := by
    linarith only [mul_le_mul_of_nonneg_left h3 hh.le, mul_le_mul_of_nonneg_left h4 hP.le]
  have eq : angle P h x y - angle P h X Y =
      ((2*h*P)*(2*h*P))*(y*X - Y*x)/((h*x + P*y)*(h*X + P*Y)) := by
    unfold angle
    field_simp
    ring
  rw [eq, abs_div, abs_mul, abs_of_pos (by positivity : 0 < 2*h*P*(2*h*P)),
      abs_of_pos (by positivity : 0 < (h*x + P*y)*(h*X + P*Y))]
  apply (le_div_iff₀ (by positivity)).mpr
  calc
    _ = k*(h*x + P*y)*(l*(h*X + P*Y)) := by ring
    _ ≤ 2*h*P*(2*h*P) := mul_le_mul b1 b2 (mul_nonneg (by linarith) (by positivity))
      (by positivity)
    _ ≤ _ := le_mul_of_one_le_right (by positivity) hdet

theorem det (p q m n : ℕ) (a : ℝ) (hne : p*n ≠ q*m) :
    1 ≤ |(p*a-m)*q - (q*a-n)*p| := by
  have e : (p*a-m)*q - (q*a-n)*p = ((p*n : ℕ):ℝ) - ((q*m : ℕ):ℝ) := by
    push_cast
    ring
  rw [e]
  rcases lt_or_gt_of_ne hne with h|h
  · have z : ((p*n : ℕ):ℝ) + 1 ≤ ((q*m : ℕ):ℝ) := by exact_mod_cast h
    exact le_trans (by linarith) (neg_le_abs _)
  · have z : ((q*m : ℕ):ℝ) + 1 ≤ ((p*n : ℕ):ℝ) := by exact_mod_cast h
    exact le_trans (by linarith) (le_abs_self _)

/-- Every reduced direction contributes k positive multiples, so its kth
multiple still lies in the closed rectangle. The parameter c may depend on P. -/
theorem alternative (S : Finset ι) (p m : ι → ℕ) (w : ι → ℝ) (a P h c : ℝ)
    (hP : 0 < P) (hh : 0 < h)
    (pos : ∀ i ∈ S, 0 < (p i : ℝ))
    (low : ∀ i ∈ S, 0 < p i * a - m i)
    (big : ∀ i ∈ S, 1 ≤ w i)
    (width : ∀ i ∈ S, w i * p i ≤ P)
    (height : ∀ i ∈ S, w i * (p i * a - m i) ≤ h)
    (diff : ∀ i ∈ S, ∀ j ∈ S, i ≠ j → p i * m j ≠ p j * m i)
    (measure : ∀ i ∈ S, c ≤ (p i : ℝ)^2 * (p i * a - m i)) :
    (∑ i ∈ S, w i) ≤ 8 * P * h ∨ c * (∑ i ∈ S, w i)^3 ≤ P^2 * h := by
  rcases lt_trichotomy S.card 1 with he|he|he
  · left
    rw [card_eq_zero.mp (show S.card = 0 by omega), sum_empty]
    positivity
  · right
    obtain ⟨i,hi⟩ := card_eq_one.mp he
    have hm : i ∈ S := by simp [hi]
    rw [hi, sum_singleton]
    have hw : 0 < w i := by linarith [big i hm]
    calc
      _ ≤ ((p i : ℝ)^2 * (p i * a - m i)) * w i ^ 3 :=
        mul_le_mul_of_nonneg_right (measure i hm) (by positivity)
      _ = (w i * p i)^2 * (w i * (p i * a - m i)) := by ring
      _ ≤ _ := mul_le_mul (pow_le_pow_left₀ (by positivity) (width i hm) 2)
        (height i hm) (mul_nonneg hw.le (low i hm).le) (by positivity)
  · left
    let u (i : ι) := angle P h (p i) (p i * a - m i)
    rw [show 8*P*h = 2*(4*P*h) by ring]
    apply many S u w _ (by positivity) (fun i hi => angle_range hP hh (pos i hi)
      (low i hi)) big _ he
    intro i hi j hj hn
    exact angle_gap hP hh (pos i hi) (low i hi) (pos j hj) (low j hj)
      (big i hi) (big j hj) (width i hi) (height i hi) (width j hj) (height j hj)
      (det _ _ _ _ a (diff i hi j hj hn))

/-- Consecutive rational bounds for any additional cycle slope.
The comparison with the logarithm is external. -/
theorem farey (m q : ℕ) (lo : 6586818670*q < 10439860591*m)
    (hi : 103768467013*m < 65470613321*q) :
    114208327604 ≤ q := by
  omega

/-- A common denominator bound and a total bound on the squared count
yield the claimed square-root majorant for the count above the cutoff. -/
theorem count_bound {N P B : ℝ}
    (area : N*(N-1) ≤ 4 * P * B) {s : ℝ}
    (hs : 0 ≤ s) (hsq : P*B ≤ s^2) : N ≤ 1 + 2*s := by
  by_contra! h
  have h' : (1+2*s)*(2*s) < N*(N-1) := by
    exact mul_lt_mul_of_le_of_lt_of_nonneg_of_pos h.le (by linarith)
      (by positivity) (by linarith)
  nlinarith

/-- Numerical enclosure for the two integrals bounding the reciprocal
sum of the reduced denominators. The variable u bounds sqrt(B/R). -/
theorem numeric {d B u : ℝ}
    (hd : d ≤ 82/(10:ℝ)^24) (hb : B ≤ 12/1000)
    (hsq : u^2 * 200000000000000 ≤ B) :
    1 / (10:ℝ)^10 + d * 200000000000000 + 4*u < 1/20000000 := by
  have h1 : u < 8/(10:ℝ)^9 := by
    by_contra! h
    have hh := pow_le_pow_left₀ (by norm_num) h 2
    linarith
  linarith

#print axioms pack
#print axioms alternative
#print axioms farey
#print axioms count_bound
#print axioms numeric
end Collatz.CycleLengths
