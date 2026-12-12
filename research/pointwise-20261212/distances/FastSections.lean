import Std

/-!
Finite core of FAST_SECTIONS.md.  At a regular comparison the two
calendars either use the same letter, or read 12 and 21 before the next
regular comparison.  The sign cannot reverse across either kind of step.
-/
namespace FastSections

def R (m x : Nat) := (m*x + 1) / 3

theorem mono (m : Nat) {x y : Nat} (h : x ≤ y) : R m x ≤ R m y :=
  Nat.div_le_div_right (Nat.add_le_add_right (Nat.mul_le_mul_left m h) 1)

theorem swap {x y : Nat} (h : x < y) :
    R 2 (R 4 x) ≤ R 4 (R 2 y) ∧ R 4 (R 2 x) ≤ R 2 (R 4 y) := by
  unfold R
  omega

inductive Move : Nat → Nat → Nat → Nat → Prop where
  | same (m x y : Nat) : Move x y (R m x) (R m y)
  | one (x y : Nat) : Move x y (R 2 (R 4 x)) (R 4 (R 2 y))
  | two (x y : Nat) : Move x y (R 4 (R 2 x)) (R 2 (R 4 y))

theorem Move.order {x y u v : Nat} (m : Move x y u v) (h : x < y) : u ≤ v := by
  cases m with
  | same a _ _ => exact mono a (by omega)
  | one => exact (swap h).1
  | two => exact (swap h).2

theorem Move.flip {x y u v : Nat} (m : Move x y u v) : Move y x v u := by
  cases m with
  | same => exact .same _ _ _
  | one => exact .two _ _
  | two => exact .one _ _

theorem Move.sign {x y u v : Nat} (m : Move x y u v)
    (h : x ≠ y) (k : u ≠ v) : (x < y ↔ u < v) := by
  have h₁ := m.order
  have h₂ := m.flip.order
  omega

theorem chain {x : Nat → Nat} {D : Nat}
    (bounded : ∀ i, i ≤ D → 0 < x i ∧ x i ≤ D)
    (strict : ∀ i, i < D → x i ≠ x (i+1))
    (coherent : ∀ i, i < D → (x i < x (i+1) ↔ x 0 < x 1)) : False := by
  by_cases inc : x 0 < x 1
  · have hl : ∀ i, i ≤ D → x 0 + i ≤ x i := by
      intro i hi
      induction i with
      | zero => simp
      | succ i ih =>
        have := (coherent i (by omega)).mpr inc
        specialize ih (by omega)
        omega
    have := hl D (by omega)
    have := bounded D (by omega)
    have := bounded 0 (by omega)
    omega
  · have hl : ∀ i, i ≤ D → x i + i ≤ x 0 := by
      intro i hi
      induction i with
      | zero => simp
      | succ i ih =>
        have hn := mt (coherent i (by omega)).mp inc
        have := strict i (by omega)
        specialize ih (by omega)
        omega
    have := hl D (by omega)
    have := bounded D (by omega)
    have := bounded 0 (by omega)
    omega

/-- Regular dates have been listed in order. The given D consecutive
q-spaced comparisons in that list form a chain of D+1 bounded states. -/
theorem regular_return {D n : Nat} {a b : Nat → Nat}
    (moves : ∀ i, i < n → Move (a i) (b i) (a (i+1)) (b (i+1)))
    {x index : Nat → Nat}
    (bounded : ∀ i, i ≤ D → 0 < x i ∧ x i ≤ D)
    (dates : ∀ i, i < D → index i ≤ n ∧ a (index i) = x i ∧ b (index i) = x (i+1)) :
    ∃ i, i ≤ n ∧ a i = b i := by
  apply Classical.byContradiction
  intro fail
  have strict : ∀ i, i ≤ n → a i ≠ b i := fun i hi h => fail ⟨i,hi,h⟩
  have fixed : ∀ i, i ≤ n → (a i < b i ↔ a 0 < b 0) := by
    intro i hi
    induction i with
    | zero => exact Iff.rfl
    | succ i ih =>
      exact ((moves i hi).sign (strict i (by omega)) (strict (i+1) hi)).symm.trans
        (ih (by omega))
  have data : ∀ i, i < D → x i ≠ x (i+1) ∧ (x i < x (i+1) ↔ a 0 < b 0) := by
    intro i hi
    obtain ⟨h,ha,hb⟩ := dates i hi
    rw [← ha, ← hb]
    exact ⟨strict _ h, fixed _ h⟩
  apply chain bounded (fun i hi => (data i hi).1)
  intro i hi
  exact (data i hi).2.trans (data 0 (by omega)).2.symm

