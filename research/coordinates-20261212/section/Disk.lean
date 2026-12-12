import Section
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
Finite coefficient tests for DISK.md. All coefficients are real
after taking real parts. In the approximate test the bound is
on the partial sums at one. It is not a bound only on the last sum.
-/
namespace Erasure.Disk
noncomputable section
open Finset

def evenError (c : ℕ → ℝ) (n : ℕ) := 2 * c (2*n) - c n
def oddError (c : ℕ → ℝ) (n : ℕ) := (2*(n:ℝ)+1)*c (2*n+1) -
    (3*(n:ℝ)+2)*c (3*n+2)

def allowance (c : ℕ → ℝ) (E : ℝ) : Prop :=
  (∀ n, 0 < n → |evenError c n| ≤ E) ∧ (∀ n, |oddError c n| ≤ E)

def score (c : ℕ → ℝ) (x : ℕ) := (x:ℝ) * c x

theorem edge {c : ℕ → ℝ} {E : ℝ} (he : 0 ≤ E) (hc : allowance c E)
    {x : ℕ} (hx : 0 < x) : |score c x - score c (T x)| ≤ (x:ℝ)*E := by
  rcases Nat.mod_two_eq_zero_or_one x with p|p
  · let n := x/2
    have hr : x = 2*n := by dsimp [n]; omega
    have ht : T x = n := by simp [T,p,n]
    have hn : 0 < n := by omega
    rw [ht,hr]
    have hh := hc.1 n hn
    have id : score c (2*n) - score c n = (n:ℝ)*evenError c n := by
      unfold score evenError
      push_cast
      ring
    rw [id,abs_mul,abs_of_nonneg (Nat.cast_nonneg n)]
    push_cast
    nlinarith [mul_le_mul_of_nonneg_left hh (Nat.cast_nonneg n)]
  · let n := x/2
    have hr : x = 2*n+1 := by dsimp [n]; omega
    have ht : T x = 3*n+2 := by unfold T; rw [ite_eq_right (by omega)]; omega
    have hx' : (1:ℝ) ≤ x := by exact_mod_cast hx
    refine le_trans ?_ (le_mul_of_one_le_left he hx')
    rw [ht,hr,score,score]
    push_cast
    exact hc.2 n

def cost (x : ℕ) : ℕ → ℝ
  | 0 => 0
  | n+1 => (x:ℝ) + cost (T x) n

theorem path {c : ℕ → ℝ} {E : ℝ} (he : 0 ≤ E) (hc : allowance c E)
    (t : ℕ) {x : ℕ} (hx : 0 < x) :
    |score c x - score c (steps T t x)| ≤ cost x t * E := by
  induction t generalizing x with
  | zero => simp [steps,cost]
  | succ t ih =>
    have hp : 0 < T x := by unfold T; split <;> omega
    rw [steps,cost, add_mul]
    exact (abs_sub_le _ (score c (T x)) _).trans
      (add_le_add (edge he hc hx) (ih hp))

theorem to_one {c : ℕ → ℝ} {E C : ℝ} (he : 0 ≤ E) (hc : allowance c E)
    (hn : c 1 = 1) (hsmall : C * E ≤ 1 / 2)
    {t x : ℕ} (hx : 0 < x) (hit : steps T t x = 1) (cap : cost x t ≤ C) :
    1 / (2 * (x:ℝ)) ≤ c x := by
  have h := (path he hc t hx).trans ((mul_le_mul_of_nonneg_right cap he).trans hsmall)
  rw [hit,score,score,hn] at h
  push_cast at h
  rw [div_le_iff₀ (by positivity)]
  linarith [(abs_le.mp h).1]

theorem shell (d : ℕ) {c : ℕ → ℝ}
    (h : ∀ x : ℕ, x ∈ Ico (2^d) (2^(d+1)) → 1 / (2 * (x:ℝ)) ≤ c x) :
    1 / 4 ≤ ∑ x ∈ Ico (2^d) (2^(d+1)), c x := by
  calc
    _ = ∑ _x ∈ Ico (2^d : ℕ) (2^(d+1)), (1:ℝ) / (2 * 2^(d+1)) := by
      rw [sum_const, Nat.card_Ico, show 2^(d+1)-2^d = (2:ℕ)^d by rw [pow_succ]; omega,
        nsmul_eq_mul]
      push_cast
      rw [pow_succ]
      field_simp
      ring
    _ ≤ _ := by
      apply sum_le_sum
      intro x hx
      have h1 := mem_Ico.mp hx
      have p : 0 < x := (show 0 < (2:ℕ)^d by positivity).trans_le h1.1
      apply le_trans _ (h x hx)
      apply one_div_le_one_div_of_le (by positivity)
      have h2 : (x:ℝ) ≤ 2^(d+1) := by exact_mod_cast h1.2.le
      linarith

theorem growth (d : ℕ) {c : ℕ → ℝ}
    (h : ∀ x : ℕ, x ∈ Ico 1 (2^d) → 1 / (2 * (x:ℝ)) ≤ c x) :
    (d:ℝ)/4 ≤ ∑ x ∈ Ico 1 (2^d), c x := by
  induction d with
  | zero => simp
  | succ d ih =>
    have ha : (1:ℕ) ≤ 2^d := one_le_pow₀ (by decide)
    have hb : (2:ℕ)^d ≤ 2^(d+1) := by rw [pow_succ]; omega
    have hs := shell d (c := c) (fun x hx => h x (by
      simp only [mem_Ico] at *; omega))
    specialize ih (fun x hx => h x (by simp only [mem_Ico] at *; omega))
    rw [← sum_Ico_consecutive c ha hb]
    push_cast
    linarith

theorem witness (d : ℕ) {c : ℕ → ℝ} {E C : ℝ} (he : 0 ≤ E)
    (hc : allowance c E) (hn : c 1 = 1) (hsmall : C * E ≤ 1 / 2)
    (hm : (∑ x ∈ Ico 1 (2^d), c x) < (d:ℝ)/4) :
    ∃ x, 0 < x ∧ x < 2^d ∧ ∀ t, steps T t x = 1 → C < cost x t := by
  by_contra! h
  apply not_le.mpr hm
  apply growth
  intro x hx
  have hp := mem_Ico.mp hx
  obtain ⟨t,hit,cap⟩ := h x hp.1 hp.2
  exact to_one he hc hn hsmall hp.1 hit cap

theorem exception (d : ℕ) (supply : ∀ C : ℝ, ∃ (c : ℕ → ℝ) (E : ℝ),
    0 ≤ E ∧ allowance c E ∧ c 1 = 1 ∧ C * E ≤ 1/2 ∧
    (∑ x ∈ Ico 1 (2^d), c x) < (d:ℝ)/4) :
    ∃ x, 0 < x ∧ x < 2^d ∧ ∀ t, steps T t x ≠ 1 := by
  classical
  by_contra! h
  have hu : ∀ x : ℕ, ∃ t : ℕ, x ∈ Ico 1 (2^d) → steps T t x = 1 := by
    intro x
    by_cases hx : x ∈ Ico 1 (2^d)
    · obtain ⟨t,ht⟩ := h x (mem_Ico.mp hx).1 (mem_Ico.mp hx).2
      exact ⟨t,fun _ => ht⟩
    · exact ⟨0,fun h1 => (hx h1).elim⟩
  choose t ht using hu
  let C := ∑ x ∈ Ico 1 (2^d), |cost x (t x)|
  obtain ⟨c,E,he,hc,h1,h2,h3⟩ := supply C
  obtain ⟨x,hx,hy,hz⟩ := witness d he hc h1 h2 h3
  have hin : x ∈ Ico 1 (2^d) := mem_Ico.mpr ⟨hx,hy⟩
  have hb : |cost x (t x)| ≤ C :=
    single_le_sum (f := fun y => |cost y (t y)|) (fun _ _ => abs_nonneg _) hin
  exact (not_lt_of_ge ((le_abs_self _).trans hb)) (hz _ (ht x hin))

#print axioms exception
end
end Erasure.Disk
