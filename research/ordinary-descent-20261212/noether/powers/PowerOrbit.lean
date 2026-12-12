import PowerArithmetic
import RunTransfer

/-! Comparing unfolded changes with ordinary binary digits. -/
open Finset Runs
open scoped Classical
noncomputable section

namespace PowerChanges.Orbit

abbrev Cell := Σ _ : ℕ, ℕ

def bits (z : ℕ) : ℕ := Nat.log 2 z + 1

def sites (z : ℕ) : Finset ℕ := (range (z+1)).filter (Change z)

def targets (X A : ℕ → ℕ) (N : ℕ) : Finset Cell :=
  (range N).sigma fun t ↦ sites (2^A t * X t)

theorem mem_sites {z j : ℕ} : j ∈ sites z ↔ Change z j := by
  rw [sites,mem_filter,mem_range]
  exact ⟨And.right,fun h ↦ ⟨Nat.lt_succ_of_le (bound_changes h),h⟩⟩

theorem mem_targets {X A : ℕ → ℕ} {N t j : ℕ} : (⟨t,j⟩ : Cell) ∈ targets X A N ↔
    t < N ∧ Change (2^A t * X t) j := by
  simp only [targets,mem_sigma,mem_range,mem_sites]

theorem shift_iff (z a j : ℕ) : Change (2^a*z) (a+j) ↔ Change z j := by
  have h (k : ℕ) : (2^a*z).testBit (a+k) = z.testBit k := by
    simp [Nat.testBit_two_pow_mul]
  unfold Change
  rw [h]
  cases j with
  | zero =>
    rw [ite_eq_left rfl]
    by_cases ha : a = 0
    · simp [ha]
    · rw [Nat.add_zero,ite_eq_right ha,Nat.testBit_two_pow_mul]
      simp [show ¬ a-1 ≥ a by omega]
  | succ i =>
    rw [ite_eq_right (by omega : a+(i+1) ≠ 0),ite_eq_right (by omega : i+1 ≠ 0),
      show a+(i+1)-1=a+i by omega,h,Nat.add_sub_cancel]

theorem shift_ge {z a j : ℕ} (h : Change (2^a*z) j) : a ≤ j := by
  by_contra! ha
  apply h
  simp [Nat.testBit_two_pow_mul,show ¬ j ≥ a by omega,show ¬ j-1 ≥ a by omega]

theorem shift_le (z a : ℕ) : (sites (2^a*z)).card ≤ fullChanges z := by
  change _ ≤ (sites z).card
  refine card_le_card_of_injOn (fun j ↦ j-a) ?_ ?_
  · intro j hj
    have hc := mem_sites.mp hj
    apply mem_sites.mpr
    apply (shift_iff _ a _).mp
    rwa [Nat.add_sub_of_le (shift_ge hc)]
  · intro j hj k hk h
    have := shift_ge (mem_sites.mp hj)
    have := shift_ge (mem_sites.mp hk)
    change j-a=k-a at h
    omega

theorem targets_le (X A : ℕ → ℕ) (N : ℕ) :
    (targets X A N).card ≤ ∑ t ∈ range N, fullChanges (X t) := by
  rw [targets,card_sigma]
  exact sum_le_sum fun t _ ↦ shift_le _ _

theorem bits_eq (n j k : ℕ) : bitAt n j = bitAt n k ↔ n.testBit j = n.testBit k := by
  rw [Nat.testBit_eq_decide_div_mod_eq,Nat.testBit_eq_decide_div_mod_eq]
  simp only [bitAt,decide_eq_decide]
  omega

theorem change_iff (n j : ℕ) : Runs.change n j ↔ Change n (j+1) := by
  rw [Runs.change,Change,ite_eq_right (by omega : j+1 ≠ 0),Nat.add_sub_cancel,
    ne_eq,bits_eq,ne_comm]

