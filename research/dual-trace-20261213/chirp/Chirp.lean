import Std

/-! Discrete steps for CHIRP.md. The Fourier transform and entropy
estimates are not formalized here. The bounds on the rate table are
integer inputs to the final calculation, in millionths. -/
namespace DyadicChirp

/-- The only three carries on a paired winding, after the base term. -/
theorem triangles (a b : Nat) (ha : 1 ≤ a) (hab : a ≤ b) (hb : b ≤ 2) :
    3 * a + 2 * b = 5 ∨ 3 * a + 2 * b = 7 ∨ 3 * a + 2 * b = 10 := by
  by_cases e : a = 1 <;> omega

/-- At a fixed target, splitting it into two symbols is a matching. -/
theorem matching {α : Type} {x x' y y' z : α → Int}
    (h : ∀ i, x i + y i = z i) (h' : ∀ i, x' i + y' i = z i) :
    x = x' ↔ y = y' := by
  constructor
  · rintro rfl
    funext i
    exact Int.add_left_cancel ((h i).trans (h' i).symm)
  · rintro rfl
    funext i
    have := (h i).trans (h' i).symm
    omega

/-- A finite frequency selection inequality with all quantities
cleared of denominators. The sum can be over an arbitrary sublist. -/
def dot (f g : Nat → Nat) (L : List Nat) := (L.map fun k => f k * g k).sum

theorem select (f g : Nat → Nat) (L : List Nat) (B : Nat)
    (h : (L.map f).sum * B < dot f g L) :
    ∃ k ∈ L, B < g k := by
  induction L with
  | nil => simp [dot] at h
  | cons a L ih =>
    by_cases h' : B < g a
    · exact ⟨a, by simp, h'⟩
    have hb : f a * g a ≤ f a * B := Nat.mul_le_mul_left _ (Nat.le_of_not_gt h')
    have hh : (L.map f).sum * B < dot f g L := by
      simp only [dot, List.map_cons, List.sum_cons, Nat.add_mul] at h
      unfold dot
      omega
    obtain ⟨k, h₁, h₂⟩ := ih hh
    exact ⟨k, List.mem_cons_of_mem _ h₁, h₂⟩

def Rates (lo hi mass mean target : Nat) : Prop :=
  mass + 1000700 < lo * 1000 ∧
  mean + target * 1000 + 100 < 1000000 ∧
  545 < target ∧
  81 * (hi - 2000) + 500000 < 1000 * target

instance (lo hi mass mean target : Nat) :
    Decidable (Rates lo hi mass mean target) := by unfold Rates; infer_instance

theorem table :
    Rates 2544 2560 1543201 453609 546 ∧
    Rates 2560 2610 1559214 449160 550 ∧
    Rates 2610 2700 1609198 438643 561 ∧
    Rates 2700 2840 1699197 426186 573 ∧
    Rates 2840 3010 1839189 414885 585 := by decide

/-- Full coverage by the five exponent intervals. An arbitrary
positive scale avoids restricting the statement to rounded values. -/
theorem cover (x d : Nat) (h : 2544*d ≤ x) (h' : x ≤ 3010*d) :
    (2544*d ≤ x ∧ x ≤ 2560*d) ∨ (2560*d ≤ x ∧ x ≤ 2610*d) ∨
    (2610*d ≤ x ∧ x ≤ 2700*d) ∨ (2700*d ≤ x ∧ x ≤ 2840*d) ∨
    (2840*d ≤ x ∧ x ≤ 3010*d) := by omega

end DyadicChirp
