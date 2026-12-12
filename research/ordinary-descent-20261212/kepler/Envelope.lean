import Ladder

/-!
Ordinary integer envelope in section 7 of INTEGER_EIGEN.md.
Here D is defined by the shortcut predecessor relation on natural numbers.
This proof does not use boundary measures or assume termination.
-/

namespace Kepler.Envelope
open Marked Ladder Filter
noncomputable section

/-- Finite survival product divided by the starting input. -/
def rate (x t : ℕ) : ℝ := gain x t / (walk x t : ℝ)

def survival (x : ℕ) : ℝ := ⨅ t, rate x t

def peak : ℝ := ⨆ x, survival x

def gains (y : ℕ) : Set ℝ := {r | ∃ x t, 0 < x ∧ walk x t = y ∧ gain x t = r}

def D (y : ℕ) : ℝ := sSup (gains y)

def row (y : ℕ) : ℝ := D y / (y : ℝ)

theorem anti {x : ℕ} (hx : 0 < x) : Antitone (rate x) := by
  intro i j hij
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hij
  have h := mul_le_mul_of_nonneg_left (lower_gain (walk x i) k) (gain_pos x i).le
  rw [←mul_assoc,←gain_add,←walk_add] at h
  exact (div_le_div_iff₀ (Nat.cast_pos.mpr (positive hx (i+k)))
    (Nat.cast_pos.mpr (positive hx i))).mpr h

theorem rate_nonneg (x t : ℕ) : 0 ≤ rate x t :=
  div_nonneg (gain_pos x t).le (Nat.cast_nonneg _)

theorem survival_nonneg (x : ℕ) : 0 ≤ survival x :=
  le_ciInf (rate_nonneg x)

theorem at_most_rate (x t : ℕ) : survival x ≤ rate x t :=
  ciInf_le ⟨0,by rintro _ ⟨i,rfl⟩; exact rate_nonneg x i⟩ t

theorem survival_bound (x : ℕ) : survival x ≤ 1/(x : ℝ) := by
  simpa [rate,walk] using at_most_rate x 0

theorem rate_bound {x : ℕ} (hx : 0 < x) (t : ℕ) : rate x t ≤ 1/(x : ℝ) := by
  simpa [rate,walk] using anti hx (Nat.zero_le t)

theorem push {x : ℕ} (hx : 0 < x) (hi : Function.Injective (walk x)) :
    1 / ((x : ℝ) * Real.exp budget) ≤ survival x := by
  apply le_ciInf
  intro i
  rw [rate, div_le_div_iff₀ (by positivity) (Nat.cast_pos.mpr (positive hx i)),one_mul,
    ←mul_assoc]
  exact distortion hx hi i

theorem survival_pos {x : ℕ} (hx : 0 < x) :
    0 < survival x ↔ Function.Injective (walk x) := by
  constructor
  · intro p
    have no : ∀ i j, i < j → walk x i ≠ walk x j := by
      intro i j h eq
      have u := periodic_gain (i:=i) hx (Nat.sub_pos_of_lt h)
        (by rw [Nat.add_sub_of_le h.le,eq])
      obtain ⟨k,hk⟩ := (u.eventually (gt_mem_nhds p)).exists
      let t := i+(j-i)*k
      have b : (1 : ℝ) ≤ walk x t := by exact_mod_cast positive hx t
      exact hk.not_ge ((at_most_rate x t).trans (div_le_self (gain_pos x t).le b))
    intro i j eq
    rcases lt_trichotomy i j with h|h|h
    · exact False.elim (no i j h eq)
    · exact h
    · exact False.elim (no j i h eq.symm)
  · intro hi
    exact lt_of_lt_of_le (by positivity) (push hx hi)

theorem survival_limit {x : ℕ} (hx : 0 < x) : Tendsto (rate x) atTop (nhds (survival x)) := by
  refine tendsto_order.mpr ⟨fun _ h => Eventually.of_forall fun t => h.trans_le
    (at_most_rate x t), ?_⟩
  intro b hb
  obtain ⟨i,hi⟩ := exists_lt_of_ciInf_lt hb
  filter_upwards [eventually_ge_atTop i] with t ht
  exact lt_of_le_of_lt (anti hx ht) hi

theorem survival_le_one (x : ℕ) : survival x ≤ 1 := by
  apply (survival_bound x).trans
  by_cases h : 0 < x
  · exact div_le_self zero_le_one (by exact_mod_cast h)
  · simp [show x = 0 by omega]

theorem at_most_peak (x : ℕ) : survival x ≤ peak :=
  le_ciSup ⟨1,by rintro _ ⟨i,rfl⟩; exact survival_le_one i⟩ x

