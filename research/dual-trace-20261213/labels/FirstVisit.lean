import Std

/-! LABELS §5, for a normalized support predicate. The hypotheses
are the parity recurrences of (8) when c = 1. The proof on signed
integers rules out any other terminal row, including a simple
infinite path with finitely many even steps. -/
namespace Collatz.Labels

inductive First : Nat → Int → Prop
| terminal : First 0 (-1)
| even {j : Nat} {y : Int} : First j y → First (j+1) (2*y)
| odd {j : Nat} {y : Int} : y ≠ -1 → First j (3*y+2) → First j (2*y+1)

structure Row (P : Nat → Int → Prop) : Prop where
  base : ∀ y, ¬P 0 (2*y)
  even : ∀ j y, P (j+1) (2*y) ↔ P j y
  odd : ∀ j y, P j (2*y+1) ↔ P j (3*y+2)
  endpt : ∀ j, P j (-1) ↔ j = 0

private theorem dropThree (d : Nat) (y : Int)
    (h : (2 : Int)^d ∣ 3*y) : (2 : Int)^d ∣ y := by
  induction d generalizing y with
  | zero => simp
  | succ d ih =>
    rw [Int.pow_succ'] at h ⊢
    have he : 2 ∣ 3*y := Int.dvd_trans (Int.dvd_mul_right _ _) h
    obtain ⟨z, hz⟩ : ∃ z, y = 2*z := by exact ⟨y/2, by omega⟩
    rw [hz]
    have hd : (2 : Int)^d ∣ 3*z := by
      apply Int.dvd_of_mul_dvd_mul_left (a := 2) (by decide)
      rw [show 2*(3*z) = 3*y by omega]
      exact h
    exact Int.mul_dvd_mul_left 2 (ih z hd)

private theorem bound (x : Int) (h : x ≠ -1) :
    ¬(2 : Int)^(x+1).natAbs ∣ x+1 := by
  intro hd
  have hb := Int.natAbs_dvd_natAbs.mpr hd
  rw [Int.natAbs_pow] at hb
  have hp : 0 < (x+1).natAbs := by omega
  have hi : 2^(x+1).natAbs ≤ (x+1).natAbs := Nat.le_of_dvd hp hb
  exact Nat.not_le_of_lt Nat.lt_two_pow_self hi

variable {P : Nat → Int → Prop}

private theorem atLevel (R : Row P) (j : Nat)
    (ev : ∀ y, P j (2*y) → First j (2*y)) (d : Nat) (x : Int)
    (hx : P j x) (hd : ¬(2 : Int)^d ∣ x+1) : First j x := by
  induction d generalizing x with
  | zero => simp at hd
  | succ d ih =>
    by_cases he : x % 2 = 0
    · obtain ⟨y, rfl⟩ : ∃ y, x=2*y := by exact ⟨x/2, by omega⟩
      exact ev y hx
    obtain ⟨y, rfl⟩ : ∃ y, x=2*y+1 := by exact ⟨x/2, by omega⟩
    have hy : y ≠ -1 := by
      intro eq
      apply hd
      rw [eq]
      simp
    apply First.odd hy
    apply ih _ ((R.odd j y).mp hx)
    intro H
    rw [show 3*y+2+1 = 3*(y+1) by omega] at H
    apply hd
    rw [Int.pow_succ', show 2*y+1+1 = 2*(y+1) by omega]
    exact Int.mul_dvd_mul_left 2 (dropThree _ _ H)

private theorem fromSupport (R : Row P) (j : Nat) (x : Int)
    (h : P j x) : First j x := by
  induction j generalizing x with
  | zero =>
    by_cases hx : x = -1
    · rw [hx]
      exact First.terminal
    exact atLevel R _ (fun y H => False.elim (R.base y H)) _ x h (bound x hx)
  | succ j ih =>
    have hx : x ≠ -1 := by
      intro H
      rw [H] at h
      have := (R.endpt _).mp h
      omega
    exact atLevel R _ (fun y H => First.even (ih y ((R.even j y).mp H)))
      _ x h (bound x hx)

theorem support_iff_first (R : Row P) (j : Nat) (x : Int) :
    P j x ↔ First j x := by
  refine ⟨fromSupport R j x, ?_⟩
  intro h
  induction h with
  | terminal => exact (R.endpt 0).mpr rfl
  | even _ ih => exact (R.even _ _).mpr ih
  | odd _ _ ih => exact (R.odd _ _).mpr ih

theorem negative (j : Nat) (x : Int) (h : First j x) : x < 0 := by
  induction h <;> omega

end Collatz.Labels

/-! LABELS §4. A reverse path has e even and o odd steps.
The one-step hypotheses express the support consequences of (8).
The existence of suitable paths in the arithmetic application
is external to this formalization. -/
namespace Collatz.Labels

inductive Reverse {α : Type} (even odd : α → α → Prop) :
    α → α → Nat → Nat → Prop
| nil (x : α) : Reverse even odd x x 0 0
| e {x y z : α} {a b : Nat} : even x y → Reverse even odd y z a b →
    Reverse even odd x z (a+1) b
| o {x y z : α} {a b : Nat} : odd x y → Reverse even odd y z a b →
    Reverse even odd x z a (b+1)

variable {α : Type} {E O : α → α → Prop} {P : Nat → α → Prop}

theorem budget (ev : ∀ j x y, P j x → E x y → P (j+1) y)
    (od : ∀ j x y, P j x → O x y → ∃ i < j, P i y)
    {x y : α} {a b : Nat} (path : Reverse E O x y a b)
    (j : Nat) (hx : P j x) : b ≤ a+j := by
  induction path generalizing j with
  | nil => omega
  | e edge _ ih =>
    have := ih _ (ev _ _ _ hx edge)
    omega
  | o edge _ ih =>
    obtain ⟨i,hi,h⟩ := od _ _ _ hx edge
    have := ih i h
    omega

theorem empty_at_unit (ev : ∀ j x y, P j x → E x y → P (j+1) y)
    (od : ∀ j x y, P j x → O x y → ∃ i < j, P i y)
    (x : α) (paths : ∀ j, ∃ y a b, Reverse E O x y a b ∧ a+j < b)
    (j : Nat) : ¬P j x := by
  intro hx
  obtain ⟨y,a,b,p,h⟩ := paths j
  exact Nat.not_le_of_lt h (budget ev od p j hx)

end Collatz.Labels
