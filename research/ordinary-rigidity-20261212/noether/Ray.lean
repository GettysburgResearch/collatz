import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A sparse subsequence of one binary Hamming slice

Given the central first-arrival lower bound (the only input), a single
positive orbit avoiding 1 forces a uniform positive reciprocal mass
at grade 63m² of length 112m² for all sufficiently large m.

The argument checks the grade crossing on an actual positive orbit,
the compatible continuation clocks and grades, and the disjointness
and reciprocal summation of all the required arrivals.
-/

noncomputable section
open Finset
open scoped Classical
namespace OrdinaryRay

def step (x : ℕ) := if x % 2 = 0 then x / 2 else (3*x+1)/2

def run : ℕ → ℕ → ℕ
  | 0, x => x
  | n+1, x => step (run n x)

def grade : ℕ → ℕ → ℕ
  | 0, _ => 0
  | n+1, x => grade n x + run n x % 2

theorem run_add (n l x : ℕ) :
    run (n+l) x = run l (run n x) := by
  induction l with
  | zero => rfl
  | succ l ih => rw [← Nat.add_assoc, run, ih, run]

theorem grade_add (n l x : ℕ) :
    grade (n+l) x = grade n x + grade l (run n x) := by
  induction l with
  | zero => rfl
  | succ l ih => rw [← Nat.add_assoc, grade, ih, run_add, grade, Nat.add_assoc]

theorem grade_le (n x : ℕ) : grade n x ≤ n := by
  induction n with
  | zero => exact le_rfl
  | succ n ih => rw [grade]; omega

theorem run_pos (n : ℕ) {x : ℕ} (hx : 0 < x) : 0 < run n x := by
  induction n with
  | zero => exact hx
  | succ n ih => rw [run]; unfold step; split <;> omega

def Avoids (x : ℕ) : Prop := ∀ n, run n x ≠ 1

theorem next_avoids {x : ℕ} (h : Avoids x) : Avoids (step x) := by
  intro n
  have h' := h (1+n)
  rw [run_add] at h'
  exact h'

theorem avoid_unit (x : ℕ) (hx : 0 < x) (h : Avoids x) :
    ∃ y : ℕ, 0 < y ∧ y % 3 ≠ 0 ∧ Avoids y := by
  induction x using Nat.strong_induction_on with
  | ind x ih =>
    have hs := next_avoids h
    by_cases he : x % 2 = 0
    · rw [show step x = x/2 by simp [step, he]] at hs
      exact ih (x/2) (by omega) (by omega) hs
    · refine ⟨step x, ?_, ?_, hs⟩ <;> rw [step, ite_eq_right he] <;> omega

lemma one_bound (x : ℕ) (ha : x ≠ 1) :
    2 * (step x : ℝ) ≤ x * (10/3 : ℝ) ^ (x%2) := by
  rcases Nat.mod_two_eq_zero_or_one x with he | he
  · rw [step, ite_eq_left he, he, pow_zero, mul_one]
    exact_mod_cast (show 2 * (x/2) ≤ x by omega)
  · rw [step, ite_eq_right (by omega), he, pow_one]
    have h : (6:ℝ) * (((3*x+1)/2 : ℕ) : ℝ) ≤ 10 * (x:ℝ) := by
      exact_mod_cast (show 6*((3*x+1)/2) ≤ 10*x by omega)
    linarith

theorem height (n : ℕ) {x : ℕ} (h : Avoids x) :
    (2:ℝ)^n * run n x ≤ x * (10/3:ℝ) ^ grade n x := by
  induction n with
  | zero => simp [run, grade]
  | succ n ih =>
    rw [run, grade, pow_succ, pow_add, mul_assoc]
    refine le_trans (mul_le_mul_of_nonneg_left
      (one_bound _ (h n)) (by positivity)) ?_
    rw [← mul_assoc, ← mul_assoc]
    exact mul_le_mul_of_nonneg_right ih (by positivity)

theorem grade_growth (x : ℕ) (hx : 0 < x) (h : Avoids x) :
    ∃ K : ℕ, ∀ l ≥ K, 4*l < grade (7*l) x := by
  have hr : 1 < (2:ℝ)^7 / (10/3:ℝ)^4 := by norm_num
  obtain ⟨K,hK⟩ := pow_unbounded_of_one_lt (x:ℝ) hr
  refine ⟨K, fun l hl => ?_⟩
  have ht := lt_of_lt_of_le hK (pow_le_pow_right₀ hr.le hl)
  rw [div_pow, ← pow_mul, ← pow_mul, lt_div_iff₀ (by positivity)] at ht
  have hh := height (7*l) h
  have hp : 1 ≤ (run (7*l) x : ℝ) := by
    exact_mod_cast (show 1 ≤ run (7*l) x from run_pos _ hx)
  by_contra! hb
  have hu := mul_le_mul_of_nonneg_left
    (pow_le_pow_right₀ (by norm_num : 1 ≤ (10/3:ℝ)) hb) (Nat.cast_nonneg (α:=ℝ) x)
  exact (ht.not_ge (le_trans (le_mul_of_one_le_right (by positivity) hp)
    (le_trans hh hu)))