theorem peak_nonneg : 0 ≤ peak := (survival_nonneg 1).trans (at_most_peak 1)

theorem max_source (h : 0 < peak) : ∃ x, 0 < x ∧ survival x = peak := by
  obtain ⟨n,hn⟩ := exists_nat_one_div_lt h
  obtain ⟨x,_,hm⟩ := Finset.exists_max_image (Finset.range (n+1)) survival
    ⟨0,Finset.mem_range.mpr (Nat.zero_lt_succ _)⟩
  have hmax : peak ≤ max (survival x) (1/((n:ℝ)+1)) := by
    refine ciSup_le fun y => ?_
    by_cases u : y < n+1
    · exact le_max_of_le_left (hm y (Finset.mem_range.mpr u))
    · apply le_max_of_le_right
      exact (survival_bound y).trans (one_div_le_one_div_of_le (by positivity)
        (by exact_mod_cast not_lt.mp u))
  have e := (at_most_peak x).antisymm ((le_max_iff.mp hmax).resolve_right hn.not_ge)
  refine ⟨x,?_,e⟩
  by_contra! hz
  have hh := survival_bound x
  rw [e,show x = 0 by omega] at hh
  simp at hh
  exact h.not_ge hh

theorem peak_zero : peak = 0 ↔ ∀ x, 0 < x → ¬Function.Injective (walk x) := by
  constructor
  · intro h x hx hi
    exact ((survival_pos hx).mpr hi).not_ge ((at_most_peak x).trans_eq h)
  · intro h
    exact le_antisymm (le_of_not_gt (fun hp => by
      obtain ⟨x,hx,he⟩ := max_source hp
      exact h x hx ((survival_pos hx).mp (he.symm ▸ hp)))) peak_nonneg

theorem one_in_gains {y : ℕ} (hy : 0 < y) : 1 ∈ gains y :=
  ⟨y,0,hy,rfl,gain_zero y⟩

theorem gains_bound {y : ℕ} {r : ℝ} (h : r ∈ gains y) : r ≤ (y : ℝ) := by
  obtain ⟨x,t,hx,rfl,rfl⟩ := h
  exact (le_mul_of_one_le_right (gain_pos x t).le (by exact_mod_cast hx)).trans
    (lower_gain x t)

