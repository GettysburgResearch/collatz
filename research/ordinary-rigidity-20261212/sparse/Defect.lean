import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.Int.ModEq
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Finset.Card

/-!
# A finite support obstruction from both absolute values

An integer carry with ratio 3/2 must not stay nonzero through a long
empty interval. If a long interval between exceptional indices is
nonnegative and contains an interior positive term, that interval
consumes a proportional share of a thickening of the support.
-/
namespace Defect
open Finset

structure Data (n w : ℕ) where
  z : ℕ → ℤ
  g : ℕ → ℤ
  L : Finset ℕ
  S : Finset ℕ
  start : 0 ∈ L
  stop : n ∈ L
  included : L ⊆ S
  recurrence : ∀ i < n, 2*z (i+1) = 3*z i + 2*g (i+1)
  small : ∀ i ≤ n, (2:ℤ)^w * |z i| < 3^w
  supported : ∀ i ≤ n, i ∉ S → g i = 0
  sign : ∀ i ≤ n, i ∉ L → 0 ≤ g i
  inside : ∀ a ∈ L, ∀ b ≤ n, 16*w < b-a →
    (∀ i, a < i → i < b → i ∉ L) →
    ∃ j, 8*(j-a) ≥ b-a ∧ 2*(j-a) ≤ b-a ∧ 0 < g j

variable {n w : ℕ} (d : Data n w)

lemma vacant {i : ℕ} (hi : i + w ≤ n)
    (empty : ∀ j, i < j → j ≤ i+w → j ∉ d.S) : d.z i = 0 := by
  have eqn (t : ℕ) (ht : t ≤ w) :
      (2:ℤ)^t * d.z (i+t) = (3:ℤ)^t * d.z i := by
    induction t with
    | zero => simp
    | succ t ih =>
      have e := d.recurrence (i+t) (by omega)
      rw [d.supported _ (by omega) (empty _ (by omega) (by omega))] at e
      rw [Nat.add_succ, pow_succ, pow_succ]
      calc
        _ = (2:ℤ)^t * (2*d.z (i+t+1)) := by rw [Nat.add_succ]; ring
        _ = 3 * ((2:ℤ)^t * d.z (i+t)) := by rw [e]; ring
        _ = _ := by rw [ih (by omega)]; ring
  have h := congrArg (fun v : ℤ => |v|) (eqn w le_rfl)
  have p2 : (0:ℤ) ≤ 2^w := by positivity
  have p3 : (0:ℤ) ≤ 3^w := by positivity
  rw [abs_mul, abs_mul, abs_of_nonneg p2, abs_of_nonneg p3] at h
  by_contra bad
  have hp := mul_le_mul_of_nonneg_left (Int.one_le_abs bad) p3
  have hq := d.small _ hi
  rw [h] at hq
  linarith

