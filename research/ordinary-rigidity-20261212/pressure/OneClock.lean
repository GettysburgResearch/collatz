import OneAverage

/-!
# One-clock harmonic sign criterion

The main statement is conditional only on two explicitly named inputs.
Tail bounds late signed contributions from high sources, and DensityInput
gives positive lower counting density to a nonempty invariant class.
Neither is declared as an axiom. The sign criterion itself involves only
a finite sum at each n, with a single application count throughout it.
-/
noncomputable section
namespace OneDate
open OrdinaryWindow OrdinaryCharge Finset
open OrdinaryHardy (b Tail Charge Converges)
open scoped Classical

def Test : Prop := ∀ ε : ℝ, 0 < ε → ∀ N : ℕ, ∃ n ≥ N, -ε * n ≤ trace n

lemma bounded_sum (S : Finset ℕ) (f : ℕ → ℕ → ℝ)
    (h : ∀ i ∈ S, ∃ c : ℝ, ∀ t, f i t ≤ c) :
    ∃ c : ℝ, ∀ t, (∑ i ∈ S, f i t) ≤ c := by
  induction S using Finset.induction_on with
  | empty => exact ⟨0, by simp⟩
  | @insert a s ha ih =>
    obtain ⟨u,hu⟩ := h a (mem_insert_self _ _)
    obtain ⟨v,hv⟩ := ih (fun i hi => h i (mem_insert_of_mem hi))
    refine ⟨u+v, fun t => ?_⟩
    rw [sum_insert ha]
    exact add_le_add (hu t) (hv t)

def ids (X : ℕ) := (Icc 1 X).image key

def coeff (X k : ℕ) : ℝ := ∑ x ∈ Icc 1 X, if key x = k then b x else 0

theorem regroup (X : ℕ) (f : ℕ → ℝ) :
    (∑ k ∈ ids X, coeff X k * f k) = ∑ i ∈ Icc 1 X, b i * f (key i) := by
  simp only [coeff,sum_mul,ite_mul,zero_mul]
  rw [sum_comm]
  apply sum_congr rfl
  intro i hi
  have he : key i ∈ ids X := mem_image.mpr ⟨i,hi,rfl⟩
  rw [sum_ite_eq,ite_eq_left he]

lemma keyed (X : ℕ) (f : ℕ → Prop) :
    (∑ k ∈ ids X, if f k then coeff X k else 0) =
      B {i | f (key i)} X := by
  have h := regroup X (fun k => if f k then 1 else 0)
  simpa only [B,total,sig,Set.mem_ofPred_eq,mul_ite,mul_one,mul_zero] using h

lemma amount (X : ℕ) :
    (∑ k ∈ ids X, if k ∈ avoid then coeff X k else 0) = B avoid X := by
  rw [keyed X (fun k => k ∈ avoid)]
  unfold B total sig
  apply sum_congr rfl
  intro i hi
  simp only [Set.mem_ofPred_eq, (key_sign i (mem_Icc.mp hi).1).2]

lemma replace_key (X : ℕ) : ∃ R : ℝ, ∀ t,
    fixed X t - (∑ k ∈ ids X, coeff X k * gain k t) ≤ R := by
  obtain ⟨R,hR⟩ := bounded_sum (Icc 1 X)
    (fun i t => b i * gain i t - b i * gain (key i) t) (by
      intro i _
      obtain ⟨C,h⟩ := representative_error i
      refine ⟨|b i| * C, fun t => ?_⟩
      rw [← mul_sub]
      refine (le_abs_self _).trans ?_
      rw [abs_mul]
      exact mul_le_mul_of_nonneg_left (h t) (abs_nonneg _))
  refine ⟨R, fun t => ?_⟩
  rw [regroup X (fun k => gain k t), fixed, ← sum_sub_distrib]
  exact hR t

lemma each (k : ℕ) (hk : 0 < k) (a : ℝ) :
    ∃ R : ℝ, ∀ t : ℕ,
      a * gain k t + ((if k ∈ avoid then a else 0)/7 + (if a < 0 then a else 0)) * t ≤ R := by
  by_cases ha : a < 0
  · refine ⟨0, fun t => ?_⟩
    rw [ite_eq_left ha]
    have hu := mul_le_mul_of_nonpos_left (abs_le.mp (gain_abs k t)).1 ha.le
    have hj : a * t ≤ 0 := mul_nonpos_of_nonpos_of_nonneg ha.le (Nat.cast_nonneg _)
    split <;> linarith
  rw [ite_eq_right ha]
  have hp := le_of_not_gt ha
  by_cases h : k ∈ avoid
  · rw [ite_eq_left h]
    refine ⟨a * 8 * k / 7, fun t => ?_⟩
    linarith only [mul_le_mul_of_nonneg_left (bad k t hk h) hp]
  · rw [ite_eq_right h]
    obtain ⟨C,hC⟩ := good k h
    refine ⟨a*C, fun t => ?_⟩
    simpa using (mul_le_mul_of_nonneg_left (abs_le.mp (hC t)).2 hp)

def negative (X : ℕ) : Set ℕ := {i | coeff X (key i) < 0}

