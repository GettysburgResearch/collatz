import Uniform
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
Strict records of the homogeneous multiplier on ordinary positive shortcut paths.
The summable reciprocal bound comes from the translated count in Uniform.
-/

noncomputable section
namespace Kepler.Ladder
open Marked Finset Filter

private def base : ℕ := 2^64
private def rate : ℕ := 4060000000000000000
private def shells (t : ℕ) : ℝ :=
  600000 * (rate : ℝ) * ((t : ℝ) + 1)^3 * ((rate : ℝ) / base)^t

private theorem shell_pos (t : ℕ) : 0 ≤ shells t := by
  unfold shells
  positivity

private theorem shell_series : Summable shells := by
  let r := (rate : ℝ) / base
  have b : ‖r‖ < 1 := by norm_num [r,rate,base,Real.norm_eq_abs]
  have h (j : ℕ) := summable_pow_mul_geometric_of_norm_lt_one j b
  have w := (((h 3).add ((h 2).mul_left 3)).add ((h 1).mul_left 3)).add (h 0)
  apply (w.mul_left (600000 * (rate : ℝ))).congr
  intro t
  dsimp [shells, r]
  ring

private theorem count_shell {B : ℕ → Prop} (hB : Spine B) (t : ℕ) (I : Finset ℕ)
    (onPath : ∀ v ∈ I, B v) (box : ∀ v ∈ I, v < base^(t+1)) :
    I.card ≤ 600000 * (t+1)^3 * rate^(t+1) := by
  have m : ∀ v ∈ I, marked B v := by
    intro v hv
    refine ⟨0, onPath v hv, ?_⟩
    intro j hj
    have : j = 0 := by omega
    subst j
    exact le_rfl
  have w : interval 0 (64 * (t+1)) I := by
    intro v hv
    rw [Nat.zero_add,Nat.pow_mul]
    exact ⟨Nat.zero_le _,box v hv⟩
  have h := uniform hB (Nat.succ_pos t) I w m
  have b : 1 ≤ rate^(t+1) := Nat.pow_pos (by decide)
  apply h.trans
  change 64*(t+1)+1 + rate^(t+1) +
    3*rate^(t+1)*(39*(t+1)+1)*((64*(t+1)+1)*(64*(t+1)+1)) ≤ _
  have c := Nat.mul_le_mul_left (64*(t+1)+1) b
  rw [Nat.mul_one] at c
  apply (Nat.add_le_add_right (Nat.add_le_add_right c _) _).trans
  rw [Nat.mul_assoc 600000, Nat.mul_left_comm _ _ (rate^(t+1))]
  ring_nf
  gcongr <;> omega

def budget : ℝ := ∑' t, shells t

theorem reciprocal {B : ℕ → Prop} (hB : Spine B) (I : Finset ℕ)
    (onPath : ∀ v ∈ I, B v) (pos : ∀ v ∈ I, 0 < v) :
    ∑ v ∈ I, (v : ℝ)⁻¹ ≤ budget := by
  let key := Nat.log base
  have maps : ∀ v ∈ I, key v ∈ I.image key := fun _ hv => mem_image_of_mem _ hv
  rw [← sum_fiberwise_of_maps_to maps]
  apply le_trans _ (shell_series.sum_le_tsum (I.image key) (fun i _ => shell_pos i))
  apply sum_le_sum
  intro t _
  let J := I.filter fun v => key v = t
  have box : ∀ v ∈ J, v < base^(t+1) := by
    intro v hv
    rw [← (mem_filter.mp hv).2]
    exact Nat.lt_pow_succ_log_self (by decide) v
  have h := count_shell hB t J (fun v hv => onPath v (mem_filter.mp hv).1) box
  have u : ∀ v ∈ J, (v : ℝ)⁻¹ ≤ ((base : ℝ)^t)⁻¹ := by
    intro v hv
    have a := Nat.pow_log_le_self base (pos v (mem_filter.mp hv).1).ne'
    rw [show Nat.log base v = t from (mem_filter.mp hv).2] at a
    exact inv_anti₀ (by unfold base; positivity) (by exact_mod_cast a)
  calc
    _ ≤ ∑ _ ∈ J, ((base : ℝ)^t)⁻¹ := sum_le_sum u
    _ = (J.card : ℝ) * ((base : ℝ)^t)⁻¹ := by simp
    _ ≤ (600000 * ((t:ℝ)+1)^3 * (rate:ℝ)^(t+1)) * ((base : ℝ)^t)⁻¹ :=
      mul_le_mul_of_nonneg_right (by exact_mod_cast h) (by positivity)
    _ = shells t := by unfold shells; rw [pow_succ, div_pow]; ring

