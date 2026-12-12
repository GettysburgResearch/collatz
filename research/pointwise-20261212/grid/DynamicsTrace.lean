import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
Finite estimates for DYNAMICS_TRACE §2.
For two driving words sharing a fixed legal competitor of excess grade q,
multiply the normalized intercepts by 3^Q. They have the same residue
modulo 3^(Q+q). This gives the cardinal bound in (7).
The summable majorant checks any strict power of its tail.
-/

namespace DynamicsTrace

open Finset

theorem spacing (S : Finset ℕ) (Q q R : ℕ)
    (same : ∀ i ∈ S, ∀ j ∈ S, i ≡ j [MOD 3^(Q+q)])
    (small : ∀ i ∈ S, i ≤ 3^Q*R) :
    S.card ≤ R / 3^q + 1 := by
  have h : S.card ≤ (range (R / 3^q + 1)).card := by
    apply card_le_card_of_injOn (fun i => i / 3^(Q+q))
    · intro i hi
      change i / 3^(Q+q) ∈ range (R / 3^q + 1)
      apply mem_range.mpr
      have hdiv := Nat.div_le_div_right (c := 3^(Q+q)) (small i hi)
      rw [pow_add, Nat.mul_div_mul_left R _ (by positivity)] at hdiv
      rw [pow_add]
      omega
    · intro i hi j hj hd
      change i / 3^(Q+q) = j / 3^(Q+q) at hd
      have hr : i % 3^(Q+q) = j % 3^(Q+q) := same i hi j hj
      calc
        i = _ := (Nat.mod_add_div i (3^(Q+q))).symm
        _ = j := by rw [hr, hd, Nat.mod_add_div]
  simpa using h

theorem majorant (X Y R b : ℝ)
    (hx : 0 < X) (hy : 1 ≤ Y) (hr : 0 < R) (hb : 0 ≤ b)
    (h : R ≤ X*Y) :
    R^b * ((1+R/X)/(X*Y^2)) ≤ 2 / (X^(1-b) * Y^(1-b)) := by
  have hy' : 0 < Y := by linarith
  have aux : 1+R/X ≤ 2*Y := by
    have hdiv : R / X ≤ Y := (div_le_iff₀ hx).mpr (by rwa [mul_comm])
    linarith
  calc
    _ ≤ (X*Y)^b * ((2*Y)/(X*Y^2)) := by
      exact mul_le_mul (Real.rpow_le_rpow hr.le h hb)
        (div_le_div_of_nonneg_right aux (by positivity)) (by positivity) (by positivity)
    _ = _ := by
      rw [← Real.mul_rpow hx.le hy'.le, Real.rpow_sub (by positivity), Real.rpow_one]
      have hxy : (X*Y)^b ≠ 0 := by positivity
      field_simp

theorem excess (q h : ℕ) (R b : ℝ) (hr : 0 < R) (hb : 0 ≤ b)
    (cross : R ≤ 3^q * 2^h) :
    R^b * ((1+R/3^q)/(3^q * 4^h)) ≤
      2 / (((3:ℝ)^q)^(1-b) * ((2:ℝ)^h)^(1-b)) := by
  rw [show (4:ℝ)^h = ((2:ℝ)^h)^2 by rw [← pow_mul, mul_comm, pow_mul]; norm_num]
  exact majorant _ _ R b (by positivity) (one_le_pow₀ (by norm_num)) hr hb cross

#print axioms spacing
#print axioms excess
end DynamicsTrace