theorem negative_inv (X : ℕ) : invariant (negative X) := by
  intro i _
  change coeff X (key i) < 0 ↔ coeff X (key (step i)) < 0
  rw [next_key]

theorem finite_upper (X : ℕ) :
    ∃ R : ℝ, ∀ t : ℕ,
       fixed X t + (B avoid X / 7 + B (negative X) X) * t ≤ R := by
  obtain ⟨M,hM⟩ := replace_key X
  obtain ⟨L,hL⟩ := bounded_sum (ids X)
    (fun k t => coeff X k * gain k t +
     ((if k ∈ avoid then coeff X k else 0)/7 +
       (if coeff X k < 0 then coeff X k else 0)) * (t:ℝ)) (by
        intro k hk
        obtain ⟨i,hi,rfl⟩ := mem_image.mp hk
        exact each _ (key_sign i (mem_Icc.mp hi).1).1 _)
  refine ⟨M+L, fun t => ?_⟩
  have h := hL t
  rw [sum_add_distrib, ← sum_mul, sum_add_distrib,
      show (∑ k ∈ ids X, (if k ∈ avoid then coeff X k else 0) / 7) =
            (∑ k ∈ ids X, (if k ∈ avoid then coeff X k else 0)) / 7 by
            simp only [div_eq_mul_inv,sum_mul], amount,
      keyed X (fun k => coeff X k < 0)] at h
  unfold negative
  linarith only [hM t,h]

theorem finite_lower (hc : Converges) (X : ℕ) :
    ∃ R : ℝ, ∀ t, -R ≤ fixed X t := by
  obtain ⟨R,h⟩ := bounded_sum (Icc 1 X) (fun i t => -(b i * gain i t)) (by
    intro i hi
    have he : i ∉ avoid := by
      obtain ⟨n,hn⟩ := hc i (mem_Icc.mp hi).1
      exact fun hm => hm n hn
    obtain ⟨C,hC⟩ := good i he
    refine ⟨|b i| * C, fun t => ?_⟩
    refine (neg_le_abs _).trans ?_
    rw [abs_mul]
    exact mul_le_mul_of_nonneg_left (hC t) (abs_nonneg _))
  refine ⟨R, fun t => ?_⟩
  have ht := h t
  rw [sum_neg_distrib] at ht
  unfold fixed; linarith only [ht]

theorem yes (ta : Tail) (hc : Converges) : Test := by
  intro ε hε N
  obtain ⟨K,hK⟩ := ta (ε/8) (by positivity)
  obtain ⟨R,hR⟩ := approximate (show control K (ε/8) from hK) le_rfl
  obtain ⟨M,hM⟩ := finite_lower hc K
  obtain ⟨m,hm⟩ := exists_nat_gt ((M+R)/(ε/2))
  let t := max N m
  refine ⟨t,le_max_left _ _,?_⟩
  have hj : (M+R)/(ε/2) < (t:ℝ) := hm.trans_le
    (by exact_mod_cast (le_max_right N m))
  have hu := (div_lt_iff₀ (by positivity : 0 < ε/2)).mp hj
  linarith only [hu,hM t,(abs_le.mp (hR t)).1]

set_option maxHeartbeats 800000 in
theorem no (ta : Tail) (ch : Charge) (hc : ¬Converges) : ¬Test := by
  have he : ∃ x ∈ avoid, 0 < x := by
    unfold Converges at hc
    push Not at hc
    obtain ⟨x,hx,ht⟩ := hc
    exact ⟨x,ht,hx⟩
  obtain ⟨d,hd,N,hN⟩ := ch avoid he avoid_inv
  obtain ⟨K,hK⟩ := ta (d/100) (by positivity)
  let X := N+K
  have hX : K ≤ X := by unfold X; omega
  have hc' : control K (d/100) := hK
  have hi := inv_lower ch (by positivity : 0 < d/100) hc' hX (negative X) (negative_inv X)
  have hb : d ≤ B avoid X := hN X (by unfold X; omega)
  obtain ⟨R,hR⟩ := approximate hc' hX
  obtain ⟨M,hM⟩ := finite_upper X
  obtain ⟨m,hm⟩ := exists_nat_gt ((M+R)/(d/40))
  intro h
  obtain ⟨t,ht,hu⟩ := h (d/40) (by positivity) m
  have hj : (M+R)/(d/40) < (t:ℝ) := hm.trans_le (show (m:ℝ) ≤ (t:ℝ) by exact_mod_cast ht)
  have hv := (div_lt_iff₀ (by positivity : 0 < d/40)).mp hj
  have h₁ := mul_le_mul_of_nonneg_right hb (Nat.cast_nonneg t)
  have h₂ := mul_le_mul_of_nonneg_right hi (Nat.cast_nonneg t)
  linarith only [h₁,h₂,hv,hu,hM t,(abs_le.mp (hR t)).2, mul_nonneg hd.le (Nat.cast_nonneg (α := ℝ) t)]

theorem single_date (ta : Tail) (src : DensityInput) : Converges ↔ Test := by
  exact ⟨yes ta,fun h => by_contra (fun hc => no ta (charge ta src) hc h)⟩

end OneDate

#print axioms OneDate.finite_upper
#print axioms OneDate.yes
#print axioms OneDate.no
#print axioms OneDate.single_date