theorem crossing (x m : ℕ) (hm : 0 < m)
    (hg : 60*m^2 < grade (105*m^2) x) :
    ∃ j : ℕ, 14*m^2 ≤ j ∧ j ≤ 105*m^2 ∧ 2 * grade j x = j + 14*m^2 := by
  have hex : ∃ j : ℕ, j + 14*m^2 ≤ 2 * grade j x := ⟨105*m^2, by omega⟩
  have hj := Nat.find_spec hex
  have hu := Nat.find_min' hex (show 105*m^2 + 14*m^2 ≤ 2 * grade (105*m^2) x by omega)
  have hl := grade_le (Nat.find hex) x
  have hp : 0 < m^2 := by positivity
  have hd : Nat.find hex - 1 < Nat.find hex := by omega
  have hprev := Nat.find_min hex hd
  have hstep := show grade (Nat.find hex) x =
      grade (Nat.find hex - 1) x + run (Nat.find hex - 1) x % 2 by
    simpa only [Nat.sub_add_cancel (show 1 ≤ Nat.find hex by omega)] using
      (show grade (Nat.find hex - 1 + 1) x = _ from grade.eq_2 _ _)
  exact ⟨Nat.find hex, by omega, hu, by omega⟩

/-- The true first-hit parents. The cutoff is redundant but handy for
    using finite sets. The unrestricted real-cap floor supplies these. -/
def parents (y s r : ℕ) : Finset ℕ :=
  (Icc 1 (2^s*y)).filter fun x =>
    run s x = y ∧ grade s x = r ∧ ∀ j < s, y < run j x

def slice (m : ℕ) : Finset ℕ :=
  (Icc 1 (2^(112*m^2))).filter fun x => grade (112*m^2) x = 63*m^2

def mass (A : Finset ℕ) := ∑ x ∈ A, (x:ℝ)⁻¹

/-- Central reciprocal first-arrival bound, stated only for fixed y and
    a fixed range of central clocks. Here m is comparable to √s. -/
def Arrival : Prop := ∀ y : ℕ, 0 < y → y % 3 ≠ 0 →
  ∃ c : ℝ, 0 < c ∧ ∃ S : ℕ, ∀ m s r : ℕ, S ≤ m → 7*m^2 ≤ s → s ≤ 112*m^2 →
    2*r ≤ s+m+1 → s ≤ 2*r+m+1 → c ≤ m * mass (parents y s r)

/-- The upper test involves arbitrarily small slice mass along some
    subsequence. -/
def Thin : Prop := ∀ c : ℝ, 0 < c → ∀ M : ℕ, ∃ m ≥ M, mass (slice m) < c

def sdate (m j l : ℕ) := 112*m^2 - (j-l)
def sprefix (m y j l : ℕ) := 63*m^2 - grade (j-l) y
def batch (m y j l : ℕ) := parents y (sdate m j l) (sprefix m y j l)

theorem align {y m j l : ℕ} (hl : l < m)
    (hj : 14*m^2 ≤ j) (hu : j ≤ 105*m^2) (he : 2 * grade j y = j + 14*m^2) :
    7*m^2 ≤ sdate m j l ∧ sdate m j l ≤ 112*m^2 ∧
    2*sprefix m y j l ≤ sdate m j l + m + 1 ∧
    sdate m j l ≤ 2*sprefix m y j l + m + 1 ∧
    sprefix m y j l + grade (j-l) y = 63*m^2 := by
  have hm : m ≤ m^2 := by nlinarith
  have hg := grade_add (j-l) l y
  rw [Nat.sub_add_cancel (by omega : l ≤ j)] at hg
  have hb := grade_le l (run (j-l) y)
  unfold sdate sprefix
  omega