lemma persist {i j : ℕ} (hij : i ≤ j) (hj : j ≤ n)
    (nonneg : ∀ t, i < t → t ≤ j → 0 ≤ d.g t) :
    0 ≤ d.z i → 0 ≤ d.z j ∧
      (0 < d.z i ∨ (∃ t, i < t ∧ t ≤ j ∧ 0 < d.g t) → 0 < d.z j) := by
  intro hi
  induction j, hij using Nat.le_induction with
  | base =>
    refine ⟨hi, ?_⟩
    rintro (h|⟨t,ha,hb,_⟩)
    · exact h
    · omega
  | succ j hij ih =>
    have e := d.recurrence j (by omega)
    have p := nonneg (j+1) (by omega) le_rfl
    obtain ⟨lo, pos⟩ := ih (by omega) (fun t ht ht' => nonneg t ht (by omega))
    refine ⟨by omega, ?_⟩
    rintro (h|⟨t,ha,hb,ht⟩)
    · have := pos (Or.inl h)
      omega
    · by_cases a : t = j+1
      · rw [a] at ht
        omega
      · have := pos (Or.inr ⟨t,ha,by omega,ht⟩)
        omega

def near (d : Data n w) : Finset ℕ :=
  d.S.biUnion fun i => (range (2*w+1)).image (fun h => i+h-w)

lemma near_card : (near d).card ≤ d.S.card * (2*w+1) := by
  apply le_trans card_biUnion_le
  calc
    _ ≤ ∑ _i ∈ d.S, (2*w+1) := by
      exact sum_le_sum fun i _ => card_image_le.trans (by rw [card_range])
    _ = _ := by simp

lemma near_mem (k i : ℕ) (hi : i ∈ d.S) (left : i ≤ k+w) (right : k ≤ i+w) :
    k ∈ near d := by
  apply mem_biUnion.mpr
  exact ⟨i, hi, mem_image.mpr ⟨k+w-i, mem_range.mpr (by omega), by omega⟩⟩


lemma either_near (a b k l : ℕ) (ha : a ∈ d.L) (hb : b ≤ n) (hb' : b ∈ d.L)
    (gap : ∀ i, a < i → i < b → i ∉ d.L)
    (hak : a ≤ k) (hkb : 16*(k-a) < b-a) (hl : k-a = b-1-l) (hlb : l < b) :
    k ∈ near d ∨ l ∈ near d := by
  by_cases sm : k ≤ a+w
  · exact Or.inl (near_mem d k a (d.included ha) (by omega) sm)
  by_contra! h
  have zz := vacant d (i:=k) (by omega) (fun i h1 h2 hs =>
    h.1 (near_mem d k i hs h2 (by omega)))
  obtain ⟨j, hj1, hj2, hj⟩ := d.inside a ha b hb (by omega) gap
  have hz : 0 < d.z l := by
    have hh := persist d (i:=k) (j:=l) (by omega) (by omega)
      (fun t ht ht' => d.sign t (by omega) (gap t (by omega) (by omega))) (le_of_eq zz.symm)
    exact hh.2 (Or.inr ⟨j, by omega, by omega, hj⟩)
  have far : l+w < b := lt_of_not_ge fun hp =>
    h.2 (near_mem d l b (d.included hb') hp (by omega))
  have z0 := vacant d (i:=l) (by omega) (fun i h1 h2 hs =>
    h.2 (near_mem d l i hs h2 (by omega)))
  omega


lemma endpoints (t : ℕ) (ht : t < n) :
    ∃ a b, a ∈ d.L ∧ b ∈ d.L ∧ a ≤ t ∧ t < b ∧ b ≤ n ∧
        (∀ i, a < i → i < b → i ∉ d.L) := by
  let A := d.L.filter (fun i => i ≤ t)
  let B := d.L.filter (fun i => t < i)
  have ha : A.Nonempty := ⟨0, mem_filter.mpr ⟨d.start, Nat.zero_le t⟩⟩
  have hb : B.Nonempty := ⟨n, mem_filter.mpr ⟨d.stop, ht⟩⟩
  obtain ⟨hl, hlt⟩ := mem_filter.mp (A.max'_mem ha)
  obtain ⟨hr, hrt⟩ := mem_filter.mp (B.min'_mem hb)
  refine ⟨A.max' ha, B.min' hb, hl, hr, hlt, hrt, ?_, ?_⟩
  · exact B.min'_le n (mem_filter.mpr ⟨d.stop, ht⟩)
  · intro i hi hj hm
    rcases le_or_gt i t with h | h
    · exact not_le.mpr hi (A.le_max' i (mem_filter.mpr ⟨hm,h⟩))
    · exact not_le.mpr hj (B.min'_le i (mem_filter.mpr ⟨hm,h⟩))

def address (d : Data n w) (t i c : ℕ) : Prop :=
  ∃ a b, a ∈ d.L ∧ b ∈ d.L ∧ a ≤ i ∧ i < b ∧
    (∀ r, a < r → r < b → r ∉ d.L) ∧
    ((c < 16 ∧ t = a + 16*(i-a) + c) ∨ (16 ≤ c ∧ t = a + 16*(b-1-i) + (c-16)))

lemma encode (t : ℕ) (ht : t < n) :
    ∃ p ∈ near d ×ˢ range 32, address d t p.1 p.2 := by
  obtain ⟨a,b,ha,hb,hat,htb,hbn,hgap⟩ := endpoints d t ht
  let k := a + (t-a)/16
  let l := b-1-(t-a)/16
  have eq : k-a = b-1-l := by dsimp [k,l]; omega
  have hlo : a ≤ k := by unfold k; omega
  have hhi : 16*(k-a) < b-a := by unfold k; omega
  have hl : l < b := by unfold l; omega
  rcases either_near d a b k l ha hbn hb hgap hlo hhi eq hl with hk|hm
  · refine ⟨(k,(t-a)%16), mem_product.mpr ⟨hk,mem_range.mpr (by omega)⟩,
      a,b,ha,hb,hlo,by omega,hgap,Or.inl ?_⟩
    dsimp [k]
    omega
  · refine ⟨(l,16+(t-a)%16), mem_product.mpr ⟨hm,mem_range.mpr (by omega)⟩,
      a,b,ha,hb,by omega,hl,hgap,Or.inr ?_⟩
    dsimp [l]
    omega

lemma unique {t u i c : ℕ} (ht : address d t i c) (hu : address d u i c) : t = u := by
  obtain ⟨a,b,ha,hb,ha',hb',h,ht⟩ := ht
  obtain ⟨e,f,he,hf,he',hf',h',hu⟩ := hu
  have ae : a = e := by
    rcases lt_trichotomy a e with hl|hl|hl
    · exact (h e hl (by omega) he).elim
    · exact hl
    · exact (h' a hl (by omega) ha).elim
  have bf : b = f := by
    rcases lt_trichotomy b f with hl|hl|hl
    · exact (h' b (by omega) hl hb).elim
    · exact hl
    · exact (h f (by omega) hl hf).elim
  omega

theorem support_bound : n ≤ d.S.card * (2*w+1) * 32 := by
  have h (t : ℕ) : ∃ p : ℕ × ℕ, t ∈ range n →
      p ∈ near d ×ˢ range 32 ∧ address d t p.1 p.2 := by
    by_cases h : t ∈ range n
    · obtain ⟨p,hp,hp'⟩ := encode d t (mem_range.mp h)
      exact ⟨p, fun _ => ⟨hp,hp'⟩⟩
    · exact ⟨(0,0),fun ht => (h ht).elim⟩
  choose f hf using h
  have bound : (range n).card ≤ (near d ×ˢ range 32).card :=
    card_le_card_of_injOn f (fun t ht => (hf t ht).1) (by
      intro t ht u hu htu
      have hta := (hf t ht).2
      rw [htu] at hta
      exact unique d hta (hf u hu).2)
  rw [card_range, card_product, card_range] at bound
  exact le_trans bound (Nat.mul_le_mul_right 32 (near_card d))

#print axioms vacant
#print axioms either_near
#print axioms support_bound


structure Path where
  x : ℕ → ℕ
  u : ℕ → ℕ
  step : ∀ i, 2^(u i + 1) * x (i+1) = 3 * x i + 1

namespace Path
variable (p : Path)

def zeros (i : ℕ) : ℕ := ∑ j ∈ range i, p.u j

def coeff (i : ℕ) : ℕ := 2^(p.zeros (i+1)) - 2^(p.zeros i)

def src : ℕ → ℕ
  | 0 => p.x 0 + 1
  | i+1 => 3 * src i + 2^(i+1) * p.coeff i

lemma zeros_step (i : ℕ) : p.zeros (i+1) = p.zeros i + p.u i := by
  unfold zeros
  rw [sum_range_succ]

lemma clearing (i : ℕ) : p.src i = 2^(i+p.zeros i) * (p.x i+1) := by
  induction i with
  | zero => simp [src,zeros]
  | succ i ih =>
    have h := congrArg (fun a : ℕ => 2^(i+p.zeros i)*a) (p.step i)
    have sub : 2^(p.zeros (i+1)) - 2^(p.zeros i) + 2^(p.zeros i)
        = 2^(p.zeros (i+1)) :=
      Nat.sub_add_cancel (Nat.pow_le_pow_right (by decide)
         (by rw [zeros_step]; omega))
    rw [src, ih, coeff, zeros_step, pow_add _ (p.zeros i)]
    rw [zeros_step, pow_add] at sub
    simp only [pow_add] at h ⊢
    nlinarith [congrArg (fun a : ℕ => (2:ℕ)^i * 2 * a) sub]

lemma size (i : ℕ) : p.x i + 1 ≤ 2^i*(p.x 0 + 1) := by
  induction i with
  | zero => simp
  | succ i ih =>
    have h := p.step i
    have k : 2 ≤ 2^(p.u i + 1) := by
      simpa using Nat.pow_le_pow_right (n:=2) (by decide) (show 1 ≤ p.u i + 1 by omega)
    rw [pow_succ]
    nlinarith [Nat.mul_le_mul_right (p.x (i+1)) k]

lemma chain (i k : ℕ) (h : ∀ j, i ≤ j → j < i+k → p.u j = 0) :
    2^k * (p.x (i+k) + 1) = 3^k * (p.x i+1) := by
  induction k with
  | zero => simp
  | succ k ih =>
    have s := p.step (i+k)
    rw [h _ (by omega) (by omega)] at s
    have e : 2 * (p.x (i+k+1)+1) = 3 * (p.x (i+k)+1) := by norm_num at s; omega
    rw [Nat.add_succ i k, pow_succ, pow_succ, mul_assoc, e]
    have a := ih (fun j hj hj' => h j hj (by omega))
    nlinarith [congrArg (fun b : ℕ => 3*b) a]

theorem supply (g w : ℕ) (ini : p.x 0+1 ≤ 2^w) (big : 16*w < g) :
    ∃ j, 8*(j+1) ≥ g ∧ 2*(j+1) ≤ g ∧ 0 < p.coeff j := by
  by_cases low : g < 8
  · have hw : w = 0 := by omega
    rw [hw, pow_zero] at ini
    have h := p.step 0
    have b : 2 ∣ 1 := by
      have := dvd_mul_of_dvd_left (dvd_pow_self (2:ℕ) (show p.u 0+1 ≠ 0 by omega)) (p.x (0+1))
      rw [h, show p.x 0 = 0 by omega] at this
      exact this
    exact (by decide : ¬ (2:ℕ) ∣ 1) b |>.elim
  let i := g / 8
  let k := g / 2 - i
  by_contra! bad
  have h : ∀ j, i ≤ j → j < i+k → p.u j = 0 := by
    intro j hj hj'
    have gap := bad j (by unfold i at hj; omega) (by unfold k at hj'; unfold i at hj'; omega)
    by_contra hn
    have hp := Nat.pow_lt_pow_right (a:=2) (by decide)
      (show p.zeros j < p.zeros (j+1) by rw [zeros_step]; omega)
    unfold coeff at gap
    omega
  have pc : Nat.Coprime (2^k) (3^k) := Nat.Coprime.pow k k (by decide)
  have divides : 2^k ∣ p.x i+1 := pc.dvd_of_dvd_mul_left ⟨_,(p.chain i k h).symm⟩
  have lo := Nat.le_of_dvd (show 0 < p.x i+1 by omega) divides
  have hi := le_trans (p.size i) (Nat.mul_le_mul_left (2^i) ini)
  rw [← pow_add] at hi
  have gap := Nat.pow_lt_pow_right (a:=2) (by decide)
    (show i+w < k by unfold k; unfold i; omega)
  omega

#print axioms clearing
#print axioms supply
end Path

end Defect
