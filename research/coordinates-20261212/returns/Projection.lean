import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
Finite projection estimate for PROJECTION.md. The cap on each fiber is supplied
by injectivity of a projected symbolic difference, proved in the note.
-/

open Finset
namespace ReturnProjection

variable {I A B C : Type*} [Fintype I] [Fintype A] [Fintype B] [Fintype C]

def Cap [DecidableEq A] [DecidableEq C] (l : I → A) (c : I → C)
    (a : A → ℝ) (d : C → ℝ) : Prop :=
  ∀ p : A × C, ((univ.filter fun i => (l i, c i) = p).card : ℝ) ≤ a p.1 * d p.2

private theorem fiber [DecidableEq A] [DecidableEq C]
    (l : I → A) (c : I → C) (a : A → ℝ) (d : C → ℝ)
    (f : A → ℝ) (w : C → ℝ)
    (hf : ∀ j, 0 ≤ f j) (hw : ∀ k, 0 ≤ w k)
    (h : Cap l c a d) :
    ∑ i, f (l i) * w (c i) ≤ (∑ j, a j * f j) * (∑ k, d k * w k) := by
  rw [← sum_fiberwise univ (fun i => (l i, c i))]
  calc
    _ ≤ ∑ p : A × C, a p.1 * d p.2 * (f p.1 * w p.2) := by
      apply sum_le_sum
      intro p _
      calc
        _ = ∑ _i ∈ univ.filter (fun i => (l i, c i) = p), f p.1 * w p.2 := by
          apply sum_congr rfl
          intro i hi
          rw [← (mem_filter.mp hi).2]
        _ ≤ _ := by
          rw [sum_const, nsmul_eq_mul]
          exact mul_le_mul_of_nonneg_right (h p) (mul_nonneg (hf _) (hw _))
    _ = _ := by
      rw [Fintype.sum_prod_type, sum_mul]
      apply sum_congr rfl
      intro j _
      rw [mul_sum]
      exact sum_congr rfl (fun _ _ => by ring)

private theorem weighted (u v w : I → ℝ) (hw : ∀ i, 0 ≤ w i) :
    (∑ i, u i * w i * v i)^2 ≤
      (∑ i, u i ^ 2 * w i) * (∑ i, v i ^ 2 * w i) := by
  have h := sum_mul_sq_le_sq_mul_sq univ (fun i => u i * √(w i)) (fun i => v i * √(w i))
  have h1 (i : I) : u i * √(w i) * (v i * √(w i)) = u i * w i * v i := by
    calc
      _ = u i * (√(w i))^2 * v i := by ring
      _ = _ := by rw [Real.sq_sqrt (hw _)]
  simpa only [h1, mul_pow, Real.sq_sqrt (hw _)] using h

