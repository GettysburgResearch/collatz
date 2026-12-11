import Std
/-!
Positive shortcut paths above a floor. The terminal value may lie below
the floor. For fixed duration and terminal value, the number of odds is
unique in a dyadic source interval and the starting values lie close.
-/
namespace Fiber

inductive Path (Y x : Nat) : Nat → Nat → Nat → Nat → Prop where
  | nil : Path Y x 0 0 x 0
  | next {i q y c z e : Nat} :
      Path Y x i q y c → Y ≤ y → e ≤ 1 → 2*z=3^e*y+e →
      Path Y x (i+1) (q+e) z (3^e*c+e*2^i)

/-- The step equation used in the definition is an ordinary shortcut. -/
theorem shortcut (y : Nat) :
    2*(if y%2=0 then y/2 else (3*y+1)/2)=3^(y%2)*y+y%2 := by
  by_cases h : y%2=0
  · simp [h]; omega
  · have h' : y%2=1 := by omega
    simp [h']; omega

theorem affine {Y x i q y c : Nat} (h : Path Y x i q y c) :
    2^i*y=3^q*x+c := by
  induction h with
  | nil => simp
  | @next i q y c z e _ _ _ step ih =>
    rw [Nat.pow_succ,Nat.mul_assoc (2^i),step,Nat.pow_add]
    have a := congrArg (fun u => 3^e * u) ih
    grind

theorem error {Y x i q y c : Nat} (h : Path Y x i q y c) :
    3*Y*c ≤ i*(2^i*y) := by
  induction h with
  | nil => simp
  | @next i q y c z e _ floor bit step ih =>
    have p : 3*Y*e ≤ 2*z := by
      rcases (show e=0 ∨ e=1 by omega) with rfl|rfl
      · simp
      · simp at step ⊢; omega
    have a := Nat.mul_le_mul_left (3^e) ih
    have b := Nat.mul_le_mul_left (2^i) p
    rw [Nat.pow_succ,Nat.mul_assoc (2^i),step]
    have d : 0 ≤ i * 2^i * e := Nat.zero_le _
    rw [step] at b
    grind

theorem inflation {Y x i q y c : Nat} (h : Path Y x i q y c)
    (ht : i ≤ Y) (hp : 0 < Y) : 2*(2^i*y) ≤ 3*(3^q*x) := by
  have a := Nat.le_trans (error h) (Nat.mul_le_mul_right (2^i*y) ht)
  have b : 3*c ≤ 2^i*y := by
    apply Nat.le_of_mul_le_mul_left _ hp
    rw [←Nat.mul_assoc, Nat.mul_comm Y 3]
    exact a
  have := affine h
  omega

private theorem no_more {Y X x x' i q q' y c c' : Nat}
    (h : Path Y x i q y c) (h' : Path Y x' i q' y c')
    (hx : x < 2*X) (hx' : X ≤ x') (ht : i ≤ Y) (hp : 0 < Y) :
    q' ≤ q := by
  apply Classical.byContradiction; intro gt
  have grow : 3^(q+1) ≤ (3:Nat)^q' := Nat.pow_le_pow_right (by decide) (by omega)
  have a := Nat.mul_le_mul grow hx'
  rw [Nat.pow_succ] at a
  have b := Nat.mul_lt_mul_of_pos_left hx (show 0 < (3:Nat)^q from Nat.pow_pos (by decide))
  have d := inflation h ht hp
  have e := affine h'
  grind

theorem same_count {Y X x x' i q q' y c c' : Nat}
    (h : Path Y x i q y c) (h' : Path Y x' i q' y c')
    (hx : X ≤ x ∧ x < 2*X) (hx' : X ≤ x' ∧ x' < 2*X) (ht : i ≤ Y) (hp : 0 < Y) :
    q' = q := Nat.le_antisymm (no_more h h' hx.2 hx'.1 ht hp)
      (no_more h' h hx'.2 hx.1 ht hp)

theorem diameter {Y X x x' i q q' y c c' : Nat}
    (h : Path Y x i q y c) (h' : Path Y x' i q' y c')
    (hx : X ≤ x ∧ x < 2*X) (hx' : X ≤ x' ∧ x' < 2*X) (ht : i ≤ Y) (hp : 0 < Y) :
    Y*(x'-x) ≤ i*X := by
  have eq := same_count h h' hx hx' ht hp
  subst q'
  have a := error h
  have b := Nat.mul_le_mul_left i (inflation h ht hp)
  have d := Nat.mul_le_mul_left (i*(3*3^q)) (Nat.le_of_lt hx.2)
  have f := affine h
  have g := affine h'
  apply Nat.le_of_mul_le_mul_left _ (show 0 < 6*3^q from Nat.mul_pos (by decide) (Nat.pow_pos (by decide)))
  by_cases ord : x ≤ x'
  · obtain ⟨z,hz⟩ := Nat.exists_eq_add_of_le ord
    have he : x'-x=z := by omega
    rw [he]
    have j := Nat.mul_le_mul_left (6*Y) (show 3^q*z ≤ c by rw [hz,Nat.mul_add] at g; omega)
    grind
  · simp [Nat.sub_eq_zero_of_le (by omega : x' ≤ x)]

end Fiber
#print axioms Fiber.shortcut
#print axioms Fiber.error
#print axioms Fiber.same_count
#print axioms Fiber.diameter
