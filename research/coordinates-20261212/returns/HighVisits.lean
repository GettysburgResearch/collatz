import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Data.Fintype.Order
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
Exact odd cycles and the lower bound on visits above the minimum in HIGH.md.
The cycle hypotheses below give one simple closed list of odd states, the
binary clock at each step, and the two factorizations p = g*P and A = g*B.
-/

open Finset

namespace ReturnSheets

variable {g : ℕ}

/-- Rank, beginning at zero, of one entry of a row. -/
def rank (z : Fin g → ℕ) (i : Fin g) : ℕ :=
  (univ.filter fun k => z k < z i).card

theorem rank_lt (z : Fin g → ℕ) (i : Fin g) : rank z i < g := by
  apply lt_of_lt_of_eq _ (card_fin g)
  apply card_lt_card
  refine ⟨filter_subset _ _, ?_⟩
  intro h
  simpa using h (mem_univ i)

theorem rank_increases {z : Fin g → ℕ} {i k : Fin g} (h : z i < z k) :
    rank z i < rank z k := by
  apply card_lt_card
  refine ⟨?_, ?_⟩
  · intro a ha
    exact mem_filter.mpr ⟨mem_univ _, lt_trans (mem_filter.mp ha).2 h⟩
  · intro he
    have hi : i ∈ univ.filter (fun a => z a < z k) := by simp [h]
    simpa using he hi

theorem rank_strict {z : Fin g → ℕ} {i k : Fin g} (h : rank z i < rank z k) :
    z i < z k := by
  rcases lt_trichotomy (z i) (z k) with a|a|a
  · exact a
  · unfold rank at h
    simp only [a, lt_self_iff_false] at h
  · exact False.elim ((not_lt_of_ge h.le) (rank_increases a))

theorem rank_surj {z : Fin g → ℕ} (hz : Function.Injective z) {j : ℕ} (hj : j < g) :
    ∃ k, rank z k = j := by
  let f : Fin g → Fin g := fun k => ⟨rank z k, rank_lt z k⟩
  have hf : Function.Injective f := by
    intro i k h
    have he : rank z i = rank z k := congrArg Fin.val h
    apply hz
    rcases lt_trichotomy (z i) (z k) with a|a|a
    · exact False.elim ((ne_of_lt (rank_increases a)) he)
    · exact a
    · exact False.elim ((ne_of_lt (rank_increases a)) he.symm)
  obtain ⟨k,hk⟩ := Finite.surjective_of_injective hf ⟨j,hj⟩
  exact ⟨k, congrArg Fin.val hk⟩

def rotate (k : Fin g) : Fin g :=
  ⟨(k.val + 1) % g, Nat.mod_lt _ (Nat.zero_lt_of_lt k.isLt)⟩

theorem rotate_inj : Function.Injective (@rotate g) := by
  intro i k h
  have he := congrArg Fin.val h
  change (i.val + 1) % g = (k.val + 1) % g at he
  have hv (x : Fin g) : (x.val + 1) % g = if x.val + 1 = g then 0 else x.val + 1 := by
    split
    · rename_i e
      simp [e]
    · exact Nat.mod_eq_of_lt (by omega)
  rw [hv,hv] at he
  split_ifs at he <;> apply Fin.ext <;> omega

theorem rotate_all {S : Fin g → Prop} (h : ∀ k, S k → S (rotate k))
    (i : Fin g) (hi : S i) : ∀ k, S k := by
  have hg : 0 < g := Nat.zero_lt_of_lt i.isLt
  have hr (n : ℕ) : S ⟨(i.val+n)%g,Nat.mod_lt _ hg⟩ := by
    induction n with
    | zero => simpa [Nat.mod_eq_of_lt i.isLt]
    | succ n ih =>
      have hh := h _ ih
      unfold rotate at hh
      simpa [Nat.mod_add_mod,Nat.add_assoc] using hh
  intro k
  have hh := hr (g-i.val + k.val)
  have e : (i.val + (g-i.val+k.val))%g = k.val := by
    rw [show i.val + (g-i.val+k.val) = k.val + g by omega]
    simp [Nat.mod_eq_of_lt k.isLt]
  simpa [e] using hh

