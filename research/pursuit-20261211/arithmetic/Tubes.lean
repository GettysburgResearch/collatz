import Pointwise63Window
/-!
A synchronized adjacent pair gives a strictly shorter first-hit
representative, unless at least one path has already hit the target.
The target and the first-hit depth are arbitrary. Also check compression
of the remaining odd-count labels through a small state.
-/
namespace Tubes
open Pointwise63Window
abbrev go (x : Int) (n : Nat) := run 1 x n
abbrev q (x : Int) (n : Nat) := odds 1 x n

theorem append (x : Int) (s t : Nat) :
    go x (s+t) = go (go x s) t ∧ q x (s+t) = q x s + q (go x s) t := by
  induction s generalizing x with
  | zero => simp [go,q,run,odds]
  | succ s ih =>
    rw [Nat.succ_add]
    simp only [go,q,run,odds] at ih ⊢
    obtain ⟨h,g⟩ := ih (step 1 x)
    rw [h,g]; omega

def first (x a : Int) (h : Nat) :=
  go x h = a ∧ ∀ j, j < h → go x j ≠ a

theorem forward {x z a : Int} {m h : Nat}
    (hx : first x a h) (early : ∀ j, j ≤ m → go x j ≠ a)
    (other : ∀ j, j ≤ m → go z j ≠ a)
    (sync : go x m = go z m ∧ q x m = q z m) :
    first z a h ∧ q z h = q x h := by
  have hm : m < h := Nat.lt_of_not_ge (fun le => early h le hx.1)
  have later : ∀ i, m ≤ i → go x i = go z i ∧ q x i = q z i := by
    intro i hi
    obtain ⟨t,rfl⟩ := Nat.exists_eq_add_of_le hi
    have u := append x m t
    have v := append z m t
    rw [u.1,u.2,v.1,v.2,sync.1,sync.2]
    exact ⟨rfl,rfl⟩
  have a1 := later h (by omega)
  refine ⟨⟨a1.1.symm.trans hx.1, ?_⟩,a1.2.symm⟩
  intro j hj
  by_cases g : j ≤ m
  · exact other j g
  · rw [← (later j (by omega)).1]
    exact hx.2 j hj

theorem skip {x a : Int} {h : Nat} (he : x%2=0) (hh : 0<h)
    (hp : first x a h) : first (x/2) a (h-1) ∧ q (x/2) (h-1) = q x h := by
  cases h with
  | zero => omega
  | succ h =>
    obtain ⟨e,b⟩ := hp
    simp only [go,q,run,odds,step,he,ite_true,Nat.add_zero,Nat.add_sub_cancel] at e ⊢
    refine ⟨⟨e,?_⟩,trivial⟩
    intro j hj
    have f := b (j+1) (by omega)
    simpa [go,run,step,he] using f

theorem replacement {x a : Int} {m h : Nat}
    (hx : first x a h) (pos : 0 < x)
    (early : ∀ j, j ≤ m → go x j ≠ a)
    (other : ∀ j, j ≤ m → go (x+1) j ≠ a)
    (sync : go x m = go (x+1) m ∧ q x m = q (x+1) m) :
    ∃ z : Int, 0 < z ∧ z ≤ x ∧ (2*z = x ∨ 2*z = x+1) ∧
       h-1 < h ∧ first z a (h-1) ∧ q z (h-1) = q x h := by
  have hh : 0 < h := by
    have := Nat.lt_of_not_ge (fun le => early h le hx.1)
    omega
  by_cases even : x%2=0
  · exact ⟨x/2, by omega, by omega, Or.inl (by omega), by omega, skip even hh hx⟩
  · obtain ⟨hz,c⟩ := forward hx early other sync
    obtain ⟨hz',c'⟩ := skip (by omega : (x+1)%2=0) hh hz
    exact ⟨(x+1)/2, by omega, by omega, Or.inr (by omega), by omega, hz', c'.trans c⟩

-- In units of the old slope, the interval starts e = 2*z-x ticks
-- earlier and its length doubles. Clear the denominator of L = n/d.
theorem cover {x z d n : Int} (h : 2*z=x ∨ 2*z=x+1)
    (hd : 0 < d) (hl : d ≤ n) :
    -(2*z-x)*d ≤ 0 ∧ n ≤ -(2*z-x)*d+2*n := by
  rcases h with h|h <;> rw [h] <;> grind


open Classical in
noncomputable def depth (x a : Int) := if h : ∃ i, first x a i then q x h.choose else 0

theorem identify {x a : Int} {t : Nat} (hit : first x a t) :
    depth x a = q x t := by
  have e : ∃ i, first x a i := ⟨_,hit⟩
  have h := e.choose_spec
  have hu : e.choose = t := by
    have l : ¬ (e.choose < t) := fun lt => hit.2 _ lt h.1
    have r : ¬ (t < e.choose) := fun lt => h.2 _ lt hit.1
    omega
  unfold depth
  rw [dite_eq_left e,hu]

theorem odd_bound (x : Int) (t : Nat) : q x t ≤ t := by
  induction t generalizing x with
  | zero => exact Nat.le_refl _
  | succ t ih =>
    have h := ih (step 1 x)
    unfold q at h ⊢
    rw [odds]
    split <;> omega

theorem compress {x a : Int} {h u H : Nat}
    (hx : first x a h) (hu : u ≤ H) :
    q x h ≤ H ∨ ∃ r ≤ H, q x h = r + depth (go x u) a := by
  by_cases le : h ≤ u
  · exact Or.inl (Nat.le_trans (odd_bound x h) (by omega))
  · right
    obtain ⟨t,ht⟩ := Nat.exists_eq_add_of_le (show u ≤ h by omega)
    subst h
    have hs : first (go x u) a t := by
      refine ⟨(append x u t).1.symm.trans hx.1, ?_⟩
      intro j hj
      rw [←(append x u j).1]
      exact hx.2 _ (by omega)
    refine ⟨q x u, Nat.le_trans (odd_bound x u) hu, ?_⟩
    rw [identify hs,(append x u t).2]

end Tubes
#print axioms Tubes.replacement
#print axioms Tubes.cover
#print axioms Tubes.compress
