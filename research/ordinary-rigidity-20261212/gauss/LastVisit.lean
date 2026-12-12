import RestrictedRay

/-!
# A finite test of the next n parity bits after the square slice

On dates 0 through n at which the next n partial scores are strictly
positive, the attained scores are strictly increasing. This proves
the sum bound used in MARK. For an avoiding start we construct all
the required last passages and prove their compatibility with the
central first-arrival hypothesis from Ray.
-/
noncomputable section
namespace LastVisit
open OrdinaryRay Finset
open scoped Classical

def score (t y : ℕ) : ℤ := 2 * (grade t y : ℤ) - t

def mark (n z : ℕ) : Prop := ∀ i : ℕ, 0 < i → i ≤ n → 0 < score i z

def markedDates (n y : ℕ) :=
  (range (n+1)).filter fun j => mark n (run j y)

def markedSlice (m : ℕ) :=
  (slice m).filter fun x => mark (112*m^2) (run (112*m^2) x)

def smallerSlice (F : ℕ → ℕ) (m : ℕ) :=
  (RestrictedRay.selected F m).filter fun x => mark (112*m^2) (run (112*m^2) x)

lemma score_add (j i y : ℕ) :
    score (j+i) y = score j y + score i (run j y) := by
  unfold score
  rw [grade_add]
  omega

theorem ordered {n y j l : ℕ} (hj : j ∈ markedDates n y)
    (hl : l ≤ n) (h : j < l) : score j y < score l y := by
  have hm := (mem_filter.mp hj).2 (l-j) (by omega) (by omega)
  have he := score_add j (l-j) y
  rw [Nat.add_sub_of_le h.le] at he
  omega

theorem sum_bound (n y : ℕ) (f : ℤ → ℝ) (hf : ∀ v, 0 ≤ f v) :
    ∑ j ∈ markedDates n y, f (score j y) ≤ ∑ v ∈ Icc (-(n:ℤ)) n, f v := by
  have hlim (j : ℕ) (hj : j ∈ markedDates n y) : j ≤ n := by
    exact Nat.le_of_lt_succ (mem_range.mp (mem_filter.mp hj).1)
  have hinj : Set.InjOn (fun j => score j y) (↑(markedDates n y) : Set ℕ) := by
    intro i hi j hj he
    rcases lt_trichotomy i j with h | h | h
    · exact False.elim ((ordered hi (hlim _ hj) h).ne he)
    · exact h
    · exact False.elim ((ordered hj (hlim _ hi) h).ne he.symm)
  have hsub : (markedDates n y).image (fun j => score j y) ⊆ Icc (-(n:ℤ)) n := by
    intro v hv
    obtain ⟨j,hj,rfl⟩ := mem_image.mp hv
    have h := hlim j hj
    have hg := grade_le j y
    rw [mem_Icc]
    unfold score
    omega
  rw [← sum_image hinj]
  exact sum_le_sum_of_subset_of_nonneg hsub (fun i _ _ => hf i)