theorem rank_close {z w : Fin g → ℕ} {D : ℕ} (hD : 0 < D)
    (h : ∀ k, w k = D * z (rotate k)) (i : Fin g) :
    rank w i = rank z (rotate i) := by
  unfold rank
  apply card_bij (fun a _ => rotate a)
  · intro a ha
    simpa [h,Nat.mul_lt_mul_left hD] using ha
  · exact fun _ _ _ _ hEq => rotate_inj hEq
  · intro b hb
    obtain ⟨a, rfl⟩ := Finite.surjective_of_injective rotate_inj b
    exact ⟨a, by simpa [h,Nat.mul_lt_mul_left hD] using hb, rfl⟩

/-- Without a crossing, every entry of a lower set remains in the lower set. -/
theorem preserve_lower {z w : Fin g → ℕ} {j : ℕ}
    (hz : Function.Injective z) (hj : j < g)
    (h : ∀ i k, rank z i < j → j ≤ rank z k → w i ≤ w k)
    (i : Fin g) (hi : rank z i < j) : rank w i < j := by
  obtain ⟨k,hk⟩ := rank_surj hz hj
  apply lt_of_lt_of_eq _ hk
  apply card_lt_card
  refine ⟨?_, ?_⟩
  · intro a ha
    have hw := (mem_filter.mp ha).2
    have hal : rank z a < j := lt_of_not_ge fun ge => (not_lt_of_ge (h i a hi ge)) hw
    exact mem_filter.mpr ⟨mem_univ _,rank_strict (lt_of_lt_of_eq hal hk.symm)⟩
  · intro he
    have hi' : i ∈ univ.filter (fun a => z a < z k) :=
      mem_filter.mpr ⟨mem_univ _,rank_strict (lt_of_lt_of_eq hi hk.symm)⟩
    simpa using he hi'

/-- One crossing at each rank cut, on a row that can depend on the cut. -/
theorem crosses {P D j : ℕ} (V : ℕ → Fin g → ℕ)
    (hv : ∀ r < P, Function.Injective (V r))
    (hp : 0 < P) (hD : 0 < D) (h : ∀ k, V P k = D * V 0 (rotate k))
    (hj : j < g) (hpos : 0 < j) :
    ∃ r < P, ∃ i k, rank (V r) i < j ∧ j ≤ rank (V r) k ∧
           V (r+1) k < V (r+1) i := by
  by_contra hbad
  have hh (r : ℕ) (hr : r < P) (i k : Fin g)
      (hi : rank (V r) i < j) (hk : j ≤ rank (V r) k) :
      V (r+1) i ≤ V (r+1) k :=
    le_of_not_gt fun hw => hbad ⟨r,hr,i,k,hi,hk,hw⟩
  have keep (i : Fin g) (hi : rank (V 0) i < j) : rank (V 0) (rotate i) < j := by
    rw [←rank_close hD h i]
    have H (r : ℕ) (hr : r ≤ P) : rank (V r) i < j := by
      induction r with
      | zero => exact hi
      | succ r ih =>
        exact preserve_lower (hv r hr) hj (hh r hr) i (ih (by omega))
    exact H P le_rfl
  obtain ⟨i,hi⟩ := rank_surj (hv 0 hp) (lt_trans hpos hj)
  obtain ⟨k,hk⟩ := rank_surj (hv 0 hp) hj
  exact (ne_of_lt (rotate_all keep i (lt_of_eq_of_lt hi hpos) k)) hk

/-- Distinct odd parts cannot label the same dyadic point. -/
theorem odd_parts {u v x y : ℕ} (hx : x % 2 = 1) (hy : y % 2 = 1)
    (h : 2^u * x = 2^v * y) : x = y := by
  have hle {a b z w : ℕ} (hz : z % 2 = 1)
      (he : 2^a * z = 2^b * w) : b ≤ a := by
    by_contra hl
    obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le (show a+1 ≤ b by omega)
    rw [hd, Nat.add_assoc, Nat.pow_add, Nat.mul_assoc] at he
    have h1 := Nat.mul_left_cancel (Nat.two_pow_pos a) he
    rw [Nat.add_comm 1, Nat.pow_succ, Nat.mul_comm (2^d), Nat.mul_assoc] at h1
    omega
  have hu := hle hx h
  have hv := hle hy h.symm
  rw [show v = u by omega] at h
  exact Nat.mul_left_cancel (Nat.two_pow_pos u) h