theorem ray_spine {x : ℕ} (hi : Function.Injective (walk x)) :
    Spine (fun y => ∃ t, walk x t = y) := by
  constructor
  · rintro y ⟨t,rfl⟩
    exact ⟨t+1,rfl⟩
  · rintro y z ⟨i,rfl⟩ ⟨j,rfl⟩ e
    have h : walk x (i+1) = walk x (j+1) := e
    exact congrArg (walk x) (Nat.succ.inj (hi h))

theorem ray_reciprocal {x : ℕ} (hx : 0 < x) (hi : Function.Injective (walk x)) (t : ℕ) :
    ∑ i ∈ range t, (walk x i : ℝ)⁻¹ ≤ budget := by
  have b := ray_spine hi
  have a : ∀ v ∈ (range t).image (walk x), ∃ i, walk x i = v := by
    intro v hv
    obtain ⟨i,_,e⟩ := mem_image.mp hv
    exact ⟨i,e⟩
  have p : ∀ v ∈ (range t).image (walk x), 0 < v := by
    intro v hv
    obtain ⟨i,rfl⟩ := a v hv
    exact positive hx i
  have d := reciprocal b ((range t).image (walk x)) a p
  rwa [sum_image hi.injOn] at d

def gain (x t : ℕ) : ℝ := (3 : ℝ)^(odds x t)/2^t

theorem gain_pos (x t : ℕ) : 0 < gain x t := by unfold gain; positivity

@[simp] theorem gain_zero (x : ℕ) : gain x 0 = 1 := by simp [gain,odds]

theorem gain_add (x i j : ℕ) : gain x (i+j) = gain x i * gain (walk x i) j := by
  unfold gain
  rw [odds_add,pow_add,pow_add,mul_div_mul_comm]

theorem gain_ne_one (x : ℕ) {t : ℕ} (ht : 0 < t) : gain x t ≠ 1 := by
  intro h
  unfold gain at h
  have eq := (div_eq_one_iff_eq (by positivity)).mp h
  have en : 3^(odds x t) = (2 : ℕ)^t := by exact_mod_cast eq
  have o : Odd (3^(odds x t) : ℕ) := (Nat.odd_iff.mpr (by decide)).pow
  have e : Even ((2 : ℕ)^t) := (show Even (2 : ℕ) from ⟨1,rfl⟩).pow_of_ne_zero ht.ne'
  rw [en] at o
  exact (Nat.not_even_iff_odd.mpr o) e

