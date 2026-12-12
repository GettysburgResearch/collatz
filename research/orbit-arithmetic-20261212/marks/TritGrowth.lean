import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Sharp product growth at a split with at most two occupied trit lifts.
All real exponents are ordinary real powers. The calculus argument
supplies the sharp exponent (log 3)/(2 log 2).
-/
namespace OrbitTritGrowth

open Real Set Filter
open scoped Topology

private theorem pd {x : ℝ} (hx : 0 < x) (p : ℝ) :
    HasDerivAt (fun t : ℝ => t^p) (p*x^(p-1)) x := by
  have h := ((Real.hasDerivAt_log hx.ne').mul_const p).exp
  rw [show p*x^(p-1) = exp (log x * p) * (x⁻¹*p) by
    rw [rpow_sub_one hx.ne', rpow_def_of_pos hx p]
    field_simp]
  apply h.congr_of_eventuallyEq
  filter_upwards [lt_mem_nhds hx] with t ht
  exact rpow_def_of_pos ht p

/-- Concavity in secant form. -/
theorem secant {p a x b : ℝ} (hp : 0 ≤ p) (hp' : p ≤ 1) (ha : 0 < a)
    (hax : a ≤ x) (hxb : x ≤ b) :
    (b-x)*(x^p-a^p) ≥ (x-a)*(b^p-x^p) := by
  rcases hax.eq_or_lt with h|h
  · rw [h]; simp
  rcases hxb.eq_or_lt with g|g
  · rw [g]; simp
  have hx : 0 < x := ha.trans h
  have hd : ∀ y : ℝ, 0 < y → HasDerivAt (fun t : ℝ => t^p) (p*y^(p-1)) y :=
    fun _ hy => pd hy p
  obtain ⟨c, hc, ec⟩ := exists_hasDerivAt_eq_slope
    (fun t : ℝ => t^p) (fun t => p*t^(p-1)) h
    (fun y hy => (hd y (ha.trans_le hy.1)).continuousAt.continuousWithinAt)
    (fun y hy => hd y (ha.trans hy.1))
  obtain ⟨d, hd', ed⟩ := exists_hasDerivAt_eq_slope
    (fun t : ℝ => t^p) (fun t => p*t^(p-1)) g
    (fun y hy => (hd y (hx.trans_le hy.1)).continuousAt.continuousWithinAt)
    (fun y hy => hd y (hx.trans hy.1))
  have m : p*d^(p-1) ≤ p*c^(p-1) := by
    exact mul_le_mul_of_nonneg_left (rpow_le_rpow_of_nonpos (ha.trans hc.1)
      (hc.2.trans hd'.1).le (by linarith)) hp
  rw [ec, ed] at m
  rw [div_le_div_iff₀ (by linarith) (by linarith)] at m
  linarith

private noncomputable def ratio (p x : ℝ) :=
  ((1+x)^(p+p) - 1 - x^(p+p))/x^p

private theorem rd {x : ℝ} (hx : 0 < x) (p : ℝ) :
    HasDerivAt (ratio p)
      (p * (1 - x^(p+p) - (1-x)*(1+x)^(p+p-1)) / (x^p*x)) x := by
  have hy : 0 < 1+x := by linarith
  have h : HasDerivAt (fun t : ℝ => (1+t)^(p+p))
      ((p+p)*(1+x)^(p+p-1)) x := by
    have h := (pd hy (p+p)).comp x ((hasDerivAt_id' x).const_add 1)
    simpa [Function.comp_def] using h
  have h' := (((h.sub_const 1).sub (pd hx (p+p))).div (pd hx p)
    (show x^p ≠ 0 from (rpow_pos_of_pos hx p).ne'))
  have hn := (rpow_pos_of_pos hx p).ne'
  convert h' using 1
  · rfl
  dsimp
  rw [rpow_sub_one hy.ne', rpow_sub_one hx.ne', rpow_sub_one hx.ne']
  field_simp
  ring

private theorem incr {x p : ℝ} (hx : 0 < x) (h : x ≤ 1)
    (hp : 1/2 ≤ p) (hp' : p ≤ 1) : ratio p x ≤ ratio p 1 := by
  rcases h.eq_or_lt with r|r
  · exact le_of_eq (by rw [r])
  let f' := fun t : ℝ => p*(1-t^(p+p)-(1-t)*(1+t)^(p+p-1))/(t^p*t)
  obtain ⟨t, ht, et⟩ := exists_hasDerivAt_eq_slope (ratio p) f' r
    (fun t ht => (rd (hx.trans_le ht.1) p).continuousAt.continuousWithinAt)
    (fun t ht => rd (hx.trans ht.1) p)
  have ht' := hx.trans ht.1
  have sc := secant (p := p+p-1) (by linarith) (by linarith)
    ht' ht.2.le (show 1 ≤ 1+t by linarith)
  rw [one_rpow, rpow_sub_one ht'.ne'] at sc
  have hg : 0 ≤ 1-t^(p+p)-(1-t)*(1+t)^(p+p-1) := by
    rw [show 1+t-1=t by ring, mul_sub, mul_div_cancel₀ _ ht'.ne'] at sc
    linarith
  have hf : 0 ≤ f' t := div_nonneg (mul_nonneg (by linarith) hg) (by positivity)
  rw [et] at hf
  exact sub_nonneg.mp ((le_div_iff₀ (by linarith)).mp hf |>.trans' (by simp))

/-- The equality cases include x=0 and x=1. -/
theorem diagonal {p x : ℝ} (hp : 1/2 ≤ p) (hp' : p ≤ 1)
    (norm : (2:ℝ)^(p+p) = 3) (hx : 0 ≤ x) (h : x ≤ 1) :
    (1+x)^(p+p) ≤ 1+x^p+x^p*x^p := by
  rcases hx.eq_or_lt with r|r
  · rw [←r, zero_rpow (by linarith : p ≠ 0), add_zero, one_rpow]
    norm_num
  have he := incr r h hp hp'
  unfold ratio at he
  rw [one_rpow, one_rpow, show (1:ℝ)+1=2 by norm_num, norm] at he
  rw [div_le_iff₀ (by positivity), rpow_add r] at he
  linarith


private theorem symmetric {p b : ℝ} (hp : 1/2 ≤ p) (hp' : p ≤ 1)
    (norm : (2:ℝ)^(p+p) = 3) (hb : 0 ≤ b) (le : b ≤ 1/2) :
    1 ≤ (1-b)^p * ((1-b)^p + b^p) + b^p * b^p := by
  have hu : 0 < 1-b := by linarith
  let u := b/(1-b)
  have hu' : u ≤ 1 := (div_le_iff₀ hu).mpr (by linarith)
  have hn : 0 ≤ u := div_nonneg hb hu.le
  have h := mul_le_mul_of_nonneg_left (diagonal hp hp' norm hn hu')
    (show 0 ≤ (1-b)^(p+p) by positivity)
  rw [← mul_rpow hu.le (by linarith), rpow_add hu, show (1-b)*(1+u) = 1 by
      unfold u; field_simp; ring, one_rpow] at h
  have hx : (1-b)^p * u^p = b^p := by
    rw [← mul_rpow hu.le hn, show (1-b)*u = b by unfold u; field_simp]
  rw [← hx]
  linarith

/-- The remaining three child products in the worst collision.
The two smaller-child proportions a,b are ordered in [0,1/2]. -/
theorem normalized {p a b : ℝ} (hp : 1/2 ≤ p) (hp' : p ≤ 1)
    (norm : (2:ℝ)^(p+p) = 3) (ha : 0 ≤ a) (hab : a ≤ b) (le : b ≤ 1/2) :
    1 ≤ (1-a)^p * ((1-b)^p + b^p) + a^p * b^p := by
  have hb := ha.trans hab
  have hu : 0 < 1-b := by linarith
  have pp : 0 < p := by linarith
  have hsym := symmetric hp hp' norm hb le
  have h0 : 1 ≤ (1-b)^p + b^p := by
    linarith [self_le_rpow_of_le_one hu.le (by linarith) hp',
      self_le_rpow_of_le_one hb (by linarith) hp']
  rcases hb.eq_or_lt with h|h
  · rw [show a = 0 by linarith, sub_zero, one_rpow, one_mul, zero_rpow pp.ne']
    simpa only [zero_rpow pp.ne', zero_mul, add_zero] using h0
  have h1 : b*(1-a)^p ≥ (b-a)+a*(1-b)^p := by
    have ss := secant (p := p) pp.le hp' hu (by linarith : 1-b ≤ 1-a)
      (by linarith : 1-a ≤ 1)
    rw [one_rpow] at ss
    linarith
  have h2 : b*a^p ≥ a*b^p := by
    rcases ha.eq_or_lt with j|j
    · rw [← j, zero_rpow pp.ne']; simp
    have m := rpow_le_rpow_of_nonpos j hab (sub_nonpos.mpr hp')
    rw [rpow_sub_one j.ne', rpow_sub_one h.ne', div_le_div_iff₀ h j] at m
    linarith
  apply le_of_mul_le_mul_left _ h
  linarith [mul_le_mul_of_nonneg_right h1 (show 0 ≤ (1-b)^p+b^p by linarith),
    mul_le_mul_of_nonneg_right h2 (show 0 ≤ b^p by positivity),
    mul_le_mul_of_nonneg_left hsym ha, mul_le_mul_of_nonneg_left h0 (sub_nonneg.mpr hab)]

noncomputable def exponent : ℝ := log 3 / (2 * log 2)

theorem exponent_spec : 1/2 ≤ exponent ∧ exponent ≤ 1 ∧
    (2:ℝ)^(exponent+exponent) = 3 := by
  have h : 0 < log 2 := log_pos (by norm_num)
  unfold exponent
  refine ⟨(le_div_iff₀ (by positivity)).mpr ?_, (div_le_iff₀ (by positivity)).mpr ?_, ?_⟩
  · linarith [log_le_log (by norm_num : (0:ℝ)<2) (by norm_num : (2:ℝ)≤3)]
  · have m := log_le_log (by norm_num : (0:ℝ)<3) (by norm_num : (3:ℝ)≤2^2)
    rw [log_pow] at m
    norm_num at m
    linarith
  · rw [rpow_def_of_pos (by norm_num : (0:ℝ) < 2)]
    convert exp_log (by norm_num : (0:ℝ)<3) using 2
    field_simp
    ring


theorem split {a b c d : ℝ} (ha : 0 < a) (hb : 0 ≤ b) (hc : 0 < c) (hd : 0 ≤ d)
    (hcd : d ≤ c) (order : b*c ≤ a*d) :
    ((a+b)*(c+d))^exponent ≤ (a*c)^exponent+(a*d)^exponent+(b*d)^exponent := by
  have h₁ : 0 < a+b := by positivity
  have h₂ : 0 < c+d := by positivity
  have h₃ : b/(a+b) ≤ d/(c+d) := (div_le_div_iff₀ h₁ h₂).mpr (by linarith)
  have h₄ : d/(c+d) ≤ 1/2 := (div_le_iff₀ h₂).mpr (by linarith)
  obtain ⟨hp,hp',hn⟩ := exponent_spec
  have m := normalized hp hp' hn (div_nonneg hb h₁.le) h₃ h₄
  rw [show 1-b/(a+b) = a/(a+b) by field_simp; ring,
    show 1-d/(c+d) = c/(c+d) by field_simp; ring,
    div_rpow ha.le h₁.le, div_rpow hc.le h₂.le,
    div_rpow hd h₂.le, div_rpow hb h₁.le] at m
  have u : 0 < (a+b)^exponent := rpow_pos_of_pos h₁ _
  have v : 0 < (c+d)^exponent := rpow_pos_of_pos h₂ _
  rw [mul_rpow h₁.le h₂.le, mul_rpow ha.le hc.le, mul_rpow ha.le hd, mul_rpow hb hd]
  field_simp at m
  linarith

/--
A counting certificate for the recursion. A leaf has two singletons.
After ordering the children, select the large-large and large-small
products, plus a third product on the other row. The third column
size e is either c or d depending on which trit products collide.
The three chosen product sets have disjoint leading residues.
-/
inductive Count : ℕ → ℕ → ℕ → Prop where
  | leaf : Count 1 1 1
  | empty {a b} (h : a*b = 0) : Count a b 0
  | swap {a b n} (h : Count a b n) : Count b a n
  | node {a b c d e r s t n : ℕ} (ha : 0 < a) (hc : 0 < c)
      (hcd : d ≤ c) (order : b*c ≤ a*d) (he : d ≤ e)
      (hr : Count a c r) (hs : Count a d s) (ht : Count b e t)
      (size : r+s+t ≤ n) : Count (a+b) (c+d) n

theorem growth {a b n : ℕ} (h : Count a b n) :
    ((a:ℝ)*b)^exponent ≤ n := by
  have hp := exponent_spec.1
  have hp' : 0 < exponent := by linarith
  induction h with
  | leaf => simp
  | empty h => rw [← Nat.cast_mul, h, Nat.cast_zero, zero_rpow hp'.ne']
  | swap _ ih => rw [mul_comm]; exact ih
  | @node a b c d e r s t n ha hc hcd order he _ _ _ size ir is it =>
    rw [Nat.cast_add, Nat.cast_add]
    calc
      _ ≤ ((a:ℝ)*c)^exponent + ((a:ℝ)*d)^exponent + ((b:ℝ)*d)^exponent :=
        split (by exact_mod_cast ha) (by positivity) (by exact_mod_cast hc)
          (by positivity) (by exact_mod_cast hcd) (by exact_mod_cast order)
      _ ≤ (r:ℝ)+s+t := add_le_add (add_le_add ir is) ((rpow_le_rpow
        (by positivity) (mul_le_mul_of_nonneg_left (by exact_mod_cast he) (by positivity))
        hp'.le).trans it)
      _ ≤ _ := by exact_mod_cast size

#print axioms normalized
#print axioms exponent_spec
#print axioms growth
end OrbitTritGrowth