/-- An input occurs strictly inside an earlier jump on the row. -/
def Witness (s y : ℕ) : Prop :=
  y % 2 = 1 ∧ ∃ x ≥ s, x % 2 = 1 ∧ ∃ d v : ℕ, y = 2^d * x + v ∧
    0 < v ∧ 3*v+1 < 2^d

theorem raw_witness {s x y u w : ℕ} (hx : x % 2 = 1) (hy : y % 2 = 1)
    (hs : s ≤ x) (hl : 2^u*x < 2^w*y)
    (hh : 3 * (2^w*y) < 2^u * (3*x+1))
    (hne : 2^w * (3*y+1) ≠ 2^u * (3*x+1)) :
    Witness s y := by
  have huw : w ≤ u := by
    by_contra h
    obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le (show u ≤ w by omega)
    rw [hd, Nat.pow_add, Nat.mul_assoc] at hl hh
    have hxl := (Nat.mul_lt_mul_left (Nat.two_pow_pos u)).mp hl
    rw [←Nat.mul_assoc, Nat.mul_comm 3, Nat.mul_assoc] at hh
    have hxh := (Nat.mul_lt_mul_left (Nat.two_pow_pos u)).mp hh
    omega
  obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le huw
  rw [hd, Nat.pow_add, Nat.mul_assoc] at hl hh hne
  have hxl := (Nat.mul_lt_mul_left (Nat.two_pow_pos w)).mp hl
  rw [←Nat.mul_assoc, Nat.mul_comm 3, Nat.mul_assoc] at hh
  have hxh := (Nat.mul_lt_mul_left (Nat.two_pow_pos w)).mp hh
  have hneq : 3*y+1 ≠ 2^d*(3*x+1) := fun h => hne (congrArg (2^w * ·) h)
  have expand : 2^d*(3*x+1) = 3*(2^d*x)+2^d := by ring
  exact ⟨hy,x,hs,hx,d,y-2^d*x,by omega,by omega,by omega⟩

theorem three_cases {s y : ℕ} (_hs : 0 < s) (hw : Witness s y) :
    (∃ x ≥ s, x%2 = 1 ∧ y = 8*x+1) ∨
    (∃ x ≥ s, x%2 = 1 ∧ (y = 16*x+1 ∨ y = 16*x+3)) ∨
    32*s < y := by
  obtain ⟨hy,x,hx,hox,d,v,he,hv,hh⟩ := hw
  by_cases hb : d ≤ 2
  · have hu := Nat.pow_le_pow_right (show 0 < 2 by decide) hb
    norm_num at hu
    omega
  by_cases h3 : d = 3
  · subst d
    norm_num at he hh
    exact Or.inl ⟨x,hx,hox,by omega⟩
  by_cases h4 : d = 4
  · subst d
    norm_num at he hh
    exact Or.inr (Or.inl ⟨x,hx,hox,by omega⟩)
  have hu := Nat.pow_le_pow_right (show 0 < 2 by decide) (show 5 ≤ d by omega)
  have hm := Nat.mul_le_mul hu hx
  norm_num at hm
  exact Or.inr (Or.inr (by omega))

def OddStep (x y : ℕ) : Prop := y % 2 = 1 ∧ ∃ a : ℕ, 3*x+1 = 2^a * y

theorem odd_step_unique {x y z a : ℕ} (h : OddStep x y)
    (hz : z % 2 = 1) (he : 3*x+1 = 2^a*z) : y = z := by
  obtain ⟨hy,_,hh⟩ := h
  exact odd_parts hy hz (hh.symm.trans he)

