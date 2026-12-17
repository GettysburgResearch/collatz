import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
A finite estimate at all horizons for the discrete heat recursion.
Each row has a zero at index 0 and at index N. The row transition
hypothesis charges the sum of the squared boundary values. No
Fourier analysis or numerical certificate is assumed as an axiom.
-/
namespace Collatz.Heat
open Finset
noncomputable section

def energy (N : ℕ) (v : ℕ → ℝ) := ∑ i ∈ range N, v i ^ 2
def grad (N : ℕ) (v : ℕ → ℝ) := ∑ i ∈ range N, (v (i+1) - v i) ^ 2
def sixth (N : ℕ) (v : ℕ → ℝ) := ∑ i ∈ range N, v i ^ 6
def move (v : ℕ → ℝ) (i : ℕ) := (2*v (i+1) + v i) / 3

theorem shifted {N : ℕ} {v : ℕ → ℝ} (a : v 0 = 0) (b : v N = 0) :
    ∑ i ∈ range N, v (i+1) ^ 2 = energy N v := by
  have ht := sum_range_sub (fun i => v i ^ 2) N
  rw [sum_sub_distrib, a, b] at ht
  exact sub_eq_zero.mp (ht.trans (sub_self _))

theorem distance {N : ℕ} {v : ℕ → ℝ} (a : v 0 = 0) (b : v N = 0) :
    ∑ i ∈ range N, (v (i+1) + v i) ^ 2 = 4*energy N v - grad N v := by
  rw [eq_sub_iff_add_eq, grad, ← sum_add_distrib]
  calc
    _ = ∑ i ∈ range N, (2*v (i+1)^2 + 2*v i^2) := by
      apply sum_congr rfl
      intro i _
      ring
    _ = _ := by
      rw [sum_add_distrib, ← mul_sum, ← mul_sum, shifted a b]
      unfold energy
      ring

theorem movement {N : ℕ} {v : ℕ → ℝ} (a : v 0 = 0) (b : v N = 0) :
    energy N (move v) = energy N v - (2/9)*grad N v := by
  rw [eq_sub_iff_add_eq, grad, mul_sum, energy, ← sum_add_distrib]
  calc
    _ = ∑ i ∈ range N, ((2/3)*v (i+1)^2 + (1/3)*v i^2) := by
      apply sum_congr rfl
      intro i _
      unfold move
      ring
    _ = _ := by
      rw [sum_add_distrib, ← mul_sum, ← mul_sum, shifted a b]
      unfold energy
      ring

theorem pointwise {N : ℕ} {v : ℕ → ℝ} (a : v 0 = 0) (b : v N = 0)
    (j : ℕ) (hj : j ≤ N) :
    v j ^ 4 ≤ grad N v * (energy N v - grad N v / 4) := by
  let u (i : ℕ) := v (i+1)^2 - v i^2
  have ht (k : ℕ) : ∑ i ∈ range k, u i = v k^2 := by
    unfold u
    rw [sum_range_sub (fun i => v i ^ 2), a]
    ring
  have h1 : 2 * v j ^ 2 ≤ ∑ i ∈ range N, |u i| := by
    have ha := abs_sum_le_sum_abs u (range j)
    have hb := abs_sum_le_sum_abs u (Ico j N)
    rw [ht, abs_of_nonneg (sq_nonneg _)] at ha
    rw [sum_Ico_eq_sub u hj, ht, ht, b, zero_pow (by decide : 2 ≠ 0),
      zero_sub, abs_neg, abs_of_nonneg (sq_nonneg _)] at hb
    rw [← sum_range_add_sum_Ico (fun i => |u i|) hj]
    linarith
  have hu (i : ℕ) :
      |u i| = |v (i+1) - v i| * |v (i+1) + v i| := by
    rw [← abs_mul]
    unfold u
    congr 1
    ring
  have h2 := sum_mul_sq_le_sq_mul_sq (range N)
    (fun i => |v (i+1) - v i|) (fun i => |v (i+1) + v i|)
  simp only [sq_abs, ← hu] at h2
  rw [distance a b] at h2
  have h3 := (pow_le_pow_left₀ (by positivity) h1 2).trans h2
  unfold grad at *
  linarith

