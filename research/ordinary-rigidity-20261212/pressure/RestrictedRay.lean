import Ray

/-!
# A sparse slice after exponential truncation and arbitrary further testing

Keep only starts in a middle range which reach a small target at a
central grade and still exceed two after an arbitrary number of steps.
Every avoiding start would force positive mass even on this restricted
finite slice. The analytic input is OrdinaryRay.Arrival.
-/
noncomputable section
namespace RestrictedRay
open OrdinaryRay Finset
open scoped Classical

def selected (F : ℕ → ℕ) (m : ℕ) :=
  (slice m).filter fun x => 2^(m^2/2) ≤ x ∧ x ≤ 2^(99*m^2) ∧
    2 < run (F m) x ∧ ∃ s ≤ 112*m^2, 7*m^2 ≤ s ∧ run s x ≤ m ∧
    2*grade s x ≤ s+m+1 ∧ s ≤ 2*grade s x+m+1

lemma large {x s m : ℕ} (hx : 0 < x) (ha : Avoids x) (hm : 5 ≤ m)
    (hs : 7*m^2 ≤ s) (hg : 2*grade s x ≤ s+m+1) :
    2^(m^2/2) ≤ x := by
  have hh := height s ha
  have hu : 1 ≤ (run s x:ℝ) := by exact_mod_cast (show 1 ≤ run s x from run_pos _ hx)
  have hp : (2:ℝ)^s ≤ x * (10/3:ℝ)^grade s x :=
    le_trans (le_mul_of_one_le_right (by positivity) hu) hh
  have hq := pow_le_pow_left₀ (by positivity) hp 4
  rw [mul_pow,← pow_mul,← pow_mul,Nat.mul_comm (grade s x),pow_mul (10/3:ℝ)] at hq
  have hb : (10/3:ℝ)^4 ≤ 2^7 := by norm_num
  have ht := hq.trans (mul_le_mul_of_nonneg_left
    (pow_le_pow_left₀ (by positivity) hb (grade s x)) (by positivity))
  rw [← pow_mul] at ht
  have h5 : 5*m ≤ m^2 := by nlinarith
  have he : m^2/2*4+7*grade s x ≤ s*4 := by omega
  have h := (pow_le_pow_right₀ (by norm_num : (1:ℝ) ≤ 2) he).trans ht
  rw [pow_add,pow_mul] at h
  have hf := le_of_mul_le_mul_right h (by positivity)
  by_contra! hbad
  have hlt : (x:ℝ) < 2^(m^2/2) := by exact_mod_cast hbad
  exact hf.not_gt (pow_lt_pow_left₀ hlt (by positivity) (by decide))

def ThinAt (F : ℕ → ℕ) : Prop :=
  ∀ c : ℝ, 0 < c → ∀ M : ℕ, ∃ m ≥ M, mass (selected F m) < c

theorem forced (F : ℕ → ℕ) (ha : Arrival) (x : ℕ) (hx : 0 < x) (h : Avoids x) :
    ∃ c : ℝ, 0 < c ∧ ∃ M : ℕ, ∀ m ≥ M, c ≤ mass (selected F m) := by
  obtain ⟨y,hy,h3,havoid⟩ := avoid_unit x hx h
  obtain ⟨c,hc,S,hs⟩ := ha y hy h3
  obtain ⟨K,hK⟩ := grade_growth y hy havoid
  refine ⟨c,hc,S+K+y+5,fun m hm => ?_⟩
  have hmp : 0 < m := by omega
  have hsq : m ≤ m^2 := by nlinarith
  have hlarge := hK (15*m^2) (by omega)
  rw [← mul_assoc, ← mul_assoc] at hlarge
  norm_num at hlarge
  obtain ⟨j,hj,hu,he⟩ := crossing y m hmp (by omega)
  have hm' : 0 < (m:ℝ) := by positivity
  have hpart (l : ℕ) (hl : l ∈ range m) : c/(m:ℝ) ≤ mass (batch m y j l) := by
    obtain ⟨hh,hh',hh₁,hh₂,_⟩ := align (mem_range.mp hl) hj hu he
    rw [div_le_iff₀ hm', mul_comm]
    exact hs m _ _ (by omega) hh hh' hh₁ hh₂
  have hsub : (range m).biUnion (batch m y j) ⊆ selected F m := by
    intro z hz
    obtain ⟨l,hl,hzl⟩ := mem_biUnion.mp hz
    have hsl := batch_subset (by omega : y ≤ m) (mem_range.mp hl) hj hu he hzl
    have hz' := (mem_Icc.mp (mem_filter.mp hsl).1).1
    obtain ⟨hstart,hmatch,_,_⟩ := mem_filter.mp hzl
    have haz : Avoids z := by
      intro i hi
      have hu' : ∀ t : ℕ, run t 1 ≤ 2 := by
        intro t
        induction t with
        | zero => decide
        | succ t ih => rw [run]; unfold step; split <;> omega
      have e : run i y = run (sdate m j l) 1 := by
        rw [← hmatch, ← run_add, Nat.add_comm, run_add,hi]
      have hv := run_pos i hy
      have hw := hu' (sdate m j l)
      have h1 := havoid i
      have h2 := havoid (i+1)
      rw [run] at h2
      unfold step at h2
      split at h2 <;> omega
    have hv := mem_range.mp hl
    obtain ⟨a,b,d,e,_⟩ := align hv hj hu he
    have eq := (mem_filter.mp hzl).2.2.1
    rw [← eq] at d e
    refine mem_filter.mpr ⟨hsl,large hz' haz (by omega) a d,?_,?_,
      sdate m j l,b,a,by rw [hmatch]; omega,d,e⟩
    · have hh : y ≤ 2^m := le_trans (by omega : y ≤ m) Nat.lt_two_pow_self.le
      have hh' : 2*m ≤ m^2 := by nlinarith
      refine (mem_Icc.mp hstart).2.trans ((Nat.mul_le_mul_left _ hh).trans ?_)
      rw [← pow_add]
      exact Nat.pow_le_pow_right (by decide) (by unfold sdate; omega)
    · have h1 := haz (F m)
      have h2 := haz (F m+1)
      have hp := run_pos (F m) hz'
      rw [run] at h2
      unfold step at h2
      split at h2 <;> omega
  calc
    c = ∑ _l ∈ range m, c/(m:ℝ) := by
      rw [sum_const, card_range, nsmul_eq_mul, mul_comm, div_mul_cancel₀ _ hm'.ne']
    _ ≤ ∑ l ∈ range m, mass (batch m y j l) := sum_le_sum hpart
    _ = mass ((range m).biUnion (batch m y j)) := by
      unfold mass
      rw [sum_biUnion (batch_disjoint hj hu)]
    _ ≤ mass (selected F m) := sum_le_sum_of_subset_of_nonneg hsub (fun _ _ _ => by positivity)

theorem convergence_of_thin (F : ℕ → ℕ) (ha : Arrival) (ht : ThinAt F) :
    ∀ x : ℕ, 0 < x → ∃ n : ℕ, run n x = 1 := by
  intro x hx
  by_contra! h
  obtain ⟨c,hc,M,hM⟩ := forced F ha x hx h
  obtain ⟨m,hm,hle⟩ := ht c hc M
  exact hle.not_ge (hM m hm)

end RestrictedRay
#print axioms RestrictedRay.large
#print axioms RestrictedRay.forced
#print axioms RestrictedRay.convergence_of_thin

