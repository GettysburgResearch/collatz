/-
A discrete triangle-packing bound for binary changes. Uses Lean 4.36.0 and
the matching Mathlib release. See TRIANGLES.md for the motivation and a
continuous proof with separate constants. The formal count on a row z is
z % 2 plus the number of i with (z / 2^i) % 4 in {1,2}.
-/
import Mathlib.Data.Nat.Log
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Data.Nat.Find
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Range
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Zify
open Finset
namespace ChangeBoard
set_option maxHeartbeats 1000000

structure Tile where
  birth : ℕ
  floor : ℕ
  side : ℕ
  wait : ℕ
  center : ℕ
  deriving DecidableEq

namespace Tile

def Good (p : Tile) (m : ℕ) : Prop :=
  0 < p.side ∧ p.floor + p.side ≤ p.birth ∧ p.birth < m ∧
  p.birth + p.wait ≤ m ∧ (p.wait = 0 ∨ p.floor = 0)

def live (p : Tile) (t : ℕ) : Finset ℕ :=
  if p.birth ≤ t then
    Ico (p.floor + (t - (p.birth + p.wait))) (p.floor+p.side)
  else ∅

def front (p : Tile) (J t : ℕ) : Finset ℕ :=
  if t < p.birth ∧ p.birth ≤ t+J ∧ t+J < p.birth+p.side then
    Ico p.floor (p.floor+p.side-(p.birth-t))
  else ∅

def early (p : Tile) (J t : ℕ) : Finset ℕ :=
  if t+J < p.birth+p.wait+p.side then p.live t else ∅

def seen (p : Tile) (J t : ℕ) : Finset ℕ := p.front J t ∪ p.early J t

theorem mem_live {p : Tile} {t s : ℕ} : s ∈ p.live t ↔
    p.birth ≤ t ∧ p.floor + (t - (p.birth+p.wait)) ≤ s ∧ s < p.floor+p.side := by
  unfold live
  split <;> simp_all

theorem mem_front {p : Tile} {t s J : ℕ} : s ∈ p.front J t ↔
    t < p.birth ∧ p.birth ≤ t+J ∧ t+J < p.birth+p.side ∧ p.floor ≤ s ∧
       s + p.birth - t < p.floor+p.side := by
  unfold front
  split <;> simp <;> omega

theorem mem_early {p : Tile} {t s J : ℕ} : s ∈ p.early J t ↔
    t+J < p.birth+p.wait+p.side ∧ s ∈ p.live t := by
  unfold early
  split <;> simp_all

theorem meet {p q : Tile} {t : ℕ}
    (hp : 0<p.side) (hq : 0<q.side)
    (h₁ : p.birth ≤ t) (h₂ : t < p.birth + p.wait + p.side)
    (h₃ : q.birth ≤ t) (h₄ : t < q.birth + q.wait + q.side)
    (h₅ : p.floor + (t - (p.birth+p.wait)) < q.floor+q.side)
    (h₆ : q.floor + (t - (q.birth+q.wait)) < p.floor+p.side) :
    ¬ Disjoint (p.live t) (q.live t) := by
  intro h
  rw [Finset.disjoint_left] at h
  exact h (a:=max (p.floor + (t - (p.birth+p.wait))) (q.floor + (t - (q.birth+q.wait))))
    (by rw [mem_live]; omega) (by rw [mem_live]; omega)

theorem fronts_disjoint {p q : Tile} {m J t : ℕ}
    (hp : p.Good m) (hq : q.Good m)
    (hd : ∀ i, i < m → Disjoint (p.live i) (q.live i)) :
    Disjoint (p.front J t) (q.front J t) := by
  unfold Good at hp hq
  rw [Finset.disjoint_left]
  intro s h₁ h₂
  rw [mem_front] at h₁ h₂
  apply (meet (p:=p) (q:=q) (t:=max p.birth q.birth)
    (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))
  exact hd _ (by omega)

theorem front_early_disjoint {p q : Tile} {m J t : ℕ}
    (hp : p.Good m) (hd : ∀ i, i<m → Disjoint (p.live i) (q.live i)) :
    Disjoint (p.front J t) (q.early J t) := by
  unfold Good at hp
  rw [Finset.disjoint_left]
  intro s h₁ h₂
  rw [mem_front] at h₁
  rw [mem_early,mem_live] at h₂
  apply (meet (p:=p) (q:=q) (t:=p.birth)
    (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega))
  exact hd _ (by omega)

theorem seen_disjoint {p q : Tile} {m J t : ℕ}
    (hp : p.Good m) (hq : q.Good m) (ht : t<m)
    (hd : ∀ i, i<m → Disjoint (p.live i) (q.live i)) :
    Disjoint (p.seen J t) (q.seen J t) := by
  rw [Finset.disjoint_left]
  intro s h₁ h₂
  rcases mem_union.mp h₁ with h₁|h₁ <;> rcases mem_union.mp h₂ with h₂|h₂
  · exact Finset.disjoint_left.mp (fronts_disjoint hp hq hd) h₁ h₂
  · exact Finset.disjoint_left.mp (front_early_disjoint hp hd) h₁ h₂
  · exact Finset.disjoint_left.mp (front_early_disjoint hq (fun i h => (hd i h).symm)) h₂ h₁
  · exact Finset.disjoint_left.mp (hd t ht) (mem_early.mp h₁).2 (mem_early.mp h₂).2

theorem seen_subset {p : Tile} {m : ℕ} (hp : p.Good m) (J t : ℕ) :
    p.seen J t ⊆ range t := by
  unfold Good at hp
  intro s h
  rw [mem_range]
  rcases mem_union.mp h with hf|he
  · rw [mem_front] at hf
    omega
  · rw [mem_early,mem_live] at he
    omega

theorem seen_card (p : Tile) (J t : ℕ) :
    (p.seen J t).card=(p.front J t).card+(p.early J t).card := by
  apply Finset.card_union_of_disjoint
  rw [Finset.disjoint_left]
  intro s hf he
  rw [mem_front] at hf
  rw [mem_early,mem_live] at he
  omega

end Tile

def Packing (P : Finset Tile) (m : ℕ) : Prop :=
  (∀ p ∈ P, p.Good m) ∧ ∀ t, t < m → (P : Set Tile).PairwiseDisjoint (fun p => p.live t)

theorem row_bound {P : Finset Tile} {m t : ℕ} (h : Packing P m) (ht : t<m) (J : ℕ) :
    ∑ p ∈ P, ((p.front J t).card + (p.early J t).card) ≤ t := by
  have hd : (P : Set Tile).PairwiseDisjoint (fun p => p.seen J t) := by
    intro p hp q hq hpq
    exact Tile.seen_disjoint (h.1 p hp) (h.1 q hq) ht (fun i hi => h.2 i hi hp hq hpq)
  have hu : P.biUnion (fun p => p.seen J t) ⊆ range t := by
    intro s hs
    obtain ⟨p,hp,hsp⟩ := mem_biUnion.mp hs
    exact Tile.seen_subset (h.1 p hp) J t hsp
  simpa only [card_biUnion hd, card_range, Tile.seen_card] using Finset.card_le_card hu

end ChangeBoard
open Finset
namespace ChangeBoard
set_option maxHeartbeats 1000000

theorem sum_incr {f g : ℕ → ℕ} (m : ℕ)
    (h : ∀ t, f t + g t = f (t+1)) : f 0 + ∑ t ∈ range m, g t = f m := by
  induction m with
  | zero => simp
  | succ m ih => rw [sum_range_succ,← add_assoc,ih,h]

theorem sum_drop {f g : ℕ → ℕ} (m : ℕ)
    (h : ∀ t, g t + f (t+1) ≤ f t) : (∑ t ∈ range m, g t) + f m ≤ f 0 := by
  induction m with
  | zero => simp
  | succ m ih => rw [sum_range_succ]; have := h m; omega

theorem sum_loss {f g : ℕ → ℕ} (m : ℕ)
    (h : ∀ t, f t ≤ g t + f (t+1)) : f 0 ≤ (∑ t ∈ range m, g t) + f m := by
  induction m with
  | zero => simp
  | succ m ih => rw [sum_range_succ]; have := h m; omega

def up (n : ℕ) := n*(n+1)
def down (n : ℕ) := n*(n-1)
def band (r J : ℕ) := r*r - (r-J)*(r-J)

theorem up_incr (n : ℕ) : up (n+1) = up n + 2*(n+1) := by unfold up; ring
theorem down_incr (n : ℕ) : down (n+1) = down n + 2*n := by
  unfold down
  cases n with
  | zero => decide
  | succ n => simp only [Nat.add_sub_cancel]; ring

theorem up_mono {x y : ℕ} (h : x ≤ y) : up x ≤ up y :=
  Nat.mul_le_mul h (Nat.succ_le_succ h)

theorem band_id (r J : ℕ) : band r J + (r-J)*(r-J) = r*r :=
  Nat.sub_add_cancel (Nat.mul_le_mul (Nat.sub_le _ _) (Nat.sub_le _ _))

namespace Tile

def frontHeight (p : Tile) (J t : ℕ) : ℕ :=
  p.side - max (J-p.side) (min J (p.birth-t))

