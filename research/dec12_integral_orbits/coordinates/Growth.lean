import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
The positive uphill map and the first occurrence of a shortcut parity word.
The machine search in growth.c is a separate finite calculation.
-/

namespace Growth

def T (x : ℕ) := if x % 2 = 0 then x / 2 else (3*x+1) / 2

/-- Either 00 or 010 begins here. -/
def Mark (x : ℕ) : Prop := x % 2 = 0 ∧ ((T x) % 2 = 0 ∨ (T (T x)) % 2 = 0)

def First (x n : ℕ) : Prop := (∀ i, i < n → ¬Mark (T^[i] x)) ∧ Mark (T^[n] x)

/-- The maximal path has n shortcut steps, without counting the failure. -/
inductive Stops : ℕ → ℕ → Prop
  | exit (u : ℕ) (odd : u % 2 ≠ 0) (out : u % 8 ≠ 7) : Stops u 0
  | A {v n : ℕ} (next : Stops (3*v) n) : Stops (2*v) (n+1)
  | B {v n : ℕ} (next : Stops (9*v+8) n) : Stops (8*v+7) (n+3)

theorem prepend {x n : ℕ} (first : First (T x) n) (h : ¬Mark x) :
    First x (n+1) := by
  constructor
  · intro i hi
    cases i with
    | zero => exact h
    | succ i => exact first.1 i (by omega)
  · exact first.2

theorem first_mark {x u n : ℕ} (h : x+1=4*u) (s : Stops u n) :
    First x (n+2) := by
  induction s generalizing x with
  | exit u ho hu =>
    have h1 : T x + 1 = 6*u := by unfold T; split <;> omega
    have h2 : T (T x) + 1 = 9*u := by unfold T at h1 ⊢; split_ifs at h1 ⊢ <;> omega
    have e : Mark (T (T x)) := by
      generalize T (T x) = y at h2 ⊢
      unfold Mark
      simp only [T]
      split_ifs <;> omega
    apply prepend
    · apply prepend (n := 0)
      · exact ⟨by intro i hi; omega, e⟩
      · intro bad
        have := bad.1
        unfold T at this
        split at this <;> omega
    · intro bad
      have := bad.1
      omega
  | @A v n _ ih =>
    have hs : T x + 1 = 4*(3*v) := by unfold T; split <;> omega
    exact prepend (ih hs) (by intro bad; have := bad.1; omega)
  | @B v n _ ih =>
    have h1 : T x = 48*v+41 := by unfold T; split <;> omega
    have h2 : T (T x) = 72*v+62 := by rw [h1]; unfold T; split <;> omega
    have h3 : T (T (T x)) = 36*v+31 := by rw [h2]; unfold T; split <;> omega
    have h4 : T (T (T (T x))) = 54*v+47 := by rw [h3]; unfold T; split <;> omega
    apply prepend
    · apply prepend
      · apply prepend (ih (by omega))
        unfold Mark
        omega
      · intro bad; have := bad.1; omega
    · intro bad; have := bad.1; omega

theorem of_mark {x u i : ℕ} (h : x+1=4*u) (hm : Mark (T^[i] x)) :
    ∃ n, Stops u n := by
  induction i using Nat.strong_induction_on generalizing x u with
  | ind i ih =>
    by_cases ha : u%2 = 0
    · obtain ⟨v,hv⟩ : ∃ v, u = 2*v := ⟨u/2,by omega⟩
      have hs : T x + 1 = 4*(3*v) := by unfold T; split <;> omega
      cases i with
      | zero => change Mark x at hm; have := hm.1; omega
      | succ i =>
        obtain ⟨n,s⟩ := ih i (by omega) hs hm
        exact ⟨n+1,hv ▸ Stops.A s⟩
    by_cases hb : u%8 = 7
    · obtain ⟨v,hv⟩ : ∃ v, u = 8*v+7 := ⟨u/8,by omega⟩
      have h1 : T x = 48*v+41 := by unfold T; split <;> omega
      have h2 : T (T x) = 72*v+62 := by rw [h1]; unfold T; split <;> omega
      have h3 : T (T (T x)) = 36*v+31 := by rw [h2]; unfold T; split <;> omega
      have h4 : T (T (T (T x))) = 54*v+47 := by rw [h3]; unfold T; split <;> omega
      have hs : T (T (T x)) + 1 = 4*(9*v+8) := by omega
      match i with
      | 0 => change Mark x at hm; have := hm.1; omega
      | 1 => change Mark (T x) at hm; have := hm.1; omega
      | 2 => change Mark (T (T x)) at hm; unfold Mark at hm; omega
      | i+3 =>
        obtain ⟨n,s⟩ := ih i (by omega) hs hm
        exact ⟨n+3,hv ▸ Stops.B s⟩
    exact ⟨0, Stops.exit u ha hb⟩

theorem avoids_iff {x u : ℕ} (h : x+1=4*u) :
    (∀ i, ¬Mark (T^[i] x)) ↔ (∀ n, ¬Stops u n) := by
  constructor
  · exact fun hm n s => hm (n+2) (first_mark h s).2
  · intro ns i hm
    obtain ⟨n,s⟩ := of_mark h hm
    exact ns n s

theorem entry {x m : ℕ} (hx : 0 < x) (hm : x+1 ≤ 4*m) :
    Mark x ∨ Mark (T x) ∨
    ∃ i ≤ 2, ∃ u, 0 < u ∧ u ≤ m ∧ T^[i] x + 1 = 4*u := by
  by_cases h : Mark x
  · exact Or.inl h
  by_cases k : Mark (T x)
  · exact Or.inr (Or.inl k)
  right; right
  by_cases he : x%2 = 0
  · refine ⟨1,by omega,(T x+1)/4,?_⟩
    change 0 < _ ∧ _ ≤ m ∧ T x + 1 = _
    unfold Mark at h
    simp only [T] at h ⊢
    split_ifs at h ⊢ <;> omega
  by_cases ht : (T x)%2 = 0
  · refine ⟨2,by omega,(T (T x)+1)/4,?_⟩
    change 0 < _ ∧ _ ≤ m ∧ T (T x) + 1 = _
    unfold Mark at k
    simp only [T] at k ht ⊢
    split_ifs at k ht ⊢ <;> omega
  · refine ⟨0,by omega,(x+1)/4,?_⟩
    change 0 < _ ∧ _ ≤ m ∧ x+1 = _
    unfold T at ht
    split at ht <;> omega

theorem transfer {m L : ℕ}
    (verified : ∀ u, 0 < u → u ≤ m → ∃ n ≤ L, Stops u n)
    {x : ℕ} (hx : 0 < x) (hm : x+1 ≤ 4*m) :
    ∃ i ≤ L+4, Mark (T^[i] x) := by
  rcases entry hx hm with h | h | ⟨i,hi,u,hu,hub,he⟩
  · exact ⟨0, by omega,h⟩
  · exact ⟨1, by omega,h⟩
  obtain ⟨n,hn,s⟩ := verified u hu hub
  refine ⟨n+2+i,by omega,?_⟩
  rw [Function.iterate_add_apply]
  exact (first_mark he s).2

#print axioms Growth.avoids_iff
#print axioms Growth.transfer

end Growth
