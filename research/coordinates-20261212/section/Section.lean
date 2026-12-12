import Std

/-! The odd integer represented by x is 2x+1.  The third rule erases
a trailing binary 10 without advancing the odd clock. -/
namespace Erasure

def T (n : Nat) : Nat := if n%2 = 0 then n/2 else (3*n+1)/2

def F (x : Nat) : Nat :=
  if x%2 = 1 then 3*(x/2)+2
  else if x%4 = 0 then 3*(x/4)
  else x/4

def E (x : Nat) := 4*x+2

def back (x : Nat) : Nat :=
  if x%3=0 then 4*(x/3) else 2*(x/3)+1

/-- The directed string omits the rule E x ↦ x. -/
def Link (x y : Nat) : Prop := x%4 ≠ 2 ∧ F x = y

theorem branches (x : Nat) :
    F (4*x) = 3*x ∧ F (2*x+1) = 3*x+2 ∧ F (E x) = x := by
  unfold E F
  repeat' first | omega | split

theorem partial_bijection (x y : Nat) :
    Link x y ↔ y%3 ≠ 1 ∧ back y = x := by
  unfold Link F back
  repeat' first | omega | split

theorem prev (x y : Nat) :
    F x = y ↔ x = E y ∨ (y%3 ≠ 1 ∧ back y = x) := by
  rw [← partial_bijection]
  unfold E Link F
  repeat' first | omega | split

def steps (f : Nat → Nat) : Nat → Nat → Nat
  | 0, x => x
  | k+1, x => steps f k (f x)

def Steps (f : Nat → Nat) (z x : Nat) := ∃ k : Nat, steps f k x = z

theorem unfold_steps {f : Nat → Nat} {z : Nat} (hf : Steps f z (f z))
    (x : Nat) : Steps f z x ↔ Steps f z (f x) := by
  constructor
  · rintro ⟨_ | k,h⟩
    · change x = z at h
      rw [h]
      exact hf
    · exact ⟨k,by simpa [steps] using h⟩
  · rintro ⟨k,h⟩
    exact ⟨k+1,by simpa [steps] using h⟩

theorem T_rule (x : Nat) : T (2*x+1) = 3*x+2 ∧ T (2*x) = x := by
  unfold T
  repeat' first | omega | split

theorem F_preserves (x : Nat) : Steps T 1 (2*x+1) ↔ Steps T 1 (2*F x+1) := by
  have hstep := unfold_steps (f := T) (z := 1) (by exact ⟨1,rfl⟩)
  rw [hstep (2*x+1), (T_rule x).1]
  rcases Nat.mod_two_eq_zero_or_one x with he|ho
  · rw [hstep (3*x+2)]
    have hx : T (3*x+2) = (3*x+2)/2 := by unfold T; split <;> omega
    rw [hx]
    by_cases ha : x%4=0
    · have h : (3*x+2)/2 = 2*F x+1 := by unfold F; repeat' first | omega | split
      rw [h]
    · rw [hstep ((3*x+2)/2), hstep (2*F x+1), (T_rule (F x)).1]
      have h : T ((3*x+2)/2) = 3*F x+2 := by unfold T F; repeat' first | omega | split
      rw [h]
  · have h : 3*x+2 = 2*F x+1 := by unfold F; repeat' first | omega | split
    rw [h]

theorem F_to_T {x : Nat} (h : Steps F 0 x) : Steps T 1 (2*x+1) := by
  obtain ⟨k,h⟩ := h
  induction k generalizing x with
  | zero =>
    change x = 0 at h
    subst x
    exact ⟨0,rfl⟩
  | succ k ih => exact (F_preserves x).mpr (ih h)

theorem T_to_F_aux (k x : Nat) (h : steps T k (2*x+1) = 1) :
    Steps F 0 x := by
  induction k using Nat.strongRecOn generalizing x with
  | ind k ih =>
    cases k with
    | zero =>
      change 2*x+1 = 1 at h
      have : x = 0 := by omega
      subst x
      exact ⟨0,rfl⟩
    | succ j =>
      rw [steps, (T_rule x).1] at h
      apply (unfold_steps (f := F) (z := 0) ⟨0,rfl⟩ x).mpr
      rcases Nat.mod_two_eq_zero_or_one x with he|ho
      · cases j with
        | zero => simp [steps] at h
        | succ i =>
          have hx : T (3*x+2) = (3*x+2)/2 := by unfold T; split <;> omega
          rw [steps,hx] at h
          by_cases ha : x%4=0
          · have q : (3*x+2)/2 = 2*F x+1 := by unfold F; repeat' first | omega | split
            rw [q] at h
            exact ih i (by omega) (F x) h
          · cases i with
            | zero => simp only [steps] at h; omega
            | succ m =>
              have q : T ((3*x+2)/2) = 3*F x+2 := by unfold T F; repeat' first | omega | split
              rw [steps,q] at h
              apply ih (m+1) (by omega) (F x)
              rw [steps, (T_rule (F x)).1]
              exact h
      · have q : 3*x+2 = 2*F x+1 := by unfold F; repeat' first | omega | split
        rw [q] at h
        exact ih j (by omega) (F x) h

theorem ordinary_iff : (∀ n, 0 < n → Steps T 1 n) ↔ ∀ x, Steps F 0 x := by
  constructor
  · intro ht x
    obtain ⟨k,h⟩ := ht (2*x+1) (by omega)
    exact T_to_F_aux k x h
  · intro hf n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro hn
      rcases Nat.mod_two_eq_zero_or_one n with he|ho
      · have h : T n = n/2 := by unfold T; simp [he]
        rw [unfold_steps (f := T) (z := 1) ⟨1,rfl⟩ n,h]
        exact ih _ (by omega) (by omega)
      · have q : 2*(n/2)+1=n := by omega
        exact q ▸ F_to_T (hf (n/2))

#print axioms ordinary_iff
#print axioms partial_bijection
end Erasure
