import Window
import Mathlib.Data.Finset.Union
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# Exact cell transfer for prescribed first arrivals

The cell count and multiplication by the number of actual sources per
cell are separated from the analytic estimates furnishing those inputs.
-/
namespace Arrival
open OrdinaryWindow Finset

/-- All states are actual shortcut iterates and the grade counts odd departures. -/
def Hit (s n y x : ℕ) : Prop :=
  grade s x = n ∧ run s x = y ∧ ∀ i < s, y < run i x

def Small (s n y x : ℕ) : Prop :=
  4 * (2^s * y) < 4 * (3^n * x) + 2^s

theorem last (s x : ℕ) :
    run (s+1) x = step (run s x) ∧ grade (s+1) x = grade s x + run s x % 2 := by
  rw [run_add, grade_add]
  simp [run, grade]

theorem floor_bound (s x : ℕ) : 3^(grade s x)*x ≤ 2^s * run s x := by
  induction s with
  | zero => simp [grade,run]
  | succ s ih =>
    rw [(last s x).1,(last s x).2,pow_succ,pow_add]
    have h : run s x % 2 = 0 ∨ run s x % 2 = 1 := by omega
    rcases h with h | h
    · simp only [step,h,pow_zero,mul_one,ite_true]
      rw [mul_assoc, show 2*(run s x / 2) = run s x by omega]
      exact ih
    · simp only [step,h,pow_one,one_ne_zero,ite_false]
      rw [mul_assoc (2^s), show 2*(3*(run s x/2)+2) = 3*run s x+1 by omega]
      nlinarith [Nat.zero_le (2^s)]

theorem backwards {x y s : ℕ} (hy : 0 < y) (endpos : y ≤ run s x)
    (band : 3*y*(2^s * run s x) < (3*y+1)*(3^(grade s x)*x)) :
    ∀ i < s, y < run i x := by
  induction s with
  | zero => simp
  | succ s ih =>
    rw [(last s x).1] at endpos
    rw [(last s x).1,(last s x).2,pow_succ,pow_add] at band
    have earlier : y < run s x ∧
        3*y*(2^s * run s x) < (3*y+1)*(3^(grade s x)*x) := by
      have h : run s x % 2 = 0 ∨ run s x % 2 = 1 := by omega
      rcases h with h | h
      · simp only [step,h,pow_zero,mul_one,ite_true] at endpos band
        rw [mul_assoc (2^s),show 2*(run s x / 2) = run s x by omega] at band
        exact ⟨by omega,band⟩
      · simp only [step,h,pow_one,one_ne_zero,ite_false] at band
        rw [mul_assoc (2^s),show 2*(3*(run s x/2)+2) = 3*run s x+1 by omega] at band
        have p : 0 < 2^s := by positivity
        have cmp := Nat.mul_le_mul_left (3*y+1) (floor_bound s x)
        constructor
        · by_contra! hn
          have neg := Nat.mul_le_mul_left (2^s) hn
          nlinarith
        · nlinarith
    intro i hi
    rcases Nat.eq_or_lt_of_le (Nat.le_of_lt_succ hi) with rfl | lt
    · exact earlier.1
    · exact ih earlier.1.le earlier.2 _ lt

theorem cap_hit {s n y x : ℕ} (hy : 0 < y) (cap : Small s n y x)
    (g : grade s x = n) (v : run s x = y) : Hit s n y x := by
  refine ⟨g,v,backwards hy v.ge ?_⟩
  rw [v,g]
  unfold Small at cap
  have m := Nat.mul_lt_mul_of_pos_left cap (by omega : 0 < 3*y+1)
  have v' := Nat.mul_le_mul_left (2^s) (show 3*y+1 ≤ 4*y by omega)
  nlinarith

/-- Agreement on a single low binary residue. -/
def Fuse (H r u c : ℕ) : Prop :=
  u + grade H (3^u*r+c) = grade H r ∧ run H (3^u*r+c) = run H r