theorem heatSix {N : ℕ} {v : ℕ → ℝ} (a : v 0 = 0) (b : v N = 0) :
    sixth N v ≤ energy N v * (grad N v * (energy N v - grad N v / 4)) := by
  unfold sixth
  conv_rhs => lhs; unfold energy
  rw [sum_mul]
  apply sum_le_sum
  intro i hi
  have h := pointwise a b i (le_of_lt (mem_range.mp hi))
  convert mul_le_mul_of_nonneg_left h (sq_nonneg (v i)) using 1
  ring

theorem decrease {E D R S : ℝ} (he : 0 ≤ E) (hd : 0 ≤ D) (hde : D ≤ 4*E)
    (her : E ≤ R) (hs : 0 ≤ S) (h : S ≤ R - (2/9)*D) :
    E * (D * (E-D/4)) ≤ (3/2)*(R^3-S^3) := by
  have hr : 0 ≤ R := le_trans he her
  calc
    _ ≤ R * (D * (R-D/4)) := by
      apply mul_le_mul her _ (mul_nonneg hd (by linarith)) hr
      exact mul_le_mul_of_nonneg_left (by linarith) hd
    _ ≤ (3/2)*(R^3-(R-(2/9)*D)^3) := by
      linarith [show 0 ≤ D^2*R by positivity, show 0 ≤ D^3 by positivity]
    _ ≤ _ := by linarith [pow_le_pow_left₀ hs h 3]

theorem pay {N : ℕ} {v w : ℕ → ℝ} {B C I : ℝ}
    (a : v 0 = 0) (b : v N = 0) (hb : 0 ≤ B) (hc : 0 ≤ C)
    (hcost : I + C ≤ B) (hstep : energy N w ≤ energy N (move v) + I) :
    sixth N v ≤ (3/2)*((energy N v+B)^3-(energy N w+C)^3) := by
  have ev : 0 ≤ energy N v := by unfold energy; positivity
  have ew : 0 ≤ energy N w := by unfold energy; positivity
  have dg : 0 ≤ grad N v := by unfold grad; positivity
  have dd : grad N v ≤ 4*energy N v := by
    apply sub_nonneg.mp
    rw [← distance a b]
    positivity
  rw [movement a b] at hstep
  exact (heatSix a b).trans (decrease ev dg dd (by linarith) (by linarith)
    (by linarith))

/-- All prefixes starting at any chosen cutoff, with the initial row counted. -/
theorem tail {N L : ℕ} (v : ℕ → ℕ → ℝ) (B I : ℕ → ℝ)
    (zero : ∀ t < L, v t 0 = 0) (right : ∀ t < L, v t N = 0)
    (budget : ∀ t ≤ L, 0 ≤ B t)
    (cost : ∀ t < L, I t + B (t+1) ≤ B t)
    (step : ∀ t < L, energy N (v (t+1)) ≤ energy N (move (v t)) + I t) :
    ∑ t ∈ range L, sixth N (v t) ≤ (3/2)*(energy N (v 0)+B 0)^3 := by
  calc
    _ ≤ ∑ t ∈ range L, (3/2)*((energy N (v t)+B t)^3-
                              (energy N (v (t+1))+B (t+1))^3) := by
      apply sum_le_sum
      intro t ht
      have hh := mem_range.mp ht
      exact pay (zero t hh) (right t hh) (budget t (by omega))
        (budget (t+1) (by omega)) (cost t hh) (step t hh)
    _ ≤ _ := by
      rw [← mul_sum, sum_range_sub' (fun t => (energy N (v t)+B t)^3)]
      have hL := budget L le_rfl
      have hE : 0 ≤ energy N (v L) := by unfold energy; positivity
      linarith [show 0 ≤ (energy N (v L)+B L)^3 by positivity]

#print axioms movement
#print axioms heatSix
#print axioms tail

end
end Collatz.Heat
