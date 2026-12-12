import Aligned

/-!
Finite consequences of a binary clock bound for an aligned run.
The clock bound is an explicit hypothesis. Its asymptotic justification
for high excursions uses the written Plücker argument.
-/

namespace Aligned

/-- Arbitrary honest odd steps, with odd count and binary clock. -/
inductive Walk : Nat → Nat → Nat → Nat → Prop
  | done (x) : Walk x x 0 0
  | step {x y z a n d} : Edge x y a → Walk y z n d → Walk x z (n+1) (a+d)

theorem Walk.bounds {x y n a : Nat} (w : Walk x y n a) :
    n ≤ a ∧ 3^n*x ≤ 2^a*y ∧ 2^n*(y+1) ≤ 3^n*(x+1) := by
  induction w with
  | done => simp
  | @step x y z a n d e _ ih =>
    obtain ⟨hn,hlo,hhi⟩ := ih
    cases e with
    | odd _ _ ha he =>
      have hp : 2 ≤ 2^a := Nat.le_self_pow (by omega) _
      have hy : 2*(y+1) ≤ 3*(x+1) := by
        have := Nat.mul_le_mul_right y hp
        omega
      refine ⟨by omega,?_,?_⟩
      · calc
          _ = 3^n*(3*x) := by rw [Nat.pow_succ,Nat.mul_assoc]
          _ ≤ 3^n*(2^a*y) := Nat.mul_le_mul_left _ (by omega)
          _ = 2^a*(3^n*y) := by ac_rfl
          _ ≤ 2^a*(2^d*z) := Nat.mul_le_mul_left _ hlo
          _ = _ := by rw [Nat.pow_add,Nat.mul_assoc]
      · calc
          _ = 2*(2^n*(z+1)) := by rw [Nat.pow_succ]; ac_rfl
          _ ≤ 2*(3^n*(y+1)) := Nat.mul_le_mul_left _ hhi
          _ = 3^n*(2*(y+1)) := by ac_rfl
          _ ≤ 3^n*(3*(x+1)) := Nat.mul_le_mul_left _ hy
          _ = _ := by rw [Nat.pow_succ,Nat.mul_assoc]

/-- A short prefix needs no control on the total clock. -/
theorem peak_early {x z t a d : Nat} (w : Walk x z t a) (ht : t ≤ d) :
    2^d*(z+1) ≤ 3^d*(x+1) := by
  obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le ht
  rw [Nat.pow_add, Nat.pow_add, Nat.mul_right_comm (2^t), Nat.mul_right_comm (3^t)]
  exact Nat.mul_le_mul w.bounds.2.2 (Nat.pow_le_pow_left (by decide) _)

/-- A long prefix pays for a complete row. The factor 2^t on the
left keeps the extra loss for reaching the peak late. -/
theorem peak_late {B : Layout} {x u z y a t c n f K : Nat}
    (first : Row B x u a) (next : Walk u z t c) (tail : Walk z y n f)
    (clock : 2^(a+c+f) ≤ x * mass B * K) :
    2^(width B+t) * z ≤ 3^width B * x * y * K := by
  have hb := (row_clock first).1
  have hp : 2^(width B+t+excess B) ≤ 2^(a+c) := by
    have := next.bounds.1
    exact Nat.pow_le_pow_right (by decide) (by omega)
  have hzy : z ≤ 2^f*y := by
    calc
      z ≤ 3^n*z := by
        have h : 1 ≤ 3^n := Nat.one_le_pow _ _ (by decide)
        simpa using Nat.mul_le_mul_right z h
      _ ≤ _ := tail.bounds.2.1
  apply Nat.le_of_mul_le_mul_left _ (Nat.pow_pos (by decide : 0 < 2) (n := excess B))
  calc
    _ = 2^(width B+t+excess B)*z := by rw [Nat.pow_add 2 (width B+t) (excess B)]; ac_rfl
    _ ≤ 2^(a+c)*(2^f*y) := Nat.mul_le_mul hp hzy
    _ = 2^(a+c+f)*y := by rw [Nat.pow_add 2 (a+c) f,Nat.mul_assoc]
    _ ≤ x * mass B * K * y := Nat.mul_le_mul_right _ clock
    _ ≤ x * (2^excess B * 3^width B) * K * y :=
      Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ (mass_le B)))
    _ = _ := by ac_rfl

end Aligned

#print axioms Aligned.Walk.bounds
#print axioms Aligned.peak_early
#print axioms Aligned.peak_late
