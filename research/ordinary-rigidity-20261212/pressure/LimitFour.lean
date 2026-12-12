import Variation
import Mathlib.NumberTheory.Harmonic.EulerMascheroni
import Mathlib.Topology.Algebra.InfiniteSum.Real

/-!
# The actual logarithmic constant for the positive target

Compute the limit of the full seed on multiples of three. Variation
gives convergence of the incoming mass. The missing mass at infinity
then detects every component outside the basin of 1.
-/
noncomputable section
namespace LimitFour
open Filter Topology OrdinaryHardy OrdinaryCharge AtFour Finset
open OneDate (avoid avoid_inv)
open scoped Classical

def nu : ℝ := Real.log 2 - Real.log 3 / 2

lemma harm (n : ℕ) : H Set.univ n = (harmonic n : ℝ) := by
  induction n with
  | zero => simp [H,total]
  | succ n ih =>
    unfold H at *
    rw [more, ih, harmonic_succ]
    simp [wt,one_div]

lemma dilate (k : ℕ) (hk : 0 < k) :
    Tendsto (fun n : ℕ => k*n) atTop atTop :=
  tendsto_atTop_mono (fun n => Nat.le_mul_of_pos_left n hk) tendsto_id

lemma relative (k : ℕ) (hk : 0 < k) :
    Tendsto (fun n : ℕ => H Set.univ (k*n) - H Set.univ n)
      atTop (𝓝 (Real.log k)) := by
  have q := ((Real.tendsto_harmonic_sub_log.comp (dilate k hk)).sub
     Real.tendsto_harmonic_sub_log).add_const (Real.log k)
  rw [sub_self,zero_add] at q
  refine q.congr' ?_
  filter_upwards [eventually_ge_atTop 1] with n hn
  simp only [Function.comp_apply,harm,Nat.cast_mul]
  rw [Real.log_mul (by positivity) (by positivity)]
  ring

theorem seed_limit :
    Tendsto (fun n : ℕ => total b (3*n)) atTop (𝓝 nu) := by
  have q := (relative 2 (by decide)).sub ((relative 3 (by decide)).div_const 2)
  norm_num only [Nat.cast_ofNat] at q
  refine q.congr ?_
  intro n
  have e := flux Set.univ (by simp [invariant]) n
  have hb : B Set.univ (3*n) = total b (3*n) := by simp [B,sig,total]
  rw [hb] at e
  linarith

theorem exists_limit (p : HighSources.Progression) :
    ∃ c : ℝ, Tendsto incoming atTop (𝓝 c) := by
  obtain ⟨K,hK⟩ := FourVariation.variation p
  apply cauchySeq_tendsto_of_complete
  apply cauchySeq_of_summable_dist
  apply summable_of_sum_le (c := K) (fun _ => dist_nonneg)
  intro s
  simpa only [Real.dist_eq,abs_sub_comm] using hK s

/-- The signed series over all positive integers missing 1 converges
in its natural ordering and gives the exact deficit. -/
theorem deficit (p : HighSources.Progression) {c : ℝ}
    (hc : Tendsto incoming atTop (𝓝 c)) :
    Tendsto (B avoid) atTop (𝓝 (nu - c)) := by
  have ht := seed_limit.sub (hc.comp (dilate 3 (by decide)))
  apply Metric.tendsto_nhds.mpr
  intro ε he
  obtain ⟨K,hK⟩ := AtFour.approx (HighSources.tail p) (ε/6) (by positivity)
  filter_upwards [eventually_ge_atTop K] with X hX
  obtain ⟨N,hN⟩ := hK X hX
  obtain ⟨m,hm,h⟩ := ((eventually_ge_atTop N).and
    (Metric.tendsto_nhds.mp ht (ε/2) (by positivity))).exists
  have ha := abs_le.mp (hN (3*m) (by omega))
  simp only [Function.comp_apply, Real.dist_eq] at h
  rw [Real.dist_eq]
  apply abs_lt.mpr
  constructor <;> linarith only [ha,abs_lt.mp h]

theorem exact_value (p : HighSources.Progression)
    {c : ℝ} (hc : Tendsto incoming atTop (𝓝 c)) (h : Converges) : c = nu := by
  have hz : B avoid = fun _ => (0:ℝ) := by
    funext X
    apply sum_eq_zero
    intro x hx
    obtain ⟨n,hn⟩ := h x (mem_Icc.mp hx).1
    exact ite_eq_right (fun hb => hb n hn)
  have e := deficit p hc
  rw [hz] at e
  exact (sub_eq_zero.mp (tendsto_nhds_unique e tendsto_const_nhds)).symm

theorem strict_drop (p : HighSources.Progression) (d : Visits.FloorInput)
    {c : ℝ} (hc : Tendsto incoming atTop (𝓝 c)) (h : ¬ Converges) : c < nu := by
  unfold Converges at h
  push Not at h
  obtain ⟨x,hx,hm⟩ := h
  obtain ⟨δ,hδ,K,hK⟩ :=
    charge (HighSources.tail p) (Visits.density d) avoid ⟨x,hm,hx⟩ avoid_inv
  have e : δ ≤ nu - c :=
    ge_of_tendsto (deficit p hc) (eventually_atTop.2 ⟨K,hK⟩)
  linarith

theorem threshold (p : HighSources.Progression) (d : Visits.FloorInput) :
    ∃ c : ℝ, Tendsto incoming atTop (𝓝 c) ∧ c ≤ nu ∧ (Converges ↔ nu ≤ c) := by
  obtain ⟨c,hc⟩ := exists_limit p
  refine ⟨c,hc,?_⟩
  by_cases h : Converges
  · have e := exact_value p hc h
    exact ⟨e.le,fun _ => e.ge,fun _ => h⟩
  · have e := strict_drop p d hc h
    exact ⟨e.le,fun h' => False.elim (h h'),fun hl => False.elim (e.not_ge hl)⟩

theorem reduction (p : HighSources.Progression) (d : Visits.FloorInput) :
    Converges ↔ Tendsto incoming atTop (𝓝 (Real.log 2 - Real.log 3 / 2)) := by
  obtain ⟨c,hc⟩ := exists_limit p
  constructor
  · intro h
    rwa [← show c = Real.log 2 - Real.log 3 / 2 from exact_value p hc h]
  · intro h
    by_contra hn
    exact (strict_drop p d h hn).false

end LimitFour
#print axioms LimitFour.seed_limit
#print axioms LimitFour.exists_limit
#print axioms LimitFour.deficit
#print axioms LimitFour.exact_value
#print axioms LimitFour.strict_drop
#print axioms LimitFour.threshold
#print axioms LimitFour.reduction