theorem first_region {s y z w : ℕ} (hs : 0 < s) (hw : Witness s y) (hl : y < 16*s)
    (h1 : OddStep y z) (h2 : OddStep z w) :
    9*s+2 ≤ w ∧ w ≤ 18*s ∧ w%3 = 2 := by
  obtain ⟨x,hx,hox,he⟩ | ⟨x,hx,hox,he⟩ | ht := three_cases hs hw
  · have hz := odd_step_unique (z := 6*x+1) (a := 2) h1 (by omega) (by omega)
    have hh := odd_step_unique (z := 9*x+2) (a := 1) h2 (by omega) (by omega)
    omega
  · omega
  · omega

theorem second_region {s y z : ℕ} (hs : 0 < s) (hw : Witness s y)
    (hl : 16*s ≤ y) (hu : y ≤ 18*s) (h1 : OddStep y z) :
    9*s+2 ≤ z ∧ (z%3 = 1 ∨ 18*s < z) ∧ (z ≤ 18*s ∨ ¬ Witness s z) := by
  obtain ⟨x,hx,hox,he⟩ | ⟨x,hx,hox,he | he⟩ | ht := three_cases hs hw
  · have hz := odd_step_unique (z := 6*x+1) (a := 2) h1 (by omega) (by omega)
    omega
  · have hz := odd_step_unique (z := 12*x+1) (a := 2) h1 (by omega) (by omega)
    omega
  · have hz := odd_step_unique (z := 24*x+5) (a := 1) h1 (by omega) (by omega)
    refine ⟨by omega,by omega, Or.inr ?_⟩
    intro hbad
    obtain ⟨u,hu,hou,hue⟩ | ⟨u,hu,hou,hue⟩ | ht := three_cases hs hbad <;> omega
  · omega

variable {p s : ℕ}

/-- This maps a position, not just a numerical value. -/
def assign (s : ℕ) (x : Fin p → ℕ) (i : Fin p) : Fin p :=
  if x i < 16*s then rotate (rotate i) else
    if x i ≤ 18*s then rotate i else i

theorem assign_bound {x : Fin p → ℕ} (hs : 0 < s)
    (hf : ∀ i, OddStep (x i) (x (rotate i))) {i : Fin p} (h : Witness s (x i)) :
    9*s+2 ≤ x (assign s x i) := by
  unfold assign
  split
  · rename_i hl
    exact (first_region hs h hl (hf i) (hf (rotate i))).1
  · rename_i hl
    split
    · rename_i hu
      exact (second_region hs h (by omega) hu (hf i)).1
    · omega

theorem assign_inj {x : Fin p → ℕ} (hs : 0 < s)
    (hf : ∀ i, OddStep (x i) (x (rotate i))) {i k : Fin p}
    (hi : Witness s (x i)) (hk : Witness s (x k))
    (he : assign s x i = assign s x k) : i = k := by
  unfold assign at he
  split_ifs at he with i1 k1 k2 i2 k3 k4
  · exact rotate_inj (rotate_inj he)
  · have a := first_region hs hi i1 (hf i) (hf (rotate i))
    have b := second_region hs hk (by omega) k2 (hf k)
    rw [he] at a
    omega
  · have a := first_region hs hi i1 (hf i) (hf (rotate i))
    rw [he] at a
    omega
  · have b := first_region hs hk k3 (hf k) (hf (rotate k))
    have a := second_region hs hi (by omega) i2 (hf i)
    rw [he] at a
    omega
  · exact rotate_inj he
  · have a := second_region hs hi (by omega) i2 (hf i)
    rw [he] at a
    exact False.elim (a.2.2.elim (by omega) (fun e => e hk))
  · have b := first_region hs hk (by assumption) (hf k) (hf (rotate k))
    rw [←he] at b
    omega
  · have b := second_region hs hk (by omega) (by assumption) (hf k)
    rw [←he] at b
    exact False.elim (b.2.2.elim (by omega) (fun e => e hi))
  · exact he

variable {P B : ℕ}

/-- A supplied odd cycle, with time indexed from zero. Only the first g*P
steps and their endpoint are used. Odd endpoints force the correct division
counts. It is enough that g divide both clock totals. -/
structure OddLap (g P B s : ℕ) where
  x : ℕ → ℕ
  E : ℕ → ℕ
  positive : 0 < P
  floor_pos : 0 < s
  floor_bound : ∀ i < g*P, s ≤ x i
  odd : ∀ i < g*P, x i % 2 = 1
  simple : ∀ i < g*P, ∀ j < g*P, x i = x j → i = j
  close : x (g*P) = x 0
  first : E 0 = 0
  last : E (g*P) = g*B
  edge : ∀ i < g*P, ∃ a : ℕ, E (i+1) = E i + a ∧ 3*x i+1 = 2^a*x (i+1)

