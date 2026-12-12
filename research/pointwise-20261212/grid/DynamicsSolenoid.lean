import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
Finite arithmetic for DYNAMICS_SOLENOID.md. Cone uses indices starting
at zero and omits the common positive normalizing denominator.
-/

namespace DynamicsSolenoid

open Finset

noncomputable def cone (N r : ℕ) (v : ℕ → ℝ) : ℝ :=
  ∑ n ∈ range N, ((N - (r+n) : ℕ) : ℝ) * v n

/-- The loss from changing the number of consumed odd departures
can be charged at most once per unit change to each raw visit. -/
theorem cone_change (N r s : ℕ) (v : ℕ → ℝ) :
    |cone N r v - cone N s v| ≤ |(r:ℝ) - s| * ∑ n ∈ range N, |v n| := by
  unfold cone
  rw [← sum_sub_distrib, mul_sum]
  refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum ?_)
  intro n _
  rw [← sub_mul, abs_mul]
  refine mul_le_mul_of_nonneg_right ?_ (abs_nonneg _)
  by_cases h : r ≤ s
  · have low : ((N - (s+n) : ℕ) : ℝ) ≤ (N - (r+n) : ℕ) :=
      by exact_mod_cast (show N - (s+n) ≤ N - (r+n) by omega)
    rw [abs_of_nonneg (sub_nonneg.mpr low),
        abs_of_nonpos (sub_nonpos.mpr (by exact_mod_cast h : (r:ℝ) ≤ s))]
    have : ((N - (r+n) : ℕ) : ℝ) + r ≤ ((N - (s+n) : ℕ) : ℝ) + s :=
      by exact_mod_cast (show N - (r+n) + r ≤ N - (s+n) + s by omega)
    linarith
  · have low : ((N - (r+n) : ℕ) : ℝ) ≤ (N - (s+n) : ℕ) :=
      by exact_mod_cast (show N - (r+n) ≤ N - (s+n) by omega)
    rw [abs_of_nonpos (sub_nonpos.mpr low),
        abs_of_nonneg (sub_nonneg.mpr (by exact_mod_cast (le_of_not_ge h) : (s:ℝ) ≤ r))]
    have : ((N - (s+n) : ℕ) : ℝ) + s ≤ ((N - (r+n) : ℕ) : ℝ) + r :=
      by exact_mod_cast (show N - (s+n) + s ≤ N - (r+n) + r by omega)
    linarith

/-- The raw states in one block cancel except at the two odd endpoints.
The triangular average of the endpoint differences has order N before
normalization when the observable a is bounded. -/
theorem cone_edges (N : ℕ) (a : ℕ → ℝ) :
    cone N 0 (fun n => a (n+1) - a n) =
      (∑ n ∈ range N, a (n+1)) - N * a 0 := by
  induction N with
  | zero => simp [cone]
  | succ N ih =>
    unfold cone at *
    have h : (∑ n ∈ range N, ((N + 1 - (0+n) : ℕ) : ℝ) * (a (n+1) - a n)) =
        (∑ n ∈ range N, ((N - (0+n) : ℕ) : ℝ) * (a (n+1) - a n)) +
          ∑ n ∈ range N, (a (n+1) - a n) := by
      rw [← sum_add_distrib]
      refine sum_congr rfl (fun n hn => ?_)
      have hn' := mem_range.mp hn
      rw [show N + 1 - (0+n) = N - (0+n) + 1 by omega, Nat.cast_add, Nat.cast_one,
          add_mul, one_mul]
    rw [sum_range_succ, h, ih, sum_range_sub, sum_range_succ,
        show N+1 - (0+N) = 1 by omega, Nat.cast_one, Nat.cast_add, Nat.cast_one]
    ring

def T (x : ℕ) : ℕ := if x % 2 = 0 then x/2 else (3*x+1)/2

/-- Insertion of a true shortcut step at one deeper denominator.
The affine error is zero or 3^r in the lifted coordinates. -/
theorem lift_step (r x : ℕ) :
    2 * (3^r * T x) = 3^(r+x%2) * x + 3^r * (x%2) := by
  rw [mul_left_comm, pow_add, mul_assoc, ← mul_add]
  congr 1
  by_cases h : x % 2 = 0
  · simp [T, h]
    omega
  · have ho : x % 2 = 1 := by omega
    simp [T, ho]
    omega

/-- Fixing the first i low bits, the next l bits after multiplication
by 3^r retain the entire choice of those l input bits. -/
theorem high_injective (i l r x y : ℕ) (lo : x % 2^i = y % 2^i)
    (hi : ((3^r*x) % 2^(i+l)) / 2^i = ((3^r*y) % 2^(i+l)) / 2^i) :
    x % 2^(i+l) = y % 2^(i+l) := by
  have ce : (3^r*x) % 2^i = (3^r*y) % 2^i :=
    Nat.ModEq.mul_left (3^r) (show x ≡ y [MOD 2^i] from lo)
  have he : 3^r*x ≡ 3^r*y [MOD 2^(i+l)] := by
    change (3^r*x) % 2^(i+l) = (3^r*y) % 2^(i+l)
    have hx := Nat.mod_add_div ((3^r*x) % 2^(i+l)) (2^i)
    have hy := Nat.mod_add_div ((3^r*y) % 2^(i+l)) (2^i)
    rw [hi, pow_add, Nat.mod_mul_right_mod, ce] at hx
    rw [pow_add, Nat.mod_mul_right_mod] at hy
    rw [pow_add]
    exact hx.symm.trans hy
  exact Nat.ModEq.cancel_left_of_coprime
    ((Nat.Coprime.pow_left (i+l) (by decide : Nat.Coprime 2 3)).pow_right r) he

#print axioms cone_change
#print axioms cone_edges
#print axioms lift_step
#print axioms high_injective

end DynamicsSolenoid
