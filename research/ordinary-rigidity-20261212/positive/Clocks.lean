import Deadline

/-!
# Variable bias schedules and uniform time bounds

A small positive multiple of the schedule gives bounded pressure
if and only if the corresponding capped time estimate holds. No
regularity of the schedule beyond being between zero and one.
-/
noncomputable section
namespace Deadline
open OneDate OrdinaryWindow Real

def Budget (b : ℕ → ℝ) : Prop :=
  ∃ C : ℝ, 0 < C ∧ ∀ n x : ℕ, 0 < x → ∀ t, capped x n t →
    b n * t ≤ C * (1 + log x)

def Control (b : ℕ → ℝ) : Prop :=
  ∃ a M : ℝ, 0 < a ∧ ∀ n : ℕ, Z (a * b n) n ≤ M

theorem control_of_budget (b : ℕ → ℝ) (hb : ∀ n, b n ∈ Set.Icc (0:ℝ) 1)
    (h : Budget b) : Control b := by
  obtain ⟨C,hC,h⟩ := h
  refine ⟨C⁻¹, 2 * exp (1+C⁻¹), by positivity, fun n => ?_⟩
  have hn := hb n
  refine (finite_upper _ (mul_nonneg (by positivity) hn.1) 1 n ?_).trans ?_
  · intro x hx _ t ht
    rw [mul_assoc,inv_mul_le_iff₀ hC]
    exact h n x hx t ht
  gcongr
  exact (mul_le_of_le_one_right (by positivity) hn.2)

theorem budget_of_control (b : ℕ → ℝ) (hb : ∀ n, b n ∈ Set.Icc (0:ℝ) 1)
    (h : Control b) : Budget b := by
  obtain ⟨a,M,ha,h⟩ := h
  have hl : 0 < log 2 := log_pos (by norm_num)
  let K := 7 * |log M| + 7*a + 21 + 8*a/log 2
  have hk : 0 < K := by unfold K; positivity
  refine ⟨K/a + 1/log 2, by positivity, fun n x hp t ht => ?_⟩
  have lx := log_nonneg (by exact_mod_cast hp : (1:ℝ) ≤ x)
  have hs := (hb n).2
  have hn := (hb n).1
  by_cases hx : x ≤ 2^n
  · have hZ : 0 < Z (a*b n) n :=
      lt_of_lt_of_le (by unfold kernel; positivity) (term_le _ _ x hp hx)
    have lM := (log_le_log hZ (h n)).trans (le_abs_self _)
    have hv := finite_lower (a*b n) (by positivity) n x t hp hx ht
    have h1 : a*b n ≤ a := mul_le_of_le_one_right ha.le hs
    have h2 : 8*(a*b n)/log 2 ≤ 8*a/log 2 := by gcongr
    have h3 : 7*log (Z (a*b n) n) + 7*(a*b n) ≤ K := by
      unfold K
      linarith [show 0 ≤ 8*a/log 2 by positivity]
    have h4 : 21 + 8*(a*b n)/log 2 ≤ K := by unfold K; linarith [abs_nonneg (log M)]
    refine le_trans (b := K/a*(1+log x)) ?_
      (mul_le_mul_of_nonneg_right (le_add_of_nonneg_right (by positivity)) (by positivity))
    rw [div_mul_eq_mul_div, le_div_iff₀ ha]
    linarith [mul_le_mul_of_nonneg_right h4 lx]
  · have hr : (2:ℝ)^n ≤ x := by exact_mod_cast (le_of_not_ge hx)
    have hh := log_le_log (by positivity) hr
    rw [log_pow] at hh
    calc
      _ ≤ (t:ℝ) := mul_le_of_le_one_left (by positivity) hs
      _ ≤ (n:ℝ) := by exact_mod_cast ht.1
      _ ≤ 1/log 2 * (1 + log x) := by
        rw [div_mul_eq_mul_div, le_div_iff₀ hl]
        linarith
      _ ≤ _ := mul_le_mul_of_nonneg_right (le_add_of_nonneg_left (by positivity))
        (by positivity)

theorem schedules (b : ℕ → ℝ) (hb : ∀ n, b n ∈ Set.Icc (0:ℝ) 1) :
    Control b ↔ Budget b := ⟨budget_of_control b hb,control_of_budget b hb⟩

theorem universal (b : ℕ → ℝ) (hb : ∀ n, b n ∈ Set.Icc (0:ℝ) 1)
    (hu : ∀ A : ℝ, ∃ n : ℕ, A < b n * n) (h : Control b) :
    ∀ x : ℕ, 0 < x → ∃ n : ℕ, run n x = 1 := by
  obtain ⟨C,_,h⟩ := budget_of_control b hb h
  intro x hp
  obtain ⟨n,hn⟩ := hu (C * (1+log x))
  by_contra! e
  exact not_lt_of_ge (h n x hp n ⟨le_rfl,fun i _ => e i, Or.inl rfl⟩) hn

end Deadline
#print axioms Deadline.schedules
#print axioms Deadline.universal
