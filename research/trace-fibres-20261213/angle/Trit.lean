import Order
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Int.ModEq

/-! Numerators, angular coordinate changes and lifting the order of two. -/
namespace Angular

/-- A chain is read from depth d+s to d. We require only the gap equations. -/
inductive Chain (d : ℕ) : ℕ → ℕ → ℤ → ℤ → Prop where
  | nil (a : ℤ) : Chain d 0 0 a a
  | cons {s t g : ℕ} {a b c : ℤ}
      (head : a + 3^(d+s) = 2^g*b)
      (tail : Chain d s t b c) : Chain d (s+1) (g+t) a c

theorem residue {d s t : ℕ} {a c : ℤ} (h : Chain d s t a c) :
    (3:ℤ)^d ∣ (2:ℤ)^t*c - a := by
  induction h with
  | nil a => simp
  | @cons s t g a b c head _ ih =>
    obtain ⟨w, hw⟩ := ih
    refine ⟨2^g*w + 3^s, ?_⟩
    rw [pow_add] at head
    rw [pow_add]
    linear_combination (2:ℤ)^g * hw - head

theorem change {q u v i j B z : ℤ} (hq : q ≠ 0) (m p : ℕ)
    (base : v = 2^m*u - q*B)
    (lift : v+2*q*j = 2^m*(u+2*q*i)+q*3^p*z) :
    2*j - 2^(m+1)*i - B = 3^p*z := by
  apply mul_left_cancel₀ hq
  rw [pow_succ]
  linear_combination lift - base

theorem raise (p : ℕ) : ∃ c : ℕ, 2^(2*3^p) = 1+c*3^(p+1) ∧ c%3 = 1 := by
  induction p with
  | zero => exact ⟨1, by decide⟩
  | succ p ih =>
    obtain ⟨c, hc, hmod⟩ := ih
    refine ⟨c + (c^2+c^3*3^p) * 3^(p+1), ?_, ?_⟩
    · rw [show 2*3^(p+1) = 2*3^p*3 by ring, pow_mul, hc,
        show p+1+1=p+2 by omega, pow_add, pow_succ]
      ring
    · rw [pow_succ 3 p, ← mul_assoc, Nat.add_mul_mod_self_right, hmod]

theorem period {p j : ℕ} (h : 2^j ≡ 1 [MOD 3^(p+1)]) : 2*3^p ∣ j := by
  induction p with
  | zero =>
    rw [pow_zero, mul_one]
    by_contra hn
    obtain ⟨m, rfl⟩ : ∃ m : ℕ, j=2*m+1 := ⟨j/2, by omega⟩
    rw [pow_succ 2 (2*m), pow_mul] at h
    have h4 : 2^2 ≡ 1 [MOD 3^(0+1)] := by decide
    have he := ((h4.pow m).mul_right 2).symm.trans h
    rw [one_pow, one_mul] at he
    exact (by decide : ¬ (2 ≡ 1 [MOD 3^(0+1)])) he
  | succ p ih =>
    have h' := h.of_dvd (show 3^(p+1) ∣ 3^(p+1+1) by
      rw [pow_succ 3 (p+1)]
      exact dvd_mul_right _ _)
    obtain ⟨m, rfl⟩ := ih h'
    obtain ⟨c, hc, hc3⟩ := raise p
    have hco : Nat.Coprime 3 c := by
      rw [Nat.coprime_iff_gcd_eq_one, Nat.gcd_rec, hc3]
      decide
    have hp : 3 ∣ 3^(p+1) := by rw [pow_succ]; exact dvd_mul_left _ _
    have hor := TraceGrid.orderReturn
      (show 2^(2*3^p) ≡ 1+c*3^(p+1) [MOD 3*3^(p+1)] from hc ▸ Nat.ModEq.refl _)
      hp (pow_ne_zero _ (by decide : (3:ℕ) ≠ 0)) hco m 1
    simp only [mul_one] at hor
    rw [pow_mul, pow_succ' 3 (p+1)] at h
    obtain ⟨b,hb⟩ := hor.mp h
    exact ⟨b, by rw [hb]; ring⟩

#print axioms residue
#print axioms change
#print axioms raise
#print axioms period
end Angular
