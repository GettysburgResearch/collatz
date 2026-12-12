import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp

/-!
# Weighted adjacent disagreements, dyadic siblings and births

The algebraic summability equivalence in ROTATION.md, on actual positive
integer edges. No probabilistic or infinite-orbit convergence input is used.
The value at zero is ignored. The auxiliary inequalities are stated for
any nonnegative series and a dyadic pair estimate.
-/

namespace OrdinaryDisagreement
open Finset

private theorem sum_pairs (a : ℕ → ℝ) (N : ℕ) :
    ∑ n ∈ range (2 * N), a n =
      ∑ n ∈ range N, (a (2 * n) + a (2 * n + 1)) := by
  induction N with
  | zero => simp
  | succ N h =>
    rw [Nat.mul_succ, sum_range_succ, sum_range_succ, h, sum_range_succ, add_assoc]

/-- A nonnegative series controlled by dyadic pairing and a summable
source. The additive contribution of the first pair can be arbitrary. -/
theorem summable_of_pair_bound (a b : ℕ → ℝ)
    (ha : ∀ n, 0 ≤ a n) (hb : ∀ n, 0 ≤ b n) (hs : Summable b)
    (hp : ∀ n, 0 < n → a (2 * n) + a (2 * n + 1) ≤ a n / 2 + b n) :
    Summable a := by
  apply summable_of_sum_range_le ha (c := 2 * (a 0 + a 1 + ∑' n, b n))
  intro N
  have hpair : ∀ n, a (2 * n) + a (2 * n + 1) ≤
      a n / 2 + b n + (if n = 0 then a 0 + a 1 else 0) := by
    intro n
    by_cases hz : n = 0
    · subst n
      simp only [mul_zero, zero_add, ↓reduceIte]
      linarith [ha 0, hb 0]
    · simp only [ite_eq_right hz, add_zero]
      exact hp n (Nat.pos_of_ne_zero hz)
  have hle : (∑ n ∈ range N, a n) ≤
      ∑ n ∈ range N, (a n / 2 + b n + (if n = 0 then a 0 + a 1 else 0)) := by
    calc
      _ ≤ ∑ n ∈ range (2 * N), a n :=
        sum_le_sum_of_subset_of_nonneg (range_mono (by omega)) (fun n _ _ => ha n)
      _ ≤ _ := by rw [sum_pairs]; exact sum_le_sum (fun n _ => hpair n)
  rw [sum_add_distrib, sum_add_distrib, sum_ite_eq'] at hle
  simp only [div_eq_mul_inv, ← sum_mul] at hle
  have total := hs.sum_le_tsum (range N) (fun n _ => hb n)
  split at hle <;> linarith [ha 0, ha 1]

/-- Shortcut invariance, allowing an arbitrary unused value at zero. -/
structure Invariant (f : ℕ → Bool) : Prop where
  even : ∀ n, 0 < n → f (2 * n) = f n
  odd : ∀ n, 0 < n → f (2 * n + 1) = f (3 * n + 2)

def adj (f : ℕ → Bool) (n : ℕ) : ℝ :=
  if f n = f (n + 1) then 0 else 1

def sibling (f : ℕ → Bool) (n : ℕ) : ℝ :=
  adj f (2 * n)

def birth (f : ℕ → Bool) (n : ℕ) : ℝ :=
  if f n = f (n + 1) ∧ f n ≠ f (3 * n + 2) then 1 else 0

theorem adj_nonneg (f : ℕ → Bool) (n : ℕ) : 0 ≤ adj f n := by
  unfold adj
  split <;> norm_num

theorem birth_nonneg (f : ℕ → Bool) (n : ℕ) : 0 ≤ birth f n := by
  unfold birth
  split <;> norm_num

theorem refinement {f : ℕ → Bool} (hf : Invariant f) (n : ℕ) (hn : 0 < n) :
    adj f (2 * n) + adj f (2 * n + 1) = adj f n + 2 * birth f n := by
  unfold adj birth
  rw [show 2 * n + 1 + 1 = 2 * (n + 1) by omega, hf.even n hn,
    hf.odd n hn, hf.even (n+1) (by omega)]
  cases f n <;> cases f (n+1) <;> cases f (3*n+2) <;> norm_num

noncomputable def weight (n : ℕ) : ℝ := ((n : ℝ) * Real.sqrt (Real.log (2 * n)))⁻¹

@[simp] theorem weight_zero : weight 0 = 0 := by simp [weight]

theorem weight_nonneg (n : ℕ) : 0 ≤ weight n := by unfold weight; positivity

theorem weight_antitone {n m : ℕ} (hn : 0 < n) (h : n ≤ m) :
    weight m ≤ weight n := by
  have hn' : 1 ≤ (n : ℝ) := by exact_mod_cast hn
  have hm' : (n : ℝ) ≤ (m : ℝ) := by exact_mod_cast h
  have hlog : 0 < Real.log (2 * n) := Real.log_pos (by linarith)
  exact inv_anti₀ (mul_pos (by linarith) (Real.sqrt_pos.2 hlog))
    (mul_le_mul hm' (Real.sqrt_le_sqrt
      (Real.log_le_log (by linarith) (by linarith))) (Real.sqrt_nonneg _) (by linarith))

theorem weight_half (n : ℕ) (hn : 0 < n) : weight (2 * n) ≤ weight n / 2 := by
  have hn' : 1 ≤ (n : ℝ) := by exact_mod_cast hn
  have hlog : 0 < Real.log (2 * n) := Real.log_pos (by linarith)
  unfold weight
  push_cast
  rw [div_eq_mul_inv, ← mul_inv]
  apply inv_anti₀ (by positivity)
  rw [show (n : ℝ) * Real.sqrt (Real.log (2*n)) * 2 =
      (2 * n) * Real.sqrt (Real.log (2*n)) by ring]
  exact mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt
    (Real.log_le_log (by linarith) (by linarith))) (by positivity)

theorem weight_double (n : ℕ) : weight n ≤ 4 * weight (2 * n) := by
  by_cases hz : n = 0
  · simp [hz]
  have hn' : 1 ≤ (n : ℝ) := by exact_mod_cast Nat.pos_of_ne_zero hz
  have hlog : 0 < Real.log (2 * n) := Real.log_pos (by linarith)
  have hlog' : 0 < Real.log (2 * (2 * n : ℝ)) := Real.log_pos (by linarith)
  have h2 : Real.log 2 ≤ Real.log (2 * n) :=
    Real.log_le_log (by norm_num) (by linarith)
  have hsqrt : Real.sqrt (Real.log (2 * (2*n : ℝ))) ≤ 2 * Real.sqrt (Real.log (2*n)) := by
    rw [Real.sqrt_le_iff, Real.log_mul (x:=2) (y:=2*n) (by norm_num) (by positivity), mul_pow,
      Real.sq_sqrt (le_of_lt hlog)]
    exact ⟨by positivity, by linarith⟩
  unfold weight
  push_cast
  rw [← div_eq_mul_inv, inv_eq_one_div, div_le_div_iff₀ (by positivity) (by positivity)]
  nlinarith [mul_le_mul_of_nonneg_left hsqrt (show 0 ≤ (n : ℝ) by positivity)]

theorem adj_of_birth {f : ℕ → Bool} (hf : Invariant f)
    (h : Summable (fun n => weight n * birth f n)) :
    Summable (fun n => weight n * adj f n) := by
  apply summable_of_pair_bound _ _
    (fun n => mul_nonneg (weight_nonneg n) (adj_nonneg f n))
    (fun n => mul_nonneg (weight_nonneg n) (birth_nonneg f n)) h
  intro n hn
  calc
    _ ≤ weight (2 * n) * (adj f (2 * n) + adj f (2 * n + 1)) := by
      rw [mul_add]
      exact add_le_add le_rfl (mul_le_mul_of_nonneg_right
        (weight_antitone (by omega) (by omega)) (adj_nonneg _ _))
    _ ≤ weight n / 2 * (adj f (2 * n) + adj f (2 * n + 1)) :=
      mul_le_mul_of_nonneg_right (weight_half n hn)
        (add_nonneg (adj_nonneg _ _) (adj_nonneg _ _))
    _ = _ := by rw [refinement hf n hn]; ring

theorem birth_of_sibling {f : ℕ → Bool} (hf : Invariant f)
    (h : Summable (fun n => weight n * sibling f n)) :
    Summable (fun n => weight n * birth f n) := by
  apply Summable.of_nonneg_of_le
    (fun n => mul_nonneg (weight_nonneg n) (birth_nonneg f n)) _ h
  intro n
  by_cases hz : n = 0
  · simp [hz]
  have hn := Nat.pos_of_ne_zero hz
  apply mul_le_mul_of_nonneg_left _ (weight_nonneg n)
  unfold birth sibling adj
  rw [hf.even n hn, hf.odd n hn]
  split_ifs <;> norm_num
  grind

theorem sibling_of_adj {f : ℕ → Bool}
    (h : Summable (fun n => weight n * adj f n)) :
    Summable (fun n => weight n * sibling f n) := by
  have hh := h.comp_injective (i := fun n => 2 * n) (by
    intro a b hab
    dsimp at hab
    omega)
  apply Summable.of_nonneg_of_le
    (fun n => mul_nonneg (weight_nonneg n) (adj_nonneg f (2*n))) _ (hh.mul_left 4)
  intro n
  change weight n * adj f (2*n) ≤ 4 * (weight (2*n) * adj f (2*n))
  rw [← mul_assoc]
  exact mul_le_mul_of_nonneg_right (weight_double n) (adj_nonneg _ _)

theorem weighted_equivalences {f : ℕ → Bool} (hf : Invariant f) :
    (Summable (fun n => weight n * adj f n) ↔
      Summable (fun n => weight n * sibling f n)) ∧
    (Summable (fun n => weight n * adj f n) ↔
      Summable (fun n => weight n * birth f n)) :=
  ⟨⟨sibling_of_adj, fun h => adj_of_birth hf (birth_of_sibling hf h)⟩,
   ⟨fun h => birth_of_sibling hf (sibling_of_adj h), adj_of_birth hf⟩⟩

#print axioms weighted_equivalences

end OrdinaryDisagreement
