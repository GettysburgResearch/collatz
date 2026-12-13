import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Finite inequalities used in RISE.md. All variables represent
unscaled counts or logarithmic widths. The estimates on the input
moment, partition approximation and arithmetic separation are separate.
-/

namespace OrbitRise

variable {𝕂 : Type*} [Field 𝕂] [LinearOrder 𝕂] [IsStrictOrderedRing 𝕂]

/-- The selected binary length makes one unknown difference tuple fit. -/
theorem budget (L R K N n U G : 𝕂)
    (hK : K = L - R) (hN : N = R + n + G)
    (hn : n = 20 / 11 * K + 9 / 11 * U) :
    L + G + 9 / 20 * (n + U) = N := by
  linarith

/-- A bound on the length of the selected pieces. -/
theorem length_bound (K n U : 𝕂) (hn : 0 ≤ n)
    (hw : n = 20 / 11 * K + 9 / 11 * U)
    (hu : U ≤ 585 / 1000 * n) : n ≤ 4 * K := by
  linarith

/-- The unused following piece separates the binary orders of
two different time terms in one collision. -/
theorem buffer (s l l' w s' u v : 𝕂)
    (hl : 0 ≤ l) (hround : l ≤ l' + 1)
    (hnext : s + l + l' ≤ s') (hw : w ≤ 1585 / 1000 * l - 1)
    (hu : u < s + w) (hv : s' ≤ v) : u < v := by
  linarith

/-- A prefix ending in a rising piece can use the enlarged width.
Here g is the accumulated trit width measured in bits before the
piece, and G is its value afterwards. -/
theorem prefix_rise (P t g l s w G E : 𝕂)
    (hprefix : P ≤ t) (hbarrier : t ≤ g + E)
    (hlocal : l + s + g ≤ G) (hwidth : w ≤ l + s) :
    P + w ≤ G + E := by
  linarith

/-- A prefix ending in a falling piece uses the ordinary width. -/
theorem prefix_fall (P t l w G E : 𝕂)
    (hprefix : P ≤ t) (hbarrier : t + l ≤ G + E) (hwidth : w ≤ l) :
    P + w ≤ G + E := by
  linarith

/-- E absorbs the small approximation terms, e denotes the total
allowed deficit in bits, and V is the positive prescribed change. -/
theorem rate (K n U D e V E d B A : 𝕂)
    (hK : 0 ≤ K) (hn : 0 ≤ n) (hU : 0 ≤ U) (hD : 0 ≤ D)
    (he : 0 ≤ e) (hV : 0 ≤ V) (hE : 0 ≤ E)
    (hlo : 441 / 1000 ≤ d) (hhi : d ≤ 443 / 1000)
    (hB : B ≤ 95088985 / 100000000)
    (hwidth : n ≤ 20 / 11 * K + 9 / 11 * U + E)
    (hdrop : D ≤ 4 / 100 * (U + e + V) + E)
    (hprice : A ≤ (B - 9 / 20) * n - d * (U - D) + e + E) :
    A ≤ 91070885 / 100000000 * K + 2 * e + 18 / 1000 * V
            + 2 * E - 13 / 1000 * U := by
  linarith [mul_le_mul_of_nonneg_right hB hn,
    mul_le_mul_of_nonneg_right hlo hU, mul_le_mul_of_nonneg_right hhi hD]

end OrbitRise