theorem fuse_lift {H r u c : ℕ} (f : Fuse H r u c) (j : ℕ) :
    Fuse H (r+2^H*j) u c := by
  obtain ⟨eg,er⟩ := f
  unfold Fuse
  have a := (lift H (3^u*r+c) (3^u*j)).2
  have b := (lift H r j).2
  rw [show 3^u*(r+2^H*j)+c = 3^u*r+c+2^H*(3^u*j) by ring, a.1,b.1,a.2,b.2,er]
  refine ⟨eg,?_⟩
  rw [← eg,pow_add]
  ring

def CellArms (t k D b x : ℕ) : Prop :=
  ∃ u c : ℕ, u ≤ D ∧ c ≤ 3^u+1 ∧ grade t x = k+u ∧ run t x = 3^u*b+c

def GoodCell (H D s' n' b : ℕ) (y : ℕ) : Prop :=
  (∀ u ≤ D, ∀ c ≤ 3^u+1, Fuse H (b % 2^H) u c) ∧
    grade (H+s') b = n' ∧ run (H+s') b = y

theorem cell_hit {t k H D s' n' b y x : ℕ} (hy : 0 < y)
    (good : GoodCell H D s' n' b y)
    (arm : CellArms t k D b x) (cap : Small (t+(H+s')) (k+n') y x) :
    Hit (t+(H+s')) (k+n') y x := by
  obtain ⟨f,gb,rb⟩ := good
  obtain ⟨u,c,hu,hc,gx,rx⟩ := arm
  have h := fuse_lift (f u hu c hc) (b/2^H)
  rw [Nat.mod_add_div] at h
  obtain ⟨hg,hr⟩ := h
  apply cap_hit hy cap
  · rw [grade_add,rx,gx,grade_add,hr,← gb,grade_add]
    omega
  · rw [run_add,rx,run_add,hr,← run_add,rb]

#print axioms fuse_lift
#print axioms cap_hit
#print axioms cell_hit

/-- No double counting. This places actual integers in the half-open cells
of width 2^t / 3^k. P can include the full source interval and residue test. -/
theorem multiply_cells {t k H D s' n' y M L : ℕ} (hy : 0 < y) (P : ℕ → Prop)
    (B : Finset ℕ) (A : ℕ → Finset ℕ)
    (nb : M ≤ B.card)
    (good : ∀ b ∈ B, GoodCell H D s' n' b y)
    (na : ∀ b ∈ B, L ≤ (A b).card)
    (a : ∀ b ∈ B, ∀ x ∈ A b,
      2^t*b ≤ 3^k*x ∧ 3^k*x < 2^t*(b+1) ∧ P x ∧
      CellArms t k D b x ∧ Small (t+(H+s')) (k+n') y x) :
    ∃ S : Finset ℕ, M*L ≤ S.card ∧
         ∀ x ∈ S, P x ∧ Hit (t+(H+s')) (k+n') y x := by
  have disj : (↑B : Set ℕ).PairwiseDisjoint A := by
    intro b hb d hd ne
    apply Finset.disjoint_left.mpr
    intro x h1 h2
    obtain ⟨l1,r1,_⟩ := a b hb x h1
    obtain ⟨l2,r2,_⟩ := a d hd x h2
    rcases lt_or_gt_of_ne ne with lt | gt
    · exact (not_lt_of_ge ((Nat.mul_le_mul_left (2^t) lt).trans l2)) r1
    · exact (not_lt_of_ge ((Nat.mul_le_mul_left (2^t) gt).trans l1)) r2
  refine ⟨B.biUnion A, ?_, ?_⟩
  · rw [Finset.card_biUnion disj]
    calc
      M*L ≤ B.card * L := Nat.mul_le_mul_right _ nb
      _ = ∑ _b ∈ B, L := by simp
      _ ≤ _ := Finset.sum_le_sum na
  · intro x hx
    obtain ⟨b,hb,hx⟩ := Finset.mem_biUnion.mp hx
    obtain ⟨_,_,p,u,v⟩ := a b hb x hx
    exact ⟨p,cell_hit hy (good b hb) u v⟩

#print axioms multiply_cells
end Arrival
