import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith

/- A finite version of the signed crossing estimate in bit/README.md.
The weight assigned to a level may increase over time and must
decrease in the level. At arguments h > t we can freeze the time
at h because no walk starting at zero can be there yet. -/

open Finset
namespace ParityCrossing

def signedStep (r : ℕ → ℕ) (g : ℕ → ℕ → ℝ) (t : ℕ) : ℝ :=
  if r (t+1) = r t + 1 then g t (r t) else -g t (r t)

theorem finite_bound (n : ℕ) (r : ℕ → ℕ) (g : ℕ → ℕ → ℝ)
    (start : r 0 = 0)
    (steps : ∀ t < n, r (t+1) = r t + 1 ∨ r t = r (t+1) + 1)
    (time : ∀ h t, g t h ≤ g (t+1) h)
    (height : ∀ t h, g t (h+1) ≤ g t h) :
    (∑ h ∈ range n, g 0 h) - (∑ h ∈ Ico (r n) n, g n h)
       ≤ ∑ t ∈ range n, signedStep r g t := by
  have level : ∀ t ≤ n, r t ≤ t := by
    intro t
    induction t with
    | zero => simp [start]
    | succ t ih =>
      intro ht
      have := ih (by omega)
      rcases steps t ht with hup | hdown <;> omega
  let V (t : ℕ) : ℝ := ∑ h ∈ Ico (r t) n, g t h
  have first : V 0 = ∑ h ∈ range n, g 0 h := by
    unfold V
    rw [start, Nat.Ico_zero_eq_range]
  rw [← first]
  change V 0 - V n ≤ _
  rw [← sum_range_sub' V n]
  apply sum_le_sum
  intro t ht
  have ht' := mem_range.mp ht
  have hr : r t < n := lt_of_le_of_lt (level t ht'.le) ht'
  have hnext : (∑ h ∈ Ico (r (t+1)) n, g t h) ≤ V (t+1) :=
    sum_le_sum (fun h _ => time h t)
  suffices localStep : V t - (∑ h ∈ Ico (r (t+1)) n, g t h)
               ≤ signedStep r g t from
    le_trans (sub_le_sub_left hnext _) localStep
  unfold V signedStep
  rcases steps t ht' with up | down
  · rw [ite_eq_left up, sum_eq_sum_Ico_succ_bot hr, up]
    exact le_of_eq (add_sub_cancel_right _ _)
  · have notUp : r (t+1) ≠ r t + 1 := by omega
    have hlt : r (t+1) < n := by omega
    rw [ite_eq_right notUp, sum_eq_sum_Ico_succ_bot hlt, ← down]
    have aux : g t (r t) ≤ g t (r (t+1)) := by
      rw [down]
      exact height _ _
    linarith

noncomputable def gate (a v b : ℝ) (w : ℕ → ℝ) (t h : ℕ) : ℝ :=
  if a*h - v*(max t h : ℕ) ≤ b then w h else 0

theorem threshold (n : ℕ) (r : ℕ → ℕ) (w : ℕ → ℝ) (a v b : ℝ)
    (start : r 0 = 0)
    (steps : ∀ t < n, r (t+1) = r t + 1 ∨ r t = r (t+1) + 1)
    (nn : ∀ h, 0 ≤ w h) (decr : ∀ h, w (h+1) ≤ w h)
    (hv : 0 ≤ v) (ha : v ≤ a) :
    (∑ h ∈ range n, (if (a-v)*h ≤ b then w h else 0)) -
    (∑ h ∈ Ico (r n) n, w h)
       ≤ ∑ t ∈ range n, signedStep r (gate a v b w) t := by
  have first : (fun h : ℕ => if (a-v)*h ≤ b then w h else 0)
        = gate a v b w 0 := by
    funext h
    simp only [gate, Nat.zero_le, max_eq_right, sub_mul]
  have end_bound : (∑ h ∈ Ico (r n) n, gate a v b w n h)
        ≤ ∑ h ∈ Ico (r n) n, w h := by
    apply sum_le_sum
    intro h _
    unfold gate
    split
    · exact le_rfl
    · exact nn h
  rw [first]
  refine le_trans (sub_le_sub_left end_bound _) (finite_bound n r _ start steps ?_ ?_)
  · intro h t
    have h1 : (max t h : ℕ) ≤ max (t+1) h := by omega
    have h2 : ((max t h : ℕ) : ℝ) ≤ ↑(max (t+1) h) := by exact_mod_cast h1
    have h3 := mul_le_mul_of_nonneg_left h2 hv
    unfold gate
    split <;> split <;> first | exact le_rfl | exact nn h | linarith
  · intro t h
    have h1 : (max t (h+1) : ℕ) ≤ max t h + 1 := by omega
    have h2 : ((max t (h+1) : ℕ) : ℝ) ≤ ↑(max t h) + (1 : ℝ) := by exact_mod_cast h1
    have h3 := mul_le_mul_of_nonneg_left h2 hv
    rw [mul_add, mul_one] at h3
    unfold gate
    simp only [Nat.cast_add, Nat.cast_one, mul_add, mul_one]
    split <;> split <;> first | exact decr h | exact le_rfl | exact nn h | linarith

#print axioms finite_bound
#print axioms threshold
end ParityCrossing