theorem batch_subset {y m j l : ℕ} (hy : y ≤ m) (hl : l < m)
    (hj : 14*m^2 ≤ j) (hu : j ≤ 105*m^2) (he : 2 * grade j y = j + 14*m^2) :
    batch m y j l ⊆ slice m := by
  have hm : m ≤ m^2 := by nlinarith
  have hs : sdate m j l + (j-l) = 112*m^2 := by unfold sdate; omega
  have hb : y ≤ 2^(j-l) :=
    le_trans (le_trans hy (by omega : m ≤ j-l)) Nat.lt_two_pow_self.le
  intro x hx
  obtain ⟨hx₁,hx₂⟩ := mem_filter.mp hx
  obtain ⟨hlo,hhi⟩ := mem_Icc.mp hx₁
  obtain ⟨hxy,hg,_⟩ := hx₂
  apply mem_filter.mpr
  constructor
  · apply mem_Icc.mpr
    refine ⟨hlo, le_trans hhi ?_⟩
    rw [← hs, pow_add]
    exact Nat.mul_le_mul_left _ hb
  · rw [← hs, grade_add, hxy, hg]
    exact (align hl hj hu he).2.2.2.2

theorem batch_disjoint {y m j : ℕ} (hj : 14*m^2 ≤ j) (hu : j ≤ 105*m^2) :
    (↑(range m) : Set ℕ).PairwiseDisjoint (batch m y j) := by
  intro l hl k hk hne
  have hl' := mem_range.mp hl
  have hk' := mem_range.mp hk
  have hm : m ≤ m^2 := by nlinarith
  apply disjoint_left.mpr
  intro x hx hy
  obtain ⟨hxl,_,hbelow⟩ := (mem_filter.mp hx).2
  obtain ⟨hxk,_,hbefore⟩ := (mem_filter.mp hy).2
  rcases lt_or_gt_of_ne hne with h | h
  · have hd : sdate m j l < sdate m j k := by unfold sdate; omega
    exact (hbefore _ hd).ne hxl.symm
  · have hd : sdate m j k < sdate m j l := by unfold sdate; omega
    exact (hbelow _ hd).ne hxk.symm

theorem avoid_forces_mass (ha : Arrival) (x : ℕ) (hx : 0 < x) (h : Avoids x) :
    ∃ c : ℝ, 0 < c ∧ ∃ M : ℕ, ∀ m ≥ M, c ≤ mass (slice m) := by
  obtain ⟨y,hy,h3,havoid⟩ := avoid_unit x hx h
  obtain ⟨c,hc,S,hs⟩ := ha y hy h3
  obtain ⟨K,hK⟩ := grade_growth y hy havoid
  refine ⟨c,hc,S+K+y+1,fun m hm => ?_⟩
  have hmp : 0 < m := by omega
  have hsq : m ≤ m^2 := by nlinarith
  have hlarge := hK (15*m^2) (by omega)
  rw [← mul_assoc, ← mul_assoc] at hlarge
  norm_num at hlarge
  obtain ⟨j,hj,hu,he⟩ := crossing y m hmp (by omega)
  have hm' : 0 < (m:ℝ) := by positivity
  have hpart (l : ℕ) (hl : l ∈ range m) : c/(m:ℝ) ≤ mass (batch m y j l) := by
    obtain ⟨hh,hh',hh₁,hh₂,_⟩ := align (mem_range.mp hl) hj hu he
    rw [div_le_iff₀ hm', mul_comm]
    exact hs m _ _ (by omega) hh hh' hh₁ hh₂
  have hsub : (range m).biUnion (batch m y j) ⊆ slice m := by
    intro z hz
    obtain ⟨l,hl,hzl⟩ := mem_biUnion.mp hz
    exact batch_subset (by omega : y ≤ m) (mem_range.mp hl) hj hu he hzl
  calc
    c = ∑ _l ∈ range m, c/(m:ℝ) := by
      rw [sum_const, card_range, nsmul_eq_mul, mul_comm, div_mul_cancel₀ _ hm'.ne']
    _ ≤ ∑ l ∈ range m, mass (batch m y j l) := sum_le_sum hpart
    _ = mass ((range m).biUnion (batch m y j)) := by
      unfold mass
      rw [sum_biUnion (batch_disjoint hj hu)]
    _ ≤ mass (slice m) := sum_le_sum_of_subset_of_nonneg hsub (fun _ _ _ => by positivity)

theorem convergence_of_thin (ha : Arrival) (ht : Thin) :
    ∀ x : ℕ, 0 < x → ∃ n : ℕ, run n x = 1 := by
  intro x hx
  by_contra! h
  obtain ⟨c,hc,M,hM⟩ := avoid_forces_mass ha x hx h
  obtain ⟨m,hm,hle⟩ := ht c hc M
  exact hle.not_ge (hM m hm)

end OrdinaryRay

#print axioms OrdinaryRay.avoid_forces_mass
#print axioms OrdinaryRay.convergence_of_thin
