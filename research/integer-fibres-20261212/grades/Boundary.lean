import Mathlib.Topology.Algebra.InfiniteSum.ENNReal
import Mathlib.Tactic.Linarith
import Mathlib.Basic.Real.Basic

/-! Last date at or above a moving boundary, with the infinite nonnegative
mass split by the date and by the ordinary state there. Date zero here
denotes date t in FRONT. The acquisition maps from an earlier row may
already contain an arbitrary prefix. -/
namespace Collatz.Boundary

theorem last (s : ℕ → ℝ) (drop : ∀ n, s (n+1) ≤ s n-1) :
    0 ≤ s 0 ↔ ∃! n, 0 ≤ s n ∧ s (n+1) < 0 := by
  have anti : StrictAnti s := strictAnti_nat_of_succ_lt (fun n => by linarith [drop n])
  constructor
  · intro hz
    have inex : ∀ n : ℕ, s n ≤ s 0 - n := by
      intro n
      induction n with
      | zero => simp
      | succ n ih =>
        rw [Nat.cast_succ]
        linarith [drop n]
    have endpt : ∃ n, s (n+1) < 0 := by
      obtain ⟨n,h⟩ := exists_nat_gt (s 0)
      exact ⟨n,by linarith [drop n, inex n]⟩
    let n := Nat.find endpt
    have hn : s (n+1) < 0 := Nat.find_spec endpt
    have hn' : 0 ≤ s n := by
      by_cases he : n = 0
      · rwa [he]
      have h := Nat.find_min endpt (show n-1 < Nat.find endpt from
        show n-1 < n by omega)
      rw [Nat.sub_add_cancel (show 1 ≤ n by omega)] at h
      exact le_of_not_gt h
    refine ⟨n, ⟨hn',hn⟩, ?_⟩
    rintro m ⟨hm,hm'⟩
    rcases lt_trichotomy m n with h|h|h
    · exact False.elim ((not_lt_of_ge hn')
        ((anti.antitone (show m+1 ≤ n by omega)).trans_lt hm'))
    · exact h
    · exact False.elim ((not_lt_of_ge hm)
        ((anti.antitone (show n+1 ≤ m by omega)).trans_lt hn))
  · rintro ⟨n,⟨h,_⟩,_⟩
    exact h.trans (anti.antitone (Nat.zero_le n))

open scoped ENNReal

theorem split_mass (s : ℕ → ℝ) (drop : ∀ n, s (n+1) ≤ s n-1) (w : ℝ≥0∞) :
    (if 0 ≤ s 0 then w else 0) =
    ∑' n, if 0 ≤ s n ∧ s (n+1) < 0 then w else 0 := by
  by_cases h : 0 ≤ s 0
  · obtain ⟨n,hn,honly⟩ := (last s drop).mp h
    rw [tsum_eq_single n, ite_eq_left h, ite_eq_left hn]
    intro m hm
    exact ite_eq_right (fun e => hm (honly m e))
  · rw [ite_eq_right h]
    have neg (n : ℕ) : ¬ (0 ≤ s n ∧ s (n+1) < 0) := by
      have anti : StrictAnti s := strictAnti_nat_of_succ_lt (fun j => by linarith [drop j])
      exact fun e => h (e.1.trans (anti.antitone (Nat.zero_le n)))
    simp [neg]

/-- X is the whole source row, Y the ordinary state space. Only the
score at a state and the score one step later enter the target test. -/
theorem whole_row {X Y : Type} (w : X → ℝ≥0∞) (y : ℕ → X → Y)
    (U : Y → Y) (s : ℕ → Y → ℝ)
    (hy : ∀ n x, y (n+1) x = U (y n x))
    (drop : ∀ n z, s (n+1) (U z) ≤ s n z-1) :
    (∑' x, if 0 ≤ s 0 (y 0 x) then w x else 0) =
    ∑' n, ∑' z : Y, if 0 ≤ s n z ∧ s (n+1) (U z) < 0 then
      (∑' x : (y n ⁻¹' {z}), w x) else 0 := by
  calc
    _ = ∑' x, ∑' n, if 0 ≤ s n (y n x) ∧ s (n+1) (U (y n x)) < 0
        then w x else 0 := by
      apply tsum_congr
      intro x
      have h := split_mass (fun n => s n (y n x))
        (fun n => by rw [hy]; exact drop n _) (w x)
      simpa only [hy] using h
    _ = _ := by
      rw [tsum_comm]
      apply tsum_congr
      intro n
      rw [← tsum_fiberwise _ (y n)]
      apply tsum_congr
      intro z
      by_cases h : 0 ≤ s n z ∧ s (n+1) (U z) < 0
      · rw [ite_eq_left h]
        apply tsum_congr
        intro x
        rw [show y n x.val = z from x.property, ite_eq_left h]
      · rw [ite_eq_right h]
        have he (x : y n ⁻¹' {z}) : y n x.val = z := x.property
        simp [he,h]

#print axioms whole_row
end Collatz.Boundary
