import Mathlib.Data.Nat.Find
import Mathlib.Tactic.Ring

/-! Exact stopping and parity prefix identities in RESTART.md. -/

namespace Collatz.Restart
open scoped Classical

def T (x : ℕ) : ℕ := if x % 2 = 0 then x/2 else (3*x+1)/2

def run (x : ℕ) : ℕ → ℕ
  | 0 => x
  | i+1 => run (T x) i

def grade (x : ℕ) : ℕ → ℕ
  | 0 => 0
  | i+1 => x%2 + grade (T x) i

theorem run_add (x j i : ℕ) :
    run x (j+i) = run (run x j) i := by
  induction j generalizing x with
  | zero => simp [run]
  | succ j ih => rw [Nat.succ_add]; simp only [run, ih]

theorem grade_add (x j i : ℕ) :
    grade x (j+i) = grade x j + grade (run x j) i := by
  induction j generalizing x with
  | zero => simp [run, grade]
  | succ j ih => rw [Nat.succ_add]; simp only [grade, run, ih, Nat.add_assoc]

theorem step_lift (x r : ℕ) : T (x+2*r) = T x + 3^(x%2)*r := by
  unfold T
  by_cases h : x%2 = 0
  · rw [ite_eq_left (by omega), ite_eq_left h, h, pow_zero]; omega
  · rw [ite_eq_right (by omega), ite_eq_right h, show x%2 = 1 by omega, pow_one]; omega

theorem lift (x k r : ℕ) :
    run (x + 2^k*r) k = run x k + 3^(grade x k)*r ∧
    grade (x + 2^k*r) k = grade x k := by
  induction k generalizing x r with
  | zero => simp [run, grade]
  | succ k ih =>
    have h : 2^(k+1)*r = 2*(2^k*r) := by ring
    have h' : 3^(x%2)*(2^k*r) = 2^k*(3^(x%2)*r) := by ring
    have hp : (x+2*(2^k*r))%2 = x%2 := by omega
    obtain ⟨h₁, h₂⟩ := ih (T x) (3^(x%2)*r)
    rw [h]
    simp only [run, grade, step_lift, h', hp, h₁, h₂, pow_add, and_true]
    ring

abbrev Record := ℕ × ℕ × ℕ

noncomputable def entrance (D : ℕ → Prop) (x : ℕ) : Option Record :=
  if h : ∃ i, D (run x i) then
    some (run x (Nat.find h), Nat.find h, grade x (Nat.find h))
  else none

def extend (j q : ℕ) (p : Record) : Record :=
  (p.1, j+p.2.1, q+p.2.2)

/-- No-hit and all exact clocks are retained on restarting. -/
theorem restart {D : ℕ → Prop} {x j : ℕ}
    (safe : ∀ i < j, ¬D (run x i)) :
    entrance D x =
      (entrance D (run x j)).map (extend j (grade x j)) := by
  unfold entrance
  by_cases h : ∃ i, D (run (run x j) i)
  · have h' : ∃ i, D (run x i) := by
      exact ⟨j + Nat.find h, by rw [run_add]; exact Nat.find_spec h⟩
    have ht : Nat.find h' = j + Nat.find h := by
      apply (Nat.find_eq_iff h').mpr
      constructor
      · rw [run_add]; exact Nat.find_spec h
      · intro i hi
        by_cases h₀ : i < j
        · exact safe i h₀
        · rw [show i = j + (i-j) by omega, run_add]
          exact Nat.find_min h (by omega)
    rw [dite_eq_left h', dite_eq_left h, ht, run_add, grade_add]
    rfl
  · have h' : ¬∃ i, D (run x i) := by
      rintro ⟨i, hi⟩
      by_cases h₀ : i < j
      · exact safe i h₀ hi
      · apply h
        refine ⟨i-j, ?_⟩
        rw [← run_add, show j + (i-j) = i by omega]
        exact hi
    rw [dite_eq_right h', dite_eq_right h]
    rfl

theorem safe_by_closure {D A : ℕ → Prop} {x j : ℕ}
    (covered : ∀ y, D y → A y) (stable : ∀ y, A y → A (T y))
    (outside : ¬A (run x j)) :
    ∀ i < j, ¬D (run x i) := by
  have stay : ∀ y m, A y → A (run y m) := by
    intro y m
    induction m generalizing y with
    | zero => exact fun h => h
    | succ m ih => exact fun h => ih _ (stable y h)
  intro i hi h
  apply outside
  rw [show j = i + (j-i) by omega, run_add]
  exact stay _ _ (covered _ h)

#print axioms lift
#print axioms restart
#print axioms safe_by_closure
end Collatz.Restart
