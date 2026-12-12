import Tubes

/- Deterministic stopping predicates, with no restriction on their density.
Check comparison of first hits after synchronization, compression of
their labels and the predicate that stops exactly at the global minimum. -/

namespace Stops
open Tubes Pointwise63Window

def hit (P : Int → Prop) (x : Int) (h : Nat) :=
  P (go x h) ∧ ∀ j, j < h → ¬ P (go x j)

theorem shift {P : Int → Prop} {x : Int} {m t : Nat}
    (h : hit P x (m+t)) : hit P (go x m) t := by
  refine ⟨?_, ?_⟩
  · rw [← (append x m t).1]
    exact h.1
  · intro j hj
    rw [← (append x m j).1]
    exact h.2 _ (by omega)

theorem syncHit {P : Int → Prop} {x z : Int} {h m : Nat}
    (hx : hit P x h) (hm : m < h)
    (other : ∀ i, i ≤ m → ¬ P (go z i))
    (sync : go x m = go z m ∧ q x m = q z m) :
    hit P z h ∧ go z h = go x h ∧ q z h = q x h := by
  have tail : ∀ j, m ≤ j → go z j = go x j ∧ q z j = q x j := by
    intro j hj
    obtain ⟨t,rfl⟩ := Nat.exists_eq_add_of_le hj
    rw [(append z m t).1,(append z m t).2,(append x m t).1,
      (append x m t).2,sync.1,sync.2]
    exact ⟨rfl,rfl⟩
  refine ⟨⟨?_,?_⟩,tail _ (Nat.le_of_lt hm)⟩
  · rw [(tail h (Nat.le_of_lt hm)).1]
    exact hx.1
  · intro i hi
    by_cases le : i ≤ m
    · exact other i le
    · rw [(tail i (by omega)).1]
      exact hx.2 _ hi

theorem replace {P : Int → Prop} {x : Int} {h m : Nat}
    (hx : hit P x h) (pos : 0 < x) (hm : m < h)
    (other : ∀ i, i ≤ m → ¬ P (go (x+1) i))
    (sync : go x m = go (x+1) m ∧ q x m = q (x+1) m) :
    ∃ z : Int, 0 < z ∧ z ≤ x ∧ (2*z = x ∨ 2*z = x+1) ∧
       h-1 < h ∧ hit P z (h-1) ∧ go z (h-1) = go x h ∧ q z (h-1) = q x h := by
  cases h with
  | zero => omega
  | succ h =>
    have skip : ∀ a : Int, a%2=0 → hit P a (h+1) →
        hit P (a/2) h ∧ go (a/2) h = go a (h+1) ∧ q (a/2) h = q a (h+1) := by
      intro a e hh
      have ht : hit P a (1+h) := by rwa [Nat.add_comm]
      have hu := shift ht
      simp [go,q,run,step,odds,e] at hu ⊢
      exact hu
    by_cases e : x%2=0
    · exact ⟨x/2, by omega, by omega, Or.inl (by omega), by omega, skip x e hx⟩
    · obtain ⟨ha,hb,hc⟩ := syncHit hx hm other sync
      obtain ⟨hg,he,hq⟩ := skip (x+1) (by omega) ha
      exact ⟨(x+1)/2, by omega, by omega, Or.inr (by omega), by omega,
        hg,he.trans hb,hq.trans hc⟩

open Classical in
noncomputable def grade (P : Int → Prop) (x : Int) :=
  if h : ∃ t, hit P x t then q x h.choose else 0

theorem compress {P : Int → Prop} {x : Int} {h u H : Nat}
    (hx : hit P x h) (hu : u ≤ H) :
    q x h ≤ H ∨ ∃ r ≤ H, q x h = r + grade P (go x u) := by
  by_cases le : h ≤ u
  · exact Or.inl (Nat.le_trans (odd_bound x h) (by omega))
  · right
    obtain ⟨t,ht⟩ := Nat.exists_eq_add_of_le (show u ≤ h by omega)
    subst h
    have hs : hit P (go x u) t := shift hx
    have e : ∃ j, hit P (go x u) j := ⟨t,hs⟩
    have h1 := e.choose_spec
    have h2 : e.choose = t := by
      have l : ¬ (e.choose < t) := fun lt => hs.2 _ lt h1.1
      have r : ¬ (t < e.choose) := fun lt => h1.2 _ lt hs.1
      omega
    refine ⟨q x u, Nat.le_trans (odd_bound x u) hu, ?_⟩
    unfold grade
    rw [dite_eq_left e,h2,(append x u t).2]

def stable (a : Int) := ∀ j, a ≤ go a j

theorem minimum {x : Int} {t : Nat} :
    hit stable x t ↔
      (∀ i, go x t ≤ go x i) ∧ ∀ i, i < t → go x t < go x i := by
  constructor
  · intro h
    have late : ∀ i, t ≤ i → go x t ≤ go x i := by
      intro i hi
      obtain ⟨s,rfl⟩ := Nat.exists_eq_add_of_le hi
      rw [(append x t s).1]
      exact h.1 s
    have early : ∀ k i, t-i = k → i < t → go x t < go x i := by
      intro k
      induction k using Nat.strongRecOn with
      | ind k ih =>
        intro i he hi
        apply Classical.byContradiction
        intro e
        apply h.2 i hi
        intro j
        rw [← (append x i j).1]
        by_cases z : j = 0
        · simp [z]
        by_cases g : t ≤ i+j
        · exact Int.le_trans (by omega) (late _ g)
        · have f := ih (t-(i+j)) (by omega) (i+j) rfl (by omega)
          omega
    refine ⟨?_,fun i hi => early _ i rfl hi⟩
    intro i
    by_cases hi : i < t
    · exact Int.le_of_lt (early _ i rfl hi)
    · exact late _ (by omega)
  · rintro ⟨least,prior⟩
    refine ⟨?_,?_⟩
    · intro j
      rw [← (append x t j).1]
      exact least _
    · intro i hi s
      have a := s (t-i)
      rw [← (append x i (t-i)).1,show i+(t-i)=t by omega] at a
      exact (Int.not_le_of_gt (prior i hi)) a

end Stops
#print axioms Stops.replace
#print axioms Stops.compress
#print axioms Stops.minimum
