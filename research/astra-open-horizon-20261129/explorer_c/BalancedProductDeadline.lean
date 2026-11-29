import Std

/- The raw shortcut trajectory tracks its odd grade and cleared intercept. -/
namespace BalancedProductDeadline

inductive Trace (x : Nat) : Nat → Nat → Nat → Nat → Prop where
  | start : Trace x x 0 0 0
  | even {y z t q n} : Trace x y t q n → 2 * z = y → Trace x z (t+1) q n
  | odd {y z t q n} : Trace x y t q n → 2 * z = 3*y+1 →
      Trace x z (t+1) (q+1) (3*n + 2^t)

def shortcut (x : Nat) := if x % 2 = 0 then x / 2 else (3*x+1)/2

def iterate (x : Nat) : Nat → Nat
  | 0 => x
  | t+1 => shortcut (iterate x t)

theorem realizes (x t : Nat) : ∃ q n, Trace x (iterate x t) t q n := by
  induction t with
  | zero => exact ⟨0, 0, Trace.start⟩
  | succ t ih =>
    obtain ⟨q,n,h⟩ := ih
    by_cases b : iterate x t % 2 = 0
    · exact ⟨q, n, h.even (by simp [iterate, shortcut, b]; omega)⟩
    · exact ⟨q+1, 3*n+2^t, h.odd (by simp [iterate, shortcut, b]; omega)⟩

theorem affine {x y t q n : Nat} (h : Trace x y t q n) :
    2^t*y = 3^q*x+n := by
  induction h with
  | start => simp
  | @even y z t q n _ e ih =>
    rw [Nat.pow_succ, Nat.mul_assoc, e, ih]
  | @odd y z t q n _ e ih =>
    rw [Nat.pow_succ, Nat.mul_assoc, e, Nat.pow_succ]
    grind

theorem zero_grade {x y t q n : Nat} (h : Trace x y t q n) (e : q = 0) : n = 0 := by
  induction h with
  | start => rfl
  | even _ _ ih => exact ih e
  | odd => omega

theorem intercept_bound {x y t q n : Nat} (h : Trace x y t q n) :
    6*n ≤ 2^t*3^q := by
  induction h with
  | start => decide
  | @even y z t q n _ _ ih =>
    rw [Nat.pow_succ]
    grind
  | @odd y z t q n prev _ ih =>
    rw [Nat.pow_succ, Nat.pow_succ]
    by_cases eq : q = 0
    · have en := zero_grade prev eq
      simp [eq, en]
      grind
    · have hq : 3^1 ≤ 3^q := Nat.pow_le_pow_right (by decide) (by omega)
      have hp := Nat.mul_le_mul_left (2^t) hq
      simp only [Nat.pow_one] at hp
      grind

theorem counted_fusion_deadline {x gap y t q n m : Nat}
    (lo : Trace x y t q n) (hi : Trace (x+gap) y t q m) : 6*gap ≤ 2^t := by
  have h₁ := affine lo
  have h₂ := affine hi
  have hn := intercept_bound lo
  apply Nat.le_of_mul_le_mul_right (c := 3^q) _ (Nat.pow_pos (by decide))
  grind

theorem product_edge_deadline {x gap p y t q n m : Nat}
    (hp : 2*gap+1 = p) (lo : Trace x y t q n) (hi : Trace (x+gap) y t q m) :
    3*(p-1) ≤ 2^t := by
  have bound := counted_fusion_deadline lo hi
  omega

#print axioms realizes
#print axioms affine
#print axioms intercept_bound
#print axioms counted_fusion_deadline
#print axioms product_edge_deadline
end BalancedProductDeadline
