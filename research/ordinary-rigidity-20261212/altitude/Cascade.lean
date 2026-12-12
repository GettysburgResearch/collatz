import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum

/-!
The shift estimate and the growing number of changes of scale in CASCADE.md.
All dates have the same horizon. No differentiability of the orbit is used.
-/

open Finset
open scoped ComplexConjugate
namespace Altitude

private theorem norm_sum_squared {P : ℕ} (u : Fin P → ℂ) :
    ‖∑ i, u i‖ ^ 2 ≤ (P : ℝ) * ∑ i, ‖u i‖ ^ 2 := by
  have hp : (∑ i, ‖u i‖) ^ 2 ≤ (P : ℝ) * ∑ i, ‖u i‖ ^ 2 := by
    have hh : 2 * (∑ i, ‖u i‖) ^ 2 ≤
        ∑ i : Fin P, ∑ j : Fin P, (‖u i‖ ^ 2 + ‖u j‖ ^ 2) := by
      rw [sq, sum_mul, mul_sum] -- expand both indices
      apply sum_le_sum
      intro i _
      simp only [mul_sum]
      apply sum_le_sum
      intro j _
      nlinarith [sq_nonneg (‖u i‖ - ‖u j‖)]
    simp only [sum_add_distrib, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul,
      ← mul_sum] at hh
    linarith
  exact le_trans (pow_le_pow_left₀ (norm_nonneg _) (norm_sum_le _ _) 2) hp

private theorem expand {P J : ℕ} (f : Fin P → Fin J → ℂ) :
    (∑ i, ‖∑ r, f i r‖^2) =
      ∑ r, ∑ s, ∑ i, (f i r * conj (f i s)).re := by
  have row (i : Fin P) : ‖∑ r, f i r‖^2 =
      ∑ r, ∑ s, (f i r * conj (f i s)).re := by
    have z := congrArg Complex.re (Complex.mul_conj (∑ r, f i r))
    rw [Complex.ofReal_re, Complex.normSq_eq_norm_sq] at z
    rw [← z, map_sum, sum_mul]
    simp only [mul_sum, Complex.re_sum]
  simp_rw [row]
  rw [sum_comm]
  exact sum_congr rfl (fun _ _ => sum_comm)

/-- Cauchy applied to a collection of translates of the same sum.
    The input L bounds the real *averages* of the off-diagonal products. -/
theorem shifts {P J : ℕ} (hp : P > 0) (hj : J > 0)
    (f : Fin P → Fin J → ℂ) (z : ℂ) (same : ∀ r, ∑ i, f i r = z)
    (unit : ∀ i r, ‖f i r‖ = 1) (L : ℝ) (hl : 0 ≤ L)
    (off : ∀ r s, r ≠ s → ∑ i, (f i r * conj (f i s)).re ≤ (P : ℝ) * L) :
    (‖z‖ / (P : ℝ)) ^ 2 ≤ 1 / (J : ℝ) + L := by
  have rows (r : Fin J) :
      ∑ s, ∑ i, (f i r * conj (f i s)).re ≤ (J:ℝ) * (P * L) + P := by
    calc
      _ ≤ ∑ s : Fin J, ((P:ℝ) * L + if s = r then (P:ℝ) else 0) := by
        apply sum_le_sum
        intro s _
        by_cases h : s = r
        · subst s
          simp only [Complex.mul_conj, Complex.ofReal_re, Complex.normSq_eq_norm_sq, unit,
            one_pow, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul, mul_one, ite_true]
          exact le_add_of_nonneg_left (by positivity)
        · simpa only [ite_eq_right h, add_zero] using off r s (Ne.symm h)
      _ = _ := by simp [sum_add_distrib]
  have h := norm_sum_squared (fun i => ∑ r, f i r)
  rw [expand, sum_comm] at h
  simp only [same, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul, norm_mul,
      Complex.norm_natCast] at h
  have h₁ := h.trans (mul_le_mul_of_nonneg_left
    (sum_le_card_nsmul univ _ _ (fun r _ => rows r)) (by positivity))
  simp only [card_univ, Fintype.card_fin, nsmul_eq_mul] at h₁
  have h₂ : 0 < (P:ℝ) := by positivity
  have h₃ : 0 < (J:ℝ) := by positivity
  field_simp
  apply le_of_mul_le_mul_left _ h₃
  nlinarith only [h₁]

#print axioms shifts

/-- A low-frequency test is recorded by its depth j and by
    W = 1 - log₂(amplitude). The argument is deterministic. -/
