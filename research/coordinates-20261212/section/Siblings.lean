import Section

/-! An odd departure from an injective forward subsystem has an
even sibling. A trajectory can use at most one of these entrances,
once, regardless of how long the path is. -/

namespace Erasure.Siblings

structure Track (C : Nat → Prop) : Prop where
  closed : ∀ x, C x → C (T x)
  one : ∀ x y, C x → C y → T x = T y → x = y

def sibling (x : Nat) := 3*x+1

theorem pair (x : Nat) (hx : x%2 = 1) :
    T (sibling x) = T x ∧ sibling x ≠ x ∧ sibling x%3 = 1 ∧
      sibling x%2 = 0 ∧ sibling x ≤ 4*x := by
  unfold T sibling
  repeat' first | omega | split

variable {C : Nat → Prop}

theorem after (c : Track C) {x : Nat} (h : C x) (n : Nat) :
    C (steps T n x) := by
  induction n generalizing x with
  | zero => exact h
  | succ _ ih => exact ih (c.closed _ h)

theorem outside (c : Track C) {x : Nat} (h : C x) (ho : x%2 = 1) :
    ¬ C (sibling x) := by
  intro hs
  exact (pair x ho).2.1 (c.one _ _ hs h (pair x ho).1)

theorem splitTime (n d a : Nat) :
    steps T (n+d) a = steps T d (steps T n a) := by
  induction n generalizing a with
  | zero => simp [steps]
  | succ n ih => rw [Nat.succ_add, steps, steps, ih]

theorem last (c : Track C) {x y a n m : Nat}
    (hx : C x) (ho : x%2 = 1) (hy : C y) (hp : y%2 = 1)
    (h : steps T n a = sibling x) (g : steps T m a = sibling y) :
    m ≤ n := by
  by_cases hh : m ≤ n
  · exact hh
  obtain ⟨d,hd⟩ : ∃ d, m = n+(d+1) := ⟨m-n-1,by omega⟩
  rw [hd,splitTime,h,steps,(pair x ho).1] at g
  exact False.elim (outside c hy hp (g ▸ after c (c.closed _ hx) d))

theorem uniqueEntrance (c : Track C) {x y a n m : Nat}
    (hx : C x) (ho : x%2 = 1) (hy : C y) (hp : y%2 = 1)
    (h : steps T n a = sibling x) (g : steps T m a = sibling y) :
    n = m ∧ x = y := by
  have he := Nat.le_antisymm (last c hy hp hx ho g h) (last c hx ho hy hp h g)
  subst m
  rw [h] at g
  unfold sibling at g
  exact ⟨rfl, by omega⟩

/-- For a nonrepeating orbit the tail really is a track. -/
theorem ray {a : Nat}
    (h : ∀ i j, steps T i a = steps T j a → i = j) :
    Track (fun x => ∃ i, steps T i a = x) := by
  have step (i : Nat) : steps T (i+1) a = T (steps T i a) :=
    splitTime i 1 a
  constructor
  · rintro _ ⟨i,rfl⟩
    exact ⟨i+1,step i⟩
  · rintro _ _ ⟨i,rfl⟩ ⟨j,rfl⟩ he
    rw [← step,← step] at he
    rw [Nat.succ.inj (h _ _ he)]

/-- Also covers unions of cycles of one common return length. -/
theorem laps (d : Nat) : Track (fun x => steps T (d+1) x = x) := by
  constructor
  · intro x hx
    change steps T (d+1) x = x at hx
    change steps T (d+1) (T x) = T x
    calc
      _ = steps T (d+1+1) x := rfl
      _ = T (steps T (d+1) x) := splitTime (d+1) 1 x
      _ = _ := congrArg T hx
  · intro x y hx hy he
    change steps T d (T x) = x at hx
    change steps T d (T y) = y at hy
    exact hx.symm.trans ((congrArg (steps T d) he).trans hy)

#print axioms uniqueEntrance
#print axioms ray
#print axioms laps
end Erasure.Siblings
