import Std

/-!
Finite parts of the bounded-error chain obstruction.
The closed-null support theorem, rotation recurrence, and analytic height
construction in Pointwise63Chains.md are written arguments. The sparse-gap
and finite-fiber hypotheses of the abstract chain result are explicit.
-/

namespace Pointwise63

def T (x : Nat) : Nat := if x % 2 = 0 then x / 2 else (3*x+1)/2

def orbit (x : Nat) : Nat → Nat
  | 0 => x
  | n + 1 => T (orbit x n)

def grade (x : Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => grade x n + (orbit x n % 2)

theorem orbit_add (x u t : Nat) :
    orbit x (u+t) = orbit (orbit x u) t := by
  induction t with
  | zero => rfl
  | succ t ih =>
    change T (orbit x (u+t)) = T (orbit (orbit x u) t)
    rw [ih]

theorem grade_add (x u t : Nat) :
    grade x (u+t) = grade x u + grade (orbit x u) t := by
  induction t with
  | zero => rfl
  | succ t ih =>
    change grade x (u+t) + orbit x (u+t) % 2 =
      grade x u + (grade (orbit x u) t + orbit (orbit x u) t % 2)
    rw [ih, orbit_add x u t, Nat.add_assoc]

theorem step_shifted (x : Nat) :
    3^(x%2) * (x+1) ≤ 2 * (T x+1) := by
  unfold T
  split
  · rename_i h
    rw [h, Nat.pow_zero, Nat.one_mul]
    omega
  · have h : x%2 = 1 := by omega
    rw [h, Nat.pow_one]
    omega

/-- The +1 shift is essential at the negative-one tower. -/
theorem shifted_bound (x t : Nat) :
    3^(grade x t) * (x+1) ≤ 2^t * (orbit x t+1) := by
  induction t with
  | zero => simp [grade, orbit]
  | succ t ih =>
    rw [grade, orbit, Nat.pow_add, Nat.pow_succ]
    calc
      _ = 3^(orbit x t % 2) * (3^grade x t * (x+1)) := by ac_rfl
      _ ≤ 3^(orbit x t % 2) * (2^t * (orbit x t+1)) :=
        Nat.mul_le_mul_left _ ih
      _ = 2^t * (3^(orbit x t % 2) * (orbit x t+1)) := by ac_rfl
      _ ≤ 2^t * (2 * (T (orbit x t)+1)) :=
        Nat.mul_le_mul_left _ (step_shifted _)
      _ = _ := by ac_rfl

/-- An explicit finite strictness time. Equality would require
a power of two larger than x+1 to divide x+1. -/
theorem shifted_strict {x t : Nat} (h : x+1 < 2^t) :
    3^(grade x t) * (x+1) < 2^t * (orbit x t+1) := by
  apply Nat.lt_of_le_of_ne (shifted_bound x t)
  intro he
  have hd : 2^t ∣ 3^(grade x t) * (x+1) := ⟨_,he⟩
  have hc : Nat.Coprime 2 3 := by decide
  have div : 2^t ∣ x+1 := (hc.pow t (grade x t)).dvd_of_dvd_mul_left hd
  have hp := Nat.le_of_dvd (by omega : 0 < x+1) div
  omega

/-- Normalization preserves the lower side needed for the height
obstruction, including the one-unit undershoot. -/
theorem normalized_lower {x b p e : Nat}
    (hs : 2^p * 3^e * b ≤ x+1) :
    3^(e + grade x p) * b ≤ orbit x p+1 := by
  apply Nat.le_of_mul_le_mul_left _ (Nat.two_pow_pos p)
  rw [Nat.pow_add]
  calc
    _ = 3^grade x p * (2^p * 3^e * b) := by ac_rfl
    _ ≤ 3^grade x p * (x+1) := Nat.mul_le_mul_left _ hs
    _ ≤ _ := shifted_bound _ _

/-- Both clocks may be extended by any common time before normalization. -/
theorem normalize_meeting {x y p p' e e' u v : Nat}
    (eq : orbit x u = orbit y v) :
    ∃ s t : Nat,
       orbit (orbit x p) s = orbit (orbit y p') t ∧
       (s : Int) - t = ((u : Int) - p) - ((v : Int) - p') ∧
       ((e + grade x p : Nat) : Int) + grade (orbit x p) s -
       (((e' + grade y p' : Nat) : Int) + grade (orbit y p') t) =
       ((e : Int) + grade x u) - ((e' : Int) + grade y v) := by
  let h := p+p'
  let s := u+h-p
  let t := v+h-p'
  have hu : p+s = u+h := by unfold s h; omega
  have hv : p'+t = v+h := by unfold t h; omega
  have hgx := grade_add x p s
  have hgy := grade_add y p' t
  rw [hu, grade_add, eq] at hgx
  rw [hv, grade_add] at hgy
  refine ⟨s,t,?_,?_,?_⟩
  · rw [← orbit_add, ← orbit_add, hu, hv, orbit_add x u h, orbit_add y v h, eq]
  · omega
  · omega

/-- On a graded collection of orbits, the signed change is the actual
number of odd steps along a physical path. -/
structure OddGrading where
  definedAt : Nat → Prop
  g : Nat → Int
  closed (x : Nat) : definedAt x → definedAt (T x)
  step (x : Nat) : definedAt x → g (T x) = g x + (x % 2 : Nat)

theorem OddGrading.along (a : OddGrading) {x : Nat} (hx : a.definedAt x)
    (u : Nat) :
    a.definedAt (orbit x u) ∧ a.g (orbit x u) = a.g x + grade x u := by
  induction u with
  | zero => simp [orbit, grade, hx]
  | succ u ih =>
    rw [orbit, grade, a.step _ ih.1]
    exact ⟨a.closed _ ih.1, by omega⟩

/-- Consequently normalized meeting errors telescope to differences of
single-vertex labels, even on an arbitrarily long chain. -/
theorem OddGrading.edge (a : OddGrading) {x y : Nat}
    (hx : a.definedAt x) (hy : a.definedAt y) {u v : Nat}
    (eq : orbit x u = orbit y v) (d d' : Nat) :
    ((d : Int) + grade x u) - ((d' : Int) + grade y v) =
    ((d : Int) - a.g x) - ((d' : Int) - a.g y) := by
  have hu := (a.along hx u).2
  have hv := (a.along hy v).2
  rw [eq] at hu
  omega


/-- A common ordinary future with an independent time on each arm. -/
def Joins (z x : Nat) : Prop := ∃ u v : Nat, orbit x u = orbit z v

theorem join_grade_unique {z x u v a b : Nat}
    (hz : ∀ i j : Nat, orbit z i = orbit z j → i = j)
    (hu : orbit x u = orbit z v)
    (ha : orbit x a = orbit z b) :
    (grade z v : Int) - grade x u = (grade z b : Int) - grade x a := by
  have eq : v+a = b+u := by
    apply hz
    rw [orbit_add z, orbit_add z b, ← hu, ← ha, ← orbit_add,
      ← orbit_add, Nat.add_comm u a]
  have g₁ := grade_add x u a
  have g₂ := grade_add x a u
  have g₃ := grade_add z v a
  have g₄ := grade_add z b u
  rw [hu] at g₁
  rw [ha, Nat.add_comm a u] at g₂
  rw [eq] at g₃
  omega

theorem joindown {z x : Nat} (h : Joins z x) : Joins z (T x) := by
  obtain ⟨u,v,eq⟩ := h
  refine ⟨u,v+1,?_⟩
  change orbit (orbit x 1) u = T (orbit z v)
  rw [← orbit_add, Nat.add_comm, orbit, eq]

/-- An ordinary nonrepeating component carries an actual odd grading. -/
theorem exists_grading {z : Nat}
    (hz : ∀ i j : Nat, orbit z i = orbit z j → i = j) :
    ∃ a : OddGrading, ∀ x, a.definedAt x ↔ Joins z x := by
  classical
  let clock (x : Nat) (h : Joins z x) : Nat := Classical.choose h
  let refclock (x : Nat) (h : Joins z x) : Nat :=
    Classical.choose (Classical.choose_spec h)
  have meet (x : Nat) (h : Joins z x) :
      orbit x (clock x h) = orbit z (refclock x h) :=
    Classical.choose_spec (Classical.choose_spec h)
  let g : Nat → Int := fun x =>
    if h : Joins z x then
      (grade z (refclock x h) : Int) - grade x (clock x h)
    else 0
  have form (x u v : Nat) (eq : orbit x u = orbit z v) :
      g x = (grade z v : Int) - grade x u := by
    have hx : Joins z x := ⟨u,v,eq⟩
    unfold g
    rw [dite_eq_left hx]
    exact join_grade_unique hz (meet x hx) eq
  have edge (x : Nat) (hx : Joins z x) : g (T x) = g x + (x%2 : Nat) := by
    obtain ⟨u,v,eq⟩ := joindown hx
    have ex : orbit x (1+u) = orbit z v := by
      rw [orbit_add]
      exact eq
    have shift : grade x (1+u) = x%2 + grade (T x) u := by
      rw [grade_add]
      simp [grade, orbit]
    rw [form (T x) u v eq, form x _ _ ex, shift]
    omega
  exact ⟨⟨Joins z,g,fun _ h => joindown h, edge⟩,fun _ => Iff.rfl⟩

/-- An increased grade at the source excludes any specified finite
low set from the entire future. -/
theorem OddGrading.avoid (a : OddGrading) {x B : Nat} (hx : a.definedAt x)
    (large : ∀ y ≤ B, a.definedAt y → a.g y < a.g x) (t : Nat) :
    B < orbit x t := by
  have pair := a.along hx t
  by_cases lt : orbit x t ≤ B
  · have hlt := large (orbit x t) lt pair.1
    omega
  · omega

section Barrier

variable {V : Type} {E : V → V → Prop} {R : V → Int} {B M : Nat}

/-- An M-window beginning above a contains a gap of B labels.
The written proof obtains these gaps from the translated null set. -/
def Gaps (R : V → Int) (B M : Nat) : Prop :=
  ∀ a : Int, ∃ t : Int, a ≤ t ∧ t ≤ a + M ∧
    ∀ v : V, R v ≤ t ∨ t+B < R v

def Jump (E : V → V → Prop) (R : V → Int) (B : Nat) : Prop :=
  ∀ v w : V, E v w → R w ≤ R v + B ∧ R v ≤ R w + B

inductive Walk (E : V → V → Prop) (v : V) : V → Prop where
  | nil : Walk E v v
  | snoc {w z : V} : Walk E v w → E w z → Walk E v z

/-- A gap of B consecutive labels cannot be crossed by B-bounded steps. -/
theorem Walk.cannot_cross {v w : V} (h : Walk E v w)
    (step : Jump E R B) (t : Int) (low : R v ≤ t)
    (gap : ∀ z : V, R z ≤ t ∨ t+B < R z) : R w ≤ t := by
  induction h with
  | nil => exact low
  | @snoc w z _ e ih =>
    have up := (step w z e).1
    have hgap := gap z
    omega

theorem Walk.range {v w : V} (h : Walk E v w)
    (step : Jump E R B) (empty : Gaps R B M) :
    R w ≤ R v + M ∧ R v ≤ R w + M := by
  obtain ⟨t,hv,ht,gap⟩ := empty (R v)
  have h₁ := h.cannot_cross step t hv gap
  have h₂ : R v ≤ R w + M := by
    obtain ⟨s,hw,hs,gap'⟩ := empty (R w)
    by_cases hv' : R v ≤ s
    · omega
    · have high : s+B < R v := by specialize gap' v; omega
      have above : s+B < R w := by
        clear hv' hw hs h₁
        induction h with
        | nil => exact high
        | @snoc a b _ e ih =>
          have dn := (step a b e).2
          have gb := gap' b
          omega
      omega
  omega

/-- The input uses an explicit finite list for each bounded range. -/
def Proper (R : V → Int) : Prop :=
  ∀ a b : Int, ∃ L : List V, ∀ w : V, a ≤ R w → R w ≤ b → w ∈ L

theorem finite_components (step : Jump E R B) (empty : Gaps R B M)
    (proper : Proper R) (v : V) :
    ∃ L : List V, ∀ w : V, Walk E v w → w ∈ L := by
  obtain ⟨L,cover⟩ := proper (R v - M) (R v + M)
  refine ⟨L, fun w h => ?_⟩
  have pair := h.range step empty
  exact cover w (by omega) pair.1

end Barrier


/-- A physical edge between already normalized vertices. There is no
clock restriction, and the error is allowed in both directions. -/
def GradeEdge {V : Type} (w d : V → Nat) (B : Nat) (i j : V) : Prop :=
  ∃ s t : Nat,
     orbit (w i) s = orbit (w j) t ∧
     d i + grade (w i) s ≤ d j + grade (w j) t + B ∧
     d j + grade (w j) t ≤ d i + grade (w i) s + B

def labels {V : Type} (w d : V → Nat) (a : OddGrading) (i : V) : Int :=
  (d i : Int) - a.g (w i)

/-- Apply the discrete argument to the genuine ordinary comparison graph
on a single component with a nonrepeating reference. Both analytic inputs
are kept as hypotheses on a grading representing that component. -/
theorem physical_finite_components {V : Type} {z B : Nat}
    (hz : ∀ i j : Nat, orbit z i = orbit z j → i = j)
    (w d : V → Nat) (component : ∀ i, Joins z (w i))
    (analytic : ∀ a : OddGrading, (∀ x, a.definedAt x ↔ Joins z x) →
       Proper (labels w d a) ∧ ∃ M : Nat, Gaps (labels w d a) B M)
    (i : V) :
    ∃ L : List V, ∀ j, Walk (GradeEdge w d B) i j → j ∈ L := by
  obtain ⟨a,ha⟩ := exists_grading hz
  obtain ⟨proper,M,gaps⟩ := analytic a ha
  have step : Jump (GradeEdge w d B) (labels w d a) B := by
    intro j k h
    obtain ⟨s,t,eq,h₁,h₂⟩ := h
    have diff := a.edge ((ha _).mpr (component j)) ((ha _).mpr (component k))
      eq (d j) (d k)
    unfold labels
    omega
  exact finite_components step gaps proper i

end Pointwise63

#print axioms Pointwise63.normalize_meeting
#print axioms Pointwise63.exists_grading
#print axioms Pointwise63.physical_finite_components
