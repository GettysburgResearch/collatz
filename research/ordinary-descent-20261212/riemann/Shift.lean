import Std

/-!
Exact arithmetic of terminal shifts for the shortcut Collatz map.

The only objects here are finite trajectories on natural numbers, their
odd counts and exact meetings. The terminal distribution and its analytic
estimates in the accompanying note are separate written results.
-/

namespace Collatz.TerminalShift

def step (x : Nat) : Nat := if x % 2 = 0 then x / 2 else (3*x+1)/2

def path (x : Nat) : Nat → Nat
  | 0 => x
  | i+1 => step (path x i)

def odds (x : Nat) : Nat → Nat
  | 0 => 0
  | i+1 => odds x i + path x i % 2

theorem path_add (x i j : Nat) :
    path x (i+j) = path (path x i) j := by
  induction j with
  | zero => rfl
  | succ j ih => exact congrArg step ih

theorem odds_add (x i j : Nat) :
    odds x (i+j) = odds x i + odds (path x i) j := by
  induction j with
  | zero => rfl
  | succ j ih =>
    change odds x (i+j) + path x (i+j) % 2 = odds x i + (odds (path x i) j + path (path x i) j % 2)
    rw [path_add, ih, Nat.add_assoc]

theorem path_pos {x : Nat} (hx : 0 < x) (i : Nat) : 0 < path x i := by
  induction i with
  | zero => exact hx
  | succ i ih => unfold path step; split <;> omega

/-- A common endpoint with signed time and grade differences. -/
def meet (x y : Nat) (k l : Int) : Prop :=
  ∃ i j : Nat, path x i = path y j ∧ (i : Int) - j = k ∧
    (odds x i : Int) - odds y j = l

theorem meet_refl (x : Nat) : meet x x 0 0 :=
  ⟨0, 0, rfl, rfl, rfl⟩

theorem meet_swap {x y : Nat} {k l : Int} (h : meet x y k l) :
    meet y x (-k) (-l) := by
  obtain ⟨i, j, h, h₁, h₂⟩ := h
  exact ⟨j, i, h.symm, by omega, by omega⟩

theorem meet_add {x y z : Nat} {k l m n : Int} (h₁ : meet x y k l)
    (h₂ : meet y z m n) : meet x z (k+m) (l+n) := by
  obtain ⟨i, j, h, ht, hg⟩ := h₁
  obtain ⟨p, q, h', ht', hg'⟩ := h₂
  refine ⟨i+p, q+j, ?_, by omega, ?_⟩
  · rw [path_add, h, ← path_add, Nat.add_comm j p, path_add, h', ← path_add]
  · have hh : odds y (j+p) = odds y (p+j) := by rw [Nat.add_comm]
    rw [odds_add, odds_add y p] at hh
    rw [odds_add, odds_add z q, h, ← h']
    omega

/-- The exact shift criterion with any common reference in the component.
An element of the reference's self-meeting subgroup is the only ambiguity. -/
theorem diff_iff {x y r : Nat} {a b c d : Int}
    (hx : meet x r a b) (hy : meet y r c d) (k l : Int) :
    meet x y k l ↔ meet r r (k-a+c) (l-b+d) := by
  constructor
  · intro h
    have hh := meet_add (meet_add (meet_swap hx) h) hy
    rw [show k-a+c = -a+k+c by omega, show l-b+d = -b+l+d by omega]
    exact hh
  · intro h
    have hh := meet_add (meet_add hx h) (meet_swap hy)
    rw [show a+(k-a+c)+ -c = k by omega, show b+(l-b+d)+ -d = l by omega] at hh
    exact hh

/-- Matching the two oracle outputs at the specified base date. -/
def matchAt (x y k : Nat) (l : Int) (t : Nat) : Prop :=
  path x (t+k) = path y t ∧ (odds x (t+k) : Int) - l = odds y t

theorem matched_iff (x y k : Nat) (l : Int) :
    (∃ t₀, ∀ t : Nat, t₀ ≤ t → matchAt x y k l t) ↔ meet x y k l := by
  constructor
  · rintro ⟨t, h⟩
    obtain ⟨e, g⟩ := h t (Nat.le_refl t)
    exact ⟨t+k, t, e, by omega, by omega⟩
  · rintro ⟨i, j, h, ht, hg⟩
    refine ⟨j, ?_⟩
    intro t hle
    obtain ⟨s, rfl⟩ := Nat.exists_eq_add_of_le hle
    have he : j + s + k = i + s := by omega
    unfold matchAt
    rw [he, path_add, path_add y, odds_add, odds_add y, h]
    exact ⟨rfl, by omega⟩

theorem meet_self_iff (x k : Nat) (l : Int) :
    meet x x k l ↔ ∃ t, path (path x t) k = path x t ∧
      (odds (path x t) k : Int) = l := by
  constructor
  · rintro ⟨i, j, h, ht, hg⟩
    have hi : i = j+k := by omega
    subst i
    rw [path_add] at h
    rw [odds_add] at hg
    exact ⟨j, h, by omega⟩
  · rintro ⟨t, h, hg⟩
    refine ⟨t+k, t, ?_, by omega, ?_⟩
    · rw [path_add, h]
    · rw [odds_add]; omega

theorem two_loop {x : Nat} (hx : 0 < x) (h : path x 2 = x) :
    x = 1 ∨ x = 2 := by
  have cases_step (z : Nat) : (z % 2 = 0 ∧ step z = z / 2) ∨
      (z % 2 = 1 ∧ step z = (3*z+1)/2) := by
    unfold step
    split <;> omega
  change step (step x) = x at h
  rcases cases_step x with h₁ | h₁ <;>
    rcases cases_step (step x) with h₂ | h₂ <;> omega

/-- The (2,1) self-shift tests precisely the eventual standard cycle. -/
theorem standard_iff {x : Nat} (hx : 0 < x) :
    meet x x 2 1 ↔ ∃ t, path x t = 1 := by
  rw [show (2 : Int) = (2 : Nat) from rfl, meet_self_iff]
  constructor
  · rintro ⟨t, h, _⟩
    rcases two_loop (path_pos hx t) h with he | he
    · exact ⟨t, he⟩
    · exact ⟨t+1, by rw [path, he]; rfl⟩
  · rintro ⟨t, ht⟩
    exact ⟨t, by rw [ht]; rfl, by rw [ht]; rfl⟩

#print axioms meet_add
#print axioms diff_iff
#print axioms matched_iff
#print axioms meet_self_iff
#print axioms standard_iff
end Collatz.TerminalShift
