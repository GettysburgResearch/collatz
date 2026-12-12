import Mathlib.Analysis.MeanInequalities
import Mathlib.Analysis.Convex.SpecificFunctions.Pow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-!
# The two finite inequalities of SHARP, section 2

The count sum here is the unpaired sum, before the polynomial loss for
pairing. We prove its q-th power bound with the exact exponential base.
The density estimate works on any normalized finite counting space
and allows arbitrary nonnegative mixing weights.
-/

namespace SyracuseMoment
open Finset

noncomputable def base (θ q : ℝ) : ℝ :=
  (1 - θ) ^ q + 3 ^ (q - 1) * θ ^ q

noncomputable def term (θ q : ℝ) (t r : ℕ) : ℝ :=
  (t.choose r : ℝ) ^ (1 / q) * θ ^ r *
    (1 - θ) ^ (t-r) * ((3 : ℝ) ^ ((q-1)/q)) ^ r

lemma pow_swap {x : ℝ} (h : 0 ≤ x) (q : ℝ) (n : ℕ) :
    (x ^ n) ^ q = (x ^ q) ^ n := by
  rw [← Real.rpow_natCast_mul h, mul_comm, Real.rpow_mul_natCast h]

lemma term_power {θ q : ℝ} (hp : 0 ≤ θ) (hb : θ ≤ 1) (hq : 1 < q) (t r : ℕ) :
    (term θ q t r) ^ q =
    ((3 : ℝ) ^ (q-1) * θ ^ q) ^ r * ((1-θ) ^ q) ^ (t-r) * t.choose r := by
  have hn : q ≠ 0 := by linarith
  have h₁ : 0 ≤ 1-θ := sub_nonneg.mpr hb
  have h₃ : 0 ≤ (3:ℝ) := by norm_num
  unfold term
  rw [Real.mul_rpow (by positivity) (by positivity),
      Real.mul_rpow (by positivity) (by positivity),
      Real.mul_rpow (by positivity) (by positivity),
      one_div, Real.rpow_inv_rpow (Nat.cast_nonneg _) hn, pow_swap hp, pow_swap h₁,
      pow_swap (Real.rpow_nonneg h₃ _), ← Real.rpow_mul h₃,
      div_mul_cancel₀ _ hn, mul_pow]
  ring

theorem binomial_bound {θ q : ℝ} (hp : 0 ≤ θ) (hb : θ ≤ 1) (hq : 1 < q) (t : ℕ) :
    (∑ r ∈ range (t+1), term θ q t r) ^ q ≤
    ((t+1 : ℕ) : ℝ) ^ (q-1) * (base θ q) ^ t := by
  have h₁ := sub_nonneg.mpr hb
  refine (Real.rpow_sum_le_const_mul_sum_rpow_of_nonneg (range (t+1))
      (f := term θ q t) hq.le (by intros; unfold term; positivity)).trans ?_
  rw [card_range, base, add_comm ((1-θ)^q), add_pow]
  simp only [term_power hp hb hq, le_refl]

variable {ι κ : Type*}