def Moves (R : ℝ → ℝ → Prop) (D T U : ℝ) : Prop :=
  ∀ j W, R j W → j < T → D * W ≤ j →
    ∃ j' W', R j' W' ∧ 2*j - D*W ≤ j' ∧ j' ≤ U ∧ W' ≤ 2*W

/-- A bad initial relation would have to reach the middle band with
    an amplitude violating the given band estimate. -/
theorem barrier {R : ℝ → ℝ → Prop} {D T U : ℝ} {L : ℕ}
    (hd : 1 ≤ D) (hl : 1 ≤ (L : ℝ)) (long : T ≤ (2:ℝ)^L)
    (move : Moves R D T U)
    (band : ∀ j W, R j W → T ≤ j → j ≤ U → j < D * L * W)
    (j₀ W₀ : ℝ) (hr : R j₀ W₀) (low : j₀ < T) (hw : 1 ≤ W₀) :
    j₀ < 2 * D * L * W₀ := by
  by_contra! start
  have dd : 0 < D := by linarith
  have ww : 0 < W₀ := by linarith
  have ll : 0 < (L:ℝ) := by linarith
  have paths (r : ℕ) (h : r ≤ L) :
      ∃ j W, R j W ∧ j < T ∧ W ≤ (2:ℝ)^r * W₀ ∧
        (2:ℝ)^r * D * (2 * L - r) * W₀ ≤ j := by
    induction r with
    | zero =>
      refine ⟨j₀,W₀,hr,low,by simp,?_⟩
      push_cast
      linarith
    | succ r ih =>
      obtain ⟨j,W,hR,lo,w,b⟩ := ih (by omega)
      have hrL : (r:ℝ)+1 ≤ (L:ℝ) := by exact_mod_cast h
      have dw : D * W ≤ j := by
        have m := mul_le_mul_of_nonneg_left w dd.le
        have m' : 0 ≤ (2:ℝ)^r * D * W₀ * ((2 * L - r)-1) :=
          mul_nonneg (by positivity) (by linarith)
        linarith
      obtain ⟨j',W',r',b',hi',w'⟩ := move j W hR lo dw
      have wnext : W' ≤ (2:ℝ)^(r+1) * W₀ := by
        rw [pow_succ]
        linarith
      have bnext : (2:ℝ)^(r+1) * D * (2 * L - (↑r+1)) * W₀ ≤ j' := by
        rw [pow_succ]
        have m := mul_le_mul_of_nonneg_left w dd.le
        have p : 0 ≤ (2:ℝ)^r * D * W₀ := by positivity
        linarith
      have lo' : j' < T := by
        by_contra! cross
        have x := band j' W' r' cross hi'
        have y := mul_le_mul_of_nonneg_left wnext (by positivity : 0 ≤ D * (L:ℝ))
        have z : 0 ≤ (2:ℝ)^(r+1) * D * W₀ * ((L:ℝ)-(r+1)) :=
          mul_nonneg (by positivity) (by linarith)
        linarith
      exact ⟨j',W',r',lo',wnext,by push_cast; exact bnext⟩
  obtain ⟨j,_,_,lo,_,b⟩ := paths L le_rfl
  rw [show 2*(L:ℝ)-L=(L:ℝ) by ring] at b
  have h1 := le_mul_of_one_le_right (by positivity : (0:ℝ) ≤ 2^L) hd
  have h2 := le_mul_of_one_le_right (by positivity : (0:ℝ) ≤ 2^L*D) hl
  have h3 := le_mul_of_one_le_right (by positivity : (0:ℝ) ≤ 2^L*D*L) hw
  linarith

#print axioms barrier

/-- The parameter here is measured in radians. -/
noncomputable def wave (a : ℝ) : ℂ := Complex.exp ((a:ℂ) * Complex.I)

theorem wave_norm (a : ℝ) : ‖wave a‖ = 1 :=
  Complex.norm_exp_ofReal_mul_I _

theorem wave_sub (a b : ℝ) : wave a * conj (wave b) = wave (a-b) := by
  unfold wave
  rw [← Complex.exp_conj, map_mul, Complex.conj_ofReal, Complex.conj_I,
      ← Complex.exp_add, Complex.ofReal_sub]
  congr 1
  ring