#print axioms regular_return
end FastSections

namespace FastSections

def Tag (x c : Nat) : Prop := (c = 1 ∧ x % 2 = 1) ∨ (c = 2 ∧ x % 4 = 2)

theorem no_swap {x y u v a b c d : Nat}
    (h : Tag x a) (k : Tag y b) (l : Tag u c) (m : Tag v d)
    (hx : 2*x = 3*u+c) (hy : 2*y = 3*v+d) :
    ¬((b = a+1 ∧ c = d+1) ∨ (a = b+1 ∧ d = c+1)) := by
  unfold Tag at *
  omega

theorem threshold (x j : Nat) :
    (R 2 x ≤ j ↔ x ≤ (3*j+1)/2) ∧
    (R 4 x ≤ j ↔ x ≤ (3*j+1)/4) := by
  unfold R
  omega

/-- Equal sequences of signed rounding errors imply congruence of
the two initial distances. Here the common windings are encoded by
their multipliers 2 or 4. -/
theorem trits_dvd (n : Nat) (x y b : Nat → Nat)
    (letters : ∀ i, i < n → b i = 2 ∨ b i = 4)
    (eqerr : ∀ i, i < n → b i * x i + 3 * y (i+1) = b i * y i + 3 * x (i+1)) :
    3^n ∣ x 0 - y 0 := by
  induction n generalizing x y b with
  | zero => simp
  | succ n ih =>
    have rest := ih (fun i => x (i+1)) (fun i => y (i+1)) (fun i => b (i+1))
      (fun i hi => letters (i+1) (by omega)) (fun i hi => eqerr (i+1) (by omega))
    dsimp at rest
    have h := eqerr 0 (by omega)
    have hbit := letters 0 (by omega)
    have co : Nat.Coprime 3 (b 0) := by
      rcases hbit with hb | hb <;> rw [hb] <;> decide
    apply (co.pow_left (n+1)).dvd_of_dvd_mul_left
    have eq : b 0 * (x 0 - y 0) = 3 * (x 1 - y 1) := by
      rw [Nat.mul_sub, Nat.mul_sub]
      dsimp at h
      omega
    rw [eq, Nat.pow_succ, Nat.mul_comm (3^n)]
    exact Nat.mul_dvd_mul_left 3 rest

theorem trits (n : Nat) (x y b : Nat → Nat)
    (letters : ∀ i, i < n → b i = 2 ∨ b i = 4)
    (eqerr : ∀ i, i < n → b i * x i + 3 * y (i+1) = b i * y i + 3 * x (i+1)) :
    x 0 % 3^n = y 0 % 3^n := by
  by_cases le : y 0 ≤ x 0
  · obtain ⟨k,hk⟩ := trits_dvd n x y b letters eqerr
    rw [show x 0 = y 0 + 3^n*k by omega, Nat.add_mul_mod_self_left]
  · obtain ⟨k,hk⟩ := trits_dvd n y x b letters (fun i h => (eqerr i h).symm)
    rw [show y 0 = x 0 + 3^n*k by omega, Nat.add_mul_mod_self_left]

#print axioms no_swap
#print axioms threshold
#print axioms trits
end FastSections
