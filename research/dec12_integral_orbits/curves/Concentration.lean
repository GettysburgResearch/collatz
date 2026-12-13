import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
The logarithmic observation and separated lists in CONCENTRATION.md.
The finite arguments here use real logarithms. The orbit estimates
and the asymptotic recursion in that note are not assumptions in Lean.
-/
namespace IntegralOrbits.Concentration
open Finset Real

/-- Formula (6) for a sequence of changes in inverse scale.
For a shortcut step z, take m = 3^(z mod 2), with
R' = 2 R / m and f − f' = log (2 z' / (m z)). -/
theorem telescope (x R f m : ℕ → ℝ) (n : ℕ)
    (hx : ∀ i ≤ n, 0 < x i) (hR : ∀ i ≤ n, 0 < R i)
    (h0 : R 0 = 1) (hm : ∀ i < n, 0 < m i)
    (scale : ∀ i < n, R (i+1) = 2*R i / m i)
    (obs : ∀ i < n, f i = log (2*x (i+1)/(m i*x i)) + f (i+1)) :
    f 0 = log (R n*x n / x 0) + f n := by
  have h : ∀ i ≤ n, log (R i) + log (x i) + f i = log (x 0) + f 0 := by
    intro i
    induction i with
    | zero => intro _; simp [h0]
    | succ i ih =>
      intro hi
      have hi' : i < n := hi
      have a := (hx i hi'.le).ne'
      have b := (hx (i+1) hi).ne'
      have c := (hm i hi').ne'
      have d := (hR i hi'.le).ne'
      specialize ih hi'.le
      rw [obs i hi', log_div (mul_ne_zero two_ne_zero b) (mul_ne_zero c a),
        log_mul two_ne_zero b, log_mul c a] at ih
      rw [scale i hi', log_div (mul_ne_zero two_ne_zero d) c,
        log_mul two_ne_zero d]
      linarith only [ih]
  have a := (hx 0 (Nat.zero_le _)).ne'
  have b := (hx n le_rfl).ne'
  have c := (hR n le_rfl).ne'
  rw [log_div (mul_ne_zero c b) a, log_mul c b]
  linarith only [h n le_rfl]

/-- The first maximum gives a strict prefix and the opposite
weak inequalities from that maximum to the cut, including ties. -/
theorem cut (D : ℕ → ℝ) (n : ℕ) :
    ∃ t ≤ n, (∀ i < t, D i < D t) ∧
      ∀ i ≤ n-t, D (t+i) ≤ D t := by
  obtain ⟨j,hjm,hj⟩ := exists_max_image (range (n+1)) D
    ⟨0, by simp⟩
  have ex : ∃ t ≤ n, D t = D j := by
    exact ⟨j, Nat.lt_succ_iff.mp (mem_range.mp hjm), rfl⟩
  let t := Nat.find ex
  have ht := Nat.find_spec ex
  refine ⟨t, ht.1, ?_, ?_⟩
  · intro i hi
    have hsmall := Nat.find_min ex hi
    have u : i ≤ n := le_trans hi.le ht.1
    rw [ht.2]
    exact lt_of_le_of_ne (hj i (mem_range.mpr (by omega))) (fun h => hsmall ⟨u,h⟩)
  · intro i hi
    rw [ht.2]
    exact hj _ (mem_range.mpr (by dsimp [t] at *; omega))

/-- A bound for the difference in corrections based on a bounded
additive part. Use u = R_t z in the record case. -/
theorem small_shift (u x B : ℝ) (pos : 0 < x)
    (lo : x ≤ u) (hi : u-x ≤ B) :
    0 ≤ log (u/x) ∧ log (u/x) * x ≤ B := by
  have h : 1 ≤ u/x := (le_div_iff₀ pos).mpr (by simpa using lo)
  have a := (le_div_iff₀ pos).mp (show log (u/x)+1 ≤ u/x by
    linarith only [log_le_sub_one_of_pos (lt_of_lt_of_le zero_lt_one h)])
  constructor
  · exact log_nonneg h
  · linarith only [a,hi]

/-- Inside one octave, a single logarithmic bin of radius B/Z
has at most 4 B + 1 integer inputs at fixed endpoint and grade. -/
theorem bin (s : Finset ℕ) (Z B : ℕ) (u : ℝ)
    (pos : 0 < Z)
    (oct : ∀ x ∈ s, Z ≤ x ∧ x ≤ 2*Z)
    (near : ∀ x ∈ s, |log x-u| * Z ≤ B) :
    s.card ≤ 4*B+1 := by
  by_cases hn : s.Nonempty
  · obtain ⟨a,ha,hmin⟩ := exists_min_image s id hn
    have hz : (0:ℝ) < Z := by exact_mod_cast pos
    have hapos : (0:ℝ) < a := lt_of_lt_of_le hz (by exact_mod_cast (oct a ha).1)
    have sub : s ⊆ Icc a (a+4*B) := by
      intro x hx
      have low : a ≤ x := hmin x hx
      have l : (a : ℝ) ≤ x := by exact_mod_cast low
      have hxp := lt_of_lt_of_le hapos l
      have high : (x:ℝ) ≤ 2*Z := by exact_mod_cast (oct x hx).2
      have hax := (le_div_iff₀ hxp).mp
        (show log ((a:ℝ)/x)+1 ≤ a/x by
          linarith only [log_le_sub_one_of_pos (div_pos hapos hxp)])
      rw [log_div hapos.ne' hxp.ne'] at hax
      have hgap := mul_le_mul_of_nonneg_left high (sub_nonneg.mpr (log_le_log hapos l))
      have ax := (mul_le_mul_of_nonneg_right (le_abs_self (log x-u)) hz.le).trans (near x hx)
      have aa := (mul_le_mul_of_nonneg_right (neg_le_abs (log a-u)) hz.le).trans (near a ha)
      have xbd : (x:ℝ) ≤ a+4*B := by linarith only [hax,hgap,ax,aa]
      exact mem_Icc.mpr ⟨low, by exact_mod_cast xbd⟩
    have h := card_le_card sub
    rw [Nat.card_Icc] at h
    omega
  · simp [not_nonempty_iff_eq_empty.mp hn]

#print axioms telescope
#print axioms cut
#print axioms small_shift
#print axioms bin
end IntegralOrbits.Concentration
