import LimitFour

/-!
# From an invariant signed flux to logarithmic density

A record argument replaces integration. If twice the value at 2n is
strictly below the sum at n and 3n by a fixed amount, successive
records must gain an increasing amount in a single octave. Bounded
octave increments rule that out. Apply this on either side of the
predicted density. No visiting hypothesis enters this file.
-/

noncomputable section
namespace LogDensity
open OrdinaryCharge LimitFour Filter Topology Finset
open OneDate (avoid avoid_inv)
open AtFour (incoming)

lemma peak (f : ℕ → ℝ) (k : ℕ) :
    ∃ x ≤ k, ∀ i ≤ k, f i ≤ f x := by
  obtain ⟨x,hx,h⟩ := exists_max_image (range (k+1)) f (by simp)
  simp only [mem_range, Nat.lt_succ_iff] at hx h
  exact ⟨x,hx,h⟩

theorem ceiling (f : ℕ → ℝ) (M δ : ℝ) (hd : 0 < δ)
    (hm : ∀ x y : ℕ, 0 < x → x ≤ y → y ≤ 2*x → f y - f x ≤ M)
    (hi : ∀ᶠ n : ℕ in atTop, f n - f (n+1) ≤ δ)
    (hg : ∀ᶠ n : ℕ in atTop, 2*f (2*n) + 3*δ ≤ f n + f (3*n)) :
    ∃ K, ∀ n, f n ≤ K := by
  obtain ⟨N,hN⟩ := eventually_atTop.mp (hi.and hg)
  obtain ⟨z,_,hz⟩ := peak f (2*N+4)
  refine ⟨f z,?_⟩
  by_contra! h
  obtain ⟨r,hr⟩ := h
  have grow (k : ℕ) : ∃ x : ℕ, 2*N+4 < x ∧ (∀ i ≤ x, f i ≤ f x) ∧
      ∀ i : ℕ, 2*i ≤ x+1 → f i + k*δ ≤ f x := by
    induction k with
    | zero =>
      obtain ⟨x,_,hx⟩ := peak f r
      have hl : 2*N+4 < x := by
        by_contra! hh
        exact hr.not_ge ((hx r le_rfl).trans (hz x hh))
      refine ⟨x,hl,fun i hi => hx i (by omega),fun i hi => ?_⟩
      simpa using hx i (by omega)
    | succ k ih =>
      obtain ⟨x,hx,hrec,hk⟩ := ih
      let n := (x+1)/2
      have hl : x ≤ 2*n ∧ 2*n ≤ x+1 ∧ N ≤ n ∧ 3*n ≤ 2*x := by unfold n; omega
      have hnear : f x - f (2*n) ≤ δ := by
        rcases (show 2*n = x ∨ 2*n = x+1 by omega) with he|he
        · rw [he,sub_self]; exact hd.le
        · rw [he]; exact (hN x (by omega)).1
      obtain ⟨y,hy,hy'⟩ := peak f (3*n)
      have hstep : f x + ((k:ℝ)+1)*δ ≤ f y := by
        linarith only [hnear,(hN n hl.2.2.1).2,hk n hl.2.1,hy' (3*n) le_rfl]
      have hxy : x < y := by
        by_contra! hh
        exact (not_lt_of_ge (hrec y hh)) (lt_of_lt_of_le
          (lt_add_of_pos_right _ (by positivity)) hstep)
      refine ⟨y,by omega,fun i hi => hy' i (by omega),fun i hi => ?_⟩
      push_cast
      exact le_trans (add_le_add_left (hrec i (by omega)) _) hstep
  obtain ⟨k,hk⟩ := exists_nat_gt (M/δ)
  obtain ⟨x,hx,_,h'⟩ := grow k
  let i := (x+1)/2
  have hv : 0 < i ∧ i ≤ x ∧ x ≤ 2*i ∧ 2*i ≤ x+1 := by unfold i; omega
  linarith only [(div_lt_iff₀ hd).mp hk,h' i hv.2.2.2,hm i x hv.1 hv.2.1 hv.2.2.1]

def mix (C : Set ℕ) (u v : ℝ) (n : ℕ) := u*H C n + v*H Set.univ n

lemma small (C : Set ℕ) :
    Tendsto (fun n => H C n - H C (n+1)) atTop (𝓝 0) := by
  have h := (tendsto_atTop_add_const_right atTop 1
    (tendsto_natCast_atTop_atTop (R := ℝ))).const_div_atTop 1
  refine squeeze_zero_norm (fun n => ?_) h
  unfold H
  rw [more,sub_add_cancel_left, norm_neg,Real.norm_eq_abs]
  unfold wt
  split
  · push_cast; exact le_of_eq (abs_of_nonneg (by positivity))
  · rw [abs_zero]; positivity

lemma height (C : Set ℕ) (u v : ℝ) {x y : ℕ} (hx : 0 < x) (hl : x ≤ y) (hr : y ≤ 2*x) :
    mix C u v y - mix C u v x ≤ |u|+|v| := by
  have aux (D : Set ℕ) (a : ℝ) : a*(H D y-H D x) ≤ |a| := by
    refine (mul_le_mul_of_nonneg_right (le_abs_self a)
      (sub_nonneg.mpr (hmono D hl))).trans ?_
    have hs := span_le D x hx
    unfold span at hs
    exact mul_le_of_le_one_right (abs_nonneg a) (by linarith only [hs,hmono D hr])
  unfold mix
  linarith only [aux C u,aux Set.univ v]

lemma force (C : Set ℕ) (hc : invariant C) {w : ℝ}
    (hw : Tendsto (B C) atTop (𝓝 w)) (u v : ℝ) (hs : u*w + v*nu < 0) :
    ∃ K, ∀ n, mix C u v n ≤ K := by
  let δ := -(u*w+v*nu)/2
  have hd : 0 < δ := by unfold δ; linarith
  apply ceiling _ (|u|+|v|) δ hd (fun _ _ => height C u v)
  · have h := ((small C).const_mul u).add ((small Set.univ).const_mul v)
    simp only [mul_zero,add_zero] at h
    filter_upwards [(tendsto_order.mp h).2 δ hd] with n hn
    unfold mix
    linarith
  · have h := ((hw.comp (dilate 3 (by decide))).const_mul u).add (seed_limit.const_mul v)
    have he : u*w+v*nu < -3*δ/2 := by unfold δ; linarith
    filter_upwards [(tendsto_order.mp h).2 _ he] with n hn
    have hf := flux Set.univ (by simp [invariant]) n
    have hb : B Set.univ (3*n) = total OrdinaryHardy.b (3*n) := by simp [B,sig,total]
    rw [hb] at hf
    simp only [Function.comp_apply] at hn
    unfold mix
    linarith only [hn,congrArg (fun x : ℝ => u*x) (flux C hc n),
      congrArg (fun x : ℝ => v*x) hf]

theorem nu_pos : 0 < nu := by
  have h := Real.log_lt_log (by norm_num : (0:ℝ)<3) (by norm_num : (3:ℝ)<2^2)
  rw [Real.log_pow] at h
  unfold nu
  norm_num at h
  linarith

lemma unbounded : Tendsto (H Set.univ) atTop atTop := by
  have h := (Real.tendsto_log_atTop.comp (tendsto_natCast_atTop_atTop (R := ℝ))).atTop_add
    Real.tendsto_harmonic_sub_log
  refine h.congr ?_
  intro n
  simp [harm]

theorem density (C : Set ℕ) (hc : invariant C) {w : ℝ}
    (hw : Tendsto (B C) atTop (𝓝 w)) :
    Tendsto (fun n => H C n / H Set.univ n) atTop (𝓝 (w/nu)) := by
  apply tendsto_order.mpr
  constructor
  · intro a ha
    obtain ⟨b,hab,hb⟩ := exists_between ha
    obtain ⟨K,hK⟩ := force C hc hw (-1) b (by linarith only [(lt_div_iff₀ nu_pos).mp hb])
    filter_upwards [unbounded.eventually (eventually_gt_atTop (K/(b-a))),
      unbounded.eventually (eventually_gt_atTop 0)] with n hn hp
    apply (lt_div_iff₀ hp).mpr
    have he := hK n
    unfold mix at he
    linarith only [he,(div_lt_iff₀ (sub_pos.mpr hab)).mp hn]
  · intro a ha
    obtain ⟨b,hb,hba⟩ := exists_between ha
    obtain ⟨K,hK⟩ := force C hc hw 1 (-b) (by linarith only [(div_lt_iff₀ nu_pos).mp hb])
    filter_upwards [unbounded.eventually (eventually_gt_atTop (K/(a-b))),
      unbounded.eventually (eventually_gt_atTop 0)] with n hn hp
    apply (div_lt_iff₀ hp).mpr
    have he := hK n
    unfold mix at he
    linarith only [he,(div_lt_iff₀ (sub_pos.mpr hba)).mp hn]

theorem missing (p : HighSources.Progression) {c : ℝ}
    (hc : Tendsto incoming atTop (𝓝 c)) :
    Tendsto (fun n => H avoid n / H Set.univ n) atTop (𝓝 ((nu-c)/nu)) :=
  density avoid avoid_inv (deficit p hc)

theorem basin (p : HighSources.Progression) {c : ℝ}
    (hc : Tendsto incoming atTop (𝓝 c)) :
    Tendsto (fun n => H (avoidᶜ) n / H Set.univ n) atTop (𝓝 (c/nu)) := by
  have ht := tendsto_const_nhds (x := (1:ℝ)) |>.sub (missing p hc)
  rw [show 1 - (nu-c)/nu = c/nu by have hz := nu_pos.ne'; field_simp; ring] at ht
  refine ht.congr' ?_
  filter_upwards [unbounded.eventually (eventually_gt_atTop 0)] with n hn
  have e : H Set.univ n = H avoid n + H (avoidᶜ) n := by
    unfold H total
    rw [← sum_add_distrib]
    apply sum_congr rfl
    intro x _
    by_cases hh : x ∈ avoid <;> simp [wt, hh]
  have h : H (avoidᶜ) n = H Set.univ n - H avoid n := by linarith
  rw [h,sub_div,div_self hn.ne']

end LogDensity

#print axioms LogDensity.ceiling
#print axioms LogDensity.force
#print axioms LogDensity.density
#print axioms LogDensity.missing
#print axioms LogDensity.basin
