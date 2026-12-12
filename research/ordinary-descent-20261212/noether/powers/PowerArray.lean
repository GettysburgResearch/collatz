module
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Data.Nat.Log
public import Mathlib.Algebra.BigOperators.Group.Finset.Sigma

@[expose] public section

/-! Duration counts in a finite rectangle. Columns number from zero. -/
open Finset
open scoped Classical
noncomputable section

namespace PowerChanges

theorem count {α β : Type*} (s : Finset α) (t : Finset β)
    (R : α → β → Prop) [∀ x y, Decidable (R x y)] (a b : ℕ)
    (lo : ∀ x ∈ s, a ≤ (t.filter (R x)).card)
    (hi : ∀ y ∈ t, (s.filter (fun x ↦ R x y)).card ≤ b) :
    a * s.card ≤ b * t.card := by
  calc
    _ = ∑ _x ∈ s, a := by simp [Nat.mul_comm]
    _ ≤ ∑ x ∈ s, (t.filter (R x)).card := sum_le_sum lo
    _ = ∑ y ∈ t, (s.filter (fun x ↦ R x y)).card := by
      simp only [card_filter]
      exact sum_comm
    _ ≤ ∑ _y ∈ t, b := sum_le_sum hi
    _ = _ := by simp [Nat.mul_comm]

/-- L q t j asserts a vertical segment through time t+q, including both ends. -/
structure ArrayLaw (L : ℕ → ℕ → ℕ → Prop) : Prop where
  recur : ∀ q t j, L (q+1) t j ↔ L 0 t j ∧ L q (t+1) j
  cap : ∀ q t j, L q t j → q < j+1

variable (L : ℕ → ℕ → ℕ → Prop)

def Birth (q t j : ℕ) : Prop := L q t j ∧ (t = 0 ∨ ¬ L 0 (t-1) j)

def shortRows (m K q : ℕ) : Finset (ℕ × ℕ) :=
  ((range m) ×ˢ (range K)).filter fun x ↦ ¬ L q x.1 x.2

def births (m K q : ℕ) : Finset (ℕ × ℕ) :=
  ((range m) ×ˢ (range K)).filter fun x ↦ Birth L q x.1 x.2

def S (m K q : ℕ) : ℕ := (shortRows L m K q).card

@[simp] lemma mem_shortRows {m K q t j : ℕ} :
    (t,j) ∈ shortRows L m K q ↔ (t < m ∧ j < K) ∧ ¬ L q t j := by
  simp [shortRows]

@[simp] lemma mem_births {m K q t j : ℕ} :
    (t,j) ∈ births L m K q ↔ (t < m ∧ j < K) ∧ Birth L q t j := by
  simp [births]

namespace ArrayLaw

variable {L} (h : ArrayLaw L)
include h

theorem full (m K q : ℕ) (hk : K ≤ q) : S L m K q = m*K := by
  suffices shortRows L m K q = (range m) ×ˢ (range K) by
    simp [S, this]
  ext ⟨t,j⟩
  simp only [mem_shortRows, mem_product, mem_range]
  exact ⟨And.left,fun hm ↦ ⟨hm, fun hl ↦ by have := h.cap _ _ _ hl; omega⟩⟩

theorem before {q t j : ℕ} (hl : L q t j) : L 0 t j := by
  cases q with
  | zero => exact hl
  | succ q => exact ((h.recur q t j).mp hl).1

theorem mono {q r t j : ℕ} (hl : L q t j) (hr : r ≤ q) : L r t j := by
  induction r generalizing q t with
  | zero => exact h.before hl
  | succ r ih =>
    obtain ⟨q, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : q ≠ 0)
    have hq := (h.recur _ _ _).mp hl
    exact (h.recur _ _ _).mpr ⟨hq.1, ih hq.2 (by omega)⟩

theorem along {q t j : ℕ} (hl : L q t j) (v : ℕ) (hv : v ≤ q) : L 0 (t+v) j := by
  induction v generalizing q t with
  | zero => exact h.before hl
  | succ v ih =>
    obtain ⟨q, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : q ≠ 0)
    rw [show t+v.succ = t+1+v by omega]
    exact ih ((h.recur q t j).mp hl).2 (by omega)

theorem spaced {q t u j : ℕ} (ht : Birth L q t j) (hu : Birth L q u j)
    (htu : t < u) : t+q < u := by
  by_contra! hv
  have hh := h.along ht.1 (u-1-t) (by omega)
  rw [show t+(u-1-t) = u-1 by omega] at hh
  exact (hu.2.resolve_left (by omega)) hh

theorem start {q t j : ℕ} (hl : L q t j) :
    ∃ u ≤ t, Birth L q u j ∧ L (t-u+q) u j := by
  induction t generalizing q with
  | zero => exact ⟨0,le_rfl,⟨hl,Or.inl rfl⟩,by simpa using hl⟩
  | succ t ih =>
    by_cases ht : L 0 t j
    · obtain ⟨u,hu,hb,hv⟩ := ih ((h.recur q t j).mpr ⟨ht,hl⟩)
      exact ⟨u,by omega,⟨h.mono hb.1 (by omega),hb.2⟩,by
        rw [show t.succ-u+q=t-u+(q+1) by omega]
        exact hv⟩
    · exact ⟨t+1,le_rfl,⟨hl,Or.inr (by simpa using ht)⟩,by simpa using hl⟩

theorem drop {u a b j : ℕ} (hl : L (a+b) u j) : L b (u+a) j := by
  induction a generalizing u with
  | zero => simpa using hl
  | succ a ih =>
    rw [show u+a.succ=u+1+a by omega]
    rw [show a.succ+b=a+b+1 by omega] at hl
    exact ih ((h.recur _ _ _).mp hl).2

