import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Data.Rat.Cast.Order

/-! The strict threshold and the last real obstruction in POWERS.md.
The order proof works in any linearly ordered field, and the finite
threshold uses only divisibility. -/
namespace OrbitNested

theorem quadratic {g d : ℕ} (proper : g < d) (div : g ∣ d)
    (below : 3*(d-g) < 2*d) : d = 2*g := by
  obtain ⟨n,hn⟩ := div
  have lower : 2 ≤ n := by
    by_contra h
    have : g * n ≤ g * 1 := Nat.mul_le_mul_left g (by omega)
    omega
  have upper : n ≤ 2 := by
    by_contra h
    have : g * 3 ≤ g * n := Nat.mul_le_mul_left g (by omega)
    omega
  rw [hn, show n = 2 by omega, Nat.mul_comm]

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

theorem straddle {a a' b b' c e t : K} (ht : t < 0)
    (ha : a < a') (hb : b' < b)
    (p : (a-c)*(b+e) = t) (q : (a'-c)*(b'+e) = t) :
    a < c ∧ c < a' := by
  have nz : a ≠ c := by
    intro h
    rw [h, sub_self, zero_mul] at p
    exact ne_of_lt ht p.symm
  have nz' : a' ≠ c := by
    intro h
    rw [h, sub_self, zero_mul] at q
    exact ne_of_lt ht q.symm
  constructor
  · by_contra hn
    have h : 0 < a-c := sub_pos.mpr (lt_of_le_of_ne (le_of_not_gt hn) nz.symm)
    have he : b+e < 0 := by
      by_contra hn'
      have := mul_nonneg (le_of_lt h) (le_of_not_gt hn')
      linarith
    have first := mul_lt_mul_of_neg_right (show a-c < a'-c by linarith) he
    have second := mul_lt_mul_of_pos_left (show b'+e < b+e by linarith)
      (show 0 < a'-c by linarith)
    linarith
  · by_contra hn
    have h : a'-c < 0 := sub_neg.mpr (lt_of_le_of_ne (le_of_not_gt hn) nz')
    have he : 0 < b'+e := by
      by_contra hn'
      have := mul_nonneg_of_nonpos_of_nonpos (le_of_lt h) (le_of_not_gt hn')
      linarith
    have first := mul_lt_mul_of_pos_right (show a-c < a'-c by linarith) he
    have second := mul_lt_mul_of_neg_left (show b'+e < b+e by linarith)
      (show a-c < 0 by linarith)
    linarith

theorem no_three {a₀ a₁ a₂ b₀ b₁ b₂ c e k : K} (hk : k ≠ 0)
    (h₁ : a₀ < a₁) (h₂ : a₁ < a₂) (h₃ : b₂ < b₁) (h₄ : b₁ < b₀)
    (p₀ : (a₀-c)*(b₀+e) = -(k^2)/4)
    (p₁ : (a₁-c)*(b₁+e) = -(k^2)/4)
    (p₂ : (a₂-c)*(b₂+e) = -(k^2)/4) : False := by
  have ht : -(k^2)/4 < 0 := div_neg_of_neg_of_pos
    (neg_neg_of_pos (sq_pos_of_ne_zero hk)) (by positivity)
  exact (straddle ht h₁ h₄ p₀ p₁).2.not_ge (straddle ht h₂ h₃ p₁ p₂).1.le

#print axioms quadratic
#print axioms no_three
end OrbitNested