theorem gain_injective (x : ℕ) : Function.Injective (gain x) := by
  have ne : ∀ i j, i < j → gain x i ≠ gain x j := by
    intro i j lt e
    have a := gain_add x i (j-i)
    rw [Nat.add_sub_of_le lt.le, ← e] at a
    exact gain_ne_one (walk x i) (Nat.sub_pos_of_lt lt)
      (mul_left_cancel₀ (gain_pos x i).ne' (by rw [mul_one]; exact a.symm))
  intro i j e
  rcases lt_trichotomy i j with h | h | h
  · exact False.elim (ne i j h e)
  · exact h
  · exact False.elim (ne j i h e.symm)

theorem lower_gain (x t : ℕ) : gain x t * x ≤ (walk x t : ℝ) := by
  unfold gain
  rw [div_mul_eq_mul_div, div_le_iff₀ (by positivity),mul_comm (walk x t : ℝ)]
  exact_mod_cast lower x t

theorem one_step {x : ℕ} (hx : 0 < x) :
    (step x : ℝ) ≤ gain x 1 * x * Real.exp (x : ℝ)⁻¹ := by
  have h : 2*step x = 3^(x%2)*x + x%2 := by
    unfold step
    split
    · next e => simp [e]; omega
    · next e =>
      have a : x%2=1 := by omega
      simp [a]; omega
  have a : 2*(step x : ℝ) = (3 : ℝ)^(x%2)*x + (x%2 : ℕ) := by exact_mod_cast h
  have d : (x%2 : ℕ) ≤ (3 : ℕ)^(x%2) :=
    (show x%2 ≤ 1 by omega).trans (Nat.pow_pos (by decide))
  have e : ((x%2 : ℕ) : ℝ) ≤ (3 : ℝ)^(x%2) := by exact_mod_cast d
  have xp : (0:ℝ) < x := by exact_mod_cast hx
  apply le_trans _ (mul_le_mul_of_nonneg_left (Real.add_one_le_exp _) (by
    have := gain_pos x 1; positivity))
  simp only [gain, odds, walk, zero_add, pow_one]
  have c : (x:ℝ) * (x:ℝ)⁻¹ = 1 := mul_inv_cancel₀ xp.ne'
  nlinarith only [a,e,congrArg (fun u : ℝ => (3:ℝ)^(x%2)*u) c]

theorem exponential_upper {x : ℕ} (hx : 0 < x) (t : ℕ) :
    (walk x t : ℝ) ≤ gain x t * x *
      Real.exp (∑ i ∈ range t, (walk x i : ℝ)⁻¹) := by
  induction t with
  | zero => simp [walk]
  | succ t ih =>
    rw [gain_add x t 1,sum_range_succ,Real.exp_add]
    have b := one_step (positive hx t)
    have c := mul_le_mul_of_nonneg_left ih (gain_pos (walk x t) 1).le
    exact b.trans ((mul_le_mul_of_nonneg_right c (Real.exp_nonneg _)).trans_eq (by ring))

theorem distortion {x : ℕ} (hx : 0 < x) (hi : Function.Injective (walk x)) (t : ℕ) :
    (walk x t : ℝ) ≤ gain x t * x * Real.exp budget := by
  exact (exponential_upper hx t).trans
    (mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr (ray_reciprocal hx hi t))
      (by have := gain_pos x t; positivity))