theorem top_bit {n : ℕ} (hn : n ≠ 0) : bitAt n (Nat.log 2 n) = 1 := by
  have hlo := Nat.pow_log_le_self 2 hn
  have hhi := Nat.lt_pow_succ_log_self (by decide : 1 < 2) n
  rw [pow_succ'] at hhi
  have hq := Nat.div_eq_of_lt_le (k := 1) (n := 2^Nat.log 2 n)
    (by simpa) (by simpa)
  simp [bitAt,hq]

theorem has_top {n b : ℕ} (hn : n ≠ 0) (hb : b < bits n) :
    ∃ v, flatTop n b v := by
  have ht : ∃ v, bitAt n v ≠ bitAt n b ∧ b < v := by
    by_cases he : bitAt n b = 1
    · refine ⟨bits n,?_,hb⟩
      have hq := Nat.lt_pow_succ_log_self (by decide : 1 < 2) n
      rw [he]
      simp [bitAt,bits,Nat.div_eq_of_lt hq]
    · refine ⟨Nat.log 2 n,by rw [top_bit hn]; exact Ne.symm he,?_⟩
      unfold bits at hb
      have ne : b ≠ Nat.log 2 n := fun e ↦ he (e.symm ▸ top_bit hn)
      omega
  refine ⟨Nat.find ht,(Nat.find_spec ht).2,?_,(Nat.find_spec ht).1⟩
  intro j hj hj'
  by_cases he : j = b
  · rw [he]
  · exact by_contra fun h ↦ Nat.find_min ht hj' ⟨h,by omega⟩

def top (n b : ℕ) : ℕ := if h : ∃ v, flatTop n b v then Classical.choose h else b+1

theorem at_top {n b : ℕ} (hn : n ≠ 0) (hb : b < bits n) : flatTop n b (top n b) := by
  rw [top,dite_eq_left (has_top hn hb)]
  exact Classical.choose_spec _

theorem top_change {n b v : ℕ} (h : flatTop n b v) : Change n v := by
  have hb := h.1
  rw [Change,ite_eq_right (by omega : v ≠ 0),ne_eq,← bits_eq,
    h.2.1 _ (by omega : b ≤ v-1) (by omega)]
  exact h.2.2

end PowerChanges.Orbit

/-! A change at column two alternates on multiplication by three.
This pays for both bottom columns in transferring a square. -/

namespace PowerChanges.Orbit

def inside (s n : ℕ) : Finset ℕ :=
  (range (s+3)).filter (fun j ↦ 2 ≤ j ∧ Change n j)

def square (s d : ℕ) : Finset Cell :=
  (range s).sigma fun i ↦ inside s (3^i*d)

theorem either_two {n : ℕ} (hn : Odd n) : Change n 2 ∨ Change (3*n) 2 := by
  rw [← change_iff n 1,← change_iff (3*n) 1]
  have h := Nat.odd_iff.mp hn
  norm_num [Runs.change,bitAt]
  have h8 : n%8=1 ∨ n%8=3 ∨ n%8=5 ∨ n%8=7 := by omega
  rcases h8 with e|e|e|e <;> omega

theorem two_changes (s : ℕ) {n : ℕ} (hn : Odd n) :
    1 ≤ (inside s n).card + (inside s (3*n)).card := by
  have h (m : ℕ) (hm : Change m 2) : 0 < (inside s m).card :=
    card_pos.mpr ⟨2,mem_filter.mpr ⟨mem_range.mpr (by omega),le_rfl,hm⟩⟩
  rcases either_two hn with he|he <;> have := h _ he <;> omega

theorem inside_paid (s n : ℕ) : changes s n ≤ 2 + (inside s n).card := by
  have sub : (range s).filter (Change n) ⊆ range 2 ∪ inside s n := by
    intro j hj
    obtain ⟨hj,hc⟩ := mem_filter.mp hj
    have hj' := mem_range.mp hj
    rcases lt_or_ge j 2 with h|h
    · exact mem_union.mpr (Or.inl (mem_range.mpr h))
    · exact mem_union.mpr (Or.inr (mem_filter.mpr ⟨mem_range.mpr (by omega),h,hc⟩))
  exact le_trans (card_le_card sub) ((card_union_le _ _).trans (by rw [card_range]))

theorem square_paid {s d : ℕ} (hs : 2 ≤ s) (hd : Odd d) :
    ∑ i ∈ range s, changes s (3^i*d) ≤ 9 * (square s d).card := by
  let f i := (inside s (3^i*d)).card
  have e : (square s d).card = ∑ i ∈ range s, f i := card_sigma _ _
  have h (i : ℕ) : 1 ≤ f i + f (i+1) := by
    unfold f
    rw [pow_succ',mul_assoc]
    exact two_changes _ (((by decide : Odd (3:ℕ)).pow).mul hd)
  have he : s-1+1=s := by omega
  have hlow : s-1 ≤ (∑ i ∈ range (s-1), f i) + ∑ i ∈ range (s-1), f (i+1) := by
    rw [← sum_add_distrib]
    simpa using (sum_le_sum (s := range (s-1)) (fun i _ ↦ h i))
  have hA := sum_range_succ f (s-1)
  have hB := sum_range_succ' f (s-1)
  rw [he] at hA hB
  have hhigh : ∑ i ∈ range s, changes s (3^i*d) ≤ 2*s+∑ i ∈ range s, f i := by
    have hpt := sum_le_sum (s := range s) fun i _ ↦ inside_paid s (3^i*d)
    rw [sum_add_distrib,sum_const,card_range,smul_eq_mul,Nat.mul_comm s] at hpt
    exact hpt
  rw [e]
  omega

def reach (X A : ℕ → ℕ) (s : ℕ) (x y : Cell) : Prop :=
  x.1 ≤ y.1 ∧ y.1 < x.1+s ∧ A x.1 + top (X x.1) x.2 ≤ y.2 ∧
         y.2 < A x.1 + top (X x.1) x.2+s+3

def hit (X A : ℕ → ℕ) (N s : ℕ) (x : Cell) : Finset Cell :=
  (targets X A N).filter (reach X A s x)

structure Steps (X A : ℕ → ℕ) : Prop where
  odd : ∀ t, Odd (X t)
  step : ∀ t, 2^A (t+1) * X (t+1) = 2^A t * (3*X t+1)

variable {X A : ℕ → ℕ} (P : Steps X A)
include P

theorem hit_square {N t b s : ℕ} (hb : b < bits (X t)) (hN : t+s ≤ N)
    (hs : 2*s ≤ top (X t) b - b + 1) :
    ∃ d, Odd d ∧ (square s d).card ≤ (hit X A N s ⟨t,b⟩).card := by
  have hf := at_top (n := X t) (by have := Nat.odd_iff.mp (P.odd t); omega) hb
  obtain ⟨d,hd,htr⟩ := orbit_transfer (fun t ↦ Nat.odd_iff.mp (P.odd t)) P.step hf
  refine ⟨d,Nat.odd_iff.mpr hd,?_⟩
  let v := top (X t) b
  let shift : Cell → Cell := fun p ↦ ⟨t+p.1,A t+v+p.2⟩
  apply card_le_card_of_injOn shift
  · rintro ⟨i,j⟩ h
    obtain ⟨hi,hj⟩ := mem_sigma.mp h
    have hi' : i < s := mem_range.mp hi
    obtain ⟨hw,hmin,hc⟩ := mem_filter.mp hj
    have hw' : j < s+3 := mem_range.mp hw
    change 2 ≤ j at hmin
    change Change (3^i*d) j at hc
    refine mem_filter.mpr ⟨mem_targets.mpr ⟨by dsimp; omega,?_⟩,?_⟩
    · have hl : 2*i+b < top (X t) b := by have := hf.1; omega
      have hq := htr i hl (j-2)
      rw [change_iff,change_iff,show 1+(j-2)+1=j by omega,
        show A t+top (X t) b+1+(j-2)+1=A t+v+j by unfold v; omega] at hq
      exact hq.mpr hc
    · change t ≤ t+i ∧ t+i < t+s ∧ A t+v ≤ A t+v+j ∧ A t+v+j < A t+v+s+3
      omega
  · rintro ⟨i,j⟩ _ ⟨i',j'⟩ _ h
    have h1 := congrArg Sigma.fst h
    have h2 := congrArg (fun p : Cell ↦ (p.2 : ℕ)) h
    change t+i=t+i' at h1
    change A t+v+j=A t+v+j' at h2
    rw [show i=i' by omega,show j=j' by omega]

theorem hit_one {N t b : ℕ} (hb : b < bits (X t)) (ht : t < N) :
    0 < (hit X A N 1 ⟨t,b⟩).card := by
  have hf := at_top (n := X t) (by have := Nat.odd_iff.mp (P.odd t); omega) hb
  let v := top (X t) b
  refine card_pos.mpr ⟨⟨t,A t+v⟩,mem_filter.mpr
    ⟨mem_targets.mpr ⟨ht,(shift_iff _ _ _).mpr (top_change hf)⟩,?_⟩⟩
  change t ≤ t ∧ t < t+1 ∧ A t+v ≤ A t+v ∧ A t+v < A t+v+1+3
  omega

end PowerChanges.Orbit

/-! Assign a scale to every active bit. -/
namespace PowerChanges.Orbit

variable {X A : ℕ → ℕ} {N : ℕ}

def width (X : ℕ → ℕ) (N t : ℕ) := min (bits (X t)) (N-t)

def marks (X : ℕ → ℕ) (N : ℕ) : Finset Cell :=
  (range N).sigma (fun t ↦ range (width X N t))

def age (X : ℕ → ℕ) (N : ℕ) (x : Cell) :=
  (min (top (X x.1) x.2 - x.2) (width X N x.1) + 1)/2

def level (X : ℕ → ℕ) (N : ℕ) (x : Cell) := Nat.log 2 (age X N x)

def pile (X : ℕ → ℕ) (N r : ℕ) : Finset Cell :=
  (marks X N).filter (fun x ↦ level X N x = r)

theorem mem_marks {t b : ℕ} :
    (⟨t,b⟩ : Cell) ∈ marks X N ↔ t < N ∧ b < width X N t := by
  simp only [marks,mem_sigma,mem_range]

theorem age_bound {t b : ℕ} (hm : (⟨t,b⟩ : Cell) ∈ marks X N) :
    0 < age X N ⟨t,b⟩ ∧ age X N ⟨t,b⟩ ≤ width X N t := by
  have h := (mem_marks.mp hm).2
  have ht : b < top (X t) b := by
    unfold top
    split_ifs with hc
    · exact (Classical.choose_spec hc).1
    · omega
  change 0 < (min (top (X t) b - b) (width X N t)+1)/2 ∧
    (min (top (X t) b - b) (width X N t)+1)/2 ≤ width X N t
  omega

theorem level_lt {x : Cell} (hm : x ∈ marks X N) : level X N x < N := by
  rcases x with ⟨t,b⟩
  have h := age_bound hm
  exact lt_of_lt_of_le (Nat.log_lt_self _ h.1.ne')
    (h.2.trans ((min_le_right _ _).trans (Nat.sub_le _ _)))

theorem pile_bounds {r t b : ℕ} (hm : (⟨t,b⟩ : Cell) ∈ pile X N r) :
    t < N ∧ b < width X N t ∧ b < bits (X t) ∧ 2^r ≤ width X N t ∧ t+2^r ≤ N ∧
    2 * 2^r ≤ top (X t) b - b + 1 ∧
    (width X N t < 4 * 2^r ∨ top (X t) b - b < 4 * 2^r) := by
  obtain ⟨hm,he⟩ := mem_filter.mp hm
  obtain ⟨ht,hb⟩ := mem_marks.mp hm
  obtain ⟨hpos,hage⟩ := age_bound hm
  have hlo := Nat.pow_log_le_self 2 hpos.ne'
  have hhi := Nat.lt_pow_succ_log_self (by decide : 1 < 2) (age X N ⟨t,b⟩)
  unfold level at he
  rw [he] at hlo hhi
  rw [pow_succ] at hhi
  have hs := hlo.trans hage
  have hw : width X N t ≤ N-t := min_le_right _ _
  have hbw : width X N t ≤ bits (X t) := min_le_left _ _
  have ha : age X N ⟨t,b⟩ = (min (top (X t) b - b) (width X N t) + 1)/2 := rfl
  omega

theorem hit_bound {r : ℕ} (y : Cell) :
    ((pile X N r).filter fun x ↦ reach X A (2^r) x y).card ≤
      2^r * (8 * 2^r) := by
  let s := 2^r
  let code : Cell → ℕ × ℕ := fun x ↦
    (y.1-x.1, if width X N x.1 < 4*s then x.2 else y.2 - A x.1 - x.2)
  have hpos : 0 < s := by positivity
  have hc : (range s ×ˢ range (8*s)).card = 2^r * (8 * 2^r) := by simp [s]
  rw [← hc]
  refine card_le_card_of_injOn code ?_ ?_
  · rintro ⟨t,b⟩ hm
    obtain ⟨hm,hr⟩ := mem_filter.mp hm
    obtain ⟨_,hb,_,_,_,_,hd⟩ := pile_bounds hm
    change t ≤ y.1 ∧ y.1 < t+s ∧ A t + top (X t) b ≤ y.2 ∧
         y.2 < A t + top (X t) b+s+3 at hr
    change width X N t < 4*s ∨ top (X t) b - b < 4*s at hd
    refine mem_product.mpr ⟨mem_range.mpr ?_,mem_range.mpr ?_⟩
    · change y.1-t < s
      omega
    · change (if width X N t < 4*s then b else y.2-A t-b) < 8*s
      split_ifs <;> omega
  · rintro ⟨t,b⟩ hm ⟨u,c⟩ hn he
    have hr := (mem_filter.mp hm).2
    have hr' := (mem_filter.mp hn).2
    change t ≤ y.1 ∧ y.1 < t+s ∧ A t + top (X t) b ≤ y.2 ∧
         y.2 < A t + top (X t) b+s+3 at hr
    change u ≤ y.1 ∧ y.1 < u+s ∧ A u + top (X u) c ≤ y.2 ∧
         y.2 < A u + top (X u) c+s+3 at hr'
    have he' : y.1-t=y.1-u := (Prod.mk.inj he).1
    obtain rfl : t=u := by omega
    have hv (j : ℕ) : j < top (X t) j := by
      unfold top
      split_ifs with h
      · exact (Classical.choose_spec h).1
      · omega
    have hs : (if width X N t < 4*s then b else y.2-A t-b) =
        (if width X N t < 4*s then c else y.2-A t-c) := (Prod.mk.inj he).2
    have := hv b
    have := hv c
    have heq : b=c := by split_ifs at hs <;> omega
    rw [heq]

end PowerChanges.Orbit

/-! Counting changes by their incidences with dyadic classes. -/
namespace PowerChanges.Orbit

def SquareCost (C R : ℝ) : Prop :=
  ∀ d r : ℕ, Odd d → (2:ℝ)^r * 2^r ≤ C *
      (∑ i ∈ range (2^r), changes (2^r) (3^i*d) : ℕ) * R^r

theorem square_cost (hb : Budget) {ε : ℝ} (he : 0 < ε) :
    ∃ C : ℝ, 1 ≤ C ∧ SquareCost C (2^ε) := by
  obtain ⟨C,hC,h⟩ := score hb he
  refine ⟨max C 1,le_max_right _ _,?_⟩
  intro d r hd
  have h' := h d (2^r) (2^r) hd (by positivity) (by positivity)
  have e : ((2:ℝ)^r)^ε = ((2:ℝ)^ε)^r := by
    rw [← Real.rpow_natCast,← Real.rpow_mul (by norm_num),mul_comm,
      Real.rpow_mul_natCast (by norm_num)]
  rw [min_self,Nat.cast_pow,Nat.cast_ofNat,e] at h'
  exact h'.trans (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_right (le_max_left _ _) (by positivity)) (by positivity))

theorem double_count (s t : Finset Cell) (R : Cell → Cell → Prop)
    (b : ℕ) (h : ∀ y, (s.filter fun x ↦ R x y).card ≤ b) :
    ∑ x ∈ s, (t.filter (R x)).card ≤ b * t.card := by
  simp only [card_filter]
  rw [sum_comm]
  have h' := sum_le_sum (s := t) fun y _ ↦ h y
  simp only [card_filter] at h'
  rw [sum_const,smul_eq_mul,Nat.mul_comm] at h'
  exact h'

variable {X A : ℕ → ℕ} {N : ℕ} {C R : ℝ}

theorem total_hits (X A : ℕ → ℕ) (N r : ℕ) :
    ∑ x ∈ pile X N r, ((hit X A N (2^r) x).card : ℝ) ≤
      2^r * (8 * (2:ℝ)^r) * (targets X A N).card := by
  have h := double_count (pile X N r) (targets X A N)
    (reach X A (2^r)) _ hit_bound
  unfold hit
  exact_mod_cast h

theorem hit_lower (P : Steps X A) (hc : 1 ≤ C) (hr : 1 < R) (h : SquareCost C R)
    {r : ℕ} {x : Cell} (hm : x ∈ pile X N r) :
    (2:ℝ)^r * 2^r ≤ (9*C*R^r) * (hit X A N (2^r) x).card := by
  rcases x with ⟨t,b⟩
  obtain ⟨ht,_,hb,_,hn,hs,_⟩ := pile_bounds hm
  have hc' : 0 < C := by linarith
  have hr' : 0 < R := by linarith
  rcases eq_or_ne r 0 with he|hne
  · subst r
    have hj : (1:ℝ) ≤ (hit X A N 1 ⟨t,b⟩).card := by exact_mod_cast hit_one P hb ht
    rw [pow_zero,pow_zero,pow_zero]
    have := mul_le_mul hc hj zero_le_one hc'.le
    linarith
  · obtain ⟨d,hd,hq⟩ := hit_square P hb hn hs
    have h2 : (2:ℕ) ≤ 2^r := by simpa using
      (Nat.pow_le_pow_right (by decide : 0 < 2) (by omega : 1 ≤ r))
    have hp := (square_paid h2 hd).trans (Nat.mul_le_mul_left 9 hq)
    have hp' : ((∑ i ∈ range (2^r), changes (2^r) (3^i*d) : ℕ) : ℝ) ≤
        9 * (hit X A N (2^r) ⟨t,b⟩).card := by exact_mod_cast hp
    apply le_trans (h d r hd)
    exact le_trans (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hp' hc'.le)
      (by positivity)) (by apply le_of_eq; ring)

theorem pile_cost (P : Steps X A) (hc : 1 ≤ C) (hr : 1 < R) (h : SquareCost C R)
    (N r : ℕ) :
    ((pile X N r).card : ℝ) ≤ 72*C*R^r * (targets X A N).card := by
  have hc' : 0 < C := by linarith
  have hr' : 0 < R := by linarith
  have h1 := sum_le_sum (s := pile X N r) (fun _ hm ↦ hit_lower P hc hr h hm)
  rw [sum_const,nsmul_eq_mul,← mul_sum] at h1
  apply le_of_mul_le_mul_right _ (by positivity : (0:ℝ) < 2^r * 2^r)
  exact h1.trans ((mul_le_mul_of_nonneg_left (total_hits X A N r)
    (by positivity : 0 ≤ 9*C*R^r)).trans (by apply le_of_eq; ring))

end PowerChanges.Orbit

/-! A summable loss over the scales. -/
namespace PowerChanges.Orbit

def price (X : ℕ → ℕ) (N : ℕ) (η : ℝ) (x : Cell) : ℝ :=
  ((width X N x.1 : ℝ)^η)⁻¹

theorem prices (X : ℕ → ℕ) (N : ℕ) (η : ℝ) :
    ∑ x ∈ marks X N, price X N η x =
      ∑ t ∈ range N, (width X N t : ℝ)^(1-η) := by
  rw [marks,sum_sigma]
  apply sum_congr rfl
  intro t ht
  have hpos : 0 < (width X N t : ℝ) := by
    have h : 0 < width X N t := by
      have := mem_range.mp ht
      unfold width bits
      omega
    exact_mod_cast h
  rw [Real.rpow_sub hpos,Real.rpow_one,div_eq_mul_inv]
  unfold price
  simp only [sum_const,card_range,nsmul_eq_mul]

variable {X A : ℕ → ℕ} {N r : ℕ} {η C R : ℝ}

theorem price_le (he : 0 < η) (hR : R = 2^(η/2)) {x : Cell} (hm : x ∈ pile X N r) :
    price X N η x ≤ (R^r * R^r)⁻¹ := by
  have hr : 0 < R := by rw [hR]; positivity
  have hw : (2:ℝ)^r ≤ (width X N x.1 : ℝ) := by
    rcases x with ⟨t,b⟩
    exact_mod_cast (pile_bounds hm).2.2.2.1
  have hwp : 0 < (width X N x.1 : ℝ) := lt_of_lt_of_le (by positivity) hw
  refine (inv_le_inv₀ (by positivity) (by positivity)).mpr ?_
  apply le_trans _ (Real.rpow_le_rpow (by positivity) hw he.le)
  have hv : ((2:ℝ)^r)^(η/2) = R^r := by
    rw [hR,← Real.rpow_natCast,← Real.rpow_mul (by norm_num),
      mul_comm, Real.rpow_mul_natCast (by norm_num)]
  rw [← hv,← Real.rpow_add (by positivity),add_halves]

theorem price_sum (he : 0 < η) (hR : R = 2^(η/2)) (hc : 1 ≤ C)
    (hr : 1 < R) (hs : SquareCost C R) (P : Steps X A) (N r : ℕ) :
    ∑ x ∈ pile X N r, price X N η x ≤ (72*C * (targets X A N).card) * (R⁻¹)^r := by
  have hr' : 0 < R := by linarith
  apply le_trans (sum_le_sum (s := pile X N r) fun x hm ↦ price_le he hR hm)
  rw [sum_const,nsmul_eq_mul]
  apply le_trans (mul_le_mul_of_nonneg_right (pile_cost P hc hr hs N r) (by positivity))
  apply le_of_eq
  rw [inv_pow]
  field_simp

theorem series (hr : 1 < R) (N : ℕ) :
    ∑ r ∈ range N, (R⁻¹)^r ≤ (1-R⁻¹)⁻¹ := by
  have hpos : 0 < 1-R⁻¹ := sub_pos.mpr (inv_lt_one_of_one_lt₀ hr)
  have hr' : 0 < R := by linarith
  rw [← one_div (1-R⁻¹),le_div_iff₀ hpos,geom_sum_mul_neg]
  exact sub_le_self _ (by positivity)

/-- A weighted bound on every finite interval of odd Collatz rows. -/
theorem weighted (hb : Budget) (he : 0 < η) : ∃ D : ℝ, 0 < D ∧
    ∀ X A, Steps X A → ∀ N,
    ∑ t ∈ range N, (width X N t : ℝ)^(1-η) ≤ D * (∑ t ∈ range N, fullChanges (X t) : ℕ) := by
  let R := (2:ℝ)^(η/2)
  have hr : 1 < R := Real.one_lt_rpow (by norm_num) (by positivity)
  obtain ⟨C,hc,hs⟩ := square_cost hb (by positivity : 0 < η/2)
  have hc' : 0 < C := by linarith
  have hpos : 0 < 1-R⁻¹ := sub_pos.mpr (inv_lt_one_of_one_lt₀ hr)
  refine ⟨72*C*(1-R⁻¹)⁻¹,by positivity,?_⟩
  intro X A P N
  have hlevel : ∀ x ∈ marks X N, level X N x ∈ range N :=
    fun _ hm ↦ mem_range.mpr (level_lt hm)
  rw [← prices,← sum_fiberwise_of_maps_to hlevel]
  apply le_trans (sum_le_sum (s := range N) (fun r _ ↦ price_sum he
    (show R=2^(η/2) by rfl) hc hr hs P N r))
  rw [← mul_sum]
  apply le_trans (mul_le_mul_of_nonneg_left (series hr N) (by positivity))
  rw [mul_right_comm]
  exact mul_le_mul_of_nonneg_left (by exact_mod_cast targets_le X A N) (by positivity)

end PowerChanges.Orbit

/-! Consequences of the weighted inequality for intervals and cycles. -/

namespace PowerChanges.Orbit

def OddOrbit (X a : ℕ → ℕ) : Prop :=
  (∀ t, Odd (X t)) ∧ ∀ t, 2^a t * X (t+1) = 3*X t+1

def Bound (η D : ℝ) : Prop :=
  ∀ X a, OddOrbit X a → ∀ N,
    ∑ t ∈ range N, (width X N t : ℝ)^(1-η) ≤ D * (∑ t ∈ range N, fullChanges (X t) : ℕ)

theorem bound (hb : Budget) {η : ℝ} (he : 0 < η) : ∃ D : ℝ, 0 < D ∧ Bound η D := by
  obtain ⟨D,hD,hd⟩ := weighted hb he
  refine ⟨D,hD,?_⟩
  intro X a P
  let A t := ∑ i ∈ range t, a i
  refine hd X A ⟨P.1,fun t ↦ ?_⟩
  unfold A
  rw [sum_range_succ,pow_add,mul_assoc,P.2]

theorem sum_laps {α : Type} [AddCommMonoid α] {f : ℕ → α} {p : ℕ}
    (hf : ∀ t, f (t+p)=f t) (q : ℕ) :
    ∑ t ∈ range (q*p), f t = q • ∑ t ∈ range p, f t := by
  induction q with
  | zero => simp
  | succ q ih =>
    rw [Nat.succ_mul,Nat.add_comm,sum_range_add,succ_nsmul,add_comm _ (∑ t ∈ range p, f t)]
    simp only [show ∀ t, f (p+t)=f t by intro t; rw [Nat.add_comm,hf],ih]

theorem period_width {X : ℕ → ℕ} {p : ℕ} (hp : 0 < p) (hper : ∀ t, X (t+p)=X t) :
    ∃ L : ℕ, ∀ t, bits (X t) ≤ L*p := by
  obtain ⟨L,hL⟩ := ((range p).image fun t ↦ bits (X t)).exists_le
  refine ⟨L,fun t ↦ le_trans ?_ (Nat.le_mul_of_pos_right _ hp)⟩
  induction t using Nat.strong_induction_on with
  | h t ih =>
    rcases lt_or_ge t p with h|h
    · exact hL _ (mem_image_of_mem _ (mem_range.mpr h))
    · have he : X (t-p)=X t := by rw [← hper (t-p),Nat.sub_add_cancel h]
      rw [← he]
      exact ih _ (by omega)

variable {η D : ℝ} {X a : ℕ → ℕ}

theorem cycle (hD : Bound η D) (P : OddOrbit X a)
    {p : ℕ} (hp : 0 < p) (hper : ∀ t, X (t+p)=X t) :
    ∑ t ∈ range p, (bits (X t) : ℝ)^(1-η) ≤ D * (∑ t ∈ range p, fullChanges (X t) : ℕ) := by
  obtain ⟨L,hL⟩ := period_width hp hper
  let f t := (bits (X t) : ℝ)^(1-η)
  let g t := fullChanges (X t)
  let S := ∑ t ∈ range p, f t
  let F : ℝ := (∑ t ∈ range p, g t : ℕ)
  change S ≤ D * F
  have hf : ∀ t, f (t+p)=f t := fun t ↦ by simp [f,hper t]
  have hg : ∀ t, g (t+p)=g t := fun t ↦ by simp [g,hper t]
  have hcost (q : ℕ) : (q:ℝ)*S ≤ D*((q:ℝ)+L)*F := by
    let N := (q+L)*p
    have hsub : range (q*p) ⊆ range N := range_mono (by unfold N; rw [Nat.add_mul]; omega)
    have he : (q:ℝ)*S = ∑ t ∈ range (q*p), (width X N t : ℝ)^(1-η) := by
      have ht := sum_laps hf q
      rw [nsmul_eq_mul] at ht
      rw [show (q:ℝ)*S = ∑ t ∈ range (q*p), f t by exact ht.symm]
      refine sum_congr rfl fun t hm ↦ ?_
      have h := mem_range.mp hm
      have hm' : bits (X t) ≤ N-t := by
        unfold N
        rw [Nat.add_mul]
        have := hL t
        omega
      rw [width,min_eq_left hm']
    rw [he]
    apply le_trans (sum_le_sum_of_subset_of_nonneg hsub (fun t _ _ ↦ by positivity))
    apply le_trans (hD X a P N)
    change D * (↑(∑ t ∈ range ((q+L)*p), g t) : ℝ) ≤ _
    rw [sum_laps hg (q+L),smul_eq_mul,Nat.cast_mul,Nat.cast_add,← mul_assoc]
  by_contra! hbad
  obtain ⟨q,hq⟩ := exists_nat_gt (D*L*F/(S-D*F))
  have hq' := (div_lt_iff₀ (sub_pos.mpr hbad)).mp hq
  linarith [hcost q]

theorem high (hD : Bound η D) (P : OddOrbit X a) (hη : 0 < η) (hu : η ≤ 1)
    {H : ℕ} (hp : 0 < H) (hh : ∀ t < H, H ≤ bits (X t)) :
    (H:ℝ)^(2-η) ≤ 4*D*(∑ t ∈ range H, fullChanges (X t) : ℕ) := by
  let M := (H+1)/2
  have hM : M ≤ H := by unfold M; omega
  have h2 : (H:ℝ) ≤ 2*M := by exact_mod_cast (show H ≤ 2*M by unfold M; omega)
  have he : 0 ≤ 1-η := by linarith
  have hlow : (M:ℝ)*(M:ℝ)^(1-η) ≤ ∑ t ∈ range H, (width X H t : ℝ)^(1-η) := by
    apply le_trans _ (sum_le_sum_of_subset_of_nonneg (range_mono hM) (fun t _ _ ↦ by positivity))
    have hx : (M:ℝ)*(M:ℝ)^(1-η) = ∑ _t ∈ range M, (M:ℝ)^(1-η) := by
      rw [sum_const,card_range,nsmul_eq_mul]
    rw [hx]
    refine sum_le_sum fun t ht ↦ ?_
    have ht' := mem_range.mp ht
    have hw : M ≤ width X H t := by
      have := hh t (by omega)
      unfold width
      unfold M at *
      omega
    exact Real.rpow_le_rpow (by positivity) (by exact_mod_cast hw) he
  have hpow : (H:ℝ)^(1-η) ≤ 2*(M:ℝ)^(1-η) := by
    apply le_trans (Real.rpow_le_rpow (by positivity) h2 he)
    rw [Real.mul_rpow (by norm_num) (by positivity)]
    apply mul_le_mul_of_nonneg_right _ (by positivity)
    exact le_trans (Real.rpow_le_rpow_of_exponent_le (by norm_num : (1:ℝ) ≤ 2)
      (by linarith : 1-η ≤ 1)) (Real.rpow_one _).le
  have hp' : 0 < (H:ℝ) := by exact_mod_cast hp
  rw [show (2:ℝ)-η=1+(1-η) by ring,Real.rpow_add hp',Real.rpow_one]
  apply le_trans (mul_le_mul h2 hpow (by positivity) (by positivity))
  linarith [hlow.trans (hD X a P H)]

end PowerChanges.Orbit

namespace PowerChanges

open Orbit

/-- For every positive exponent loss there is one constant giving a
weighted bound on every finite trajectory, an almost quadratic bound
on every interval of tall rows, and the full weighted cycle bound.
All bit lengths and changes are those of the unshifted odd integers. -/
theorem orbit {η : ℝ} (he : 0 < η) :
    ∃ D : ℝ, 0 < D ∧ ∀ X a : ℕ → ℕ, (∀ t, Odd (X t)) →
      (∀ t, 2^a t * X (t+1) = 3*X t+1) →
      (∀ N, ∑ t ∈ range N, ((min (bits (X t)) (N-t) : ℕ) : ℝ)^(1-η) ≤
             D * (∑ t ∈ range N, fullChanges (X t) : ℕ)) ∧
      (η ≤ 1 → ∀ H : ℕ, 0 < H → (∀ t < H, H ≤ bits (X t)) →
             (H:ℝ)^(2-η) ≤ 4*D*(∑ t ∈ range H, fullChanges (X t) : ℕ)) ∧
      (∀ p : ℕ, 0 < p → (∀ t, X (t+p)=X t) →
             ∑ t ∈ range p, (bits (X t) : ℝ)^(1-η) ≤
             D * (∑ t ∈ range p, fullChanges (X t) : ℕ)) := by
  obtain ⟨D,hp,hd⟩ := Orbit.bound Small.budget he
  refine ⟨D,hp,?_⟩
  intro X a ho hs
  have P : OddOrbit X a := ⟨ho,hs⟩
  exact ⟨hd X a P,fun hu _ hH hh ↦ high hd P he hu hH hh,
    fun _ hp hper ↦ cycle hd P hp hper⟩

end PowerChanges

#print axioms PowerChanges.orbit