namespace OddLap

variable (C : OddLap g P B s)

def state (i : Fin (g*P)) : ℕ := C.x i.val

theorem state_step (i : Fin (g*P)) : OddStep (C.state i) (C.state (rotate i)) := by
  obtain ⟨a,_,ha⟩ := C.edge i.val i.isLt
  refine ⟨C.odd _ (rotate i).isLt,a,?_⟩
  have h : C.state (rotate i) = C.x (i.val+1) := by
    unfold state rotate
    dsimp
    by_cases e : i.val+1 = g*P
    · simp [e, C.close]
    · rw [Nat.mod_eq_of_lt (show i.val + 1 < g*P by omega)]
  rw [h]
  exact ha

def idx (P r : ℕ) (k : Fin g) := r + k.val*P

def grade (r : ℕ) (k : Fin g) := C.E (idx P r k) + (g-k.val)*B

def point (r : ℕ) (k : Fin g) := 2^(C.grade r k) * C.x (idx P r k)

theorem idx_lt (_hp : 0 < P) {r : ℕ} (hr : r < P) (k : Fin g) :
    idx P r k < g*P := by
  have h := Nat.mul_le_mul_right P (show k.val+1 ≤ g from k.isLt)
  unfold idx
  rw [Nat.add_mul,Nat.one_mul] at h
  omega

theorem idx_inj {r t : ℕ} {i k : Fin g} (hr : r < P) (ht : t < P)
    (he : idx P r i = idx P t k) : r = t ∧ i = k := by
  unfold idx at he
  have e := congrArg (·%P) he
  simp only [Nat.add_mul_mod_self_right,Nat.mod_eq_of_lt hr,Nat.mod_eq_of_lt ht] at e
  exact ⟨e,Fin.ext (Nat.mul_right_cancel (show 0 < P by omega)
    (show i.val*P = k.val*P by omega))⟩

theorem unique_point {r : ℕ} (hr : r < P) : Function.Injective (C.point r) := by
  intro i k he
  have h1 := idx_lt C.positive hr i
  have h2 := idx_lt C.positive hr k
  have h := C.simple _ h1 _ h2 (odd_parts (C.odd _ h1) (C.odd _ h2) he)
  exact (idx_inj hr hr h).2

theorem point_close (k : Fin g) :
    C.point P k = 2^B * C.point 0 (rotate k) := by
  have e : idx P P k = (k.val+1)*P := by unfold idx; ring
  unfold point grade
  rw [e, ←Nat.mul_assoc, ←Nat.pow_add]
  by_cases he : k.val+1 = g
  · have h0 : (rotate k).val = 0 := by simp [rotate,he]
    have hi : idx P 0 (rotate k) = 0 := by simp [idx,h0]
    rw [he, C.last, C.close, hi, C.first, h0, show g-k.val = 1 by omega]
    simp [Nat.add_comm]
  · have hk : (rotate k).val = k.val+1 :=
      Nat.mod_eq_of_lt (show k.val+1 < g by omega)
    have hi : idx P 0 (rotate k) = (k.val+1)*P := by simp [idx,hk]
    rw [hi,hk,show g-k.val = (g-(k.val+1))+1 by omega,Nat.add_mul (g-(k.val+1)) 1 B]
    simp only [Nat.one_mul]
    congr 2
    omega

theorem unique_next {r : ℕ} (hr : r < P) : Function.Injective (C.point (r+1)) := by
  by_cases he : r+1 = P
  · rw [he]
    intro i k hij
    rw [C.point_close, C.point_close] at hij
    exact rotate_inj (C.unique_point C.positive (Nat.mul_left_cancel (Nat.two_pow_pos B) hij))
  · exact C.unique_point (by omega)