theorem escape_of_injective {x : ℕ} (hi : Function.Injective (walk x)) :
    Tendsto (walk x) atTop atTop := by
  apply tendsto_atTop.mpr
  intro b
  obtain ⟨n,hn⟩ := ((Set.finite_Iic b).preimage hi.injOn).bddAbove
  filter_upwards [eventually_gt_atTop n] with i hi'
  exact le_of_not_ge (fun u => hi'.not_ge (hn u))

theorem gain_escape {x : ℕ} (hx : 0 < x) (hi : Function.Injective (walk x)) :
    Tendsto (gain x) atTop atTop := by
  have b : Tendsto (fun t => (walk x t : ℝ)) atTop atTop :=
    tendsto_natCast_atTop_atTop.comp (escape_of_injective hi)
  have h : 0 < (x : ℝ) * Real.exp budget := by positivity
  refine tendsto_atTop_mono (fun t => ?_) (b.atTop_div_const h)
  rw [div_le_iff₀ h, ← mul_assoc]
  exact distortion hx hi t

def record (x : ℕ) := ∀ n : ℕ, 0 < n → 1 < gain x n

def bridge (x n : ℕ) :=
  0 < n ∧ 1 < gain x n ∧ ∀ i, 0 < i → i < n → gain x n < gain x i

def tower (x : ℕ) : ℕ → Prop
  | 0 => True
  | k+1 => ∃ n, bridge x n ∧ tower (walk x n) k

theorem bridge_bound {x n : ℕ} (h : bridge x n) : gain x n ≤ 3/2 := by
  have a : gain x 1 ≤ 3/2 := by
    unfold gain
    rw [show (2:ℝ)^1 = 2 by simp]
    apply div_le_div_of_nonneg_right _ (by norm_num)
    simpa using pow_le_pow_right₀ (by norm_num : (1:ℝ) ≤ 3) (odds_le x 1)
  rcases lt_or_eq_of_le (show 1 ≤ n from h.1) with g | g
  · exact (h.2.2 1 (by decide) g).le.trans a
  · rwa [←g]

theorem bridge_increase {x n : ℕ} (hx : 0 < x) (h : bridge x n) :
    x < walk x n := by
  have p : (0 : ℝ) < x := by exact_mod_cast hx
  have e := (lt_mul_of_one_lt_left p h.2.1).trans_le (lower_gain x n)
  exact_mod_cast e

theorem periodic_gain {x i d : ℕ} (hx : 0 < x) (hd : 0 < d)
    (eq : walk x (i+d) = walk x i) :
    Tendsto (fun k => gain x (i+d*k)) atTop (nhds 0) := by
  let y := walk x i
  have ret : walk y d = y := by rw [←walk_add]; exact eq
  have u : gain y d < 1 := by
    apply lt_of_le_of_ne _ (gain_ne_one _ hd)
    have h := lower_gain y d
    rw [ret] at h
    have p : (0 : ℝ) < y := by exact_mod_cast positive hx i
    exact (mul_le_mul_iff_of_pos_right p).mp (by rwa [one_mul])
  have v (k : ℕ) : gain y (d*k) = gain y d ^ k := by
    induction k with
    | zero => simp
    | succ k ih =>
      rw [Nat.mul_succ,Nat.add_comm,gain_add,ret,ih,pow_succ']
  have h := (tendsto_pow_atTop_nhds_zero_of_lt_one (gain_pos y d).le u).const_mul
    (gain x i)
  rw [mul_zero] at h
  apply h.congr
  intro k
  rw [gain_add x i, ← v]

theorem injective_of_record {x : ℕ} (hx : 0 < x) (hr : record x) :
    Function.Injective (walk x) := by
  have no : ∀ i j, i < j → walk x i ≠ walk x j := by
    intro i j h eq
    have u := periodic_gain (i:=i) hx (Nat.sub_pos_of_lt h)
      (by rw [Nat.add_sub_of_le h.le,eq])
    obtain ⟨k,hk,hk'⟩ := ((eventually_gt_atTop 0).and
      (u.eventually (gt_mem_nhds (by norm_num : (0:ℝ) < 1)))).exists
    exact (hr _ (Nat.add_pos_right i (Nat.mul_pos (Nat.sub_pos_of_lt h) hk))).not_gt hk'
  intro i j eq
  rcases lt_trichotomy i j with h | h | h
  · exact False.elim (no i j h eq)
  · exact h
  · exact False.elim (no j i h eq.symm)

theorem strict_min {x : ℕ} (hg : Tendsto (gain x) atTop atTop) (r : ℕ) :
    ∃ n, r ≤ n ∧ ∀ i, r ≤ i → i ≠ n → gain x n < gain x i := by
  obtain ⟨k,hk⟩ := eventually_atTop.1 (hg.eventually (eventually_gt_atTop (gain x r)))
  let I := (range (k+r+1)).filter fun i => r ≤ i
  have m : r ∈ I := mem_filter.mpr ⟨mem_range.mpr (by omega), le_rfl⟩
  obtain ⟨n,hn,h⟩ := exists_min_image I (gain x) ⟨r,m⟩
  refine ⟨n,(mem_filter.mp hn).2,?_⟩
  intro i hi ne
  by_cases b : i < k+r+1
  · exact lt_of_le_of_ne (h _ (mem_filter.mpr ⟨mem_range.mpr b,hi⟩))
      (fun e => ne (gain_injective _ e.symm))
  · exact (h _ m).trans_lt (hk _ (by omega))

theorem record_iff_tail {x n : ℕ} :
    record (walk x n) ↔ ∀ i, n < i → gain x n < gain x i := by
  constructor
  · intro h i hi
    have e := gain_add x n (i-n)
    rw [Nat.add_sub_of_le hi.le] at e
    exact (lt_mul_of_one_lt_right (gain_pos x n) (h _ (Nat.sub_pos_of_lt hi))).trans_eq e.symm
  · intro h i hi
    have e := h (n+i) (by omega)
    rw [gain_add x n i] at e
    exact (mul_lt_mul_iff_of_pos_left (gain_pos x n)).mp (by rwa [mul_one])

theorem bridge_next {x : ℕ} (hx : 0 < x) (hr : record x) :
    ∃! n, bridge x n ∧ record (walk x n) := by
  obtain ⟨n,hn,h⟩ := strict_min (gain_escape hx (injective_of_record hx hr)) 1
  refine ⟨n,⟨⟨hn,hr n hn,fun i hi l => h i hi l.ne⟩,?_⟩,?_⟩
  · exact record_iff_tail.mpr (fun i hi => h _ (by omega) hi.ne')
  · rintro i ⟨a,b⟩
    rcases lt_trichotomy i n with g|g|g
    · exact False.elim ((h _ a.1 g.ne).not_ge (record_iff_tail.mp b n g).le)
    · exact g
    · exact False.elim ((a.2.2 n hn g).not_ge (h i a.1 g.ne').le)

theorem record_of_bridge {x n : ℕ} (h : bridge x n) (hr : record (walk x n)) :
    record x := by
  intro i hi
  rcases lt_trichotomy i n with g|g|g
  · exact h.2.1.trans (h.2.2 i hi g)
  · exact g.symm ▸ h.2.1
  · exact h.2.1.trans (record_iff_tail.mp hr i g)

theorem record_iff_tower {x : ℕ} (hx : 0 < x) : record x ↔ ∀ k, tower x k := by
  constructor
  · intro hr k
    induction k generalizing x with
    | zero => trivial
    | succ k ih =>
      obtain ⟨n,⟨h,u⟩,_⟩ := bridge_next hx hr
      exact ⟨n,h,ih (positive hx _) u⟩
  · have a : ∀ {k x}, tower x k → ∀ i, 0 < i → i ≤ k → 1 < gain x i := by
      intro k
      induction k with
      | zero => intro x _ i hi le; omega
      | succ k ih =>
        rintro x ⟨n,h,u⟩ i hi le
        have hn := h.1
        rcases lt_trichotomy i n with g|g|g
        · exact h.2.1.trans (h.2.2 i hi g)
        · exact g.symm ▸ h.2.1
        · have v := ih u (i-n) (by omega) (by omega)
          have e := gain_add x n (i-n)
          rw [Nat.add_sub_of_le g.le] at e
          exact (one_lt_mul_of_lt_of_le h.2.1 v.le).trans_eq e.symm
    exact fun ht i hi => a (ht i) i hi le_rfl

theorem escape_iff_recurs {x : ℕ} (hx : 0 < x) :
    Function.Injective (walk x) ↔ ∀ r, ∃ n, r ≤ n ∧ record (walk x n) := by
  constructor
  · intro hi r
    obtain ⟨n,hn,h⟩ := strict_min (gain_escape hx hi) r
    exact ⟨n,hn,record_iff_tail.mpr (fun i hi' => h _ (by omega) hi'.ne')⟩
  · intro h
    obtain ⟨i,_,hr⟩ := h 0
    have hi := injective_of_record (positive hx i) hr
    intro j k e
    apply hi
    rw [← walk_add,←walk_add,Nat.add_comm i j,Nat.add_comm i k,walk_add x j,
      walk_add x k,e]

theorem no_escape_iff :
    (∀ x, 0 < x → ¬ Function.Injective (walk x)) ↔
    ∀ x, 0 < x → ∃ k, ¬ tower x k := by
  constructor
  · intro h x hx
    by_contra! a
    exact h x hx (injective_of_record hx ((record_iff_tower hx).mpr a))
  · intro h x hx i
    obtain ⟨n,_,r⟩ := (escape_iff_recurs hx).mp i 0
    obtain ⟨k,b⟩ := h _ (positive hx n)
    exact b ((record_iff_tower (positive hx n)).mp r k)

theorem finite_gain_visits {x y : ℕ} (hx : 0 < x) :
    {t : ℕ | walk x t = y ∧ 1 < gain x t}.Finite := by
  let A := {t : ℕ | walk x t = y ∧ 1 < gain x t}
  by_cases two : ∃ i ∈ A, ∃ j ∈ A, i < j
  · obtain ⟨i,hi,j,hj,h⟩ := two
    have wi : walk x i = y := hi.1
    have wj : walk x j = y := hj.1
    let d := j-i
    have hd : 0 < d := Nat.sub_pos_of_lt h
    have ret : walk x (i+d) = walk x i := by
      rw [Nat.add_sub_of_le h.le,wj,wi]
    have lap : walk y d = y := by rw [←wi,←walk_add,ret]
    have laps : ∀ k : ℕ, walk x (i+d*k) = y := by
      intro k
      induction k with
      | zero => simpa using wi
      | succ k ih =>
        rw [Nat.mul_succ,←Nat.add_assoc,walk_add x (i+d*k),ih,lap]
    have e := periodic_gain hx hd ret
    obtain ⟨k,hk⟩ := (e.eventually (gt_mem_nhds (by norm_num : (0:ℝ) < 1))).exists
    apply (Set.finite_Iio (i+d*k)).subset
    rintro n ⟨a,b⟩
    change n < _
    by_contra! hn
    let r := n-(i+d*k)
    have u : i+d*k+r = n := Nat.add_sub_of_le hn
    have v : walk y r = y := by rw [←laps k,←walk_add,u,a,laps]
    have yp : (0 : ℝ) < y := by rw [←wi]; exact_mod_cast positive hx i
    have c := lower_gain y r
    rw [v] at c
    have l : gain y r ≤ 1 := (mul_le_mul_iff_of_pos_right yp).mp (by rwa [one_mul])
    have z := gain_add x (i+d*k) r
    rw [u,laps] at z
    exact b.not_ge (z.le.trans ((mul_le_mul_of_nonneg_right hk.le (gain_pos y r).le).trans (by rwa [one_mul])))
  · have a : A.Subsingleton := by
      intro i hi j hj
      rcases lt_trichotomy i j with l|l|l
      · exact False.elim (two ⟨i,hi,j,hj,l⟩)
      · exact l
      · exact False.elim (two ⟨j,hj,i,hi,l⟩)
    exact a.finite

/-- Even if y lies on an unknown positive cycle, its row of first-gain words is finite. -/
theorem finite_row (y : ℕ) :
    {a : ℕ × ℕ | 0 < a.1 ∧ bridge a.1 a.2 ∧ walk a.1 a.2 = y}.Finite := by
  have p : {x : ℕ | 0 < x ∧ x < y}.Finite :=
    (Set.finite_Iio y).subset fun _ h => h.2
  have d := p.biUnion (fun x hx => (finite_gain_visits (y:=y) hx.1).image
    (fun n => (x,n)))
  apply d.subset
  rintro ⟨x,n⟩ ⟨hx,h,e⟩
  exact Set.mem_iUnion₂.mpr ⟨x,⟨hx,by rw [←e]; exact bridge_increase hx h⟩,
      n,⟨e,h.2.1⟩,rfl⟩

end Kepler.Ladder

#print axioms Kepler.Ladder.reciprocal
#print axioms Kepler.Ladder.distortion
#print axioms Kepler.Ladder.gain_escape
#print axioms Kepler.Ladder.bridge_bound
#print axioms Kepler.Ladder.bridge_increase
#print axioms Kepler.Ladder.bridge_next
#print axioms Kepler.Ladder.record_iff_tower
#print axioms Kepler.Ladder.escape_iff_recurs
#print axioms Kepler.Ladder.no_escape_iff
#print axioms Kepler.Ladder.finite_row
