import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Logic.Function.Iterate
import Mathlib.Tactic.LinearCombination

/-! Exact arithmetic and certificate consumer for LIFTS.md §§1,4. -/
namespace Centered.Returns

/-- The grade need not be four. Here p is three to the new grade. -/
theorem arbitrary_grade {A B X Y m n d e r C p : ℚ}
    (chart : 64*B = 81*A-17*e) (invariant : 17*m*X = d*A-r)
    (change : 81*m = n*p) (step : 64*Y = p*X+C) :
    64*(d*B-17*n*Y) = 81*r-17*(d*e+n*C) := by
  linear_combination d*chart - 17*n*step - 81*invariant + 17*X*change

/-- Apply to all parameters in one return tree, with its last level
identified with the root. The zero and one continuations exist at
both extremizers. -/
theorem bounded {I : Type*} (r : I → ℚ) (d : ℚ) (lo hi : I)
    (low : ∀ i, r lo ≤ r i) (high : ∀ i, r i ≤ r hi)
    (zero : ∀ i, ∃ j c, 64*r j = 81*r i-17*c ∧ c ≤ 780)
    (one : ∀ i, ∃ j c, 64*r j = 81*r i-17*(d+c) ∧ 0 ≤ c)
    (i : I) : d ≤ r i ∧ r i ≤ 780 := by
  obtain ⟨a, _, ha, ca⟩ := one lo
  obtain ⟨b, _, hb, cb⟩ := zero hi
  constructor
  · linarith [low a, low i]
  · linarith [high b, high i]

/-- A finite trajectory of sets repeats a noninitial value before
any positive return. Hence it will never hit its start again. -/
theorem noReturn {I : Type*} (f : I → I) (x : I) {a b : ℕ}
    (ha : 0 < a) (hb : a < b) (repeatAt : f^[b] x = f^[a] x)
    (checked : ∀ i, 0 < i → i < b → f^[i] x ≠ x) :
    ∀ n, 0 < n → f^[n] x ≠ x := by
  intro n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro hn
    by_cases h : n < b
    · exact checked n hn h
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le (Nat.le_of_not_lt h)
    rw [Nat.add_comm, Function.iterate_add_apply, repeatAt,
      ← Function.iterate_add_apply]
    exact ih (k+a) (by omega) (by omega)

/-- A meeting of the normalized paths cannot occur with a delay
of even one step. The argument uses oddness of both numerators
after normalization. -/
theorem noShift {l q d e : ℕ} (ho : d%2 = 1)
    (h : 2^l * e = 3^q * d) : l = 0 := by
  have hq : 3^q % 2 = 1 := by
    clear h
    induction q with
    | zero => decide
    | succ q ih => rw [pow_succ, Nat.mul_mod, ih]
  cases l with
  | zero => rfl
  | succ l =>
    have hm := congrArg (· % 2) h
    rw [pow_succ, Nat.mul_mod, Nat.mul_mod (2^l),
      Nat.mul_mod (3^q), hq, ho] at hm
    simp at hm

#print axioms arbitrary_grade
#print axioms bounded
#print axioms noReturn
#print axioms noShift

end Centered.Returns
