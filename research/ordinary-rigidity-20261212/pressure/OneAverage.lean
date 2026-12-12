import Fate

/-!
# Passage from one date to a fixed finite set of trajectories

The high-source estimate Tail from OrdinaryHardy is an explicit parameter.
Its uniformity in the terminal test permits both signs, and also yields a
uniform lower bound on the signed mass of *every* invariant subset once
positive density is available.
-/
noncomputable section
namespace OneDate
open OrdinaryWindow OrdinaryCharge Finset
open OrdinaryHardy (b Tail mass Charge)
open scoped Classical

def fixed (X t : ℕ) : ℝ := ∑ x ∈ Icc 1 X, b x * gain x t

theorem inc_fixed (X t : ℕ) : fixed X (t+1) = fixed X t + score t X := by
  unfold fixed score total
  simp only [gain_next, mul_add, sum_add_distrib]

def select (n : ℕ) (p : Set ℕ) :=
  ((Icc 1 (8^n)).image (run n)).filter (fun y => y ∈ p)

lemma selected (n X : ℕ) (p : Set ℕ) (h : X ≤ 8^n) :
    mass X n (select n p) =
    ∑ i ∈ Icc 1 X, if run n i ∈ p then b i else 0 := by
  unfold mass select
  apply sum_congr rfl
  intro i hi
  have hx := mem_Icc.mp hi
  have hi' : run n i ∈ (Icc 1 (8^n)).image (run n) :=
    mem_image.mpr ⟨i, mem_Icc.mpr ⟨hx.1,hx.2.trans h⟩,rfl⟩
  simp [hi']

def control (K : ℕ) (ε : ℝ) : Prop :=
  ∀ X n : ℕ, K ≤ X → X ≤ 8^n → ∀ S : Finset ℕ,
    |mass (8^n) n S - mass X n S| ≤ ε

theorem compare_test {K n X Y : ℕ} {ε : ℝ} (h : control K ε)
    (kx : K ≤ X) (ky : K ≤ Y) (hx : X ≤ 8^n) (hy : Y ≤ 8^n) (S : Finset ℕ) :
    |mass X n S - mass Y n S| ≤ 2*ε := by
  have a := abs_le.mp (h X n kx hx S)
  have b := abs_le.mp (h Y n ky hy S)
  apply abs_le.mpr
  constructor <;> linarith

theorem inv_lower (ch : Charge) {K X : ℕ} {ε : ℝ} (hp : 0 < ε)
    (h : control K ε) (kx : K ≤ X)
    (A : Set ℕ) (ha : invariant A) : -2*ε ≤ B A X := by
  by_cases ex : ∃ x ∈ A, 0 < x
  · obtain ⟨d,hd,N,hn⟩ := ch A ex ha
    let Y := N+K
    let n := X+Y
    let S := (Icc 1 (8^n)).image (run n)
    let E := S ∩ S.filter (fun y => y ∈ A)
    have hx := (OrdinaryHardy.powbound X n (by unfold n; omega)).1
    have hy := (OrdinaryHardy.powbound Y n (by unfold n; omega)).1
    have hv := compare_test h kx (show K ≤ Y by unfold Y; omega) hx hy E
    unfold E S at hv
    rw [finite_mass A ha X n hx, finite_mass A ha Y n hy] at hv
    have he : d ≤ B A Y := hn Y (by unfold Y; omega)
    linarith only [hd, he, (abs_le.mp hv).1]
  · have he : B A X = 0 := by
      apply sum_eq_zero
      intro i hi
      exact ite_eq_right (fun hm => ex ⟨i, hm, (mem_Icc.mp hi).1⟩)
    rw [he]
    linarith

lemma express (j X : ℕ) (h : X ≤ 8^j) :
    score j X = mass X j (select j {y | y%2 = 0}) -
                mass X j (select j {y | y%2 ≠ 0}) := by
  rw [selected _ _ _ h, selected _ _ _ h, ← sum_sub_distrib]
  unfold score total
  apply sum_congr rfl
  intro i _
  simp only [Set.mem_ofPred_eq, label, sign]
  split <;> simp_all

theorem score_diff {K n X Y : ℕ} {ε : ℝ} (h : control K ε)
    (kx : K ≤ X) (ky : K ≤ Y) (hx : X ≤ 8^n) (hy : Y ≤ 8^n) :
    |score n X - score n Y| ≤ 4*ε := by
  rw [express n X hx, express n Y hy]
  have a := abs_le.mp (compare_test h kx ky hx hy (select n {y | y%2 = 0}))
  have b := abs_le.mp (compare_test h kx ky hx hy (select n {y | y%2 ≠ 0}))
  apply abs_le.mpr
  constructor <;> linarith

lemma cut_upper {n : ℕ} (hn : 2 ≤ n) : 3*4^n ≤ (8:ℕ)^n := by
  have e : (3:ℕ) ≤ 2^n := le_trans (by decide : (3:ℕ) ≤ 2^2)
      (Nat.pow_le_pow_right (by decide) hn)
  exact (Nat.mul_le_mul_right _ e).trans_eq (by rw [← mul_pow]; norm_num)

lemma cut_lower {n X : ℕ} (hx : X ≤ n) : X ≤ 3*4^n := by
  have h := (OrdinaryHardy.powbound X n hx).2.trans (two_four n)
  omega

lemma eventual_bound (f : ℕ → ℝ) {J : ℕ} (h : ∀ j ≥ J, f (j+1) ≤ f j) :
    ∃ R : ℝ, ∀ j, f j ≤ R := by
  let R := ∑ j ∈ range (J+1), |f j|
  have e (j : ℕ) (hj : j ≤ J) : f j ≤ R :=
    (le_abs_self _).trans (single_le_sum (f := fun i => |f i|) (fun _ _ => abs_nonneg _)
      (mem_range.mpr (Nat.lt_succ_of_le hj)))
  refine ⟨R, ?_⟩
  intro j
  induction j with
  | zero => exact e _ (Nat.zero_le _)
  | succ j ih =>
    by_cases hj : J ≤ j
    · exact (h _ hj).trans ih
    · exact e _ (by omega)

theorem approximate {K X : ℕ} {ε : ℝ} (h : control K ε) (kx : K ≤ X) :
    ∃ R : ℝ, ∀ t : ℕ, |trace t - fixed X t| ≤ R + 4 * ε * t := by
  let f (n : ℕ) := |base n - fixed X n| + 4 * (1/2:ℝ)^n - 4 * ε * n
  have decay (j : ℕ) (hj : X+2 ≤ j) : f (j+1) ≤ f j := by
    have hu := score_diff h (kx.trans (cut_lower (n := j) (by omega))) kx
        (cut_upper (by omega)) (OrdinaryHardy.powbound X j (by omega)).1
    have ha := step_err j
    have hb := abs_le.mp (show |base j - fixed X j| ≤ |base j - fixed X j| from le_rfl)
    unfold f
    rw [inc_fixed, pow_succ, Nat.cast_add, Nat.cast_one]
    have hex : |base (j+1) - (fixed X j + score j X)| ≤
        |base j - fixed X j| + 2*(1/2:ℝ)^j + 4*ε := by
      have he := abs_le.mp ha
      have hg := abs_le.mp hu
      apply abs_le.mpr
      constructor <;> linarith
    linarith only [hex]
  obtain ⟨R,hR⟩ := eventual_bound f decay
  refine ⟨R+1, ?_⟩
  intro t
  have hv := hR t
  unfold f at hv
  have he := abs_le.mp (bounded_change t)
  have hu := abs_le.mp (show |base t - fixed X t| ≤ |base t - fixed X t| from le_rfl)
  have hp : 0 ≤ (1/2:ℝ)^t := by positivity
  apply abs_le.mpr
  constructor <;> linarith

end OneDate
#print axioms OneDate.inv_lower
#print axioms OneDate.score_diff
#print axioms OneDate.approximate

