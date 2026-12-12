import Cells
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.FieldSimp

/-!
# Distinct physical predecessors near a given correction

These finite statements use the actual shortcut map. They do not assume
an asymptotic probability law for fusion or for the inverse chain.
-/
namespace Fibres
open OrdinaryWindow Arrival Finset

def First (a s x : ℕ) : Prop := run s x = a ∧ ∀ k < s, run k x ≠ a

theorem no_early {a m x : ℕ} (hx : 2^m*a < x) {k : ℕ} (hk : k ≤ m) :
    run k x ≠ a := by
  intro h
  have r := floor_bound k x
  rw [h] at r
  have p := Nat.pow_le_pow_right (n := 2) (by decide) hk
  have l := Nat.mul_le_mul_right x (show 1 ≤ 3^grade k x from Nat.one_le_pow _ _ (by decide))
  have q := Nat.mul_le_mul_right a p
  omega

theorem first_of_fuse {a m t x u c : ℕ} (h : First a (m+t) x) (hx : 2^m*a < x)
    (f : Fuse m x u c) :
    First a (m+t) (3^u*x+c) ∧
    u + grade (m+t) (3^u*x+c) = grade (m+t) x := by
  obtain ⟨g,r⟩ := f
  refine ⟨⟨?_,?_⟩,?_⟩
  · rw [run_add,r,← run_add,h.1]
  · intro k hk
    rcases lt_or_ge k m with l | l
    · have lw : x ≤ 3^u*x := Nat.le_mul_of_pos_left _ (by positivity)
      exact no_early (a:=a) (m:=m) (by omega) l.le
    · obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le l
      rw [run_add,r,← run_add]
      exact h.2 _ hk
  · rw [grade_add,grade_add,r]
    omega

/-- No directed path from one first arrival to another at the same time.
The target itself must not return to itself. -/
theorem incomparable {a s x w : ℕ} (np : ∀ k > 0, run k a ≠ a)
    (hx : First a s x) (hw : First a s w) {k : ℕ} (hk : 0 < k) (h : run k x = w) : False := by
  apply np k hk
  calc
    run k a = run k (run s x) := by rw [hx.1]
    _ = run s (run k x) := by rw [← run_add,← run_add,add_comm]
    _ = a := by rw [h,hw.1]

def arm (x i j : ℕ) := 3^(i+2)*x + (6*j+2)

theorem offset {i j : ℕ} (hj : j < 3^i) : 6*j+2 ≤ 3^(i+2) := by
  rw [pow_add]; norm_num; omega

theorem unit_arm (x i j : ℕ) (hx : x % 2 = 1) : arm x i j % 6 = 5 := by
  have h : (3^i*x)%2=1 := by
    induction i with
    | zero => simpa using hx
    | succ i ih => rw [pow_succ', mul_assoc]; omega
  unfold arm
  rw [pow_add, mul_comm (3^i), mul_assoc]
  norm_num
  omega

theorem level_sep {x i i' j : ℕ} (hx : 0 < x) (hj : j < 3^i) (hi : i < i') (j' : ℕ) :
    arm x i j < arm x i' j' := by
  have h := Nat.pow_le_pow_right (n := 3) (by decide) (show i+2+1 ≤ i'+2 by omega)
  rw [pow_succ] at h
  have l := Nat.mul_le_mul_right x h
  have p := Nat.le_mul_of_pos_right (3^(i+2)) hx
  unfold arm
  have b := offset hj
  rw [mul_assoc (3^(i+2)), mul_comm 3 x, ← mul_assoc] at l
  have hpos : 0 < 3^(i+2) := by positivity
  omega

theorem arm_injective {x i i' j j' : ℕ} (hx : 0 < x) (hj : j < 3^i) (hj' : j' < 3^i')
    (he : arm x i j = arm x i' j') : i = i' ∧ j = j' := by
  rcases lt_trichotomy i i' with hi | hi | hi
  · exact ((level_sep hx hj hi j').ne he).elim
  · subst i'
    unfold arm at he
    omega
  · exact ((level_sep hx hj' hi j).ne he.symm).elim

noncomputable def coeff (s a x : ℕ) : ℝ :=
  (3:ℝ)^grade s x / (2^s * (a:ℝ))

noncomputable def centre (s a x : ℕ) : ℝ :=
  1 - coeff s a x * x

theorem centres {x u c s : ℕ} (a : ℕ)
    (h : u + grade s (3^u*x+c) = grade s x) (hc : c ≤ 3^u) :
    0 ≤ centre s a x - centre s a (3^u*x+c) ∧
    centre s a x - centre s a (3^u*x+c) ≤ coeff s a x := by
  have eq : coeff s a x = (3:ℝ)^u * coeff s a (3^u*x+c) := by
    unfold coeff
    rw [← h, pow_add, mul_div_assoc]
  have p : 0 ≤ coeff s a (3^u*x+c) := by unfold coeff; positivity
  have co := mul_le_mul_of_nonneg_right (show (c:ℝ) ≤ 3^u by exact_mod_cast hc) p
  have ge := mul_nonneg (show 0 ≤ (c:ℝ) by positivity) p
  unfold centre
  rw [eq]
  push_cast
  constructor <;> nlinarith

/-- Accumulated reciprocal lower bound uniform in the number of levels. -/
theorem weight (x D : ℕ) :
    (D:ℝ) / (9*(x+1:ℝ)) ≤
        ∑ i ∈ range D, ∑ j ∈ range (3^i), 1 / (arm x i j : ℝ) := by
  have single (i : ℕ) :
      1 / (9*(x+1:ℝ)) ≤ ∑ j ∈ range (3^i), 1 / (arm x i j : ℝ) := by
    calc
      _ = ∑ _j ∈ range (3^i), 1 / ((3:ℝ)^(i+2)*(x+1:ℝ)) := by
        rw [sum_const, card_range, nsmul_eq_mul]
        push_cast
        rw [pow_add]
        field_simp
        ring
      _ ≤ _ := by
        apply sum_le_sum
        intro j hj
        apply one_div_le_one_div_of_le
        · unfold arm
          positivity
        · have r := offset (mem_range.mp hj)
          exact_mod_cast (show arm x i j ≤ 3^(i+2)*(x+1) by
            unfold arm
            rw [Nat.mul_add,Nat.mul_one]; omega)
  have f := sum_le_sum (s := range D) (fun i _ => single i)
  simpa [nsmul_eq_mul,div_eq_mul_inv] using f

#print axioms first_of_fuse
#print axioms incomparable
#print axioms unit_arm
#print axioms arm_injective
#print axioms centres
#print axioms weight
end Fibres