/-- The last date at a level, when the remaining scores are all higher. -/
theorem crossing {y B n : ℕ} {v : ℤ} (hv : 0 ≤ v)
    (hb : ∀ t ≥ B, v < score t y) :
    ∃ j < B, score j y = v ∧ mark n (run j y) := by
  let s := (range (B+1)).filter fun j => score j y ≤ v
  have h0 : s.Nonempty := by
    refine ⟨0, mem_filter.mpr ⟨mem_range.mpr (by omega),?_⟩⟩
    simpa [score,grade] using hv
  let j := s.max' h0
  have hj : j ∈ s := max'_mem _ _
  have hle : score j y ≤ v := (mem_filter.mp hj).2
  have hlt : j < B := by
    by_contra! h
    exact hle.not_gt (hb j h)
  have hi (i : ℕ) (h : j < i) : v < score i y := by
    by_cases h' : B ≤ i
    · exact hb i h'
    by_contra! hh
    have hmem : i ∈ s := mem_filter.mpr ⟨mem_range.mpr (by omega),hh⟩
    exact h.not_ge (le_max' s i hmem)
  have he : score j y = v := by
    have h := hi (j+1) (by omega)
    unfold score at *
    rw [grade] at h
    omega
  refine ⟨j,hlt,he,fun i h _ => ?_⟩
  have h' := hi (j+i) (by omega)
  rw [score_add] at h'
  omega

def dates (m y : ℕ) :=
  (range (105*m^2)).filter fun j =>
    14*(m:ℤ)^2-m ≤ score j y ∧ score j y ≤ 14*(m:ℤ)^2 ∧
      mark (112*m^2) (run j y)

lemma dates_mem {m y j : ℕ} (hj : j ∈ dates m y) :
    j < 105*m^2 ∧ j + 14*m^2 ≤ 2*grade j y + m ∧
    2*grade j y ≤ j + 14*m^2 ∧ mark (112*m^2) (run j y) := by
  obtain ⟨hr,hl,hu,hm⟩ := mem_filter.mp hj
  rw [mem_range] at hr
  refine ⟨hr,?_,?_,hm⟩ <;> unfold score at hl hu <;>
    rw [← Nat.cast_pow] at hl hu <;> omega

theorem many (y : ℕ) (hy : 0 < y) (ha : Avoids y) :
    ∃ M : ℕ, ∀ m ≥ M, m ≤ (dates m y).card := by
  obtain ⟨K,hK⟩ := grade_growth y hy ha
  refine ⟨K+5, fun m hm => ?_⟩
  have hm2 : m ≤ m^2 := by nlinarith
  have hh (t : ℕ) (ht : 105*m^2 ≤ t) : 14*(m:ℤ)^2 < score t y := by
    let l := t/7
    have hlo : 15*m^2 ≤ l := by unfold l; omega
    have he : 7*l + (t-7*l) = t := by unfold l; omega
    have hg := hK l (by omega)
    have hb := grade_add (7*l) (t-7*l) y
    rw [he] at hb
    unfold score
    rw [← Nat.cast_pow]
    unfold l at *
    omega
  let u : ℕ → ℤ := fun i => 14*(m:ℤ)^2-i
  have hsub : (range m).image u ⊆ (dates m y).image (fun j => score j y) := by
    intro w hw
    obtain ⟨i,hi,rfl⟩ := mem_image.mp hw
    have hi' := mem_range.mp hi
    have hlo : 0 ≤ u i := by unfold u; rw [← Nat.cast_pow]; omega
    obtain ⟨j,hj,he,hmark⟩ := crossing (n := 112*m^2) hlo
        (fun t ht => lt_of_le_of_lt (by unfold u; omega) (hh t ht))
    refine mem_image.mpr ⟨j,mem_filter.mpr ⟨mem_range.mpr hj,?_,?_,hmark⟩,he⟩ <;>
      rw [he] <;> unfold u <;> omega
  have hinj : Set.InjOn u (↑(range m) : Set ℕ) := by
    intro i _ j _ he
    unfold u at he
    omega
  have h := (card_le_card hsub).trans card_image_le
  rwa [card_image_of_injOn hinj,card_range] at h

def first (m y j : ℕ) :=
  parents y (112*m^2-j) (63*m^2-grade j y)

lemma aligned {m y j : ℕ} (hj : j ∈ dates m y) :
    7*m^2 ≤ 112*m^2-j ∧ 112*m^2-j ≤ 112*m^2 ∧
    2*(63*m^2-grade j y) ≤ 112*m^2-j+m+1 ∧
    112*m^2-j ≤ 2*(63*m^2-grade j y)+m+1 ∧
    (63*m^2-grade j y) + grade j y = 63*m^2 := by
  obtain ⟨a,b,c,_⟩ := dates_mem hj
  omega

theorem disjoint_first (m y : ℕ) :
    (↑(dates m y) : Set ℕ).PairwiseDisjoint (first m y) := by
  intro i hi j hj hne
  have hi' := (dates_mem hi).1
  have hj' := (dates_mem hj).1
  apply disjoint_left.mpr
  intro x hx hy
  obtain ⟨hxi,_,hbelow⟩ := (mem_filter.mp hx).2
  obtain ⟨hxj,_,hbefore⟩ := (mem_filter.mp hy).2
  rcases lt_or_gt_of_ne hne with h | h
  · exact (hbelow _ (show 112*m^2-j < 112*m^2-i from by omega)).ne hxj.symm
  · exact (hbefore _ (show 112*m^2-i < 112*m^2-j from by omega)).ne hxi.symm

lemma above {y : ℕ} (hy : 0 < y) (ha : Avoids y) (i : ℕ) : 2 < run i y := by
  have h := run_pos i hy
  have h1 := ha i
  have h2 := ha (i+1)
  rw [run] at h2
  unfold step at h2
  split at h2 <;> omega

lemma parent_avoids {y z s : ℕ} (hy : 0 < y) (ha : Avoids y)
    (hz : run s z = y) : Avoids z := by
  intro i hi
  have hb (t : ℕ) : run t 1 ≤ 2 := by
    induction t with
    | zero => decide
    | succ t ih => rw [run]; unfold step; split <;> omega
  have e : run i y = run s 1 := by
    rw [← hz, ← run_add, Nat.add_comm, run_add,hi]
  exact (above hy ha i).not_ge (e.le.trans (hb s))

theorem selected_first (F : ℕ → ℕ) {m y j : ℕ} (hm : 5 ≤ m)
    (hy : 0 < y) (hym : y ≤ m) (ha : Avoids y) (hj : j ∈ dates m y) :
    first m y j ⊆ smallerSlice F m := by
  intro z hz
  obtain ⟨a,b,d,e,hh⟩ := aligned hj
  obtain ⟨hj',hv,_,hmark⟩ := dates_mem hj
  obtain ⟨ht,hmatch,hgrade,_⟩ := mem_filter.mp hz
  obtain ⟨hlo,hhi⟩ := mem_Icc.mp ht
  have haz := parent_avoids hy ha hmatch
  have hℓ := grade_le j y
  have hsq : 2*m ≤ m^2 := by nlinarith
  have hu : z ≤ 2^(99*m^2) := by
    have hpow : y ≤ 2^m := hym.trans Nat.lt_two_pow_self.le
    refine hhi.trans ((Nat.mul_le_mul_left _ hpow).trans ?_)
    rw [← pow_add]
    exact Nat.pow_le_pow_right (by decide) (by omega)
  have he : 112*m^2-j+j = 112*m^2 := by omega
  have hs : z ∈ slice m := by
    refine mem_filter.mpr ⟨mem_Icc.mpr ⟨hlo,hu.trans ?_⟩,?_⟩
    · exact Nat.pow_le_pow_right (by decide) (by omega)
    · rw [← he,grade_add,hmatch,hgrade]
      exact hh
  rw [← hgrade] at d e
  refine mem_filter.mpr ⟨mem_filter.mpr ⟨hs,
    RestrictedRay.large hlo haz hm a d,hu,above hlo haz _,
    112*m^2-j,b,a,by rw [hmatch]; exact hym,d,e⟩,?_⟩
  rwa [← he,run_add,hmatch,he]

theorem forced (F : ℕ → ℕ) (ha : Arrival) (x : ℕ) (hx : 0 < x) (h : Avoids x) :
    ∃ c : ℝ, 0 < c ∧ ∃ M : ℕ, ∀ m ≥ M, c ≤ mass (smallerSlice F m) := by
  obtain ⟨y,hy,h3,havoid⟩ := avoid_unit x hx h
  obtain ⟨c,hc,S,hs⟩ := ha y hy h3
  obtain ⟨K,hK⟩ := many y hy havoid
  refine ⟨c,hc,S+K+y+5,fun m hm => ?_⟩
  have hmp : 0 < m := by omega
  have hm' : 0 < (m:ℝ) := by positivity
  have hpart (j : ℕ) (hj : j ∈ dates m y) : c/(m:ℝ) ≤ mass (first m y j) := by
    obtain ⟨a,b,d,e,_⟩ := aligned hj
    rw [div_le_iff₀ hm', mul_comm]
    exact hs m _ _ (by omega) a b d e
  have hsub : (dates m y).biUnion (first m y) ⊆ smallerSlice F m := by
    intro z hz
    obtain ⟨j,hj,hz'⟩ := mem_biUnion.mp hz
    exact selected_first F (by omega) hy (by omega) havoid hj hz'
  have hcard : (m:ℝ) ≤ (dates m y).card := by exact_mod_cast hK m (by omega)
  calc
    c = (m:ℝ) * (c/m) := by rw [mul_comm,div_mul_cancel₀ _ hm'.ne']
    _ ≤ ∑ _j ∈ dates m y, c/(m:ℝ) := by
      rw [sum_const,nsmul_eq_mul]
      exact mul_le_mul_of_nonneg_right hcard (by positivity)
    _ ≤ ∑ j ∈ dates m y, mass (first m y j) := sum_le_sum hpart
    _ = mass ((dates m y).biUnion (first m y)) := by
      unfold mass
      rw [sum_biUnion (disjoint_first m y)]
    _ ≤ mass (smallerSlice F m) := sum_le_sum_of_subset_of_nonneg hsub (fun _ _ _ => by positivity)

def MarkedThin : Prop :=
  ∀ c : ℝ, 0 < c → ∀ M : ℕ, ∃ m ≥ M, mass (markedSlice m) < c

theorem convergence_of_thin (ha : Arrival) (ht : MarkedThin) :
    ∀ x : ℕ, 0 < x → ∃ n : ℕ, run n x = 1 := by
  intro x hx
  by_contra! h
  obtain ⟨c,hc,M,hM⟩ := forced (fun _ => 0) ha x hx h
  obtain ⟨m,hm,hle⟩ := ht c hc M
  have hsub : smallerSlice (fun _ => 0) m ⊆ markedSlice m := by
    intro z hz
    obtain ⟨hz',hmark⟩ := mem_filter.mp hz
    exact mem_filter.mpr ⟨(mem_filter.mp hz').1,hmark⟩
  exact hle.not_ge ((hM m hm).trans
    (sum_le_sum_of_subset_of_nonneg hsub (fun _ _ _ => by positivity)))

end LastVisit
#print axioms LastVisit.sum_bound
#print axioms LastVisit.crossing
#print axioms LastVisit.many
#print axioms LastVisit.forced
#print axioms LastVisit.convergence_of_thin