private theorem side [DecidableEq A] [DecidableEq C]
    (l : I → A) (c : I → C) (a : A → ℝ) (d : C → ℝ)
    (f : A → ℝ) (w : C → ℝ) (ha : ∀ j, 0 < a j)
    (hd : ∀ k, 0 < d k) (hw : ∀ k, 0 ≤ w k) (h : Cap l c a d) :
    ∑ i, (f (l i) / a (l i))^2 * (w (c i) / d (c i))
      ≤ (∑ j, (f j)^2 / a j) * (∑ k, w k) := by
  have hu := fiber l c a d (fun j => (f j / a j)^2) (fun k => w k / d k)
    (fun _ => sq_nonneg _) (fun _ => div_nonneg (hw _) (hd _).le) h
  have eq (j : A) : a j * (f j / a j)^2 = (f j)^2 / a j := by
    rw [sq, ← mul_assoc, mul_div_cancel₀ _ (ha j).ne', ← mul_div_assoc, sq]
  simpa only [eq, mul_div_cancel₀ _ (hd _).ne'] using hu

/-- Squared sum of a test on three adjacent blocks, given both overlapping
projection caps. The outer blocks pay the squared test divided by their cap. -/
theorem projected [DecidableEq A] [DecidableEq B] [DecidableEq C]
    (l : I → A) (r : I → B) (c : I → C)
    (a : A → ℝ) (b : B → ℝ) (d : C → ℝ)
    (f : A → ℝ) (g : B → ℝ) (w : C → ℝ)
    (ha : ∀ j, 0 < a j) (hb : ∀ j, 0 < b j) (hd : ∀ k, 0 < d k)
    (hf : ∀ j, 0 ≤ f j) (hg : ∀ j, 0 ≤ g j) (hw : ∀ k, 0 ≤ w k)
    (h₁ : Cap l c a d) (h₂ : Cap r c b d)
    (K : ℝ) (hK : ∀ i, a (l i) * d (c i) * b (r i) ≤ K) :
    (∑ i, f (l i) * w (c i) * g (r i))^2 ≤
      K^2 * ((∑ k, w k)^2 * (∑ j, (f j)^2 / a j) * (∑ j, (g j)^2 / b j)) := by
  let u (i : I) := f (l i) / a (l i)
  let v (i : I) := g (r i) / b (r i)
  let z (i : I) := w (c i) / d (c i)
  have hz (i : I) : 0 ≤ z i := div_nonneg (hw _) (hd _).le
  have h₃ : (∑ i, f (l i) * w (c i) * g (r i)) ≤ K * ∑ i, u i * z i * v i := by
    rw [mul_sum]
    apply sum_le_sum
    intro i _
    calc
      _ = a (l i) * d (c i) * b (r i) * (u i * z i * v i) := by
        unfold u z v
        rw [div_mul_div_comm, div_mul_div_comm, mul_div_cancel₀ _]
        exact (mul_pos (mul_pos (ha _) (hd _)) (hb _)).ne'
      _ ≤ _ := mul_le_mul_of_nonneg_right (hK _)
        (mul_nonneg (mul_nonneg (div_nonneg (hf _) (ha _).le) (hz i))
          (div_nonneg (hg _) (hb _).le))
  have h₄ := weighted u v z hz
  have hu : 0 ≤ ∑ i, u i ^ 2 * z i :=
    sum_nonneg (fun _ _ => mul_nonneg (sq_nonneg _) (hz _))
  have hv : 0 ≤ ∑ i, v i ^ 2 * z i :=
    sum_nonneg (fun _ _ => mul_nonneg (sq_nonneg _) (hz _))
  have hl := side l c a d f w ha hd hw h₁
  have hr := side r c b d g w hb hd hw h₂
  have h₅ := h₄.trans (mul_le_mul hl hr hv (hu.trans hl))
  have hs : 0 ≤ ∑ i, f (l i) * w (c i) * g (r i) :=
    sum_nonneg (fun _ _ => mul_nonneg (mul_nonneg (hf _) (hw _)) (hg _))
  apply (sq_le_sq' ((neg_nonpos.mpr (hs.trans h₃)).trans hs) h₃).trans
  rw [mul_pow]
  apply mul_le_mul_of_nonneg_left _ (sq_nonneg _)
  exact h₅.trans_eq (by ring)

/-- Exponentiating one local moment upper bound, with r = n/d, t = x/y. -/
private def entry (a k c n d x y cap : ℕ) : Prop :=
  let w := 3000 * n / d
  let A := a^(c-1)*(y+(a-1)*x)^(2*k) + (a-1)*(y-x)^(2*k)
  let B := a^(c-1)*y^(2*k)
  A^3000 * y^(2*k*w) * n^(k*w) * (d-n)^(k*(3000-w)) <
    2^cap * B^3000 * x^(2*k*w) * ((a-1)*d)^(k*w) * d^(k*(3000-w))

set_option exponentiation.threshold 100000 in
theorem moment_entries :
    entry 2 2 2 1 30 5 73 2528 ∧
    entry 3 2 2 4 15 3 14 6923 ∧
    entry 2 2 1 1 30 6 55 3313 ∧
    entry 3 2 1 4 15 11 43 7309 ∧
    entry 2 4 2 1 30 5 91 3487 ∧
    entry 3 4 2 4 15 11 59 13286 := by
  unfold entry
  decide +kernel

theorem combined :
    (2*158497-300000)*2528 + (200000-158496)*6923 < 6947 * 158496 * 3 / 10 ∧
    (2*158497-300000)*3313 + (200000-158496)*7309 < 7564 * 158496 * 3 / 10 ∧
    (2*158497-300000)*3487 + (200000-158496)*13286 < 12844 * 158496 * 3 / 10 ∧
    (2*158497-300000)*32050*100000 + (200000-158496)*16086*158497
      < 10120 * 158496 * 100000 ∧
    (2*158497-300000)*100000 + (200000-158496)*158497 < 52230 * 158496 ∧
    5223*1914 < 10000000 := by
  decide +kernel

/-- The final inequalities on limiting logarithms. -/
theorem rate (X Y U G T : ℝ)
    (hu : 0 < U) (hg : 0 ≤ G) (ht : 0 ≤ T) (htt : T ≤ G) (hy : Y ≤ 2*U-3*G)
    (h₁ : 2*U ≤ T + 6234/10000*X - 349/1000*min (Y+2*T) (X/2))
    (h₂ : 3*U ≤ G + 858/1000*X - 228/1000*min (Y+2*T) (X/2)) :
    118/100 * (U+G) < X-Y-U := by
  rcases le_total (Y+2*T) (X/2) with h|h
  · rw [min_eq_left h] at h₁ h₂
    have a : 6*U ≤ G + 17931/10000*X - 7515/10000*Y := by
      linarith
    linarith
  · rw [min_eq_right h] at h₂
    linarith

#print axioms projected
#print axioms moment_entries
#print axioms combined
#print axioms rate

end ReturnProjection