theorem frontHeight_incr (p : Tile) (J t : ℕ) :
    down (p.frontHeight J t) + 2 * (p.front J t).card = down (p.frontHeight J (t+1)) := by
  have he : (p.frontHeight J (t+1) = p.frontHeight J t ∧ (p.front J t).card = 0) ∨
      (p.frontHeight J (t+1) = p.frontHeight J t + 1 ∧
       (p.front J t).card = p.frontHeight J t) := by
    unfold frontHeight front
    split <;> simp only [Nat.card_Ico,card_empty] <;> grind
  rcases he with ⟨h,h'⟩ | ⟨h,h'⟩
  · rw [h,h']; simp
  · rw [h,h',down_incr]

theorem front_total {p : Tile} {m : ℕ} (hp : p.Good m) (J : ℕ) :
    down (p.side-J) + 2*(∑ t ∈ range m, (p.front J t).card) =
      down (p.side-(J-p.side)) := by
  have he := sum_incr (f:=fun t => down (p.frontHeight J t))
    (g:=fun t => 2*(p.front J t).card) m (p.frontHeight_incr J)
  unfold Good at hp
  have h₁ : p.frontHeight J 0 = p.side-J := by unfold frontHeight; omega
  have h₂ : p.frontHeight J m = p.side-(J-p.side) := by unfold frontHeight; omega
  rw [h₁,h₂,← Finset.mul_sum] at he
  exact he

def life (p : Tile) (t : ℕ) : ℕ :=
  min p.side (p.birth+p.wait+p.side-t)

def hold (p : Tile) (t : ℕ) : ℕ :=
  min p.wait (p.birth+p.wait-t)

def late (p : Tile) (J t : ℕ) : ℕ :=
  if p.birth + p.wait + p.side ≤ t+J then (p.live t).card else 0

def budget (p : Tile) (J t : ℕ) : ℕ :=
  up (min J (p.life t)) + if p.side < J then 2*p.side*p.hold t else 0

theorem budget_drop (p : Tile) (J t : ℕ) :
    2*p.late J t + p.budget J (t+1) ≤ p.budget J t := by
  have h₁ : min J (p.life (t+1)) ≤ min J (p.life t) := by unfold life; omega
  have h₂ : p.hold (t+1) ≤ p.hold t := by unfold hold; omega
  have h₃ := Nat.mul_le_mul_left (2*p.side) h₂
  have h₄ := up_mono h₁
  by_cases hz : p.late J t=0
  · unfold budget
    rw [hz]; split <;> omega
  have hsub : (p.birth≤t ∧ p.birth+p.wait+p.side ≤ t+J ∧ t<p.birth+p.wait+p.side)
      ∧ p.late J t = p.life t := by
    unfold late at *
    split at hz
    · rename_i h
      rw [ite_eq_left h]
      unfold live at *
      split at hz
      · rename_i hh
        rw [ite_eq_left hh, Nat.card_Ico]
        rw [Nat.card_Ico] at hz
        unfold life
        omega
      · simp at hz
    · omega
  unfold budget
  by_cases h : t < p.birth+p.wait
  · have ha : p.side<J := by omega
    have hh : p.hold t = p.hold (t+1)+1 := by unfold hold; omega
    have hl : p.late J t=p.side := by rw [hsub.2]; unfold life; omega
    rw [ite_eq_left ha,ite_eq_left ha,hl,hh,Nat.mul_succ]
    omega
  · have hb : min J (p.life t)=min J (p.life (t+1))+1 := by unfold life; omega
    have hc : p.late J t=min J (p.life (t+1))+1 := by rw [hsub.2]; unfold life; omega
    rw [hb,hc,up_incr]
    split <;> omega

theorem budget_total (p : Tile) (J m : ℕ) :
    2*(∑ t ∈ range m, p.late J t) ≤ up (min J p.side) +
      if p.side < J then 2*p.side*p.wait else 0 := by
  have h := sum_drop (f:=p.budget J) (g:=fun t => 2*p.late J t) m (p.budget_drop J)
  have h₁ : p.life 0=p.side := by unfold life; omega
  have h₂ : p.hold 0=p.wait := by unfold hold; omega
  unfold budget at h
  rw [h₁,h₂,←Finset.mul_sum] at h
  omega

end Tile
end ChangeBoard
open Finset
namespace ChangeBoard
set_option maxHeartbeats 1000000

theorem down_eq (n : ℕ) : down n + n = n*n := by
  cases n with
  | zero => rfl
  | succ n => unfold down; rw [Nat.add_sub_cancel]; ring

theorem up_eq (n : ℕ) : up n = n*n+n := by unfold up; ring

theorem area_identity (r k : ℕ) :
    3 * band r (2*k) + up (min (2*k) r) + down (r-2*k) ≤
       4 * band r k + down (r-(2*k-r)) + 2*r := by
  have h₁ := band_id r (2*k)
  have h₂ := band_id r k
  have h₃ := down_eq (r-2*k)
  have h₄ := down_eq (r-(2*k-r))
  rw [up_eq]
  have h₅ : min (2*k) r * min (2*k) r + 4 * ((r-k)*(r-k)) =
      r*r + 2*((r-2*k)*(r-2*k)) + (r-(2*k-r))*(r-(2*k-r)) := by
    by_cases ha : r ≤ k
    · rw [Nat.sub_eq_zero_of_le ha,Nat.sub_eq_zero_of_le (show r≤2*k by omega),
        Nat.sub_eq_zero_of_le (show r≤2*k-r by omega),min_eq_right (by omega)]
    by_cases hb : r≤2*k
    · rw [Nat.sub_eq_zero_of_le hb,min_eq_right hb]
      have h : r-(2*k-r) = 2*(r-k) := by omega
      rw [h]; ring
    · rw [min_eq_left (by omega),Nat.sub_eq_zero_of_le (show 2*k≤r by omega)]
      have h₆ : r-k=r-2*k+k := by omega
      have h₇ : r=(r-2*k)+2*k := by omega
      rw [h₆,Nat.sub_zero]
      nlinarith
  omega

def penalty (p : Tile) (J : ℕ) : ℕ := if p.side<J then 2*p.side*p.wait else 0

theorem tile_scale {p : Tile} {m : ℕ} (h : p.Good m) (k : ℕ) :
    3 * band p.side (2*k) + 2 * (∑ t ∈ range m, p.late (2*k) t) ≤
    4 * band p.side k + 2 * (∑ t ∈ range m, (p.front (2*k) t).card) +
      2*p.side + penalty p (2*k) := by
  have h₁ := area_identity p.side k
  have h₂ := Tile.front_total h (2*k)
  have h₃ := Tile.budget_total p (2*k) m
  unfold penalty
  omega

def mass (P : Finset Tile) (J : ℕ) := ∑ p ∈ P, band p.side J
def cost (P : Finset Tile) (J : ℕ) := ∑ p ∈ P, penalty p J
def sides (P : Finset Tile) := ∑ p ∈ P, p.side
def filled (P : Finset Tile) (t : ℕ) := ∑ p ∈ P, (p.live t).card
def empty (P : Finset Tile) (m : ℕ) := ∑ t ∈ range m, (t-filled P t)
def debt (P : Finset Tile) (m : ℕ) := 2 * sides P + 2 * empty P m

theorem row_late {P : Finset Tile} {m t : ℕ} (h : Packing P m) (ht : t<m) (J : ℕ) :
    (∑ p ∈ P, (p.front J t).card) ≤ (t-filled P t) + ∑ p ∈ P, p.late J t := by
  have he : (∑ p ∈ P, (p.early J t).card) + (∑ p ∈ P, p.late J t) = filled P t := by
    rw [← Finset.sum_add_distrib]
    apply sum_congr rfl
    intro p _
    unfold Tile.early Tile.late
    split <;> split <;> simp <;> omega
  have hr := row_bound h ht J
  rw [sum_add_distrib] at hr
  omega

theorem packing_scale {P : Finset Tile} {m : ℕ} (h : Packing P m) (k : ℕ) :
    3 * mass P (2*k) ≤ 4 * mass P k + debt P m + cost P (2*k) := by
  have h₁ := sum_le_sum (s:=P) (fun p hp => tile_scale (h.1 p hp) k)
  have h₂ := sum_le_sum (s:=range m) (fun t ht => row_late h (mem_range.mp ht) (2*k))
  simp only [sum_add_distrib, ← Finset.mul_sum] at h₁ h₂
  rw [sum_comm, sum_comm (s:=range m) (t:=P) (f:=fun t p => p.late (2*k) t)] at h₂
  unfold mass debt cost sides empty
  omega

end ChangeBoard
open Finset
namespace ChangeBoard
set_option maxHeartbeats 1000000

def active (p : Tile) (t : ℕ) : Prop :=
  p.birth ≤ t ∧ t < p.birth + p.wait + p.side

instance (p : Tile) (t : ℕ) : Decidable (active p t) := by unfold active; infer_instance

def tracks (P : Finset Tile) (t : ℕ) := (P.filter (fun p => active p t)).card

theorem active_sum (P : Finset Tile) (t : ℕ) :
    tracks P t = ∑ p ∈ P, if active p t then 1 else 0 := by
  rw [← sum_filter]; simp [tracks]

theorem fill_bound {P : Finset Tile} {m t : ℕ} (h : Packing P m) (ht : t<m) :
    filled P t ≤ t := by
  have hu : P.biUnion (fun p => p.live t) ⊆ range t := by
    intro s hs
    obtain ⟨p,hp,hsp⟩ := mem_biUnion.mp hs
    have hg := h.1 p hp
    unfold Tile.Good at hg
    rw [Tile.mem_live] at hsp
    rw [mem_range];omega
  simpa only [filled,card_biUnion (h.2 t ht),card_range] using card_le_card hu

theorem track_side {p : Tile} {m : ℕ} (h : p.Good m) :
    p.side ≤ (∑ t ∈ range m, if active p t then 1 else 0) + (p.live (m-1)).card := by
  have h₁ : ∀ t, p.life t ≤ (if active p t then 1 else 0)+p.life (t+1) := by
    intro t
    unfold active Tile.life
    split <;> omega
  have h₂ := sum_loss (f:=p.life) (g:=fun t => if active p t then 1 else 0) m h₁
  unfold Tile.Good at h
  have h₃ : p.life 0=p.side := by unfold Tile.life;omega
  have h₄ : p.life m ≤ (p.live (m-1)).card := by
    unfold Tile.live Tile.life
    rw [ite_eq_left (show p.birth≤m-1 by omega),Nat.card_Ico]
    omega
  omega

theorem side_bound {P : Finset Tile} {m : ℕ} (hm : 0<m) (h : Packing P m) :
    sides P ≤ (∑ t ∈ range m, tracks P t) + m := by
  have hs := sum_le_sum (s:=P) (fun p hp => track_side (h.1 p hp))
  rw [sum_add_distrib,sum_comm] at hs
  simp only [active_sum]
  have hf := fill_bound h (t:=m-1) (by omega)
  unfold filled at hf
  unfold sides
  omega

theorem hold_total {p : Tile} {m : ℕ} (h : p.Good m) :
    p.wait ≤ ∑ t ∈ range m, if 0 ∈ p.live t then 1 else 0 := by
  have h₁ : ∀ t, p.hold t ≤ (if 0 ∈ p.live t then 1 else 0)+p.hold (t+1) := by
    intro t
    unfold Tile.Good at h
    unfold Tile.hold
    split <;> rename_i ht
    · omega
    · rw [Tile.mem_live] at ht; omega
  have h₂ := sum_loss (f:=p.hold) (g:=fun t => if 0 ∈ p.live t then 1 else 0) m h₁
  unfold Tile.Good at h
  have h₃ : p.hold 0=p.wait := by unfold Tile.hold;omega
  have h₄ : p.hold m=0 := by unfold Tile.hold;omega
  omega

theorem waits {P : Finset Tile} {m : ℕ} (h : Packing P m) :
    (∑ p ∈ P, p.wait) ≤ m := by
  have hs := sum_le_sum (s:=P) (fun p hp => hold_total (h.1 p hp))
  rw [sum_comm] at hs
  apply hs.trans
  suffices hh : (∑ t ∈ range m, ∑ p ∈ P, if 0 ∈ p.live t then 1 else 0)
      ≤ ∑ _t ∈ range m, 1 by simpa using hh
  apply sum_le_sum
  intro t ht
  rw [← sum_filter]
  have he : (P.filter (fun p => 0 ∈ p.live t)).card ≤ 1 := by
    rw [card_le_one]
    intro p hp q hq
    obtain ⟨hp,hp'⟩ := mem_filter.mp hp
    obtain ⟨hq,hq'⟩ := mem_filter.mp hq
    by_contra hne
    exact disjoint_left.mp (h.2 t (mem_range.mp ht) hp hq hne) hp' hq'
  simpa using he

theorem area_upper {p : Tile} {m : ℕ} (h : p.Good m) :
    2 * (∑ t ∈ range m, (p.live t).card) ≤
      band p.side m + p.side + 2*p.side*p.wait := by
  unfold Tile.Good at h
  have hh : p.side < m := by omega
  have hl (t : ℕ) : p.late m t = (p.live t).card := by
    unfold Tile.late
    split
    · rfl
    · unfold Tile.live
      rw [ite_eq_right (show ¬p.birth≤t by omega), card_empty]
  have he := p.budget_total m m
  simp only [hl,min_eq_right (Nat.le_of_lt hh),ite_eq_left hh, up_eq] at he
  unfold band
  rw [Nat.sub_eq_zero_of_le (Nat.le_of_lt hh),Nat.zero_mul,Nat.sub_zero]
  exact he

theorem count_rows (m : ℕ) : 2*(∑ t ∈ range m, t)+m=m*m := by
  induction m with
  | zero => simp
  | succ m ih => rw [sum_range_succ];nlinarith

theorem board_area {P : Finset Tile} {m : ℕ} (h : Packing P m) :
    m*m ≤ mass P m + debt P m + m + cost P m := by
  have hu := sum_le_sum (s:=P) (fun p hp => area_upper (h.1 p hp))
  rw [←Finset.mul_sum,sum_comm,sum_add_distrib,sum_add_distrib] at hu
  have he : cost P m = ∑ p ∈ P, 2*p.side*p.wait := by
    apply sum_congr rfl
    intro p hp
    have hg := h.1 p hp
    unfold Tile.Good at hg
    exact ite_eq_left (show p.side < m by omega)
  have hb := sum_le_sum (s:=range m) (fun t _ =>
    show t ≤ (t-filled P t) + filled P t by omega)
  rw [sum_add_distrib] at hb
  unfold filled at hb
  have ht := count_rows m
  rw [he]; unfold mass debt sides empty filled
  omega

theorem start_mass (P : Finset Tile) : mass P 1 ≤ 2*sides P := by
  unfold mass sides
  rw [Finset.mul_sum]
  apply sum_le_sum
  intro p _
  unfold band
  cases p.side with
  | zero => decide
  | succ n => rw [Nat.add_sub_cancel,Nat.sub_le_iff_le_add]; nlinarith

theorem no_wait {P : Finset Tile} (h : ∀ p ∈ P, p.wait=0) (J : ℕ) : cost P J=0 := by
  apply sum_eq_zero
  intro p hp
  simp [penalty,h p hp]

theorem direct_growth {P : Finset Tile} {m : ℕ} (h : Packing P m)
    (hw : ∀ p ∈ P, p.wait=0) (k : ℕ) :
    3^k * (mass P (2^k)+debt P m) ≤ 4^k * (2*sides P + debt P m) := by
  induction k with
  | zero => simpa using start_mass P
  | succ k ih =>
    have hp := packing_scale h (2^k)
    rw [no_wait hw,add_zero] at hp
    rw [pow_succ 3,pow_succ 4,pow_succ' 2]
    have hh := Nat.mul_le_mul_left (3^k)
      (show 3*(mass P (2*2^k)+debt P m) ≤ 4*(mass P (2^k)+debt P m) by omega)
    nlinarith only [hh,ih]

theorem pure_bound {P : Finset Tile} {k : ℕ} (h : Packing P (2^k))
    (hw : ∀ p ∈ P, p.wait=0) :
    3^k ≤ 2*sides P + debt P (2^k) + 2^k := by
  have hg := direct_growth h hw k
  have ha := board_area h
  rw [no_wait hw,add_zero,←pow_two,←pow_mul, Nat.mul_comm k, pow_mul] at ha
  have hh := Nat.mul_le_mul_left (3^k) ha
  have hx := Nat.mul_le_mul_right (2^k) (Nat.pow_le_pow_left (by decide : 3≤4) k)
  apply Nat.le_of_mul_le_mul_left _ (by positivity : 0<4^k)
  change 3^k * 4^k ≤ _ at hh
  nlinarith only [hg,hh,hx]
end ChangeBoard
open Finset
namespace ChangeBoard
set_option maxHeartbeats 1000000

def gap (a b : ℕ) := (a-b)+(b-a)
def col (s : ℕ) := (3^s : ℕ).log2
def width (s : ℕ) := 2^(col s + 3)
def align (P Q t s c : ℕ) : Prop :=
  0<c ∧ width s ∣ c ∧ gap (P*3^t) (Q*c) ≤ Q*3^s

theorem gap_mul (a b c : ℕ) : gap (a*c) (b*c) = gap a b * c := by
  unfold gap
  rw [Nat.add_mul,Nat.sub_mul,Nat.sub_mul]

theorem log_sandwich (s : ℕ) : 2^col s ≤ 3^s ∧ 3^s < 2 * 2^col s := by
  constructor
  · exact Nat.log2_self_le (by positivity)
  · rw [←pow_succ']
    exact Nat.lt_log2_self

theorem width_bound (s : ℕ) : 4*3^s < width s := by
  have h := (log_sandwich s).2
  unfold width
  rw [pow_add]
  omega

theorem col_strict : StrictMono col := by
  intro a b h
  apply (Nat.pow_lt_pow_iff_right (by decide : 1 < 2)).mp
  have h₁ := (log_sandwich a).1
  have h₂ := (log_sandwich b).2
  have h₃ := Nat.pow_le_pow_right (by decide : 0<3) (show a+1 ≤ b by omega)
  rw [pow_succ] at h₃
  omega

theorem width_up {s t : ℕ} (h : s≤t) : width s ∣ width t :=
  Nat.pow_dvd_pow _ (Nat.add_le_add_right (col_strict.monotone h) 3)

theorem align_small {P Q t s c : ℕ} (hq : 0<Q) (hp : P<2*Q)
    (h : align P Q t s c) : s<t ∧ c<3^(t+1) := by
  obtain ⟨hc,hdiv,hd⟩ := h
  have hw := Nat.lt_of_lt_of_le (width_bound s) (Nat.le_of_dvd hc hdiv)
  have hw' := Nat.mul_lt_mul_of_pos_left hw hq
  have hp' := Nat.mul_lt_mul_of_pos_right hp (by positivity : 0<3^t)
  unfold gap at hd
  have ht : Q*c ≤ P*3^t + Q*3^s := by omega
  have hs : 3^s<3^t := by
    apply Nat.lt_of_mul_lt_mul_left (a:=Q)
    nlinarith
  have hs' := Nat.mul_lt_mul_of_pos_left hs hq
  refine ⟨(Nat.pow_lt_pow_iff_right (by decide : 1<3)).mp hs,?_⟩
  apply Nat.lt_of_mul_lt_mul_left (a:=Q)
  rw [pow_succ]
  nlinarith

theorem gap_unique {Q c d B L : ℕ} (_hq : 0<Q) (hc : B ∣ c) (hd : B ∣ d)
    (h₁ : 4 * gap L (Q*c) < Q*B) (h₂ : 4 * gap L (Q*d) < Q*B) :
    c=d := by
  unfold gap at h₁ h₂
  rcases lt_trichotomy c d with h|h|h
  · have hk := Nat.le_of_dvd (by omega : 0<d-c) (Nat.dvd_sub hd hc)
    have ht := Nat.mul_le_mul_left Q hk
    rw [Nat.mul_sub] at ht
    omega
  · exact h
  · have hk := Nat.le_of_dvd (by omega : 0<c-d) (Nat.dvd_sub hc hd)
    have ht := Nat.mul_le_mul_left Q hk
    rw [Nat.mul_sub] at ht
    omega

theorem align_error {P Q t s c : ℕ} (hq : 0<Q) (h : align P Q t s c) :
    4 * gap (P*3^t) (Q*c) < Q * width s := by
  have he := h.2.2
  have hw := Nat.mul_lt_mul_of_pos_left (width_bound s) hq
  rw [Nat.mul_left_comm Q 4] at hw
  omega

theorem align_unique {P Q t s c d : ℕ} (hq : 0<Q) (h : align P Q t s c)
    (h' : align P Q t s d) : c=d :=
  gap_unique hq h.2.1 h'.2.1 (align_error hq h) (align_error hq h')

theorem under_exists (d Q : ℕ) : ∃ s : ℕ, d ≤ (Q+1)*3^s := by
  exact ⟨d, Nat.le_trans (Nat.lt_pow_self (by decide : 1<3)).le
    (Nat.le_mul_of_pos_left _ (by omega))⟩

def under (d Q : ℕ) : ℕ := Nat.find (under_exists d (Q-1))

theorem under_le {d Q s : ℕ} (hq : 0<Q) : under d Q ≤ s ↔ d ≤ Q*3^s := by
  unfold under
  have hi : Q-1+1=Q := by omega
  constructor
  · intro h
    have h' := Nat.find_spec (under_exists d (Q-1))
    conv at h' => rhs; lhs; rw [hi]
    exact h'.trans (Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by decide) h))
  · intro h
    exact Nat.find_min' (under_exists d (Q-1)) (by simpa [hi])

theorem over_exists (c : ℕ) : ∃ s : ℕ, c.factorization 2 < col s + 3 := by
  let n:=c.factorization 2
  have hc : n ≤ col n := by
    apply (Nat.le_log2 (by positivity : (3:ℕ)^n ≠ 0)).mpr
    exact Nat.pow_le_pow_left (by decide) n
  exact ⟨n,by change n<_;omega⟩

def over (c : ℕ) : ℕ := Nat.find (over_exists c)

theorem lt_over {s c : ℕ} (hc : c≠0) : s<over c ↔ width s ∣ c := by
  unfold over width
  rw [Nat.prime_two.pow_dvd_iff_le_factorization hc]
  constructor
  · intro h
    exact Nat.le_of_not_gt (Nat.find_min (over_exists c) h)
  · intro h
    by_contra hq
    have ht := col_strict.monotone (Nat.le_of_not_gt hq)
    have hb := Nat.find_spec (over_exists c)
    omega

def pause (d Q n : ℕ) : ℕ :=
  Nat.findGreatest (fun k => d*3^k≤Q) n

theorem pause_le (d Q n : ℕ) : pause d Q n ≤ n := Nat.findGreatest_le _

theorem pause_eq_zero {d Q n : ℕ} (h : Q < d) : pause d Q n = 0 := by
  by_contra hh
  have hs : d * 3^pause d Q n ≤ Q := Nat.findGreatest_of_ne_zero (P:=fun k => d*3^k≤Q) (n:=n) rfl hh
  have hp := Nat.le_mul_of_pos_right d (by positivity : 0 < 3^pause d Q n)
  omega

theorem weight_shift {d Q n i s : ℕ} (hq : 0<Q) (hi : i≤n) :
    under d Q + (i - pause d Q n) ≤ s ↔ d*3^i ≤ Q*3^s := by
  by_cases h : Q<d
  · have hz := pause_eq_zero (n:=n) h
    have h₁ : ¬under d Q ≤ 0 := by rw [under_le hq];simp;omega
    rw [hz,Nat.sub_zero]
    by_cases hsi : i≤s
    · have hs : 3^s=3^(s-i)*3^i := by rw [←pow_add,Nat.sub_add_cancel hsi]
      rw [hs,←Nat.mul_assoc,mul_le_mul_iff_of_pos_right (by positivity : 0<3^i)]
      have he := under_le (d:=d) (s:=s-i) hq
      omega
    · have hh := Nat.mul_lt_mul_of_pos_right h (by positivity : 0<3^i)
      have hst := Nat.mul_le_mul_left Q (Nat.pow_le_pow_right (n:=3) (by decide) (show s≤i by omega))
      omega
  · have hlo : under d Q ≤ 0 := by rw [under_le hq]; simp;omega
    by_cases hs : i≤s
    · have hh := Nat.mul_le_mul (Nat.le_of_not_gt h) (Nat.pow_le_pow_right (n:=3) (by decide) hs)
      omega
    have hk : 3^i=3^(i-s)*3^s := by rw [←pow_add,Nat.sub_add_cancel (by omega)]
    rw [hk,←Nat.mul_assoc,mul_le_mul_iff_of_pos_right (by positivity : 0<3^s)]
    have he : i-s ≤ pause d Q n ↔ d*3^(i-s)≤Q := by
      constructor
      · intro hp
        have hh : d*3^pause d Q n ≤ Q :=
          Nat.findGreatest_spec (P:=fun k => d*3^k≤Q) (Nat.zero_le n)
            (by simp;omega)
        exact (Nat.mul_le_mul_left d (Nat.pow_le_pow_right (by decide) hp)).trans hh
      · intro ht
        exact Nat.le_findGreatest (P:=fun k => d*3^k≤Q) (by omega) ht
    omega
end ChangeBoard
open Finset
namespace ChangeBoard

set_option maxHeartbeats 1000000

def origin (P Q b c : ℕ) := gap (P*3^b) (Q*c)

def make (P Q m b c : ℕ) : Tile :=
  ⟨b,under (origin P Q b c) Q,over c - under (origin P Q b c) Q,
    pause (origin P Q b c) Q (m-b),c⟩

def accepts (P Q m b c : ℕ) : Prop :=
  b<m ∧ 0<c ∧ ¬3∣c ∧ under (origin P Q b c) Q < over c

instance (P Q m b c : ℕ) : Decidable (accepts P Q m b c) := by
  unfold accepts;infer_instance

def family (P Q m : ℕ) : Finset Tile :=
  (((range m) ×ˢ (range (3^(m+1)))).filter
    (fun a => accepts P Q m a.1 a.2)).image (fun a => make P Q m a.1 a.2)

theorem birth_alignment {P Q m b c : ℕ} (hq : 0<Q) (h : accepts P Q m b c) :
    align P Q b (over c-1) c := by
  obtain ⟨_,hc,_,hl⟩ := h
  refine ⟨hc,(lt_over hc.ne').mp (by omega),?_⟩
  apply (under_le hq).mp
  unfold origin at hl
  omega

theorem in_family {P Q m b c : ℕ} (hq : 0<Q) (hp : P<2*Q) (h : accepts P Q m b c) :
    make P Q m b c ∈ family P Q m := by
  obtain ⟨_,hh⟩ := align_small hq hp (birth_alignment hq h)
  have hx := Nat.pow_le_pow_right (by decide : 0<3)
    (show b+1≤m+1 by have := h.1;omega)
  apply mem_image.mpr
  exact ⟨(b,c),mem_filter.mpr ⟨mem_product.mpr ⟨mem_range.mpr h.1,mem_range.mpr
    (Nat.lt_of_lt_of_le hh hx)⟩,h⟩,rfl⟩

theorem from_family {P Q m : ℕ} {p : Tile} (h : p ∈ family P Q m) :
    accepts P Q m p.birth p.center ∧ p = make P Q m p.birth p.center := by
  obtain ⟨⟨b,c⟩,hh,rfl⟩ := mem_image.mp h
  exact ⟨(mem_filter.mp hh).2,rfl⟩

theorem good_make {P Q m b c : ℕ} (hq : 0<Q) (hp : P<2*Q) (h : accepts P Q m b c) :
    (make P Q m b c).Good m := by
  obtain ⟨h₁,_⟩ := align_small hq hp (birth_alignment hq h)
  obtain ⟨hb,_,_,hl⟩ := h
  have hv := pause_le (origin P Q b c) Q (m-b)
  unfold Tile.Good make
  dsimp
  by_cases ht : Q < origin P Q b c
  · have hw := pause_eq_zero (n:=m-b) ht
    omega
  · have hu : under (origin P Q b c) Q ≤ 0 := by rw [under_le hq];simp;omega
    omega

theorem center_div {s c i : ℕ} : width s ∣ c*3^i ↔ width s ∣ c := by
  constructor
  · have hp : (width s).Coprime (3^i) :=
      Nat.Coprime.pow (col s+3) i (by decide : Nat.Coprime 2 3)
    exact hp.dvd_of_dvd_mul_right
  · intro h
    exact h.mul_right _

theorem center_dist {P Q b c t : ℕ} (ht : b≤t) :
    gap (P*3^t) (Q*(c*3^(t-b))) = origin P Q b c * 3^(t-b) := by
  unfold origin
  rw [←gap_mul,←Nat.mul_assoc Q, Nat.mul_assoc P, ←pow_add, Nat.add_sub_of_le ht]

theorem live_iff {P Q m b c t s : ℕ} (hq : 0<Q) (ha : accepts P Q m b c)
    (ht : b≤t) (hm : t≤m) :
    s ∈ (make P Q m b c).live t ↔ align P Q t s (c*3^(t-b)) := by
  have h₁ := ha.2.1
  have hh := ha.2.2.2
  have hu := weight_shift (d:=origin P Q b c) (s:=s) hq
    (show t-b≤m-b by omega)
  rw [Tile.mem_live]
  simp only [make]
  unfold align
  rw [center_div,←lt_over h₁.ne',center_dist ht]
  have hz := Nat.mul_pos h₁ (by positivity : 0 < (3:ℕ)^(t-b))
  omega

def current (p : Tile) (t : ℕ) := p.center * 3^(t-p.birth)

theorem live_align {P Q m t s : ℕ} {p : Tile} (hq : 0<Q)
    (hp : p ∈ family P Q m) (hm : t≤m) (hs : s ∈ p.live t) :
    align P Q t s (current p t) := by
  obtain ⟨ha,he⟩ := from_family hp
  have ht := (Tile.mem_live.mp hs).1
  exact (live_iff hq ha ht hm).mp (by rw [←he];exact hs)

theorem current_inj {P Q m t : ℕ} {p q : Tile}
    (hp : p ∈ family P Q m) (hq : q ∈ family P Q m)
    (ht : p.birth≤t) (hu : q.birth≤t) (he : current p t=current q t) :
    p=q := by
  obtain ⟨⟨_,hp₁,hp₂,_⟩,ep⟩ := from_family hp
  obtain ⟨⟨_,hq₁,hq₂,_⟩,eq⟩ := from_family hq
  have hval {b c : ℕ} (hc : 0<c) (h : ¬3∣c) :
      (c*3^b).factorization 3=b := by
    rw [Nat.factorization_mul hc.ne' (by positivity), Finsupp.add_apply,
      Nat.factorization_pow_self Nat.prime_three,Nat.factorization_eq_zero_of_not_dvd h,
      Nat.zero_add]
  have hv := congrArg (fun z : ℕ => z.factorization 3) he
  unfold current at he hv
  rw [hval hp₁ hp₂,hval hq₁ hq₂] at hv
  have hb : p.birth=q.birth := by omega
  rw [hb] at he
  have hc := Nat.eq_of_mul_eq_mul_right (by positivity : 0 < 3^(t-q.birth)) he
  calc
    _ = _ := ep
    _ = make P Q m q.birth q.center := by rw [hb,hc]
    _ = _ := eq.symm

theorem build_packing {P Q : ℕ} (hq : 0<Q) (hp : P<2*Q) (m : ℕ) :
    Packing (family P Q m) m := by
  constructor
  · intro p h
    obtain ⟨ha,he⟩ := from_family h
    rw [he]
    exact good_make hq hp ha
  · intro t ht p hp' q hq' hpq
    change Disjoint (p.live t) (q.live t)
    rw [disjoint_left]
    intro s hs hs'
    have he := align_unique hq (live_align hq hp' ht.le hs) (live_align hq hq' ht.le hs')
    exact hpq (current_inj hp' hq' (Tile.mem_live.mp hs).1 (Tile.mem_live.mp hs').1 he)

theorem align_live {P Q m t s c : ℕ} (hq : 0<Q) (hp : P<2*Q)
    (ht : t<m) (h : align P Q t s c) :
    ∃ p ∈ family P Q m, s ∈ p.live t := by
  have hc := h.1
  have hs := align_small hq hp h
  obtain ⟨i,d,hd,hc'⟩ := Nat.exists_eq_pow_mul_and_not_dvd hc.ne' 3 (by decide)
  rw [Nat.mul_comm] at hc'
  have hd' : 0<d := by
    by_contra hn
    have he : d=0 := by omega
    rw [he,zero_mul] at hc'
    omega
  have hi : i≤t := by
    have hh := Nat.le_mul_of_pos_left ((3:ℕ)^i) hd'
    have hg := (Nat.pow_lt_pow_iff_right (by decide : 1<3)).mp
      (show 3^i<3^(t+1) by omega)
    omega
  let b:=t-i
  have hb : b≤t := by unfold b;omega
  have he : c=d*3^(t-b) := by rw [show t-b=i by unfold b;omega,←hc']
  rw [he] at h
  have hu := h.2.2
  rw [center_dist hb] at hu
  have hl : under (origin P Q b d) Q ≤s := (under_le hq).mpr
    ((Nat.le_mul_of_pos_right _ (by positivity : 0<(3:ℕ)^(t-b))).trans hu)
  have hv := (lt_over hd'.ne').mpr (center_div.mp h.2.1)
  have ha : accepts P Q m b d := ⟨by omega,hd',hd,by omega⟩
  exact ⟨make P Q m b d,in_family hq hp ha,(live_iff hq ha hb ht.le).mpr h⟩

end ChangeBoard
open Finset
namespace ChangeBoard
set_option maxHeartbeats 1000000

/-- A change between bit i and bit i+1. -/
def mark (z i : ℕ) : Prop := z/2^i%4 = 1 ∨ z/2^i%4 = 2
instance (z i : ℕ) : Decidable (mark z i) := by unfold mark; infer_instance

def marks (z : ℕ) : Finset ℕ := (range (z.log2 + 1)).filter (mark z)
def changes (z : ℕ) : ℕ := z%2+(marks z).card

theorem mem_marks {z i : ℕ} : i ∈ marks z ↔ mark z i := by
  rw [marks,mem_filter,mem_range]
  have hu (h : mark z i) : i≤z.log2 := by
    have hx : 2^i≤z := by
      by_contra hn
      unfold mark at h
      rw [Nat.div_eq_of_lt (by omega : z<2^i)] at h
      omega
    have hp := Nat.two_pow_pos i
    exact (Nat.le_log2 (by omega)).mpr hx
  exact ⟨fun h => h.2,fun h => ⟨by have := hu h;omega,h⟩⟩

theorem one_mark {z : ℕ} (hz : 0<z) : 1≤changes z := by
  have hh : z.log2 ∈ marks z := by
    rw [mem_marks]
    left
    have hi : z/2^z.log2=1 := by
      apply Nat.div_eq_of_lt_le
      · simpa using Nat.log2_self_le hz.ne'
      · rw [Nat.mul_comm,←pow_succ]; exact Nat.lt_log2_self
    rw [hi]
  have hp := card_pos.mpr ⟨_,hh⟩
  unfold changes
  omega

theorem block_from_constant {n Q B : ℕ} (hq : 0<Q) (hb : 0<B)
    (hl : B ≤ n/Q) (hr : n/Q/B%8=0 ∨ n/Q/B%8=7) :
    ∃ c, 0<c ∧ B*8 ∣ c ∧ gap n (Q*c) ≤ Q*B := by
  let q:=n/Q/B
  have hp : 0<q := Nat.div_pos hl hb
  have hm : (Q*B)*q≤n ∧ n<(Q*B)*(q+1) := by
    have hh : q=n/(Q*B) := Nat.div_div_eq_div_mul _ _ _
    rw [hh]
    have hl' := Nat.div_add_mod n (Q*B)
    have hu' := Nat.mod_lt n (Nat.mul_pos hq hb)
    rw [Nat.mul_succ]
    omega
  change q%8=0 ∨ q%8=7 at hr
  rcases hr with h|h
  · refine ⟨B*q,Nat.mul_pos hb hp,Nat.mul_dvd_mul_left B (Nat.dvd_of_mod_eq_zero h),?_⟩
    unfold gap
    rw [←Nat.mul_assoc]
    rw [Nat.mul_succ] at hm
    omega
  · refine ⟨B*(q+1),Nat.mul_pos hb (by omega),Nat.mul_dvd_mul_left B
      (Nat.dvd_of_mod_eq_zero (show (q+1)%8=0 by omega)),?_⟩
    unfold gap
    rw [←Nat.mul_assoc,Nat.mul_succ]
    rw [Nat.mul_succ] at hm
    omega

theorem no_pair_align {P Q t s : ℕ} (hq : 0<Q) (hp : Q≤P) (hs : s<t)
    (h₁ : ¬mark (P*3^t/Q) (col s)) (h₂ : ¬mark (P*3^t/Q) (col s+1)) :
    ∃ c, align P Q t s c := by
  have hu := (log_sandwich s).1
  have hz : 2^col s ≤ P*3^t/Q := by
    rw [Nat.le_div_iff_mul_le hq]
    rw [mul_comm]
    exact Nat.mul_le_mul hp
      (hu.trans (Nat.pow_le_pow_right (by decide : 0<3) hs.le))
  unfold mark at h₁ h₂
  rw [pow_succ,←Nat.div_div_eq_div_mul] at h₂
  obtain ⟨c,hc,hd,he⟩ := block_from_constant hq (Nat.two_pow_pos (col s)) hz (by omega)
  exact ⟨c,hc,by unfold width;rw [pow_add];exact hd, he.trans (Nat.mul_le_mul_left _ hu)⟩

def shift (c : ℕ) := c.factorization 2 - 1

theorem center_error {P Q t s c : ℕ} (hq : 0<Q) (h : align P Q t s c) :
    4 * gap (P*3^t) (Q*c) < Q * 2^(shift c+1) ∧ 2^(shift c+1) ∣ c ∧
     ¬2^(shift c+2) ∣ c := by
  have hh := Nat.prime_two.pow_dvd_iff_le_factorization h.1.ne' |>.mp h.2.1
  have hv : col s+3 ≤ c.factorization 2 := hh
  have he : shift c + 1=c.factorization 2 := by unfold shift;omega
  refine ⟨(align_error hq h).trans_le (Nat.mul_le_mul_left _
    (Nat.pow_le_pow_right (by decide : 0<2) (show col s+3 ≤ shift c+1 by omega))),
    (Nat.prime_two.pow_dvd_iff_le_factorization h.1.ne').mpr he.le,?_⟩
  rw [Nat.prime_two.pow_dvd_iff_le_factorization h.1.ne']
  omega

theorem center_is_mark {n Q c i : ℕ} (hq : 0<Q) (hc : 0<c)
    (he : 4 * gap n (Q*c) < Q*2^(i+1)) (hd : 2^(i+1)∣c) (hu : ¬2^(i+2)∣c) :
    mark (n/Q) i := by
  obtain ⟨u,eq⟩ := hd
  have hu' : ¬2∣u := by
    rintro ⟨k,hk⟩
    apply hu
    refine ⟨k,?_⟩
    rw [eq,hk, ←Nat.mul_assoc, ←pow_succ]
  have ho : u%2≠0 := fun h => hu' (Nat.dvd_of_mod_eq_zero h)
  let B := Q*(2^i)
  let d := n/Q/2^i
  have hb : 0<B := Nat.mul_pos hq (Nat.two_pow_pos i)
  have hq' : d=n/B := Nat.div_div_eq_div_mul _ _ _
  have hu1 : 0<u := Nat.pos_of_ne_zero (by intro hz;rw [eq,hz,mul_zero] at hc;omega)
  have hx : Q*c=B*(2*u) := by rw [eq,pow_succ]; unfold B; ac_rfl
  have hy : Q*2^(i+1)=2*B := by rw [pow_succ]; unfold B;ac_rfl
  unfold gap at he
  rw [hx,hy] at he
  have hl : 2*u-1≤d := by
    rw [hq',Nat.le_div_iff_mul_le hb,mul_comm, Nat.mul_sub,Nat.mul_one]
    omega
  have hh : d<2*u+1 := by
    rw [hq',Nat.div_lt_iff_lt_mul hb,mul_comm,Nat.mul_succ];omega
  change d%4=1 ∨ d%4=2
  omega

theorem align_is_mark {P Q t s c : ℕ} (hq : 0<Q) (h : align P Q t s c) :
    shift c ∈ marks (P*3^t/Q) := by
  obtain ⟨he,hd,hu⟩ := center_error hq h
  rw [mem_marks]
  exact center_is_mark hq h.1 he hd hu

theorem align_shift_inj {P Q t c d i j : ℕ} (hq : 0<Q)
    (h : align P Q t i c) (h' : align P Q t j d) (he : shift c=shift d) : c=d := by
  obtain ⟨hc,hd,_⟩ := center_error hq h
  obtain ⟨hc',hd',_⟩ := center_error hq h'
  rw [he] at hc hd
  exact gap_unique hq hd hd' hc hc'

end ChangeBoard
open Finset
namespace ChangeBoard
set_option maxHeartbeats 1000000

theorem live_at_floor {P Q m t : ℕ} {p : Tile} (hq : 0<Q) (hp : P<2*Q)
    (ht : t<m) (hf : p ∈ family P Q m) (ha : active p t) :
    align P Q t (p.floor + (t-(p.birth+p.wait))) (current p t) := by
  apply live_align hq hf ht.le
  rw [Tile.mem_live]
  have hh := (build_packing hq hp m).1 p hf
  unfold Tile.Good at hh
  unfold active at ha
  omega

theorem tracks_le {P Q m t : ℕ} (hq : 0<Q) (hp : P<2*Q) (ht : t<m) :
    tracks (family P Q m) t ≤ changes (P*3^t/Q) := by
  apply Nat.le_trans _ (Nat.le_add_left _ _)
  apply card_le_card_of_injOn (fun p : Tile => shift (current p t))
  · intro p h
    obtain ⟨hf,ha⟩ := mem_filter.mp h
    exact align_is_mark hq (live_at_floor hq hp ht hf ha)
  · intro p h q h' he
    obtain ⟨hp',ha⟩ := mem_filter.mp h
    obtain ⟨hq',hb⟩ := mem_filter.mp h'
    apply current_inj hp' hq' ha.1 hb.1
    exact align_shift_inj hq (live_at_floor hq hp ht hp' ha)
      (live_at_floor hq hp ht hq' hb) he

theorem holes_le {P Q m t : ℕ} (hq : 0<Q) (hp : P<2*Q) (hl : Q≤P)
    (ht : t<m) : t-filled (family P Q m) t ≤ 2*changes (P*3^t/Q) := by
  let Z:=P*3^t/Q
  let U:=(family P Q m).biUnion (fun p => p.live t)
  let A:=(range t).filter (fun s => mark Z (col s))
  let B:=(range t).filter (fun s => mark Z (col s+1))
  have hc : range t ⊆ U ∪ A ∪ B := by
    intro s hs
    by_cases h₁ : mark Z (col s)
    · exact mem_union_left _ (mem_union_right _ (mem_filter.mpr ⟨hs,h₁⟩))
    by_cases h₂ : mark Z (col s+1)
    · exact mem_union_right _ (mem_filter.mpr ⟨hs,h₂⟩)
    obtain ⟨c,h⟩ := no_pair_align hq hl (mem_range.mp hs) h₁ h₂
    exact mem_union_left _ (mem_union_left _ (mem_biUnion.mpr (align_live hq hp ht h)))
  have h₁ : A.card≤(marks Z).card := by
    apply card_le_card_of_injOn col
    · exact fun _ h => mem_marks.mpr (mem_filter.mp h).2
    · exact col_strict.injective.injOn
  have h₂ : B.card≤(marks Z).card := by
    apply card_le_card_of_injOn (fun s => col s+1)
    · exact fun _ h => mem_marks.mpr (mem_filter.mp h).2
    · exact fun _ _ _ _ he => col_strict.injective (Nat.add_right_cancel he)
  have hu : U.card=filled (family P Q m) t := card_biUnion ((build_packing hq hp m).2 t ht)
  have h₃ := card_le_card hc
  rw [card_range] at h₃
  have h₄ := card_union_le U A
  have h₅ := card_union_le (U ∪ A) B
  change _ ≤ 2*changes Z
  unfold changes
  omega

def total (P Q m : ℕ) : ℕ := ∑ t ∈ range m, changes (P*3^t/Q)

theorem controls {P Q m : ℕ} (hq : 0<Q) (hp : P<2*Q) (hl : Q≤P)
    (hm : 0<m) :
    m ≤ total P Q m ∧ sides (family P Q m) ≤ 2 * total P Q m ∧
      debt (family P Q m) m ≤ 8 * total P Q m := by
  have hh := sum_le_sum (s:=range m) (fun t ht => tracks_le hq hp (mem_range.mp ht))
  have he := sum_le_sum (s:=range m) (fun t ht => holes_le hq hp hl (mem_range.mp ht))
  rw [←Finset.mul_sum] at he
  have hs := side_bound hm (build_packing hq hp m)
  have hu : m ≤ total P Q m := by
    have hw : (∑ _i ∈ range m, (1:ℕ)) ≤ total P Q m := by
      apply sum_le_sum
      intro t _
      apply one_mark
      exact Nat.div_pos (hl.trans (Nat.le_mul_of_pos_right _ (by positivity))) hq
    simpa using hw
  unfold debt empty
  unfold total at *
  omega

theorem pure_wait (m : ℕ) (p : Tile) (h : p ∈ family 1 1 m) : p.wait=0 := by
  obtain ⟨ha,he⟩ := from_family h
  suffices hw : pause (origin 1 1 p.birth p.center) 1 (m-p.birth)=0 by
    exact (congrArg Tile.wait he).trans hw
  have hd : 2 ∣ p.center := by
    have hh := (birth_alignment (by decide) ha).2.1
    apply dvd_trans _ hh
    exact Nat.pow_dvd_pow 2 (show 1 ≤ col (over p.center - 1) + 3 by omega)
  have hn : ¬2∣3^p.birth := fun h2 => (by decide : ¬2∣3) (Nat.prime_two.dvd_of_dvd_pow h2)
  have hg : 0<origin 1 1 p.birth p.center := by
    unfold origin gap
    have he' : 3^p.birth≠p.center := fun he' => hn (he' ▸ hd)
    omega
  apply Nat.findGreatest_eq_zero_iff.mpr
  intro k hk _
  have hh := Nat.le_mul_of_pos_left ((3:ℕ)^k) hg
  have h₁ := Nat.le_pow (a:=3) hk
  omega

/-- Total binary changes in the first 2^k powers of three. -/
theorem powers (k : ℕ) : 3^k ≤ 13 * ∑ t ∈ range (2^k), changes (3^t) := by
  have hh := pure_bound (k:=k) (build_packing (P:=1) (Q:=1) (by decide) (by decide) _)
    (pure_wait _)
  obtain ⟨hm,hs,hc⟩ := controls (m:=2^k) (P:=1) (Q:=1)
    (by decide) (by decide) (by decide) (by positivity)
  simp only [total,one_mul,Nat.div_one] at hm hs hc
  omega

#print axioms powers
end ChangeBoard
open Finset
namespace ChangeBoard
set_option maxHeartbeats 1000000

theorem cost_area {P : Finset Tile} {m : ℕ} (h : Packing P m) :
    2*cost P m ≤ 4 * mass P m + m*m := by
  have ht (p : Tile) (hp : p ∈ P) :
      2 * penalty p m ≤ 4 * band p.side m + m*p.wait := by
    have hg := h.1 p hp
    unfold Tile.Good at hg
    have hr : p.side<m := by omega
    unfold penalty band
    rw [ite_eq_left hr, Nat.sub_eq_zero_of_le hr.le,Nat.zero_mul,Nat.sub_zero]
    have hh := Nat.mul_le_mul_right p.wait (show p.wait≤m by omega)
    zify at hh ⊢
    nlinarith [sq_nonneg (2*(p.side:ℤ)-(p.wait:ℤ))]
  have hu := sum_le_sum ht
  rw [sum_add_distrib,←Finset.mul_sum,←Finset.mul_sum,←Finset.mul_sum] at hu
  have hw := Nat.mul_le_mul_left m (waits h)
  unfold cost mass
  omega

theorem mass_doubling {P : Finset Tile} (j : ℕ) :
    mass P (2*j) ≤ 2 * mass P j := by
  unfold mass
  rw [Finset.mul_sum]
  apply sum_le_sum
  intro p _
  have h₁ := band_id p.side j
  have h₂ := band_id p.side (2*j)
  by_cases ha : p.side≤j
  · rw [Nat.sub_eq_zero_of_le ha] at h₁
    omega
  by_cases hb : p.side≤2*j
  · have he : p.side-j+j=p.side := by omega
    have hf : 2*(p.side-j) ≤ p.side := by omega
    have hg := Nat.mul_le_mul hf hf
    nlinarith only [h₁,h₂,hg,Nat.zero_le ((p.side-2*j)*(p.side-2*j))]
  · have he : p.side-j+j=p.side := by omega
    have hf : p.side-2*j+2*j=p.side := by omega
    nlinarith [congrArg (fun n : ℕ => n*n) he,congrArg (fun n : ℕ => n*n) hf]

/-- The wait charge accumulated separately by each rectangle. -/
def bill (p : Tile) : ℕ → ℕ
  | 0 => 0
  | k+1 => 2 * bill p k + penalty p (2^(k+1))

def account (P : Finset Tile) (k : ℕ) : ℕ := ∑ p ∈ P, bill p k

theorem account_rec (P : Finset Tile) (k : ℕ) :
    account P (k+1) = 2 * account P k + cost P (2^(k+1)) := by
  simp only [account,bill, cost, sum_add_distrib, Finset.mul_sum]

theorem bill_zero {p : Tile} {k : ℕ} (h : 2^k ≤ p.side) : bill p k=0 := by
  induction k with
  | zero => rfl
  | succ k ih =>
    have hu : 2^k ≤ p.side := by rw [pow_succ] at h;omega
    rw [bill,ih hu,penalty,ite_eq_right (Nat.not_lt_of_ge h)]

theorem bill_le (p : Tile) (k : ℕ) :
    bill p k + penalty p (2^k) ≤ 4*2^k*p.wait := by
  induction k with
  | zero =>
    unfold penalty
    rw [bill,pow_zero]
    split
    · rw [show p.side=0 by omega]
      simp
    · simp
  | succ k ih =>
    rw [bill]
    by_cases hh : p.side<2^k
    · have hh' : p.side<2^(k+1) := by rw [pow_succ];omega
      unfold penalty at *
      rw [ite_eq_left hh] at ih
      rw [ite_eq_left hh',pow_succ]
      nlinarith only [ih]
    · rw [bill_zero (Nat.le_of_not_gt hh)]
      unfold penalty
      split
      · rename_i hs
        have hu := Nat.mul_le_mul_right p.wait hs.le
        nlinarith only [hu]
      · simp

theorem account_bound {P : Finset Tile} {m : ℕ} (h : Packing P m) (k : ℕ) :
    account P k ≤ 4*2^k*m := by
  have hh := sum_le_sum (s:=P) (fun p _ => bill_le p k)
  rw [sum_add_distrib, ←Finset.mul_sum] at hh
  have ht := Nat.mul_le_mul_left (4*2^k) (waits h)
  unfold account
  omega

def enlarged (P : Finset Tile) (m k : ℕ) := mass P (2^k) + debt P m + m

theorem enlarged_rec {P : Finset Tile} {m : ℕ} (h : Packing P m) (k : ℕ) :
    3*enlarged P m (k+1) ≤ 4*enlarged P m k + cost P (2^(k+1)) := by
  unfold enlarged
  rw [pow_succ' 2]
  have := packing_scale h (2^k)
  omega

theorem enlarged_doubling (P : Finset Tile) (m k : ℕ) :
    enlarged P m (k+1) ≤ 2*enlarged P m k := by
  unfold enlarged
  rw [pow_succ' 2]
  have := mass_doubling (P:=P) (2^k)
  omega

theorem enlarged_lower {P : Finset Tile} {n : ℕ} (h : Packing P (2^n)) :
    4^n ≤ 6*enlarged P (2^n) n := by
  unfold enlarged
  have hh := board_area h
  have he := cost_area h
  rw [show (4:ℕ)^n=2^n*2^n by rw [←mul_pow];rfl]
  have helper (a b c d : ℕ) (hu : c*c≤a+b+c+d) (hv : 2*d≤4*a+c*c) : c*c≤6*(a+b+c) := by omega
  exact helper _ _ _ _ hh he

theorem account_growth {P : Finset Tile} {m : ℕ} (h : Packing P m) (k : ℕ) :
    3^k * enlarged P m k ≤ 4^k * enlarged P m 0 + 3^k * account P k := by
  induction k with
  | zero => simp
  | succ k ih =>
    have hu := Nat.mul_le_mul_left (3^k) (enlarged_rec h k)
    rw [account_rec,pow_succ 3,pow_succ 4]
    nlinarith only [ih,hu,Nat.zero_le (3^k * account P k),
      Nat.zero_le (3^k*cost P (2^(k+1)))]

theorem high_scales {P : Finset Tile} {m : ℕ} (h : Packing P m) (s q : ℕ) :
    (q+2)*enlarged P m (s+q) ≤ 2^(q+1)*enlarged P m s + account P (s+q) := by
  induction q with
  | zero => simp
  | succ q ih =>
    rw [←Nat.add_assoc s q 1,account_rec,pow_succ 2 (q+1)]
    have hl := Nat.mul_le_mul_left q (enlarged_doubling P m (s+q))
    have hu := enlarged_rec h (s+q)
    nlinarith only [ih,hl,hu]

theorem root_bound {P : Finset Tile} {s : ℕ} (h : Packing P (2^(s+76))) :
    3^(s+76) ≤ 2^46 * enlarged P (2^(s+76)) 0 := by
  let m := 2^(s+76)
  let X := enlarged P m
  have h₁ : 4^(s+76) ≤ 6*X (s+76) := enlarged_lower h
  have h₂ : 78 * X (s+76) ≤ 2^77 * X s + account P (s+76) := high_scales h s 76
  have h₃ : 3^s * X s ≤ 4^s * X 0 + 3^s * account P s := account_growth h s
  have ht : 2^(s+76)*m=4^(s+76) := by unfold m;rw [←mul_pow];rfl
  have h₄ : account P (s+76) ≤ 4 * 4^(s+76) := by
    have hh := account_bound h (s+76)
    rw [Nat.mul_assoc,ht] at hh
    exact hh
  have h₅ : 2^77*account P s ≤ 8 * 4^(s+76) := by
    calc
      _ ≤ 2^77*(4*2^s*m) := Nat.mul_le_mul_left _ (account_bound h s)
      _ = _ := by rw [←ht,pow_add 2 s]; ring
  have hl : 3^s * 4^(s+76) ≤ 2^77 * (4^s * X 0) := by
    have h₆ := Nat.mul_le_mul_left (3^s) h₄
    have h₇ := Nat.mul_le_mul_left (3^s) h₅
    have h₈ := Nat.mul_le_mul_left (3^s) h₁
    have h₉ := Nat.mul_le_mul_left (3^s) h₂
    nlinarith only [h₃,h₆,h₇,h₈,h₉]
  apply Nat.le_of_mul_le_mul_left _ (by positivity : 0<4^s)
  rw [pow_add 4 s] at hl
  rw [pow_add 3 s]
  change 4^s*(3^s*3^76) ≤ 4^s*(2^46 * X 0)
  nlinarith only [hl,Nat.zero_le (4^s*X 0)]

end ChangeBoard
open Finset
namespace ChangeBoard
set_option maxHeartbeats 1000000

theorem prime_compare {a b : ℕ} (h : a ≤ b) :
    3^a * 2^b ≤ 3^b * 2^a := by
  induction b, h using Nat.le_induction with
  | base => exact le_rfl
  | succ b _ ih => rw [pow_succ,pow_succ]; nlinarith only [ih,Nat.zero_le (3^a * 2^b)]

/-- Dyadic bound with arbitrary initial mantissa P/Q in [1,2). -/
theorem rational (k P Q : ℕ) (hq : 0<Q) (hl : Q≤P) (hp : P<2*Q) :
    3^k ≤ 2^50 * total P Q (2^k) := by
  obtain ⟨hm,hs,hc⟩ := controls (m:=2^k) hq hp hl (by positivity)
  by_cases hk : k≤76
  · have hh := prime_compare hk
    apply Nat.le_of_mul_le_mul_left _ (by decide : 0<2^76)
    nlinarith only [hh,hm,Nat.zero_le (2^k)]
  · obtain ⟨s,rfl⟩ := Nat.exists_eq_add_of_le' (show 76≤k by omega)
    have h₁ := root_bound (s:=s) (build_packing hq hp _)
    have h₂ := start_mass (family P Q (2^(s+76)))
    unfold enlarged at h₁
    rw [pow_zero] at h₁
    nlinarith only [h₁,h₂,hm,hs,hc,Nat.zero_le (total P Q (2^(s+76)))]

#print axioms rational
end ChangeBoard
open Finset
namespace ChangeBoard
set_option maxHeartbeats 1000000

theorem prefix_changes (x r : ℕ) : changes (x/2^r) ≤ changes x + 1 := by
  have hh : (marks (x/2^r)).card ≤ (marks x).card := by
    apply card_le_card_of_injOn (fun i : ℕ => r+i)
    · intro i hi
      change i∈marks (x/2^r) at hi
      change r+i∈marks x
      rw [mem_marks] at hi ⊢
      unfold mark at *
      rw [pow_add, ←Nat.div_div_eq_div_mul]
      exact hi
    · exact fun _ _ _ _ he => Nat.add_left_cancel he
  unfold changes
  omega

theorem mark_lost {z i : ℕ} (h : mark z i) (hn : ¬mark (z+1) i) :
    i = (z+1).factorization 2 := by
  have hp := Nat.two_pow_pos i
  have hi := Nat.div_le_div_right (show z≤z+1 by omega) (c:=2^i)
  have hu : (z+1)/2^i≤z/2^i+1 := by
    rw [←Nat.lt_succ_iff,Nat.div_lt_iff_lt_mul hp,Nat.mul_comm, Nat.mul_succ]
    have hv := (Nat.div_lt_iff_lt_mul hp).mp (Nat.lt_succ_self (z/2^i))
    rw [Nat.succ_eq_add_one] at hv
    rw [mul_comm] at hv
    omega
  unfold mark at *
  have he : (z+1)/2^i=z/2^i+1 := by omega
  have hv := (Nat.div_lt_iff_lt_mul hp).mp (Nat.lt_succ_self (z/2^i))
  rw [Nat.succ_eq_add_one] at hv
  have hx := Nat.div_mul_le_self (z+1) (2^i)
  rw [he] at hx
  have hy : z+1=2^i*(z/2^i+1) := by rw [Nat.mul_comm];omega
  have hd : 2^i ∣ z+1 := ⟨_,hy⟩
  have hn' : ¬2^(i+1) ∣ z+1 := by
    rintro ⟨u,hu⟩
    rw [pow_succ, Nat.mul_assoc] at hu
    have hz := Nat.eq_of_mul_eq_mul_left hp (hy.symm.trans hu)
    omega
  rw [Nat.prime_two.pow_dvd_iff_le_factorization (by omega : z+1≠0)] at hd hn'
  omega

theorem round_changes (z : ℕ) : changes z ≤ changes (z+1) + 2 := by
  have hs : marks z ⊆ insert ((z+1).factorization 2) (marks (z+1)) := by
    intro i hi
    by_cases hh : i ∈ marks (z+1)
    · exact mem_insert_of_mem hh
    · rw [mem_marks] at hi hh
      exact mem_insert.mpr (Or.inl (mark_lost hi hh))
  have hc := (card_le_card hs).trans (card_insert_le _ _)
  unfold changes
  omega
end ChangeBoard
open Finset
namespace ChangeBoard
set_option maxHeartbeats 1000000

def height (e : ℕ → ℕ) (t : ℕ) := ∑ i ∈ range t, e i
def lifted (x e : ℕ → ℕ) (t : ℕ) := 2^height e t * x t

theorem lift_step {x e : ℕ → ℕ} {t : ℕ} (h : 2^(e t)*x (t+1)=3*x t+1) :
    lifted x e (t+1)=3*lifted x e t + 2^height e t := by
  unfold lifted height
  rw [sum_range_succ,pow_add,mul_assoc,h]
  ring

theorem lift_bounds {x e : ℕ → ℕ} {m B : ℕ}
    (hh : ∀ t<m, B≤x t) (hb : 0<B)
    (hs : ∀ t, t+1<m → 2^(e t)*x (t+1)=3*x t+1) (t : ℕ) (ht : t<m) :
    lifted x e t ≤ 4^t * x 0 ∧ x 0 * 3^t ≤ lifted x e t ∧
      B*lifted x e t ≤ B*(x 0 * 3^t) + 4^t*x 0 := by
  induction t with
  | zero => simp [lifted,height]
  | succ t ih =>
    have ht' : t<m := by omega
    obtain ⟨hu,hl,hv⟩ := ih ht'
    have h₁ := Nat.mul_le_mul_left (2^height e t) (hh t ht')
    have h₂ : 2^height e t ≤ lifted x e t := by
      exact Nat.le_mul_of_pos_right _ (hb.trans_le (hh t ht'))
    change _ ≤ lifted x e t at h₁
    rw [lift_step (hs t ht),pow_succ 4,pow_succ 3]
    refine ⟨?_,?_,?_⟩
    · nlinarith only [hu,h₂]
    · nlinarith only [hl,Nat.zero_le (2^height e t)]
    · nlinarith only [hu,hv,h₁]

/-- Integer value of the aligned leading binary prefix at time t. -/
def head (x e : ℕ → ℕ) (t : ℕ) := x t / 2^((x 0).log2-height e t)

theorem head_approx {x e : ℕ → ℕ} {m : ℕ}
    (hh : ∀ t<m, 4^m≤x t)
    (hs : ∀ t, t+1<m → 2^(e t)*x (t+1)=3*x t+1) (t : ℕ) (ht : t<m) :
    height e t ≤ (x 0).log2 ∧
      let z := x 0*3^t/2^(x 0).log2
      (head x e t = z ∨ head x e t = z+1) ∧ head x e t < 4^m := by
  let Q := 2^(x 0).log2
  have hq := Nat.two_pow_pos (x 0).log2
  have hp : x 0<2*Q := by
    unfold Q
    rw [←pow_succ']
    exact Nat.lt_log2_self
  have hu : 4^t*x 0 < 4^m * Q := by
    calc
      _ < 4^t*(2*Q) := Nat.mul_lt_mul_of_pos_left hp (by positivity)
      _ ≤ 4^(t+1)*Q := by rw [pow_succ]; nlinarith only [Nat.zero_le (4^t*Q)]
      _ ≤ _ := Nat.mul_le_mul_right Q (Nat.pow_le_pow_right (by decide) ht)
  obtain ⟨h₁,h₂,h₃⟩ := lift_bounds hh (by positivity) hs t ht
  have he : height e t ≤ (x 0).log2 := by
    apply (Nat.pow_le_pow_iff_right (by decide : 1<2)).mp
    have hx := Nat.mul_le_mul_left (2^height e t) (hh t ht)
    rw [mul_comm] at hx
    exact Nat.le_of_mul_le_mul_left ((hx.trans h₁).trans hu.le) (by positivity)
  have hy : head x e t = lifted x e t/Q := by
    unfold head lifted Q
    have hu' : (x 0).log2=height e t+((x 0).log2-height e t) :=
      (Nat.add_sub_of_le he).symm
    have hz : 2^(x 0).log2=2^height e t * 2^((x 0).log2-height e t) := by
      rw [←pow_add,←hu']
    rw [hz,Nat.mul_div_mul_left _ _ (Nat.two_pow_pos (height e t))]
  refine ⟨he,?_⟩
  dsimp only
  rw [hy]
  change (_=x 0*3^t/Q ∨ _=x 0*3^t/Q+1) ∧ _
  refine ⟨?_,(Nat.div_lt_iff_lt_mul hq).mpr (h₁.trans_lt hu)⟩
  have h₄ : lifted x e t < x 0*3^t+Q := by
    apply Nat.lt_of_mul_lt_mul_left (a:=4^m)
    rw [mul_add]
    exact h₃.trans_lt (Nat.add_lt_add_left hu _)
  have h₅ := Nat.div_le_div_right h₂ (c:=Q)
  have h₆ := Nat.div_le_div_right h₄.le (c:=Q)
  rw [Nat.add_div_right _ hq] at h₆
  dsimp only [Q] at h₅ h₆ ⊢
  omega

/-- Every dyadic high segment has many binary changes, even in the aligned
prefixes shorter than 2m+1 bits. The exponent function may be unbounded. -/
theorem odd_high (k : ℕ) (x e : ℕ → ℕ)
    (hh : ∀ t<2^k, 4^(2^k)≤x t)
    (hs : ∀ t, t+1<2^k → 2^(e t)*x (t+1)=3*x t+1) :
    (3^k ≤ 2^52 * ∑ t ∈ range (2^k), changes (head x e t)) ∧
     3^k ≤ 2^52 * ∑ t ∈ range (2^k), changes (x t) := by
  have hq := Nat.two_pow_pos (x 0).log2
  have hx (t : ℕ) (ht : t<2^k) : 0<x t := (by positivity : 0<4^(2^k)).trans_le (hh t ht)
  have hl := Nat.log2_self_le (hx 0 (by positivity)).ne'
  have hp : x 0<2*2^(x 0).log2 := by rw [←pow_succ'];exact Nat.lt_log2_self
  have hu := rational k _ _ hq hl hp
  have hm (t : ℕ) (ht : t<2^k) :
      changes (x 0*3^t/2^(x 0).log2) ≤ 4*changes (head x e t) ∧
      changes (x 0*3^t/2^(x 0).log2) ≤ 4*changes (x t) := by
    have ha := prefix_changes (x t) ((x 0).log2-height e t)
    change changes (head x e t) ≤ changes (x t)+1 at ha
    have hb := one_mark (hx t ht)
    have hc := round_changes (x 0*3^t/2^(x 0).log2)
    have hd : 0 < x 0*3^t/2^(x 0).log2 :=
      Nat.div_pos (hl.trans (Nat.le_mul_of_pos_right _ (by positivity))) hq
    have he := (head_approx hh hs t ht).2.1
    have hf := one_mark (z:=head x e t) (by omega)
    rcases he with he|he
    · rw [←he];omega
    · rw [←he] at hc;omega
  have hv := sum_le_sum (s:=range (2^k)) (fun t ht => (hm t (mem_range.mp ht)).1)
  have hw := sum_le_sum (s:=range (2^k)) (fun t ht => (hm t (mem_range.mp ht)).2)
  rw [←Finset.mul_sum] at hv hw
  unfold total at hu
  constructor <;> omega

#print axioms odd_high
end ChangeBoard
