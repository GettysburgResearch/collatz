import Std

/-!
The short neighbor tests for multiplication by 3/2 or 3/4,
and the passage from binary cell means to error against a fixed
binary label. Analytic estimates are separate written arguments.
-/

namespace Pointwise63.Boundary

variable {f : Nat → Bool}

structure Invariant (f : Nat → Bool) : Prop where
  even : ∀ n, 0 < n → f (2*n) = f n
  odd : ∀ n, f (2*n+1) = f (3*n+2)

def JumpNear (f : Nat → Bool) (x : Nat) : Prop :=
  ∃ j, 0 < j ∧ j ≤ x+4 ∧ x ≤ j+4 ∧ f j ≠ f (j+1)

theorem between (f : Nat → Bool) (x y : Nat)
    (hxy : x ≤ y) (diff : f x ≠ f y) :
    ∃ i, x ≤ i ∧ i < y ∧ f i ≠ f (i+1) := by
  induction y with
  | zero => exact False.elim (diff (by rw [show x=0 by omega]))
  | succ y ih =>
    by_cases b : x ≤ y
    · by_cases h : f y = f (y+1)
      · obtain ⟨i,a,d,e⟩ := ih b (by rw [h]; exact diff)
        exact ⟨i,a,by omega,e⟩
      · exact ⟨y,b,by omega,h⟩
    · exact False.elim (diff (by rw [show x=y+1 by omega]))

theorem short (x y : Nat) (hx : 0 < x) (hy : 0 < y)
    (a : x ≤ y+4) (b : y ≤ x+4) (diff : f x ≠ f y) : JumpNear f x := by
  by_cases h : x ≤ y
  · obtain ⟨i,u,v,w⟩ := between f x y h diff
    exact ⟨i,by omega,by omega,by omega,w⟩
  · obtain ⟨i,u,v,w⟩ := between f y x (by omega) (Ne.symm diff)
    exact ⟨i,by omega,by omega,by omega,w⟩

theorem compare {x y a b : Nat} (hx : 0 < x) (hy : 0 < y)
    (ha : 0 < a) (hb : 0 < b) (xa : x ≤ a+4) (ax : a ≤ x+4)
    (yb : y ≤ b+4) (by' : b ≤ y+4)
    (same : f a = f b) (diff : f x ≠ f y) :
    JumpNear f x ∨ JumpNear f y := by
  by_cases h : f x = f a
  · exact Or.inr (short y b hy hb yb by' (fun e => diff (h.trans (same.trans e.symm))))
  · exact Or.inl (short x a hx ha xa ax h)

/-- x and y are the floors before and after a rotation.
    The two dilation factors come from choosing the same octave. -/
theorem rotation {x y : Nat} (h : Invariant f) (hx : 0 < x) (hy : 0 < y)
    (dilation :
      (2*y < 3*(x+1) ∧ 3*x < 2*(y+1)) ∨
      (4*y < 3*(x+1) ∧ 3*x < 4*(y+1)))
    (diff : f x ≠ f y) : JumpNear f x ∨ JumpNear f y := by
  rcases dilation with e | e
  · exact compare hx hy (by omega) (by omega) (by omega) (by omega)
      (by omega) (by omega) (h.odd (x/2)) diff
  · have same : f (2*(2*(x/4)+1)) = f (3*(x/4)+2) :=
      (h.even _ (by omega)).trans (h.odd _)
    exact compare hx hy (by omega) (by omega) (by omega) (by omega)
      (by omega) (by omega) same diff

/-- Normalizing a lower-octave endpoint can only change a label across
    the even edge at twice the original floor. -/
theorem normalize {x y : Nat} (h : Invariant f) (hx : 0 < x)
    (lo : 2*x ≤ y) (hi : y < 2*(x+1)) (diff : f x ≠ f y) :
    y = 2*x+1 ∧ f (2*x) ≠ f (2*x+1) := by
  have eq := h.even x hx
  have ne : y ≠ 2*x := by
    intro ey
    rw [ey,eq] at diff
    exact diff rfl
  have e : y = 2*x+1 := by omega
  exact ⟨e,by rw [eq,← e]; exact diff⟩

theorem count_both (s : List Bool) : s.count true + s.count false = s.length := by
  induction s with
  | nil => simp
  | cons b s ih =>
    rw [List.count_cons,List.count_cons,List.length_cons]
    cases b <;> simp <;> omega

/-- With a single bit chosen on a cell, the two normalized deviations
    differ by at most the difference of cell means.
    Denominators are cleared, and either sample list may repeat values
    to encode rational weights. -/
theorem binary_cell (s t : List Bool) (g : Bool) (err : Nat)
    (ht : s.count true*t.length ≤ t.count true*s.length + err)
    (hs : t.count true*s.length ≤ s.count true*t.length + err) :
    s.count (!g)*t.length ≤ t.count (!g)*s.length + err := by
  cases g with
  | false => exact ht
  | true =>
    have a := congrArg (fun n => n*t.length) (count_both s)
    have b := congrArg (fun n => n*s.length) (count_both t)
    simp only [Nat.add_mul] at a b
    rw [Nat.mul_comm t.length] at b
    change s.count false*t.length ≤ t.count false*s.length + err
    omega

/-- A label of either type occurs at an input coprime to three.
    Start at an odd label representative 2n+1. -/
theorem coprime_odd (h : Invariant f) (n : Nat) :
    ∃ z, 0 < z ∧ z % 3 ≠ 0 ∧ f z = f (2*n+1) :=
  ⟨3*n+2,by omega,by omega,(h.odd n).symm⟩

end Pointwise63.Boundary

#print axioms Pointwise63.Boundary.rotation
#print axioms Pointwise63.Boundary.normalize
#print axioms Pointwise63.Boundary.binary_cell
#print axioms Pointwise63.Boundary.coprime_odd
