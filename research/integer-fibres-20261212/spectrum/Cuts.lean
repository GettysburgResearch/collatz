import Mathlib.Data.List.Basic
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Tactic.Linarith

/-! Two finite variation estimates in CUTS.md. -/
namespace GradeCuts

/-- Directed crossings in a list of threshold bits. -/
def up : Bool → List Bool → ℕ
  | _, [] => 0
  | x, y::xs => (if !x && y then 1 else 0) + up y xs

def down : Bool → List Bool → ℕ
  | _, [] => 0
  | x, y::xs => (if x && !y then 1 else 0) + down y xs

def terminal {α : Type} : α → List α → α
  | x, [] => x
  | _, y::xs => terminal y xs

theorem telescope (x : Bool) (xs : List Bool) :
    up x xs + x.toNat = down x xs + (terminal x xs).toNat := by
  induction xs generalizing x with
  | nil => simp [up,down,terminal]
  | cons y ys ih =>
    specialize ih y
    cases x <;> cases y <;>
      simp [up,down,terminal] at * <;> omega

/-- With no downward crossings at most one upward edge can be charged.
Otherwise both the actual cut and the full list of upward edges can
be paid from three times the number of downward crossings. -/
theorem cost (x : Bool) (xs : List Bool) :
    (down x xs = 0 ∧ up x xs ≤ 1) ∨
    1 + up x xs ≤ 3 * down x xs := by
  have h := telescope x xs
  have h₀ : (terminal x xs).toNat ≤ 1 := by
    cases (terminal x xs) <;> decide
  omega

/-- At most one color transition outside an error measured by
the number of transitions minus the endpoint discrepancy. -/
def changes {α : Type} [DecidableEq α] : α → List α → ℕ
  | _, [] => 0
  | x, y::xs => (if x = y then 0 else 1) + changes y xs

theorem endpoint {α : Type} [DecidableEq α] (x : α) (xs : List α) :
    (if x = terminal x xs then 0 else 1) ≤ changes x xs := by
  induction xs generalizing x with
  | nil => simp [terminal,changes]
  | cons y ys ih =>
    by_cases h : x = y
    · subst x
      rw [terminal,changes,ite_eq_left rfl,Nat.zero_add]
      exact ih y
    · rw [changes,ite_eq_right h]; split <;> omega

theorem many {α : Type} [DecidableEq α] (x : α) (xs : List α)
    (h : 2 ≤ changes x xs) :
    1 + changes x xs ≤
      3 * (changes x xs - (if x = terminal x xs then 0 else 1)) := by
  split <;> omega

#print axioms cost
#print axioms endpoint
#print axioms many
end GradeCuts