theorem wave_close (a b : ℝ) : ‖wave a - wave b‖ ≤ 2 * |a - b| := by
  by_cases h : |a-b| ≤ 1
  · have ht : ‖(((a-b:ℝ):ℂ) * Complex.I)‖ = |a-b| := by rw [norm_mul, Complex.norm_I, mul_one, Complex.norm_real, Real.norm_eq_abs]
    have hx := Complex.norm_exp_sub_one_le (show ‖(((a-b:ℝ):ℂ) * Complex.I)‖ ≤ 1 by
      rw [ht]; exact h)
    rw [ht] at hx
    have hz : wave a - wave b = (wave (a-b) - 1) * wave b := by
      rw [sub_mul, one_mul]
      unfold wave
      rw [← Complex.exp_add, Complex.ofReal_sub]
      congr 2
      ring
    rw [hz, norm_mul, wave_norm, mul_one]
    exact hx
  · have hs := norm_sub_le (wave a) (wave b)
    rw [wave_norm,wave_norm] at hs
    linarith

noncomputable def amplitude {P : ℕ} (Y : Fin P → ℝ) (t : ℝ) :=
  ‖∑ i, wave (t * Y i)‖ / P

/-- The finite gain for approximately linear shifts, allowing entirely
    uncontrolled rows by charging them an error of one. -/
theorem phase_shifts {P J : ℕ} (hp : P > 0) (hj : J > 0)
    (σ : Fin J → Equiv.Perm (Fin P)) (Y E : Fin P → ℝ) (r : Fin J → ℝ)
    (t L : ℝ) (hl : 0 ≤ L)
    (err : ∀ i j, min 1 |t*(Y (σ j i) - r j * Y i)| ≤ E i)
    (off : ∀ j k, j ≠ k → amplitude Y (t * (r j - r k)) ≤ L) :
    amplitude Y t ^ 2 ≤ 1 / (J:ℝ) + (L + 4 * (∑ i, E i) / P) := by
  let f := fun (i : Fin P) (j : Fin J) => wave (t * Y (σ j i))
  have pp : 0 < (P:ℝ) := by positivity
  have he (i : Fin P) : 0 ≤ E i :=
    le_trans (le_min zero_le_one (abs_nonneg _)) (err i ⟨0,hj⟩)
  have hsum : 0 ≤ ∑ i, E i := sum_nonneg (fun i _ => he i)
  have same (j : Fin J) : ∑ i, f i j = ∑ i, wave (t * Y i) :=
    Equiv.sum_comp (σ j) (fun i => wave (t * Y i))
  apply shifts hp hj f _ same (fun _ _ => wave_norm _) _ (by positivity)
  intro j k ne
  let g := fun i => wave (t * (r j - r k) * Y i)
  have each (i : Fin P) :
      (f i j * conj (f i k)).re ≤ (g i).re + 4 * E i := by
    let z := f i j * conj (f i k)
    have close : ‖z - g i‖ ≤ 4 * E i := by
      by_cases h : 1 ≤ E i
      · have tr := norm_sub_le z (g i)
        simp only [z, f, g, norm_mul, Complex.norm_conj, wave_norm] at tr
        unfold z g f
        linarith
      · have hj' := err i j
        have hk' := err i k
        rw [min_le_iff] at hj' hk'
        have bd := abs_sub_le (t*(Y (σ j i) - r j * Y i)) 0 (t*(Y (σ k i) - r k * Y i))
        rw [sub_zero, zero_sub, abs_neg] at bd
        unfold z f g
        rw [wave_sub]
        refine le_trans (wave_close ..) ?_
        have eq : t * Y (σ j i) - t * Y (σ k i) - t * (r j - r k) * Y i =
            t*(Y (σ j i) - r j * Y i) - t*(Y (σ k i) - r k * Y i) := by ring
        rw [eq]
        linarith [hj'.resolve_left h, hk'.resolve_left h]
    have zre := (abs_le.mp (Complex.abs_re_le_norm (z - g i))).2.trans close
    rw [Complex.sub_re] at zre
    exact sub_le_iff_le_add'.mp zre
  have ho : ‖∑ i, g i‖ ≤ L * P := (div_le_iff₀ pp).mp (off j k ne)
  have hu := (abs_le.mp (Complex.abs_re_le_norm (∑ i, g i))).2.trans ho
  rw [Complex.re_sum] at hu
  have hi := sum_le_sum (s := univ) (fun i _ => each i)
  rw [sum_add_distrib, ← mul_sum] at hi
  rw [mul_add, mul_div_cancel₀ _ (ne_of_gt pp), mul_comm (P:ℝ)]
  linarith

#print axioms phase_shifts
end Altitude
