import Late
import Mathlib.Data.Int.ModEq

/-! Deterministic part of CLUSTERS.md. We do not use any asymptotic or
probability hypotheses here. The floor is on multiplicative slopes. -/
namespace OrdinaryDescent.Cluster
open OrdinaryDescent.Late

def Above (w : List Bool) (h : ℚ) : Prop :=
  ∀ u v, w = u ++ v → 1 ≤ h * slope u

theorem nonneg (w : List Bool) : 0 ≤ excess w := by
  induction w with
  | nil => exact le_rfl
  | cons a w ih =>
    cases a <;> simp only [excess,dig,mul] <;> positivity

theorem paid {w : List Bool} {h : ℚ} (p : Above w h) :
    3 * excess w ≤ h * w.length := by
  induction w generalizing h with
  | nil => simp [excess]
  | cons a w ih =>
    have hh := p [] (a::w) rfl
    simp only [slope,mul_one] at hh
    have hp : Above w (h * (mul a/2)) := by
      intro u v eq
      simpa only [slope,mul_assoc] using p (a::u) v (by rw [eq]; rfl)
    specialize ih hp
    cases a <;> simp only [excess,dig,mul,List.length_cons,Nat.cast_add,
      Nat.cast_one] at ih ⊢ <;> linarith

/-- If both multiplicative paths stay above one and the words merge
at equal count, their initial distance is at most one third of the horizon. -/
theorem small_shift {w v : List Bool} {x d : ℚ}
    (p : Above w 1) (q : Above v 1)
    (len : w.length = v.length) (scale : slope w = slope v)
    (merge : applyWord w x = applyWord v (x+d)) :
    3 * |d| ≤ (w.length : ℚ) := by
  have he : d = 1 * excess w - excess v :=
    close (x := x) (A := 1) (by simpa using scale) (by simpa using merge)
  have h₁ := paid p
  have h₂ := paid q
  rw [← len] at h₂
  rcases le_total 0 d with hd|hd
  · rw [abs_of_nonneg hd]
    linarith [nonneg v]
  · rw [abs_of_nonpos hd]
    linarith [nonneg w]

theorem clear (w : List Bool) :
    ∃ a : ℕ, (2:ℚ)^w.length * slope w = 3^a := by
  induction w with
  | nil => exact ⟨0,by simp [slope]⟩
  | cons a w ih =>
    obtain ⟨n,hn⟩ := ih
    cases a
    · refine ⟨n,?_⟩
      rw [slope,List.length_cons,pow_succ,← hn,mul]
      ring
    · refine ⟨n+1,?_⟩
      rw [slope,List.length_cons,pow_succ,pow_succ,← hn,mul]
      ring

/-- If an integer difference follows one common word to another
integer difference, its binary valuation pays for every letter. -/
theorem hold (w : List Bool) (x : ℚ) {d f : ℤ}
    (step : applyWord w (x+d) - applyWord w x = f) :
    2^w.length ∣ d.natAbs := by
  obtain ⟨n,hn⟩ := clear w
  rw [formula,formula] at step
  have eq : (3:ℚ)^n*d = 2^w.length*f := by
    rw [← hn,← step]
    ring
  have hi : (3:ℤ)^n*d = 2^w.length*f := by exact_mod_cast eq
  have hv : (2:ℤ)^w.length ∣ 3^n*d := ⟨f,hi⟩
  have ha := Int.natAbs_dvd_natAbs.mpr hv
  rw [Int.natAbs_mul,Int.natAbs_pow,Int.natAbs_pow] at ha
  exact ((show Nat.Coprime 2 3 by decide).pow w.length n).dvd_of_dvd_mul_left ha

theorem hold_cost (w : List Bool) (x : ℚ) {d f : ℤ} (ne : d ≠ 0)
    (step : applyWord w (x+d) - applyWord w x = f) :
    2^w.length ≤ d.natAbs := by
  exact Nat.le_of_dvd (Nat.pos_of_ne_zero (mt Int.natAbs_eq_zero.mp ne))
    (hold w x step)

#print axioms small_shift
#print axioms hold_cost
end OrdinaryDescent.Cluster