theorem interpolate (s : Finset ι) (f : ι → ℝ) {q Z W : ℝ}
    (hq : 1 < q) (hq' : q ≤ 2) (hw : 0 < W)
    (hf : ∀ i ∈ s, 0 ≤ f i) (h1 : ∑ i ∈ s, f i = W)
    (h2 : ∑ i ∈ s, f i ^ 2 ≤ W * Z) :
    (∑ i ∈ s, f i ^ q) ^ (1/q) ≤ W ^ (1/q) * Z ^ ((q-1)/q) := by
  have h0 : 0 < q := by linarith
  have hr : 0 ≤ q-1 := by linarith
  have hm : 0 ≤ ∑ i ∈ s, f i ^ 2 := sum_nonneg (fun _ _ => sq_nonneg _)
  have hz : 0 ≤ Z := nonneg_of_mul_nonneg_right (hm.trans h2) hw
  have hv := (Real.concaveOn_rpow hr (by linarith : q-1 ≤ 1)).le_map_sum
    (t := s) (w := fun i => f i / W) (p := f)
    (fun i hi => div_nonneg (hf i hi) hw.le)
    (by rw [← Finset.sum_div, h1, div_self hw.ne'])
    (fun i hi => hf i hi)
  simp only [smul_eq_mul] at hv
  have hc : (∑ i ∈ s, f i / W * f i) ≤ Z := by
    simp_rw [div_mul_eq_mul_div, ← sq]
    rw [← Finset.sum_div, div_le_iff₀ hw, mul_comm Z]
    exact h2
  have hh : (∑ i ∈ s, f i ^ q) ≤ W * Z ^ (q-1) := by
    rw [mul_comm W, ← div_le_iff₀ hw, Finset.sum_div]
    refine le_trans (le_of_eq ?_) (hv.trans
      (Real.rpow_le_rpow (sum_nonneg fun i hi =>
        mul_nonneg (div_nonneg (hf i hi) hw.le) (hf i hi)) hc hr))
    refine sum_congr rfl ?_
    intro i hi
    have e : f i ^ q = f i ^ ((1:ℝ)+(q-1)) := by congr 1; ring
    rw [e, Real.rpow_add_of_nonneg (hf i hi) (by norm_num) hr, Real.rpow_one,
      div_mul_eq_mul_div]
  refine (Real.rpow_le_rpow (sum_nonneg fun i hi => Real.rpow_nonneg (hf i hi) _)
    hh (by positivity : 0 ≤ 1/q)).trans_eq ?_
  rw [Real.mul_rpow hw.le (by positivity), ← Real.rpow_mul hz,
    show (q-1)*(1/q) = (q-1)/q by ring]


theorem mix (s : Finset ι) (a : Finset κ) (f : κ → ι → ℝ) (π Z : κ → ℝ)
    {q W : ℝ} (hq : 1 < q) (hq' : q ≤ 2) (hw : 0 < W)
    (hπ : ∀ j ∈ a, 0 ≤ π j)
    (hf : ∀ j ∈ a, ∀ i ∈ s, 0 ≤ f j i)
    (h1 : ∀ j ∈ a, ∑ i ∈ s, f j i = W)
    (h2 : ∀ j ∈ a, ∑ i ∈ s, f j i ^ 2 ≤ W * Z j) :
    (∑ i ∈ s, (∑ j ∈ a, π j * f j i) ^ q) ^ (1/q) ≤
    W ^ (1/q) * ∑ j ∈ a, π j * (Z j) ^ ((q-1)/q) := by
  have h0 : 0 < q := by linarith
  classical
  induction a using Finset.induction_on with
  | empty => simp [Real.zero_rpow h0.ne', Real.zero_rpow (show q⁻¹ ≠ 0 by positivity)]
  | @insert j a hn ih =>
    have hj := mem_insert_self j a
    have hjπ := hπ j hj
    have sub : ∀ k ∈ a, k ∈ insert j a := fun _ h => mem_insert_of_mem h
    have hr := ih (fun k h => hπ k (sub k h)) (fun k h => hf k (sub k h))
      (fun k h => h1 k (sub k h)) (fun k h => h2 k (sub k h))
    have hfirst : (∑ i ∈ s, (π j * f j i) ^ q) ^ (1/q) ≤
        W ^ (1/q) * (π j * Z j ^ ((q-1)/q)) := by
      have eq : (∑ i ∈ s, (π j * f j i) ^ q) =
          (π j)^q * ∑ i ∈ s, f j i ^ q := by
        rw [Finset.mul_sum]
        exact sum_congr rfl fun i hi => Real.mul_rpow hjπ (hf j hj i hi)
      rw [eq, Real.mul_rpow (by positivity)
        (sum_nonneg fun i hi => Real.rpow_nonneg (hf j hj i hi) _), ← Real.rpow_mul hjπ,
        show q * (1 / q) = 1 by field_simp, Real.rpow_one, mul_left_comm (W ^ (1/q))]
      exact mul_le_mul_of_nonneg_left
        (interpolate s (f j) hq hq' hw (hf j hj) (h1 j hj) (h2 j hj)) hjπ
    simp only [sum_insert hn]
    rw [mul_add]
    refine (Real.Lp_add_le_of_nonneg s (f := fun i => π j * f j i)
      (g := fun i => ∑ k ∈ a, π k * f k i) hq.le
      (fun i hi => mul_nonneg hjπ (hf j hj i hi))
      (fun i hi => sum_nonneg fun k hk => mul_nonneg (hπ k (sub k hk))
        (hf k (sub k hk) i hi))).trans (add_le_add hfirst hr)

theorem strict_overlap {x y q : ℝ} (hx : 0 < x) (hy : 0 < y) (hq : 1 < q) :
    x ^ q + y ^ q < (x+y) ^ q := by
  have hm : 0 < q-1 := by linarith
  have eq (u : ℝ) (hu : 0 < u) : u ^ q = u * u ^ (q-1) := by
    conv_lhs => rw [show q = (1:ℝ)+(q-1) by ring, Real.rpow_add hu, Real.rpow_one]
  rw [eq _ hx, eq _ hy, eq _ (by positivity : 0 < x+y), add_mul]
  exact add_lt_add
    (mul_lt_mul_of_pos_left (Real.rpow_lt_rpow hx.le (by linarith) hm) hx)
    (mul_lt_mul_of_pos_left (Real.rpow_lt_rpow hy.le (by linarith) hm) hy)

#print axioms binomial_bound
#print axioms interpolate
#print axioms mix
#print axioms strict_overlap

end SyracuseMoment