theorem growth (m K X Y : ℕ) :
    S L m K Y ≤ S L m K X + Y * (births L m K X).card := by
  let z := (shortRows L m K Y).filter (fun x ↦ L X x.1 x.2)
  have sub : shortRows L m K Y ⊆ shortRows L m K X ∪ z := by
    rintro ⟨t,j⟩ hy
    by_cases hx : L X t j
    · exact mem_union.mpr (Or.inr (mem_filter.mpr ⟨hy,hx⟩))
    · exact mem_union.mpr (Or.inl ((mem_shortRows _).mpr
        ⟨((mem_shortRows _).mp hy).1, hx⟩))
  let R : ℕ × ℕ → ℕ × ℕ → Prop :=
    fun x y ↦ y.1 ≤ x.1 ∧ x.2 = y.2 ∧ L (x.1-y.1+X) y.1 y.2
  have bd : 1 * z.card ≤ Y * (births L m K X).card := by
    apply count z (births L m K X) R
    · rintro ⟨t,j⟩ hx
      obtain ⟨hy,hx⟩ := mem_filter.mp hx
      obtain ⟨⟨ht,hj⟩,hn⟩ := (mem_shortRows _).mp hy
      obtain ⟨u,hu,hb,hl⟩ := h.start hx
      apply card_pos.mpr
      exact ⟨(u,j),mem_filter.mpr
        ⟨(mem_births _).mpr ⟨⟨by omega,hj⟩,hb⟩,hu,rfl,hl⟩⟩
    · rintro ⟨u,j⟩ _
      let r := z.filter fun x ↦ R x (u,j)
      by_cases hr : r.Nonempty
      · obtain ⟨⟨t,k⟩,hx,hlow⟩ := Finset.exists_min_image r Prod.fst hr
        obtain ⟨hx,hR⟩ := mem_filter.mp hx
        obtain ⟨hut,hkj,_⟩ : u ≤ t ∧ k = j ∧ L (t-u+X) u j := hR
        subst k
        have hn : ¬ L Y t j := ((mem_shortRows _).mp (mem_filter.mp hx).1).2
        refine le_trans (card_le_card_of_injOn (t := Ico t (t+Y)) Prod.fst ?_ ?_) ?_
        · rintro ⟨v,w⟩ hv
          have hV : L (v-u+X) u j := (mem_filter.mp hv).2.2.2
          refine mem_Ico.mpr ⟨hlow _ hv,?_⟩
          change v < t + Y
          by_contra! hge
          have h' := h.drop (a := t-u) (b := Y) (h.mono hV (by omega))
          exact hn (by simpa [show u+(t-u) = t by omega] using h')
        · rintro ⟨v,w⟩ hv ⟨v',w'⟩ hv' he
          exact Prod.ext he (((mem_filter.mp hv).2).2.1.trans
            ((mem_filter.mp hv').2).2.1.symm)
        · rw [Nat.card_Ico]
          omega
      · change r.card ≤ Y
        simp [Finset.not_nonempty_iff_eq_empty.mp hr]
  exact le_trans (card_le_card sub) ((card_union_le _ _).trans
    (Nat.add_le_add_left (by simpa using bd) _))

omit h in
theorem initial (m K : ℕ) : (births L m K 0).card ≤ S L m K 0 + K := by
  let a := (({m} : Finset ℕ) ×ˢ range K)
  let f : ℕ × ℕ → ℕ × ℕ := fun x ↦ (if x.1 = 0 then m else x.1-1,x.2)
  have hh : (births L m K 0).card ≤ (shortRows L m K 0 ∪ a).card := by
    apply card_le_card_of_injOn f
    · rintro ⟨t,j⟩ hx
      obtain ⟨⟨ht,hj⟩,_,hb⟩ := (mem_births _).mp hx
      by_cases ht0 : t = 0
      · exact mem_union.mpr (Or.inr (by simp [a,f,ht0,hj]))
      · exact mem_union.mpr (Or.inl (by
          simp only [f,ite_eq_right ht0,mem_shortRows]
          exact ⟨⟨by omega,hj⟩,hb.resolve_left ht0⟩))
    · rintro ⟨t,j⟩ hx ⟨u,k⟩ hy he
      have ht := ((mem_births _).mp hx).1.1
      have hu := ((mem_births _).mp hy).1.1
      simp only [f,Prod.mk.injEq] at he ⊢
      split_ifs at he <;> omega
  exact le_trans hh (by simpa [a,S] using card_union_le (shortRows L m K 0) a)

end ArrayLaw
end PowerChanges

/-! The finite inequality relating long births to short predecessor cells. -/
namespace PowerChanges

/-- Over the H rows before a long birth, half the 8H previous columns
on each row are short. This is the input from arithmetic. -/
def Bands (L : ℕ → ℕ → ℕ → Prop) (H J : ℕ) : Prop :=
  ∀ t j, Birth L (16*H) t j → H ≤ t → ∀ u ∈ Ico (t-H) t,
    4*H ≤ ((Ico (j-8*H) j).filter (fun i ↦ ¬ L J u i)).card

namespace ArrayLaw

variable {L : ℕ → ℕ → ℕ → Prop} (h : ArrayLaw L)
include h

theorem col_unique {x y : ℕ × ℕ} {m K q : ℕ}
    (hx : x ∈ births L m K q) (hy : y ∈ births L m K q)
    (hxy : x.1 ≤ y.1 + q) (hyx : y.1 ≤ x.1 + q) (he : x.2 = y.2) : x = y := by
  rcases x with ⟨t,j⟩
  rcases y with ⟨u,k⟩
  change j = k at he
  subst k
  have ht := ((mem_births _).mp hx).2
  have hu := ((mem_births _).mp hy).2
  rcases lt_trichotomy t u with hn|hn|hn
  · exact False.elim ((not_lt_of_ge hyx) (h.spaced ht hu hn))
  · subst u; rfl
  · exact False.elim ((not_lt_of_ge hxy) (h.spaced hu ht hn))

theorem early (m K H : ℕ) :
    ((births L m K (16*H)).filter fun x ↦ x.1 < H).card ≤ K := by
  refine le_trans (card_le_card_of_injOn (t := range K) Prod.snd ?_ ?_) (card_range _).le
  · rintro ⟨t,j⟩ hx
    exact mem_range.mpr (((mem_births _).mp (mem_filter.mp hx).1).1.2)
  · intro x hx y hy he
    obtain ⟨hx,hxt⟩ := mem_filter.mp hx
    obtain ⟨hy,hyt⟩ := mem_filter.mp hy
    exact h.col_unique hx hy (by omega) (by omega) he

theorem late {H J : ℕ} (hh : 0 < H) (hb : Bands L H J) (m K : ℕ) :
    H * ((births L m K (16*H)).filter fun x ↦ ¬ x.1 < H).card ≤ 2 * S L m K J := by
  let z := (births L m K (16*H)).filter fun x ↦ ¬ x.1 < H
  let R : ℕ × ℕ → ℕ × ℕ → Prop := fun x y ↦
    y.1 ∈ Ico (x.1-H) x.1 ∧ y.2 ∈ Ico (x.2-8*H) x.2
  suffices H * (4*H) * z.card ≤ 8*H * S L m K J by
    apply Nat.le_of_mul_le_mul_left (c := 4*H) _ (by omega)
    change 4*H * (H * z.card) ≤ _
    rwa [show 4*H * (H * z.card) = H * (4*H) * z.card by ring,
      show 4*H * (2*S L m K J) = 8*H * S L m K J by ring]
  apply count z (shortRows L m K J) R
  · rintro ⟨t,j⟩ hx
    obtain ⟨hx,hhx⟩ := mem_filter.mp hx
    obtain ⟨⟨ht,hj⟩,ha⟩ := (mem_births _).mp hx
    have hhx' : H ≤ t := le_of_not_gt hhx
    let w := (shortRows L m K J).filter (R (t,j))
    have hsum : 4*H * (Ico (t-H) t).card ≤ 1 * w.card := by
      apply count _ w (fun u y ↦ y.1 = u)
      · intro u hu
        refine le_trans (hb _ _ ha hhx' _ hu) ?_
        refine card_le_card_of_injOn (fun i ↦ (u,i)) ?_ ?_
        · intro i hi
          obtain ⟨hij,hni⟩ := mem_filter.mp hi
          refine mem_filter.mpr ⟨mem_filter.mpr ⟨(mem_shortRows _).mpr
            ⟨⟨?_,?_⟩,hni⟩,hu,hij⟩,rfl⟩
          · exact lt_trans (mem_Ico.mp hu).2 ht
          · exact lt_trans (mem_Ico.mp hij).2 hj
        · exact fun _ _ _ _ he ↦ (Prod.mk.inj he).2
      · intro y _
        exact le_trans (card_le_card (t := {y.1}) (by
          intro u hu
          exact mem_singleton.mpr (mem_filter.mp hu).2.symm)) (card_singleton _).le
    rw [Nat.card_Ico,show t-(t-H) = H by omega,one_mul,Nat.mul_comm] at hsum
    exact hsum
  · rintro ⟨u,i⟩ _
    refine le_trans (card_le_card_of_injOn (t := Ioc i (i+8*H)) Prod.snd ?_ ?_) ?_
    · rintro ⟨t,j⟩ hx
      obtain ⟨h1,h2⟩ : j-8*H ≤ i ∧ i < j := mem_Ico.mp (mem_filter.mp hx).2.2
      exact mem_Ioc.mpr ⟨h2,by change j ≤ i+8*H; omega⟩
    · intro x hx y hy he
      obtain ⟨hx,hx'⟩ := mem_filter.mp hx
      obtain ⟨hy,hy'⟩ := mem_filter.mp hy
      obtain ⟨ht,hv⟩ : x.1-H ≤ u ∧ u < x.1 := mem_Ico.mp hx'.1
      obtain ⟨ht',hv'⟩ : y.1-H ≤ u ∧ u < y.1 := mem_Ico.mp hy'.1
      exact h.col_unique (mem_filter.mp hx).1 (mem_filter.mp hy).1
        (by omega) (by omega) he
    · rw [Nat.card_Ioc]
      omega

theorem step {H J : ℕ} (hh : 0 < H) (hb : Bands L H J) (m K : ℕ) :
    S L m K (2*(16*H)) ≤ S L m K (16*H) + 64*S L m K J + 32*H*K := by
  have h0 := h.early m K H
  have h1 := h.late hh hb m K
  have h2 := h.growth m K (16*H) (2*(16*H))
  rw [← card_filter_add_card_filter_not (fun x : ℕ × ℕ ↦ x.1 < H)
      (s := births L m K (16*H)),Nat.mul_add] at h2
  apply le_trans h2
  rw [show 2*(16*H) = 32*H by omega, mul_assoc, mul_assoc]
  have hx := Nat.mul_le_mul_left H h0
  rw [mul_assoc 32 H K]
  omega

end ArrayLaw
end PowerChanges

/-! The same quotient persists down each long column until the first change. -/
namespace PowerChanges

def Near (x k : ℤ) (q j : ℕ) : Prop :=
  4 * |x - k * 2^(j+1)| * 3^q < (2:ℤ)^(j+1)

def L (d : ℕ) (q t j : ℕ) : Prop :=
  ∃ k : ℤ, Near (3^t * (d:ℤ)) k q j

theorem unique {n k l : ℤ} {u : ℕ}
    (hk : 4 * |n - k * 2^u| < 3 * (2:ℤ)^u)
    (hl : 4 * |n - l * 2^u| < (2:ℤ)^u) : k = l := by
  by_contra h
  have hkl : (1:ℤ) ≤ |k-l| := abs_pos.mpr (sub_ne_zero.mpr h)
  have hsep : (2:ℤ)^u ≤ |(k-l)*2^u| := by
    rw [abs_mul,abs_of_pos (by positivity : (0:ℤ) < 2^u)]
    simpa using mul_le_mul_of_nonneg_right hkl (by positivity : (0:ℤ) ≤ 2^u)
  have hsub := abs_sub (n-l*2^u) (n-k*2^u)
  rw [show n-l*2^u-(n-k*2^u) = (k-l)*2^u by ring] at hsub
  omega

theorem Near.mono {x k : ℤ} {q j r : ℕ} (h : Near x k q j) (hr : r ≤ q) :
    Near x k r j := by
  exact lt_of_le_of_lt (mul_le_mul_of_nonneg_left
    (pow_le_pow_right₀ (by norm_num : (1:ℤ) ≤ 3) hr) (by positivity)) h

theorem Near.nearest {x k : ℤ} {q j : ℕ} (h : Near x k q j) :
    4 * |x-k*2^(j+1)| < (2:ℤ)^(j+1) := by
  simpa [Near] using h.mono (Nat.zero_le _)

theorem Near.slide {x k : ℤ} {q j i : ℕ} (h : Near x k q j) (_hi : i ≤ j) (hj : j ≤ i+q) :
    4 * |x-k*2^(j+1)| < (2:ℤ)^(i+1) := by
  apply lt_of_mul_lt_mul_right _ (by positivity : (0:ℤ) ≤ 2^q)
  rw [← pow_add]
  exact lt_of_lt_of_le ((lt_of_le_of_lt (mul_le_mul_of_nonneg_left
    (pow_le_pow_left₀ (by norm_num : (0:ℤ) ≤ 2) (by norm_num : (2:ℤ) ≤ 3) q)
    (by positivity)) h)) (pow_le_pow_right₀ (by norm_num) (by omega))

theorem coincident {x k l : ℤ} {q i j : ℕ} (hk : Near x k q j)
    (hl : Near x l q i) (hi : i ≤ j) (hj : j ≤ i+q) :
    k * 2^(j+1) = l * 2^(i+1) := by
  have e : k * 2^(j+1) = k * 2^(j-i) * 2^(i+1) := by
    rw [mul_assoc, ← pow_add, show j-i+(i+1) = j+1 by omega]
  have hs := hk.slide hi hj
  rw [e] at hs ⊢
  have hu : k * 2^(j-i) = l := unique (by linarith [show (0:ℤ) < 2^(i+1) by positivity])
    hl.nearest
  rw [hu]

theorem triple {x k : ℤ} {q j : ℕ} :
    Near (3*x) (3*k) q j ↔ Near x k (q+1) j := by
  unfold Near
  rw [show 3*x-3*k*2^(j+1) = 3*(x-k*2^(j+1)) by ring, abs_mul,
      abs_of_pos (by norm_num : (0:ℤ) < 3),pow_succ]
  ring_nf

theorem long_recur (d q t j : ℕ) :
    L d (q+1) t j ↔ L d 0 t j ∧ L d q (t+1) j := by
  have eq : (3:ℤ)^(t+1)*d = 3*(3^t*d) := by rw [pow_succ]; ring
  unfold L
  rw [eq]
  constructor
  · rintro ⟨k,hk⟩
    exact ⟨⟨k,hk.mono (by omega)⟩,3*k,triple.mpr hk⟩
  · rintro ⟨⟨k,hk⟩,⟨l,hl⟩⟩
    have he : 3*k = l := by
      apply unique _ hl.nearest
      rw [show 3*(3^t*(d:ℤ))-3*k*2^(j+1) = 3*(3^t*d-k*2^(j+1)) by ring,
          abs_mul,abs_of_pos (by norm_num : (0:ℤ) < 3)]
      linarith [hk.nearest]
    subst l
    exact ⟨k,triple.mp hl⟩

theorem odd_center {d : ℕ} (hd : Odd d) (t j : ℕ) (k : ℤ) :
    (1:ℤ) ≤ |3^t*(d:ℤ)-k*2^(j+1)| := by
  have hodd : Odd ((3:ℤ)^t*d) := (Odd.pow (by decide : Odd (3:ℤ)) (n := t)).mul
    (by exact_mod_cast hd)
  obtain ⟨w,hw⟩ := hodd
  have hz : (3:ℤ)^t*d-k*2^(j+1) ≠ 0 := by rw [pow_succ,← mul_assoc k]; omega
  exact abs_pos.mpr hz

theorem law {d : ℕ} (hd : Odd d) : ArrayLaw (L d) := by
  refine ⟨long_recur d,?_⟩
  rintro q t j ⟨k,hk⟩
  by_contra! hq
  have hp : (2:ℤ)^(j+1) ≤ 3^q := by
    exact le_trans (pow_le_pow_right₀ (by norm_num) hq) (pow_le_pow_left₀ (by norm_num) (by norm_num) q)
  have hl := mul_le_mul_of_nonneg_right (odd_center hd t j k)
    (by positivity : (0:ℤ) ≤ 3^q)
  unfold Near at hk
  linarith [show (0:ℤ) < 3^q by positivity]

theorem birth_unit {d q t j : ℕ} (ht : t ≠ 0) (hb : Birth (L d) q t j)
    {k : ℤ} (hk : Near (3^t*(d:ℤ)) k q j) : ¬ (3:ℤ) ∣ k := by
  rintro ⟨l,rfl⟩
  apply hb.2.resolve_left ht
  have e : 3^t*(d:ℤ) = 3*(3^(t-1)*d) := by
    rw [← mul_assoc, ← pow_succ',Nat.sub_add_cancel (by omega : 1 ≤ t)]
  rw [e] at hk
  exact ⟨l,(triple.mp hk).mono (by omega)⟩

end PowerChanges

/-! A collection of coincident centers, one integer per center. -/
namespace PowerChanges

structure Small (I : Type) (h J W : ℕ) where
  Z : I → ℤ
  b : I → ℕ
  w : I → ℕ
  bound : ∀ i, b i ≤ W
  nz : ∀ i, Z i ≠ 0
  distinct : Function.Injective Z
  val : ∀ i, (2:ℤ)^(b i) ∣ Z i
  kong : ∀ i j, (3:ℤ)^h ∣ Z i - Z j
  tiny : ∀ i, |Z i| * 2^(J+w i) ≤ (2:ℤ)^(b i) * 3^h

/-- A consequence of the Subspace Theorem, proved in the arithmetic modules. -/
def Budget : Prop :=
  ∀ A : ℕ, ∃ J₀ : ℕ, ∀ J ≥ J₀, ∀ h ≤ A * J, ∀ (I : Type) [Fintype I],
    Fintype.card I ≤ 8*A → ∀ P : Small I h J (8*(A*J)), ∑ i, P.w i ≤ 2*h

namespace Small
variable {I : Type} {h J W : ℕ} (P : Small I h J W)

theorem size (i : I) : |P.Z i| ≤ (2:ℤ)^(P.b i) * 3^h := by
  exact le_trans (le_mul_of_one_le_right (abs_nonneg _) (one_le_pow₀ (by norm_num : (1:ℤ) ≤ 2) (n := J+P.w i))) (P.tiny i)

theorem gap {i j : I} (hne : i ≠ j) (hs : P.b i ≤ P.b j) :
    (2:ℤ)^J * |P.Z i| ≤ |P.Z i| + |P.Z j| := by
  have hd2 := dvd_sub (P.val i)
    ((pow_dvd_pow (2:ℤ) hs).trans (P.val j))
  have hd3 := P.kong i j
  have hcp : IsCoprime (2:ℤ) 3 := ⟨-1,1,by norm_num⟩
  have hd := hcp.pow.mul_dvd hd2 hd3
  have hdiff := sub_ne_zero.mpr (P.distinct.ne hne)
  have hlow : (2:ℤ)^P.b i * 3^h ≤ |P.Z i - P.Z j| := by
    obtain ⟨v,hv⟩ := hd
    have hv0 : v ≠ 0 := by intro h; rw [hv,h,mul_zero] at hdiff; contradiction
    rw [hv,abs_mul,abs_of_pos (by positivity : (0:ℤ) < 2^P.b i * 3^h)]
    exact le_mul_of_one_le_right (by positivity) (show (1:ℤ) ≤ |v| from abs_pos.mpr hv0)
  calc
    _ = |P.Z i| * 2^J := mul_comm _ _
    _ ≤ |P.Z i| * 2^(J+P.w i) := mul_le_mul_of_nonneg_left
      (pow_le_pow_right₀ (by norm_num) (by omega)) (abs_nonneg _)
    _ ≤ _ := (P.tiny i).trans (hlow.trans (abs_sub _ _))

theorem single (i : I) : P.w i ≤ 2*h := by
  have hlow : (2:ℤ)^P.b i ≤ |P.Z i| := by
    obtain ⟨v,hv⟩ := P.val i
    have hv0 : v ≠ 0 := by
      intro h
      exact P.nz i (by rw [hv,h,mul_zero])
    rw [hv,abs_mul,abs_of_pos (by positivity : (0:ℤ) < 2^P.b i)]
    exact le_mul_of_one_le_right (by positivity) (show (1:ℤ) ≤ |v| from abs_pos.mpr hv0)
  have ht := (mul_le_mul_of_nonneg_right hlow
    (by positivity : (0:ℤ) ≤ 2^(J+P.w i))).trans (P.tiny i)
  have hb := le_of_mul_le_mul_left ht (by positivity)
  have he := le_trans hb (pow_le_pow_left₀
    (by norm_num : (0:ℤ) ≤ 3) (by norm_num : (3:ℤ) ≤ 2^2) h)
  rw [← pow_mul] at he
  have := (pow_le_pow_iff_right₀ (by norm_num : (1:ℤ) < 2)).mp he
  omega

end Small
end PowerChanges

/-! In an earlier row, all columns of one class have the same dyadic center.
A later birth supplies a common ternary congruence for the normalized offsets. -/
namespace PowerChanges

theorem scaled_near {n k : ℤ} {j i J q : ℕ} (hn : Near n k q j)
    (hi : i ≤ j) (hj : j+J ≤ i+q) :
    4 * |n-k*2^(j+1)| * 2^J < (2:ℤ)^(i+1) := by
  have hq : J ≤ q := by omega
  apply lt_of_mul_lt_mul_right _ (by positivity : (0:ℤ) ≤ 2^(q-J))
  rw [mul_assoc (4 * _), ← pow_add, ← pow_add, Nat.add_sub_of_le hq]
  exact lt_of_lt_of_le ((lt_of_le_of_lt (mul_le_mul_of_nonneg_left
    (pow_le_pow_left₀ (by norm_num : (0:ℤ) ≤ 2) (by norm_num : (2:ℤ) ≤ 3) q)
    (by positivity)) hn)) (pow_le_pow_right₀ (by norm_num) (by omega))

theorem weight {x k z v : ℤ} {h j B W J i m n q : ℕ}
    (hnear : Near (3^h*x) k q j)
    (hz : 4 * |x-z| * 2^J < (2:ℤ)^(m+1))
    (hv : v*2^(B+1) = z)
    (hw : W+B=j) (hi : B ≤ i) (hm : m ≤ j) (hq : j+J ≤ m+q)
    (hn : m+n ≤ i+1) :
    |k*2^W-3^h*v| * 2^(J+n) ≤ (2:ℤ)^(i-B) * 3^h := by
  let s := 3^h*x - k*2^(j+1)
  let r := x-z
  let y := k*2^W-3^h*v
  have hs : 4*|s| *2^J < (2:ℤ)^(m+1) := scaled_near hnear hm hq
  have hy : y * 2^(B+1) = 3^h*r - s := by
    have e : (2:ℤ)^W * 2^(B+1) = 2^(j+1) := by
      rw [← pow_add,show W+(B+1)=j+1 by omega]
    dsimp [y,r,s]
    rw [sub_mul,mul_assoc k,e,mul_assoc ((3:ℤ)^h),hv]
    ring
  have hy' : |y| * 2^(B+1) ≤ 3^h*|r| + |s| := by
    have a := abs_sub ((3:ℤ)^h*r) s
    rw [← hy,abs_mul,abs_mul,abs_of_pos (by positivity : (0:ℤ) < 3^h),
      abs_of_pos (by positivity : (0:ℤ) < 2^(B+1))] at a
    exact a
  have hs' := le_trans hs.le (le_mul_of_one_le_left
    (by positivity : (0:ℤ) ≤ 2^(m+1)) (one_le_pow₀ (by norm_num : (1:ℤ) ≤ 3) (n := h)))
  have hr' := mul_le_mul_of_nonneg_left hz.le (by positivity : (0:ℤ) ≤ 3^h)
  have hz' : 2*(|y| * 2^(B+1))*2^J ≤ 3^h*2^(m+1) := by
    change 3^h*(4*|r| *2^J) ≤ (3:ℤ)^h*2^(m+1) at hr'
    have hc := mul_le_mul_of_nonneg_right hy' (by positivity : (0:ℤ) ≤ 2^J)
    linarith
  have hmul := mul_le_mul_of_nonneg_right hz' (by positivity : (0:ℤ) ≤ 2^n)
  have he : (2:ℤ)^(m+1)*2^n ≤ 2^(i+1)*2 := by
    rw [← pow_add,← pow_succ]
    exact pow_le_pow_right₀ (by norm_num) (by omega)
  have he' : (2:ℤ)^(i-B) * 2^(B+1) = 2^(i+1) := by
    rw [← pow_add,show i-B+(B+1)=i+1 by omega]
  change |y| * _ ≤ _
  rw [pow_add]
  apply le_of_mul_le_mul_right _ (by positivity : (0:ℤ) < 2^(B+1))
  rw [mul_right_comm ((2:ℤ)^(i-B)),he']
  linarith [mul_le_mul_of_nonneg_left he (by positivity : (0:ℤ) ≤ 3^h)]

theorem bin_bound {i j B J : ℕ} (hJ : 0 < J) (hi : B ≤ i) (hj : B ≤ j)
    (he : (i-B)/J = (j-B)/J) : i ≤ j+J ∧ j ≤ i+J := by
  have e := Nat.mod_add_div (i-B) J
  rw [he] at e
  have f := Nat.mod_add_div (j-B) J
  have g := Nat.mod_lt (i-B) hJ
  have p := Nat.mod_lt (j-B) hJ
  omega

/-- A preceding row with n occupied long columns supplies a family whose
weights add up to precisely n. -/
theorem sample {x k : ℤ} {h j A J : ℕ} (hJ : 0 < J) (hA : 0 < A)
    (hh : 0 < h) (hj : 8*(A*J) ≤ j) (hk : ¬(3:ℤ) ∣ k)
    (hn : Near (3^h*x) k (16*(A*J)) j)
    (p : Finset ℕ) (hp : ∀ i ∈ p, i ∈ Ico (j-8*(A*J)) j)
    (hl : ∀ i ∈ p, ∃ l, Near x l J i) :
    ∃ (I : Type) (_ : Fintype I) (P : Small I h J (8*(A*J))),
      Fintype.card I ≤ 8*A ∧ (∑ i, P.w i) = p.card := by
  let H := A*J
  let W := 8*H
  let B := j-W
  have hW : W + B = j := Nat.add_sub_of_le hj
  have hJH : J ≤ H := by simpa [H] using Nat.mul_le_mul_right J hA
  have hpos : 0 < H := by omega
  let l i : ℤ := if h : i ∈ p then Classical.choose (hl i h) else 0
  have hNear : ∀ i ∈ p, Near x (l i) J i := by
    intro i hi
    simp only [l,dite_eq_left hi]
    exact Classical.choose_spec (hl i hi)
  let c i := l i * 2^(i+1)
  let a := p.image c
  let I := ↥a
  let g (z : I) := p.filter fun i ↦ c i = z.val
  have hg : ∀ z, (g z).Nonempty := by
    intro z
    obtain ⟨i,hi,he⟩ := mem_image.mp z.property
    exact ⟨i,mem_filter.mpr ⟨hi,he⟩⟩
  let m (z : I) := (g z).min' (hg z)
  let i (z : I) := (g z).max' (hg z)
  let v (z : I) := l (i z) * 2^(i z-B)
  let Z (z : I) := k*2^W - 3^h*v z
  have hm (z : I) : m z ∈ p ∧ c (m z) = z.val := mem_filter.mp ((g z).min'_mem (hg z))
  have hi (z : I) : i z ∈ p ∧ c (i z) = z.val := mem_filter.mp ((g z).max'_mem (hg z))
  have hb (z : I) : B ≤ i z ∧ i z < j := mem_Ico.mp (hp _ (hi z).1)
  have hv (z : I) : v z * 2^(B+1) = z.val := by
    unfold v
    rw [mul_assoc,← pow_add,show i z-B+(B+1)=i z+1 by have := hb z; omega]
    exact (hi z).2
  have hinj : Function.Injective Z := by
    intro z z' he
    have he' : v z = v z' := mul_left_cancel₀ (by positivity : (3:ℤ)^h ≠ 0)
      (sub_right_injective he)
    exact Subtype.ext (by rw [← hv z,← hv z',he'])
  have hsz (z : I) : (g z).card + m z ≤ i z + 1 := by
    have sub : g z ⊆ Icc (m z) (i z) := fun t ht ↦
      mem_Icc.mpr ⟨(g z).min'_le _ ht,(g z).le_max' _ ht⟩
    have h1 := card_le_card sub
    rw [Nat.card_Icc] at h1
    have h2 : m z ≤ i z := (g z).min'_le _ ((g z).max'_mem (hg z))
    omega
  have hw (z : I) : i z-B ≤ W := by have := hb z; omega
  let P : Small I h J W :=
    { Z := Z
      b := fun z ↦ i z-B
      w := fun z ↦ (g z).card
      bound := hw
      nz := by
        intro z he
        have e : k*2^W = 3^h*v z := sub_eq_zero.mp he
        have hd : (3:ℤ) ∣ k*2^W := by
          rw [e]
          exact dvd_mul_of_dvd_left (dvd_pow_self _ hh.ne') _
        have hp : IsCoprime (3:ℤ) 2 := ⟨1,-1,by norm_num⟩
        exact hk (hp.pow_right.dvd_of_dvd_mul_right hd)
      distinct := hinj
      val := by
        intro z
        exact dvd_sub (dvd_mul_of_dvd_right (pow_dvd_pow _ (hw z)) _)
          (dvd_mul_of_dvd_right (dvd_mul_left _ _) _)
      kong := by
        intro z z'
        exact ⟨v z'-v z,by dsimp [Z]; ring⟩
      tiny := by
        intro z
        have hx : B ≤ m z ∧ m z < j := mem_Ico.mp (hp _ (hm z).1)
        have hmin : 4 * |x-(z:ℤ)| * 2^J < (2:ℤ)^(m z+1) := by
          rw [← (hm z).2]
          exact scaled_near (hNear _ (hm z).1) le_rfl le_rfl
        have hq : j+J ≤ m z+16*H := by unfold W at hW; omega
        exact weight hn hmin (hv z) hW (hb z).1 hx.2.le hq
          (by have := hsz z; omega) }
  refine ⟨I,inferInstance,P,?_,?_⟩
  · let bin (z : I) := (i z-B)/J
    have hsub : Fintype.card I ≤ (range (8*A)).card := by
      rw [← card_univ]
      apply card_le_card_of_injOn bin
      · intro z _
        refine mem_range.mpr ((Nat.div_lt_iff_lt_mul hJ).mpr ?_)
        rw [mul_assoc]
        change i z-B < W
        have := hb z
        omega
      · intro z _ z' _ he
        have hiz := hb z
        have hiz' := hb z'
        have hh' := bin_bound hJ hiz.1 hiz'.1 he
        have heq : c (i z) = c (i z') := by
          rcases le_total (i z) (i z') with h1|h1
          · exact (coincident (hNear _ (hi z').1) (hNear _ (hi z).1) h1 hh'.2).symm
          · exact coincident (hNear _ (hi z).1) (hNear _ (hi z').1) h1 hh'.1
        exact Subtype.ext ((hi z).2.symm.trans (heq.trans (hi z').2))
    simpa using hsub
  · change ∑ z : I, (g z).card = p.card
    have e : ∑ z ∈ a, (p.filter fun y ↦ c y = z).card = p.card := by
      rw [sum_card_fiberwise_eq_card_filter]
      congr 1
      exact filter_true_of_mem fun y hy ↦ mem_image_of_mem c hy
    exact (Finset.sum_attach a (fun z ↦ (p.filter fun y ↦ c y = z).card)).trans e

theorem bands_of_budget (hb : Budget) {A : ℕ} (hA : 0 < A) :
    ∃ J₀, ∀ J ≥ J₀, ∀ d, Odd d → Bands (L d) (A*J) J := by
  obtain ⟨J₀,hb⟩ := hb A
  refine ⟨J₀+1,?_⟩
  intro J hJ d hd t j hbirth ht u hu
  have hJ' : 0 < J := by omega
  have hpos : 0 < A*J := by positivity
  have hlen := (law hd).cap _ _ _ hbirth.1
  obtain ⟨k,hk⟩ := hbirth.1
  obtain ⟨hu₁,hu₂⟩ := mem_Ico.mp hu
  have hback : t-u ≤ A*J := by omega
  have hk3 := birth_unit (by omega) hbirth hk
  have htr : (3:ℤ)^(t-u) * (3^u*d) = 3^t*d := by
    rw [← mul_assoc,← pow_add,Nat.sub_add_cancel hu₂.le]
  rw [← htr] at hk
  let p := (Ico (j-8*(A*J)) j).filter (fun i ↦ L d J u i)
  obtain ⟨I,inst,P,hi,hp⟩ := sample hJ' hA (by omega : 0 < t-u) (by omega) hk3 hk p
    (fun _ hi ↦ (mem_filter.mp hi).1) (fun _ hi ↦ (mem_filter.mp hi).2)
  have he := hb J (by omega) (t-u) hback I hi P
  rw [hp] at he
  have htally := card_filter_add_card_filter_not (s := Ico (j-8*(A*J)) j)
    (fun i ↦ L d J u i)
  rw [Nat.card_Ico] at htally
  unfold p at he
  omega

end PowerChanges

/-! A fixed delay on the logarithmic scale is enough for every exponent loss. -/
namespace PowerChanges

private theorem next_bound {s t u r r₀ D d X K R : ℝ}
    (hs : s ≤ X*r + 4*D*K) (ht : t ≤ X*r₀ + 4*d*K)
    (hu : u ≤ s + 64*t + 2*D*K) (hr : 64*r₀ ≤ (R-1)*r)
    (hd : 128*d ≤ D) (hx : 0 ≤ X) (hk : 0 ≤ K) :
    u ≤ X*(r*R) + 4*(D*2)*K := by
  linarith [mul_le_mul_of_nonneg_left hr hx,mul_le_mul_of_nonneg_right hd hk]

variable {L : ℕ → ℕ → ℕ → Prop}

private theorem base_bound (h : ArrayLaw L) (R : ℝ) (hr : 1 < R)
    (m K r N : ℕ) (hn : r ≤ N) :
    (S L m K (2^r) : ℝ) ≤ (1+2^N : ℝ)*(S L m K 0)*R^r + 4*2^r*K := by
  have hx := h.growth m K 0 (2^r)
  have hy := ArrayLaw.initial (L := L) m K
  have hxy : (S L m K (2^r) : ℝ) ≤ (S L m K 0 : ℝ) + 2^r*(S L m K 0 + (K:ℝ)) := by
    exact_mod_cast hx.trans (Nat.add_le_add_left (Nat.mul_le_mul_left _ hy) _)
  have hp := mul_le_mul_of_nonneg_right
    (pow_le_pow_right₀ (by norm_num : (1:ℝ) ≤ 2) hn) (Nat.cast_nonneg (α := ℝ) (S L m K 0))
  have hq := le_mul_of_one_le_right
    (by positivity : 0 ≤ (1+2^N : ℝ)*(S L m K 0)) (one_le_pow₀ hr.le (n := r))
  linarith [show 0 ≤ (2:ℝ)^r*K by positivity]

theorem delay (R : ℝ) (hr : 1 < R) :
    ∃ a : ℕ, 128 ≤ (2:ℝ)^(a+4) ∧ 64 ≤ (R-1)*R^(a+4) := by
  obtain ⟨b,hb⟩ := pow_unbounded_of_one_lt (64/(R-1)) hr
  refine ⟨b+3,?_,?_⟩
  · exact le_trans (b := (2:ℝ)^7) (by norm_num)
      (pow_le_pow_right₀ (by norm_num) (by omega))
  · rw [mul_comm]
    exact (div_le_iff₀ (sub_pos.mpr hr)).mp
      (le_trans hb.le (pow_le_pow_right₀ hr.le (by omega)))

theorem iterate (h : ArrayLaw L) {a J₀ : ℕ}
    (ha : 128 ≤ (2:ℝ)^(a+4))
    (hb : ∀ J ≥ J₀, Bands L (2^a*J) J)
    (R : ℝ) (hr : 1 < R) (hd : 64 ≤ (R-1)*R^(a+4))
    (m K r : ℕ) :
    (S L m K (2^r) : ℝ) ≤ (1+2^(a+4+J₀) : ℝ)*(S L m K 0)*R^r + 4*2^r*K := by
  induction r using Nat.strong_induction_on with
  | h r ih =>
    rcases le_or_gt r (a+4+J₀) with hn | hn
    · exact base_bound h R hr m K _ _ hn
    obtain ⟨n,rfl⟩ : ∃ n, r=n+1 := ⟨r-1,by omega⟩
    let b := n-(a+4)
    have en : n = a+4+b := by unfold b; omega
    have hj : J₀ ≤ 2^b := by
      have := Nat.lt_two_pow_self (n := b)
      omega
    have hp : 0 < 2^a*2^b := by positivity
    have hg := h.step hp (hb _ hj) m K
    have he : (2:ℕ)^n = 16 * (2^a * 2^b) := by rw [en,pow_add,pow_add]; ring
    rw [show 32*(2^a*2^b)*K = 2*2^n*K by rw [he]; ring,← he,
      ← pow_succ'] at hg
    have hu : (S L m K (2^(n+1)) : ℝ) ≤ (S L m K (2^n) : ℝ) +
        64*S L m K (2^b) + 2*2^n*K := by rw [← pow_succ']; exact_mod_cast hg
    have hr' : 64*R^b ≤ (R-1)*R^n := by
      rw [en,pow_add R (a+4),← mul_assoc]
      exact mul_le_mul_of_nonneg_right hd (pow_nonneg (by linarith) _)
    have ha' : 128*(2:ℝ)^b ≤ (2:ℝ)^n := by
      rw [en,pow_add (2:ℝ) (a+4)]
      exact mul_le_mul_of_nonneg_right ha (by positivity)
    rw [pow_succ R n,pow_succ (2:ℝ) n]
    exact next_bound (ih n (by omega)) (ih b (by omega)) hu hr' ha' (by positivity)
      (by positivity)

theorem F_mono {m K N : ℕ} (h : K ≤ N) : S L m K 0 ≤ S L m N 0 := by
  unfold S
  apply card_le_card
  rintro ⟨t,j⟩ hs
  obtain ⟨⟨ht,hj⟩,hx⟩ := (mem_shortRows _).mp hs
  exact (mem_shortRows _).mpr ⟨⟨ht,lt_of_lt_of_le hj h⟩,hx⟩

theorem F_bottom (h0 : ∀ t, ¬ L 0 t 0) {m K : ℕ} (hk : 0 < K) :
    m ≤ S L m K 0 := by
  have hfull : S L m 1 0 = m := by
    have he : shortRows L m 1 0 = range m ×ˢ range 1 := by
      ext ⟨t,j⟩
      simp only [mem_shortRows,mem_product,mem_range]
      exact ⟨And.left,fun hx ↦ ⟨hx,by rw [show j=0 by omega]; exact h0 t⟩⟩
    simp [S,he]
  exact hfull.ge.trans (F_mono hk)

end PowerChanges

/-! Comparison with bit changes, using the ordinary binary expansion. -/

namespace PowerChanges

def Change (n j : ℕ) : Prop :=
  n.testBit j ≠ if j = 0 then false else n.testBit (j-1)

def changes (K n : ℕ) : ℕ := ((range K).filter (Change n)).card

theorem change_zero {n : ℕ} (hn : Odd n) : Change n 0 := by
  obtain ⟨z,hz⟩ := hn
  have ho : n%2 = 1 := by omega
  simp [Change,Nat.testBit_zero,ho]

theorem mod4 {n j : ℕ} (h : ¬ Change n (j+1)) :
    n / 2^j % 4 = 0 ∨ n / 2^j % 4 = 3 := by
  simp only [Change,Nat.add_one_ne_zero,ite_false,Nat.add_sub_cancel,not_ne_iff] at h
  rw [Nat.testBit_eq_decide_div_mod_eq,Nat.testBit_eq_decide_div_mod_eq,
    pow_succ,← Nat.div_div_eq_div_mul] at h
  have : n / 2^j / 2 % 2 = 1 ↔ n / 2^j % 2 = 1 := by
    by_cases hp : n / 2^j / 2 % 2 = 1 <;> simp [hp] at h ⊢ <;> omega
  omega

theorem inactive {n j : ℕ} (hn : Odd n) (hj : 0 < j)
    (hv : ¬ Change n (j+1)) : ∃ k : ℤ, Near n k 0 (j+1) := by
  let a := (2:ℕ)^j
  let q := n / a
  let z := q / 4
  have hlo : q * 2^j ≤ n := Nat.div_mul_le_self _ _
  have hhi : n < (q+1) * 2^j := by
    have h := Nat.mod_add_div n a
    have hh := Nat.mod_lt n (by positivity : 0 < a)
    change n < (q+1)*a
    rw [Nat.add_mul,one_mul,mul_comm q]
    unfold q
    omega
  have hne : q * 2^j ≠ n := by
    intro he
    have hd : 2 ∣ n := he ▸ dvd_mul_of_dvd_right (dvd_pow_self _ hj.ne') q
    exact hn.not_two_dvd_nat hd
  have low : (q:ℤ)*2^j < n := by exact_mod_cast lt_of_le_of_ne hlo hne
  have high : (n:ℤ) < (q+1)*2^j := by exact_mod_cast hhi
  have hq : q = 4*z ∨ q=4*z+3 := by
    have hm : q % 4 = 0 ∨ q % 4 = 3 := mod4 hv
    unfold z
    omega
  rcases hq with he|he
  · have e : (q:ℤ) = 4*z := by exact_mod_cast he
    refine ⟨z,?_⟩
    unfold Near
    rw [pow_zero,mul_one,pow_succ,pow_succ]
    rw [e] at low high
    rw [abs_of_nonneg (by linarith : (0:ℤ) ≤ n-z*(2^j*2*2))]
    linarith
  · have e : (q:ℤ) = 4*z+3 := by exact_mod_cast he
    refine ⟨z+1,?_⟩
    unfold Near
    rw [pow_zero,mul_one,pow_succ,pow_succ]
    rw [e] at low high
    rw [abs_of_nonpos (by linarith : (n:ℤ)-(z+1)*(2^j*2*2) ≤ 0)]
    linarith

theorem bottom {d : ℕ} (hd : Odd d) (t : ℕ) : ¬ L d 0 t 0 := by
  rintro ⟨k,hk⟩
  have h := hk.nearest
  norm_num at h
  have h1 := odd_center hd t 0 k
  norm_num at h1
  omega

theorem bound_row {d : ℕ} (hd : Odd d) {K : ℕ} (hk : 0 < K) (t : ℕ) :
    ((range K).filter fun j ↦ ¬ L d 0 t j).card ≤ 2 * changes K (3^t*d) := by
  let n := 3^t*d
  have hn : Odd n := ((by decide : Odd (3:ℕ)).pow).mul hd
  let c := (range K).filter (Change n)
  have hpos : 0 < c.card :=
    card_pos.mpr ⟨0,mem_filter.mpr ⟨mem_range.mpr hk,change_zero hn⟩⟩
  have hsub : (range K).filter (fun j ↦ ¬ L d 0 t j) ⊆ insert 1 c := by
    intro j hj
    obtain ⟨hj,hno⟩ := mem_filter.mp hj
    by_cases hj1 : j = 1
    · exact mem_insert.mpr (Or.inl hj1)
    refine mem_insert.mpr (Or.inr (mem_filter.mpr ⟨hj,?_⟩))
    cases j with
    | zero => exact change_zero hn
    | succ j =>
      by_contra hch
      obtain ⟨k,hk'⟩ := inactive hn (by omega : 0 < j) hch
      apply hno
      refine ⟨k,?_⟩
      simpa only [n,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat] using hk'
  exact (card_le_card hsub).trans ((card_insert_le _ _).trans (by
    change c.card+1 ≤ 2*c.card
    omega))

theorem count_rows {d : ℕ} (hd : Odd d) {K : ℕ} (hk : 0 < K) (m : ℕ) :
    S (L d) m K 0 ≤ 2 * ∑ t ∈ range m, changes K (3^t*d) := by
  unfold S shortRows
  rw [card_filter,sum_product,mul_sum]
  refine sum_le_sum fun t _ ↦ ?_
  simpa only [card_filter] using bound_row hd hk t

end PowerChanges

namespace PowerChanges

/-- There are no more ones above the first n positions, so we can count
all the changes of a positive n by including the final padded zero at n. -/
def fullChanges (n : ℕ) : ℕ := changes (n+1) n

def ones (n : ℕ) : ℕ := ((range n).filter fun j ↦ n.testBit j).card

theorem upper_bit {n j : ℕ} (hj : n ≤ j) : n.testBit j = false := by
  have h : n < 2^j := lt_of_le_of_lt hj Nat.lt_two_pow_self
  rw [Nat.testBit_eq_decide_div_mod_eq,Nat.div_eq_of_lt h]
  decide

theorem bound_changes {n j : ℕ} (hj : Change n j) : j ≤ n := by
  by_contra! hgt
  apply hj
  rw [upper_bit hgt.le,ite_eq_right (by omega : j ≠ 0),upper_bit (by omega : n ≤ j-1)]

theorem trunc (n K : ℕ) : changes K n ≤ fullChanges n := by
  unfold fullChanges changes
  apply card_le_card
  intro j hj
  have h := (mem_filter.mp hj).2
  exact mem_filter.mpr ⟨mem_range.mpr (Nat.lt_succ_of_le (bound_changes h)),h⟩

theorem change_ones (n : ℕ) : fullChanges n ≤ 2*ones n := by
  let a := (range n).filter fun j ↦ n.testBit j
  have pos {j : ℕ} (hj : n.testBit j = true) : j ∈ a := by
    apply mem_filter.mpr
    refine ⟨mem_range.mpr ?_,hj⟩
    by_contra! hn
    rw [upper_bit hn] at hj
    contradiction
  have sub : ((range (n+1)).filter (Change n)) ⊆ a ∪ a.image Nat.succ := by
    intro j hj
    have h := (mem_filter.mp hj).2
    by_cases he : n.testBit j = true
    · exact mem_union.mpr (Or.inl (pos he))
    · refine mem_union.mpr (Or.inr ?_)
      have hz : n.testBit j = false := Bool.eq_false_iff.mpr he
      by_cases hj0 : j = 0
      · exact False.elim (h (by rw [hz,ite_eq_left hj0]))
      have hyes : n.testBit (j-1) = true := by
        by_contra hh
        exact h (by rw [hz,ite_eq_right hj0,Bool.eq_false_iff.mpr hh])
      exact mem_image.mpr ⟨j-1,pos hyes,by omega⟩
  apply le_trans (card_le_card sub)
  apply le_trans (card_union_le _ _)
  rw [two_mul]
  exact Nat.add_le_add_left card_image_le _

end PowerChanges

/-! Almost quadratic growth from the small-residue budget. -/

namespace PowerChanges

/-- A bound on every power-of-two width not exceeding one sixteenth of
the time span. -/
theorem dyadic (hb : Budget) {η : ℝ} (hη : 0 < η) :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ d m r : ℕ, Odd d → 16*2^r ≤ m →
    (m:ℝ)*2^r ≤ C*S (L d) m (2^r) 0 * ((2:ℝ)^r)^η := by
  let R := (2:ℝ)^η
  have hr : 1 < R := Real.one_lt_rpow (by norm_num) hη
  obtain ⟨a,ha,hd⟩ := delay R hr
  obtain ⟨J₀,hb'⟩ := bands_of_budget hb (by positivity : 0 < 2^a)
  let c := (1+2^(a+4+J₀) : ℝ)
  have hc : 1 ≤ c := by unfold c; linarith [show (0:ℝ) < 2^(a+4+J₀) by positivity]
  refine ⟨2*c,by linarith,?_⟩
  intro d m r ho hm
  have h := iterate (law ho) ha (fun J hJ ↦ hb' J hJ d ho) R hr hd m (2^r) r
  rw [(law ho).full _ _ _ le_rfl,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat] at h
  have h' : 16*(2:ℝ)^r ≤ m := by exact_mod_cast hm
  have h'' := mul_le_mul_of_nonneg_right h' (by positivity : (0:ℝ) ≤ 2^r)
  have e : ((2:ℝ)^r)^η = R^r := by
    rw [← Real.rpow_natCast,← Real.rpow_mul (by norm_num),
      mul_comm, Real.rpow_mul_natCast (by norm_num)]
  rw [e]
  unfold c
  linarith [show (0:ℝ) ≤ m*2^r by positivity]

theorem score (hb : Budget) {η : ℝ} (hη : 0 < η) :
    ∃ C : ℝ, 0 < C ∧ ∀ d m K : ℕ, Odd d → 0 < m → 0 < K →
    (m:ℝ)*(min m K) ≤ C * (∑ t ∈ range m, changes K (3^t*d) : ℕ) *
      ((min m K : ℕ):ℝ)^η := by
  obtain ⟨c,hc,hdy⟩ := dyadic hb hη
  have hc0 : 0 < c := by linarith
  refine ⟨64*c,by positivity,?_⟩
  intro d m K hd hm hK
  let F := ∑ t ∈ range m, changes K (3^t*d)
  have hF : (S (L d) m K 0 : ℝ) ≤ 2*(F:ℝ) := by exact_mod_cast count_rows hd hK m
  let N := min m K
  have hN : 0 < N := lt_min hm hK
  change (m:ℝ)*(N:ℝ) ≤ 64*c*(F:ℝ)*(N:ℝ)^η
  by_cases hx : 16 ≤ N
  · let r := Nat.log 2 (N/16)
    have he : 2^r ≤ N/16 := Nat.pow_log_le_self _ (by omega)
    have hv : N/16 < 2^(r+1) := Nat.lt_pow_of_log_lt (by decide) (by unfold r; omega)
    rw [pow_succ] at hv
    have hmN : N ≤ m := min_le_left _ _
    have hKN : N ≤ K := min_le_right _ _
    have hk : 2^r ≤ K := by omega
    have hr : 16*2^r ≤ m := by omega
    have hn : 2^r ≤ N := by omega
    have hsmall : N ≤ 32*2^r := by omega
    have hb0 : (S (L d) m (2^r) 0 : ℝ) ≤ S (L d) m K 0 := by
      exact_mod_cast (F_mono (L := L d) (m := m) hk)
    have hb1 := hb0.trans hF
    have hb2 : ((2:ℝ)^r)^η ≤ (N:ℝ)^η :=
      Real.rpow_le_rpow (by positivity) (by exact_mod_cast hn) hη.le
    calc
      _ ≤ (m:ℝ)*(32*2^r) := mul_le_mul_of_nonneg_left (by exact_mod_cast hsmall)
        (by positivity)
      _ = 32*((m:ℝ)*2^r) := by ring
      _ ≤ 32*(c*S (L d) m (2^r) 0 * ((2:ℝ)^r)^η) :=
        mul_le_mul_of_nonneg_left (hdy d m r hd hr) (by norm_num)
      _ ≤ 32*(c*(2*(F:ℝ))*(N:ℝ)^η) :=
        mul_le_mul_of_nonneg_left (mul_le_mul
          (mul_le_mul_of_nonneg_left hb1 hc0.le) hb2 (by positivity) (by positivity))
          (by norm_num)
      _ = _ := by ring
  · have ht : (m:ℝ) ≤ S (L d) m K 0 := by exact_mod_cast F_bottom (bottom hd) hK
    have hnn : (N:ℝ) ≤ 16 := by exact_mod_cast (le_of_not_ge hx)
    have hN' : 1 ≤ (N:ℝ)^η := Real.one_le_rpow (by exact_mod_cast hN) hη.le
    have hcf : (F:ℝ) ≤ c*F := le_mul_of_one_le_left (by positivity) hc
    have hu := le_mul_of_one_le_right (by positivity : 0 ≤ c*(F:ℝ)) hN'
    linarith [mul_le_mul_of_nonneg_left hnn (Nat.cast_nonneg (α := ℝ) m),
      Nat.cast_nonneg (α := ℝ) m]

end PowerChanges
#print axioms PowerChanges.score
