import Mathlib.Data.Nat.ModEq
import Mathlib.Data.Int.ModEq
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-! Lifting powers of two against one fixed target and eliminating
the exponent from the two congruences in the derivative proof. -/

namespace OrdinaryDescent.Diff

theorem lift (m : ℕ) :
    ∃ t : ℕ, 4^(3^m) = 1 + 3^(m+1) * (1 + 3*t) := by
  induction m with
  | zero => exact ⟨0, rfl⟩
  | succ m ih =>
    obtain ⟨t, ht⟩ := ih
    rw [pow_succ 3 m] at ht
    rw [pow_succ 3 m, pow_mul, ht, pow_succ 3 (m+1), pow_succ 3 m]
    refine ⟨t + 3^m * (1+3*t)^2 + (3^m)^2 * (1+3*t)^3, ?_⟩
    ring

theorem powers (m : ℕ) : 4^(3^m) ≡ 1 [MOD 3^m] := by
  obtain ⟨t,ht⟩ := lift m
  rw [ht,pow_succ]
  change (1 + 3^m*3*(1+3*t)) % 3^m = 1 % 3^m
  rw [mul_assoc, Nat.add_mul_mod_self_left]

theorem bump (m k y a : ℕ)
    (h : 2^k*y = 1 + 3^(m+1)*a) :
    ∃ i b : ℕ, 2^(k+i)*y = 1 + 3^(m+1)*(a+1+3*b) := by
  obtain ⟨t,ht⟩ := lift m
  refine ⟨2*3^m,t + 3^m*a*(1+3*t),?_⟩
  rw [pow_add, mul_right_comm, h, pow_mul, show (2:ℕ)^2 = 4 by decide, ht,
      pow_succ 3 m]
  ring

theorem hit (y m : ℕ) (hu : y % 3 ≠ 0) :
    ∃ k a : ℕ, 0 < k ∧ 2^k*y = 1 + 3^(m+1)*a := by
  induction m with
  | zero =>
    by_cases h : y % 3 = 1
    · exact ⟨2,(4*y)/3, by decide, by simp only [Nat.reducePow]; omega⟩
    · exact ⟨1,(2*y)/3, by decide, by simp only [Nat.reducePow]; omega⟩
  | succ m ih =>
    obtain ⟨k,a,hk,h⟩ := ih
    suffices ∃ l b : ℕ, 0 < l ∧ 2^l*y = 1 + 3^(m+1)*b ∧ b%3=0 by
      obtain ⟨l,b,hl,he,hb⟩ := this
      refine ⟨l,b/3,hl,?_⟩
      rw [he, pow_succ 3 (m+1), mul_assoc, show 3*(b/3) = b by omega]
    by_cases h0 : a%3=0
    · exact ⟨k,a,hk,h,h0⟩
    obtain ⟨i,b,hb⟩ := bump m k y a h
    by_cases h1 : a%3=2
    · exact ⟨k+i,a+1+3*b,by omega,hb,by omega⟩
    obtain ⟨j,c,hc⟩ := bump m (k+i) y _ hb
    exact ⟨k+i+j,a+1+3*b+1+3*c,by omega,hc,by omega⟩

theorem exp_eq (a b d u : ℕ) (hu : 4^u ≡ 1 [MOD d])
    (h : a ≡ b [MOD u]) : 4^a ≡ 4^b [MOD d] := by
  have red (n : ℕ) : 4^n ≡ 4^(n%u) [MOD d] := by
    have e := (hu.pow (n/u)).mul_left (4^(n%u))
    rw [one_pow, mul_one, ← pow_mul, ← pow_add, Nat.mod_add_div] at e
    exact e
  exact (red a).trans ((show 4^(a%u) ≡ 4^(b%u) [MOD d] by
      rw [show a%u = b%u from h]).trans (red b).symm)

theorem elim_exp (k y m A P N : ℕ)
    (h : 2^k*y ≡ 1 [MOD 3^m]) (lin : k*A+P ≡ N [MOD 3^m]) :
    4^P ≡ 4^N * y^(2*A) [MOD 3^m] := by
  have e := (exp_eq _ _ _ _ (powers m) lin).mul_right (y^(2*A))
  have v := (h.pow (2*A)).mul_left (4^P)
  rw [one_pow, mul_one, mul_pow, ← pow_mul, show k*(2*A) = 2*(k*A) by ring,
      pow_mul 2 2, show (2:ℕ)^2 = 4 by decide, ← mul_assoc, ← pow_add, add_comm P] at v
  exact v.symm.trans e

#print axioms hit
#print axioms elim_exp
end OrdinaryDescent.Diff
