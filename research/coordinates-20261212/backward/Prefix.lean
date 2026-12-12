import ClockAtom

/-! Exact stabilization in section/PREFIX.md for each odd input x > 1.
    The multiplier a on the rescaled negative ray is 2^(k+1) v. -/

open OddStrip ClockAtom
namespace PrefixRay
noncomputable section

def inBox (x : ℕ) (a r : ℝ) : Prop := (x:ℝ) - 1 ≤ a*r ∧ a*r < x+1

theorem limit_le {x : ℕ} (hx : Odd x) (D : ℕ) : atom x ≤ residual x D := by
  by_cases h : ∃ i ≤ D, state x i = 1
  · obtain ⟨i,hi,e⟩ := h
    obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le hi
    rw [atom_eq (fixed_after e j).1]
    exact rate_le hx _
  unfold atom
  split
  · rename_i hh
    have hn : D ≤ hh.choose := by
      by_contra! hn
      exact h ⟨hh.choose, hn.le, hh.choose_spec⟩
    exact (rate_le hx _).trans (residual_le hx hn)
  exact (rate_pos x D).le.trans (rate_le hx D)

theorem early {x D : ℕ} {a r : ℝ} (hx : Odd x) (hx' : 1 < x)
    (ha : 0 ≤ a) (hs : 2*a*(5/6:ℝ)^D < 1)
    (hr : r ≤ residual x D) (he : inBox x a r) : ∃ i < D, state x i = 1 := by
  by_contra! h
  have hu := mul_le_mul_of_nonneg_left (hr.trans (bound_before hx h)) ha
  have hf : (2:ℝ) ≤ x := by exact_mod_cast hx'
  have hd := mul_lt_mul_of_pos_right hs (show (0:ℝ) < x by linarith)
  linarith [he.1]

theorem stabilize {x D : ℕ} {a : ℝ} (hx : Odd x) (hx' : 1 < x)
    (ha : 0 ≤ a) (hs : 2*a*(5/6:ℝ)^D < 1) :
    inBox x a (rate x D) ↔ inBox x a (atom x) := by
  have eq : (∃ i < D, state x i = 1) → atom x = rate x D := by
    rintro ⟨i,hi,e⟩
    obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le hi.le
    exact atom_eq (fixed_after e j).1
  constructor
  · intro h
    rw [eq (early hx hx' ha hs (rate_le hx D) h)]
    exact h
  intro h
  rw [← eq (early hx hx' ha hs (limit_le hx D) h)]
  exact h

#print axioms stabilize
end
end PrefixRay
