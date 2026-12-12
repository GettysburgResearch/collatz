import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
Finite product and repetition identities from SHADOWS.md.
We write d = u+v, so v is the complementary exponent.
-/
namespace OrbitShadows

def M (i A : ℕ) : ℚ := 3^i / 2^A

theorem clocks {i j i' j' A B A' B' u v : ℕ}
    (date : u*i+v*j = u*i'+v*j') (clock : u*A+v*B = u*A'+v*B') :
    M i A ^ u * M j B ^ v = M i' A' ^ u * M j' B' ^ v := by
  simp only [M, div_pow, div_mul_div_comm, ← pow_mul, ← pow_add]
  rw [mul_comm i u, mul_comm j v, mul_comm A u, mul_comm B v, date, clock]
  ring

theorem cancel (u v : ℕ) {F : Type*} [Field F] (A B r : F) (hr : r ≠ 0) :
    (A / r^v)^u * (B * r^u)^v = A^u * B^v := by
  rw [div_pow, mul_pow, ← pow_mul, ← pow_mul, Nat.mul_comm v u]
  field_simp

theorem pair {F : Type*} [Field F] (u v : ℕ)
    (A B r r' s t p q : F) (hr : r ≠ 0) (hr' : r' ≠ 0)
    (hyp : s^u * t^v = p^u * q^v) :
    (A/r^v*s)^u * (B*r^u*t)^v =
    (A/r'^v*p)^u * (B*r'^u*q)^v := by
  rw [mul_pow, mul_pow (B*r^u), mul_pow (A/r'^v), mul_pow (B*r'^u),
    mul_mul_mul_comm, mul_mul_mul_comm ((A/r'^v)^u), cancel _ _ _ _ _ hr,
    cancel _ _ _ _ _ hr', hyp]

theorem repeat_bound {x z w δ K : ℝ} (hδ : 0 < δ) (sep : δ ≤ |z-1|)
    (cost : |w| ≤ δ*K) (edge : x = z*x+w) : |x| ≤ K := by
  apply le_of_mul_le_mul_left _ hδ
  calc
    δ*|x| ≤ |z-1| *|x| := mul_le_mul_of_nonneg_right sep (abs_nonneg _)
    _ = |w| := by
      rw [← abs_mul, show (z-1)*x = -w by linarith, abs_neg]
    _ ≤ δ*K := cost

theorem no_repeat {u v : ℕ} {x y z₁ z₂ w₁ w₂ δ K H D w g : ℝ}
    (hd : u+v ≠ 0) (hδ : 0 < δ) (hk : 0 ≤ K) (hh : 1 ≤ H) (hD : 0 ≤ D)
    (sep₁ : δ ≤ |z₁-1|) (sep₂ : δ ≤ |z₂-1|)
    (cost₁ : |w₁| ≤ δ*K) (cost₂ : |w₂| ≤ δ*K)
    (edge₁ : x = z₁*x+w₁) (edge₂ : y = z₂*y+w₂)
    (power : |g|^(u+v) ≤ D^(u+v) * (H*|x|)^u * |y|^v)
    (upper : w ≤ H*|x|+|y|+|g|) (lower : H*K+K+D*(H*K) < w) : False := by
  have hx := repeat_bound hδ sep₁ cost₁ edge₁
  have hy := repeat_bound hδ sep₂ cost₂ edge₂
  have hn : 0 ≤ H := by linarith
  have hX := mul_le_mul_of_nonneg_left hx hn
  have hY : |y| ≤ H*K := hy.trans (le_mul_of_one_le_left hk hh)
  have high : |g|^(u+v) ≤ (D*(H*K))^(u+v) := by
    calc
      _ ≤ D^(u+v) * (H*|x|)^u * |y|^v := power
      _ ≤ D^(u+v) * (H*K)^u * (H*K)^v := by gcongr
      _ = _ := by rw [mul_assoc, ← pow_add, ← mul_pow]
  have low : D*(H*K) < |g| := by linarith
  exact high.not_gt (pow_lt_pow_left₀ low (by positivity) hd)

#print axioms clocks
#print axioms pair
#print axioms no_repeat
end OrbitShadows
