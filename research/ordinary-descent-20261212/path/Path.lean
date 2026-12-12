import Mathlib.Algebra.Order.Group.Basic
import Mathlib.Tactic.Abel

/-!
Finite support argument in RANK.md. Coefficients are indexed by pairs
(binary weight, total weight). In the application the monomial group
embeds in these pairs. There is no finiteness assumption on this lemma.
A coefficient may be any type with a zero. A nonzero scalar shift
preserves the predicate of being nonzero, which is all we need.
-/

namespace OrdinaryDescent.Path

variable {G A : Type*} [AddCommGroup G] [LinearOrder G] [IsOrderedAddMonoid G]
  [AddGroup A]

/-- The polynomial at the current cut, evaluated by weight.
The bound concerns every coefficient on the specified face. -/
def Below (p : G → G → A) (u : G) : Prop :=
  ∀ b w, u ≤ w → p b w = 0

/-- A block equation at common output weights. The two unit coefficients
are automorphisms of the additive group of coefficients. -/
def Block (p q : G → G → A) (c : G → G → A) (d g : G) : Prop :=
  ∃ U V : A → A, (U 0 = 0) ∧ (∀ x, V x = 0 → x = 0) ∧
    ∀ b w, U (q (b-d) (w-d)) = V (p b (w-g)) + c b w

omit [IsOrderedAddMonoid G] in
theorem step {p q c : G → G → A} {d g b w w' : G}
    (eqn : Block p q c d g) (small : Below c (w+g))
    (top : p b w ≠ 0) (balance : w'+d = w+g) :
    q (b-d) w' ≠ 0 := by
  obtain ⟨U,V,hU,hV,h⟩ := eqn
  specialize h b (w+g)
  have hw : w+g-d = w' := by rw [← balance, add_sub_cancel_right]
  rw [hw, add_sub_cancel_right, small _ _ le_rfl, add_zero] at h
  intro hz
  rw [hz, hU] at h
  exact top (hV _ h.symm)

/-- Consecutive blocks. The common total weight at a state is the actual
state height plus the fixed determinant offset. -/
inductive Walk : (G → G → A) → G → List G → (G → G → A) → G → Prop
  | nil (p w) : Walk p w [] p w
  | cons {p q r c : G → G → A} {d g w v u : G} {ds : List G}
    (eqn : Block p q c d g) (small : Below c (w+g)) (bal : v+d = w+g)
    (tail : Walk q v ds r u) : Walk p w (d :: ds) r u

omit [IsOrderedAddMonoid G] in
theorem through {p q : G → G → A} {w u b : G} {ds : List G}
    (path : Walk p w ds q u) (top : p b w ≠ 0) :
    q (b-ds.sum) u ≠ 0 := by
  induction path generalizing b with
  | nil => simpa
  | @cons p q r c d g w v u ds eqn small bal tail ih =>
    rw [List.sum_cons, ← sub_sub]
    exact ih (step eqn small top bal)

theorem total {p q : G → G → A} {w u b floor cost : G} {ds : List G}
    (path : Walk p w ds q u) (top : p b w ≠ 0)
    (cap : b ≤ floor + cost) (low : ∀ i, q i u ≠ 0 → floor ≤ i) :
    ds.sum ≤ cost := by
  have hb := low _ (through path top)
  have h := (le_sub_iff_add_le.mp hb).trans cap
  exact (add_le_add_iff_left _).mp h

/-- Sum the costs of the retained blocks. Every discarded length is
charged against the same starting height. -/
theorem discard {kept lost : List G} {h : G}
    (clock : (kept ++ lost).sum ≤ h + kept.sum) : lost.sum ≤ h := by
  have aux (a b : List G) : (a ++ b).sum = a.sum + b.sum := by
    induction a with
    | nil => simp
    | cons x xs ih => simp only [List.cons_append, List.sum_cons, ih, add_assoc]
  rw [aux, add_comm h] at clock
  exact (add_le_add_iff_left _).mp clock

#print axioms step
#print axioms through
#print axioms total
#print axioms discard
end OrdinaryDescent.Path
