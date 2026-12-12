import Std

/-!
For each positive rounded distance profile on the rotation, the limits just
before and just after the cut have defect one. Three profiles cannot add.
The reduction of long bounded trajectories to finite profiles is on paper.
-/

namespace DistanceSection

def R (m d : Nat) := (m*d + 1) / 3

theorem monotone (m : Nat) {a b : Nat} (h : a ≤ b) : R m a ≤ R m b := by
  unfold R
  exact Nat.div_le_div_right (Nat.add_le_add_right (Nat.mul_le_mul_left m h) 1)

theorem difference {m x y u v c d : Nat}
    (hh : 2 ≤ m) (ht : 1 ≤ c ∧ c ≤ 2) (hs : 1 ≤ d ∧ d ≤ 2)
    (h : m*x = 3*u+c) (k : m*y = 3*v+d) (le : x < y) :
    u < v ∧ v-u = R m (y-x) := by
  have : 2 ≤ m*(y-x) := Nat.le_trans
      (by exact hh) (by simpa using Nat.mul_le_mul_left m (show 1 ≤ y-x by omega))
  unfold R
  rw [Nat.mul_sub] at this ⊢
  omega

/-- Cross the interior break points from left to right, indexed by
positive orbit dates. Constant intervals have the same label at both ends. -/
inductive Cross (l r : Nat → Nat) : Nat → Nat → Prop where
  | nil (x : Nat) : Cross l r x x
  | next {i y : Nat} : 0 < i → Cross l r (r i) y → Cross l r (l i) y

theorem cross_le {l r : Nat → Nat} {x y : Nat} (path : Cross l r x y)
    (h : ∀ i, 0 < i → l i ≤ r i) : x ≤ y := by
  induction path with
  | nil => exact Nat.le_refl _
  | next hi _ ih => exact Nat.le_trans (h _ hi) ih

/-- l(0) is the left limit at 1, and r(0) is the right limit at 0.
At later indices they are the limits at consecutive rotations of zero. -/
structure Profile (l r : Nat → Nat) : Prop where
  positive : 0 < l 0
  incoming : ∃ a, l 0 = R 2 a ∧ r 0 = R 4 a
  outgoing : l 1 = R 4 (l 0) ∧ r 1 = R 2 (r 0)
  same : ∀ i, 0 < i → ∃ m, l (i+1) = R m (l i) ∧ r (i+1) = R m (r i)
  interior : Cross l r (r 0) (l 0)

theorem defect {l r : Nat → Nat} (h : Profile l r) : 2*l 0 = r 0 + 1 := by
  have bound : 2*l 0 ≤ r 0 + 1 := by
    obtain ⟨a, ha, hb⟩ := h.incoming
    unfold R at ha hb
    omega
  have strict : r 0 < 2*l 0 := by
    apply Nat.lt_of_not_ge
    intro bad
    have order : ∀ i, 0 < i → l i ≤ r i := by
      intro i hi
      cases i with
      | zero => omega
      | succ j =>
        clear hi
        induction j with
        | zero =>
          obtain ⟨ha,hb⟩ := h.outgoing
          rw [ha,hb]
          unfold R
          omega
        | succ j ih =>
          obtain ⟨m,ha,hb⟩ := h.same (j+1) (by omega)
          rw [ha,hb]
          exact monotone m ih
    have := cross_le h.interior order
    have := h.positive
    omega
  omega

theorem no_three {l r u v w z : Nat → Nat}
    (a : Profile l r) (b : Profile u v) (c : Profile w z)
    (left : w 0 = l 0 + u 0) (right : z 0 = r 0 + v 0) : False := by
  have ha := defect a
  have hb := defect b
  have hc := defect c
  omega

#print axioms difference
#print axioms defect
#print axioms no_three

end DistanceSection