/-- One common scale has removed the dyadic denominators on every row. -/
theorem point_step {r : ℕ} (hr : r < P) (k : Fin g) :
    C.point (r+1) k = 2^(C.grade r k) * (3*C.x (idx P r k)+1) := by
  obtain ⟨a,hE,hx⟩ := C.edge _ (idx_lt C.positive hr k)
  have he : idx P (r+1) k = idx P r k + 1 := by unfold idx; omega
  unfold point grade
  rw [he,hE,hx,Nat.add_right_comm (C.E _) a,Nat.pow_add _ _ a,Nat.mul_assoc]


theorem point_step_lt {r : ℕ} (hr : r < P) (k : Fin g) :
    3*C.point r k < C.point (r+1) k := by
  rw [C.point_step hr k]
  unfold point
  rw [Nat.mul_add, Nat.mul_one, ←Nat.mul_assoc 3, Nat.mul_comm 3,
      Nat.mul_assoc]
  exact Nat.lt_add_of_pos_right (Nat.two_pow_pos _)

def siteRank (i : Fin (g*P)) : ℕ :=
  rank (C.point (i.val%P)) ⟨i.val/P,(Nat.div_lt_iff_lt_mul C.positive).mpr i.isLt⟩

theorem site_eq {r : ℕ} (hr : r < P) (k : Fin g) :
    C.siteRank ⟨idx P r k, idx_lt C.positive hr k⟩ = rank (C.point r) k := by
  have hp := C.positive
  have h : (idx P r k)/P = k.val ∧ (idx P r k)%P = r :=
    (Nat.div_mod_unique hp).mpr ⟨by unfold idx; ring,hr⟩
  unfold siteRank
  dsimp
  simp [h.1,h.2]

theorem cut_site (j : Fin (g-1)) :
    ∃ i : Fin (g*P), Witness s (C.state i) ∧ C.siteRank i = j.val+1 := by
  have hj : j.val+1 < g := by omega
  obtain ⟨r,hr,a,b,ha,hb,he⟩ :=
    crosses C.point (fun r hr => C.unique_point hr) C.positive
      (Nat.two_pow_pos B) C.point_close hj (Nat.succ_pos _)
  obtain ⟨k,hk⟩ := rank_surj (C.unique_point hr) hj
  have h1 : C.point r a < C.point r k := rank_strict (by omega)
  have h2 : C.point r k ≤ C.point r b := by
    by_contra hh
    have hn := rank_increases (lt_of_not_ge hh)
    omega
  have h3 := lt_trans (lt_of_le_of_lt (Nat.mul_le_mul_left 3 h2)
            (C.point_step_lt hr b)) he
  have h4 : C.point (r+1) k ≠ C.point (r+1) a := by
    intro e
    exact (ne_of_lt h1).symm (congrArg (C.point r) (C.unique_next hr e))
  rw [C.point_step hr a] at h3 h4
  rw [C.point_step hr k] at h4
  have hk' := idx_lt C.positive hr k
  have ha' := idx_lt C.positive hr a
  exact ⟨⟨idx P r k, hk'⟩, raw_witness (C.odd _ ha') (C.odd _ hk')
     (C.floor_bound _ ha') h1 h3 h4, (C.site_eq hr k).trans hk⟩

/-- Exact count of sites selected from one closed primitive odd list. -/
theorem high_visits :
    g - 1 ≤ (univ.filter fun i : Fin (g*P) => 9*s+2 ≤ C.state i).card := by
  choose w hw hr using C.cut_site
  let F : Fin (g-1) → Fin (g*P) := fun j => assign s C.state (w j)
  have hinj : Function.Injective F := by
    intro i j he
    have h := assign_inj C.floor_pos C.state_step (hw i) (hw j) he
    have h' := congrArg C.siteRank h
    rw [hr i, hr j] at h'
    exact Fin.ext (by omega)
  apply le_trans (card_fin (g-1)).ge
  apply card_le_card_of_injOn F
  · intro j _
    exact mem_filter.mpr ⟨mem_univ _, assign_bound C.floor_pos C.state_step (hw j)⟩
  · exact hinj.injOn

end OddLap

#print axioms OddLap.high_visits

end ReturnSheets