theorem D_attained {y : ℕ} (hy : 0 < y) : D y ∈ gains y := by
  have p : {x : ℕ | 0 < x ∧ x < y}.Finite :=
    (Set.finite_Iio y).subset fun _ h => h.2
  have d := p.biUnion (fun x hx => (finite_gain_visits (y:=y) hx.1).image (gain x))
  let A := {r ∈ gains y | 1 ≤ r}
  have hf : A.Finite := by
    apply (d.insert (1 : ℝ)).subset
    rintro _ ⟨⟨x,t,hx,rfl',rfl⟩,h⟩
    rcases h.eq_or_lt with e|u
    · exact Or.inl e.symm
    · apply Set.mem_insert_of_mem
      have xlt : x < y := by
        have b := lt_mul_of_one_lt_left (Nat.cast_pos.mpr hx) u
        have z := b.trans_le (lower_gain x t)
        rw [rfl'] at z
        exact_mod_cast z
      exact Set.mem_iUnion₂.mpr ⟨x,⟨hx,xlt⟩,t,⟨rfl',u⟩,rfl⟩
  have ho : 1 ∈ A := ⟨one_in_gains hy,le_rfl⟩
  obtain ⟨r,hr,hm⟩ := Finset.exists_max_image hf.toFinset id ⟨1,hf.mem_toFinset.mpr ho⟩
  have h : r ∈ gains y := (hf.mem_toFinset.mp hr).1
  have hi : 1 ≤ r := (hf.mem_toFinset.mp hr).2
  have e : D y = r := by
    refine le_antisymm (csSup_le ⟨1,one_in_gains hy⟩ ?_) (le_csSup ⟨(y : ℝ),fun _ z =>
      gains_bound z⟩ h)
    intro s hs
    rcases le_total s 1 with l|l
    · exact l.trans hi
    · exact hm s (hf.mem_toFinset.mpr ⟨hs,l⟩)
  rwa [e]

theorem row_realized {y : ℕ} (hy : 0 < y) : ∃ x t, 0 < x ∧ walk x t = y ∧
    row y = rate x t := by
  obtain ⟨x,t,hx,h,e⟩ := D_attained hy
  exact ⟨x,t,hx,h,by rw [row,rate,e,h]⟩

theorem rate_row {x : ℕ} (hx : 0 < x) (t : ℕ) : rate x t ≤ row (walk x t) := by
  refine div_le_div_of_nonneg_right ?_ (Nat.cast_nonneg _)
  exact le_csSup ⟨(walk x t : ℝ),fun _ z => gains_bound z⟩ ⟨x,t,hx,rfl,rfl⟩

theorem row_nonneg (y : ℕ) : 0 ≤ row y := by
  rcases Nat.eq_zero_or_pos y with h|h
  · simp [h,row]
  · exact (rate_nonneg y 0).trans (rate_row h 0)

theorem row_le_one (y : ℕ) : row y ≤ 1 := by
  rcases Nat.eq_zero_or_pos y with h|h
  · simp [h,row]
  · obtain ⟨x,t,hx,_,e⟩ := row_realized h
    rw [e]
    exact (rate_bound hx t).trans (div_le_self zero_le_one (by exact_mod_cast hx))

/-- All entries from any one fixed source, on sufficiently large rows,
are at most any prescribed strict upper bound on its limiting rate. -/
theorem fixed_source {x : ℕ} (hx : 0 < x) {b : ℝ} (h : survival x < b) :
    ∀ᶠ y : ℕ in atTop, ∀ t, walk x t = y → rate x t < b := by
  obtain ⟨i,hi⟩ := exists_lt_of_ciInf_lt h
  obtain ⟨M,hM⟩ := ((Set.finite_Iio i).image (walk x)).bddAbove
  filter_upwards [eventually_gt_atTop M] with y hy
  intro t he
  have ht : i ≤ t := le_of_not_gt fun l => hy.not_ge (hM ⟨t,l,he⟩)
  exact lt_of_le_of_lt (anti hx ht) hi

theorem row_tail {b : ℝ} (hb : peak < b) : ∀ᶠ y : ℕ in atTop, row y < b := by
  obtain ⟨n,hn⟩ := exists_nat_one_div_lt (peak_nonneg.trans_lt hb)
  have f : ∀ᶠ y : ℕ in atTop, ∀ x ∈ Set.Iic n, 0 < x → ∀ t, walk x t = y → rate x t < b := by
    refine (eventually_all_finite (Set.finite_Iic n)).mpr ?_
    intro x _
    by_cases u : 0 < x
    · filter_upwards [fixed_source u ((at_most_peak x).trans_lt hb)] with y h
      exact fun _ => h
    · exact Eventually.of_forall fun _ h => (u h).elim
  filter_upwards [eventually_gt_atTop 0,f] with y hy hf
  obtain ⟨x,t,hx,w,e⟩ := row_realized hy
  rw [e]
  rcases le_or_gt x n with u|u
  · exact hf x u hx t w
  · exact lt_of_le_of_lt ((rate_bound hx t).trans (one_div_le_one_div_of_le
      (by positivity) (by exact_mod_cast u))) hn

theorem envelope : limsup row atTop = peak := by
  have lower := isBoundedUnder_of_eventually_ge
    (Eventually.of_forall (f:=atTop) row_nonneg)
  have upper := isBoundedUnder_of_eventually_le
    (Eventually.of_forall (f:=atTop) row_le_one)
  apply le_antisymm
  · by_contra! h
    obtain ⟨b,hb,hu⟩ := exists_between h
    exact hu.not_ge (limsup_le_of_le lower.isCoboundedUnder_le (by
      filter_upwards [row_tail hb] with y hy using hy.le))
  · rcases peak_nonneg.eq_or_lt with h|h
    · rw [←h]
      exact le_limsup_of_frequently_le (Eventually.frequently
        (Eventually.of_forall row_nonneg)) upper
    · obtain ⟨x,hx,e⟩ := max_source h
      have hi := (survival_pos hx).mp (e.symm ▸ h)
      apply le_limsup_of_frequently_le _ upper
      rw [frequently_atTop]
      intro m
      obtain ⟨t,ht⟩ := (tendsto_atTop.mp (escape_of_injective hi) m).exists
      exact ⟨walk x t,ht,e.ge.trans ((at_most_rate x t).trans (rate_row hx t))⟩

theorem no_escape :
    Tendsto row atTop (nhds 0) ↔ ∀ x, 0 < x → ¬ Function.Injective (walk x) := by
  rw [←peak_zero]
  constructor
  · intro h
    exact envelope.symm.trans h.limsup_eq
  · intro h
    exact tendsto_order.mpr ⟨fun _ l => Eventually.of_forall fun y => l.trans_le
      (row_nonneg y), fun _ u => row_tail (h.symm ▸ u)⟩

end
end Kepler.Envelope

#print axioms Kepler.Envelope.survival_pos
#print axioms Kepler.Envelope.survival_limit
#print axioms Kepler.Envelope.max_source
#print axioms Kepler.Envelope.D_attained
#print axioms Kepler.Envelope.envelope
#print axioms Kepler.Envelope.no_escape
