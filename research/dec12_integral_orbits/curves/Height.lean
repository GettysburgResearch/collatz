import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
Finite estimates in HEIGHT.md §§1–3.
The algebraic geometry and the limiting arguments are separate.
-/
namespace IntegralOrbits.Height
open Finset

/-- Number of columns exceeds the number of constraints for the
gap in RU. Use K=t+3, so k=(t+1)d and k−d=t d. -/
theorem surplus (t d r : ℕ) :
    ((t+1)*d)*((t+2)*r+1) =
      t*d*((t+3)*r+1) + d*(2*r+1) := by
  ring

theorem budget (t d r : ℕ) (hd : 0 < d) :
    t*d*((t+3)*r+1) < (2*(t+3)^2)*(d*(2*r+1)) := by
  have eq : 2*(t+3)^2*(d*(2*r+1)) =
      t*d*((t+3)*r+1) +
       d*(3*t^2*r+21*t*r+36*r+2*t^2+11*t+18) := by ring
  rw [eq]
  exact Nat.lt_add_of_pos_right (Nat.mul_pos hd (by omega))

/-- Alphabet capacity for the coefficient map in the gap lemma. -/
theorem capacity (U V a u R : ℕ) (hR : 1 ≤ R) (hu : U = V+u)
    (ha : V < a*u) :
    let H := (4*R)^a
    (2*(R*H)+1)^V < H^U := by
  intro H
  have hh : 0 < H := Nat.pow_pos (by omega)
  have ht : 0 < R*H := Nat.mul_pos hR hh
  have h : 2*(R*H)+1 ≤ 4*R*H := by rw [Nat.mul_assoc 4]; omega
  calc
    _ ≤ (4*R*H)^V := Nat.pow_le_pow_left h V
    _ = (4*R)^V * H^V := mul_pow _ _ _
    _ < (4*R)^(a*u) * H^V :=
      Nat.mul_lt_mul_of_pos_right ((Nat.pow_lt_pow_iff_right (by omega : 1 < 4*R)).mpr ha)
        (Nat.pow_pos hh)
    _ = H^U := by rw [pow_mul, hu, Nat.add_comm V u, pow_add]

/-- Pigeonhole the constrained coefficients. The coefficient
rows can be arbitrary signed integer vectors. -/
theorem small_kernel (U V H R : ℕ) (M : Fin V → Fin U → ℤ)
    (bound : ∀ v (x : Fin U → Fin H),
      (∑ i, M v i * ((x i).val : ℤ)).natAbs ≤ R*H)
    (more : (2*(R*H)+1)^V < H^U) :
    ∃ c : Fin U → ℤ, (∃ i, c i ≠ 0) ∧
        (∀ i, (c i).natAbs < H) ∧ ∀ v, ∑ i, M v i * c i = 0 := by
  let T (v : Fin V) (x : Fin U → Fin H) := ∑ i, M v i * ((x i).val : ℤ)
  have b (v : Fin V) (x : Fin U → Fin H) : (T v x).natAbs ≤ R*H := bound v x
  let F (x : Fin U → Fin H) (v : Fin V) : Fin (2*(R*H)+1) :=
    ⟨(T v x + (↑(R*H) : ℤ)).toNat, by have := b v x; omega⟩
  obtain ⟨x,y,hne,he⟩ := Fintype.exists_ne_map_eq_of_card_lt F (by
    simpa only [Fintype.card_fun, Fintype.card_fin] using more)
  refine ⟨fun i => ((x i).val : ℤ) - (y i).val, ?_, ?_, ?_⟩
  · by_contra h
    apply hne
    funext i
    apply Fin.ext
    by_contra hi
    exact h ⟨i, by dsimp only; omega⟩
  · intro i
    have := (x i).isLt
    have := (y i).isLt
    dsimp only
    omega
  · intro v
    have hv := congrArg Fin.val (congrFun he v)
    change (T v x + (↑(R*H) : ℤ)).toNat = (T v y + (↑(R*H) : ℤ)).toNat at hv
    simp only [mul_sub, sum_sub_distrib]
    change T v x - T v y = 0
    have bx := b v x
    have by' := b v y
    omega

/-- After a common denominator is cleared, the two evaluated
pieces P,Q give a projective height bound. X=p/q is reduced. -/
theorem height_bound (p q P Q : ℤ) (k H : ℕ) (co : IsCoprime p q)
    (hp : P ≠ 0) (hq : Q ≠ 0)
    (eq : p^k*Q = -(q^k*P)) (bp : P.natAbs ≤ H) (bq : Q.natAbs ≤ H) :
    max p.natAbs q.natAbs ^ k ≤ H := by
  have dp : p^k ∣ P := by
    apply (co.pow (m:=k) (n:=k)).dvd_of_dvd_mul_right
    rw [mul_comm, ← dvd_neg, ← eq]
    exact dvd_mul_right _ _
  have dq : q^k ∣ Q := by
    apply (co.symm.pow (m:=k) (n:=k)).dvd_of_dvd_mul_right
    rw [mul_comm, eq, dvd_neg]
    exact dvd_mul_right _ _
  rcases le_total p.natAbs q.natAbs with h | h
  · rw [max_eq_right h, ← Int.natAbs_pow]
    exact le_trans (Int.natAbs_le_of_dvd_ne_zero dq hq) bq
  · rw [max_eq_left h, ← Int.natAbs_pow]
    exact le_trans (Int.natAbs_le_of_dvd_ne_zero dp hp) bp

/-- Error accounting for the shift to the last sampled date.
Here n is the number of blocks, d and D are the old and new X
degrees, v is the common X-power removed, and a,b are the two
positive log heights after a common rescaling. -/
theorem shift_bound (r n d D v a b E : ℕ)
    (top_lo : r*n ≤ D+v) (top_hi : D+v ≤ r*n+d)
    (val_lo : n ≤ v) (val_hi : v ≤ n+2*r*d)
    (lo : D*a ≤ r*n*b+E) (hi : r*n*b ≤ D*a+E) :
    r*n*a ≤ r*n*b+n*a+(E+2*r*d*a) ∧
    r*n*b+n*a ≤ r*n*a+(E+d*a) := by
  have l₁ := Nat.mul_le_mul_right a top_lo
  have l₂ := Nat.mul_le_mul_right a top_hi
  have v₁ := Nat.mul_le_mul_right a val_lo
  have v₂ := Nat.mul_le_mul_right a val_hi
  simp only [add_mul] at l₁ l₂ v₂
  omega

/-- The forced exponential identity cannot hold. -/
theorem unequal (A b r : ℕ) (co : A.Coprime b)
    (hb : 1 < b) (hr : 1 ≤ r) :
    A^(r-1) ≠ b^r := by
  intro h
  have t := (co.pow (r-1) r).symm.eq_one_of_dvd (dvd_of_eq h.symm)
  have g := Nat.pow_le_pow_right (by omega : 0 < b) hr
  rw [t, pow_one] at g
  omega

#print axioms surplus
#print axioms budget
#print axioms capacity
#print axioms small_kernel
#print axioms height_bound
#print axioms shift_bound
#print axioms unequal
end IntegralOrbits.Height
