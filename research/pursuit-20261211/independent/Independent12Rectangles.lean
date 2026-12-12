import Std

/-!
Finite rectangle arithmetic in Independent12Rectangles.md.
The arrays run backwards from date zero. At index j the coefficient
m j is 2 or 4 and the tag T j takes Y (j+1) to Y j.
-/

namespace Independent12.Rectangles

structure Quad where
  a : Int
  b : Int
  c : Int
  d : Int

def flat (q : Quad) : Prop := q.a + q.d = q.b + q.c
def u (q : Quad) : Int := q.b - q.a
def v (q : Quad) : Int := q.c - q.a

def tags (q : Quad) : Prop :=
  (1 ≤ q.a ∧ q.a ≤ 2) ∧ (1 ≤ q.b ∧ q.b ≤ 2) ∧
  (1 ≤ q.c ∧ q.c ≤ 2) ∧ (1 ≤ q.d ∧ q.d ≤ 2)

def rising (x y : Quad) : Prop :=
  x.a ≤ y.a ∧ x.b ≤ y.b ∧ x.c ≤ y.c ∧ x.d ≤ y.d

def update (m : Int) (x t y : Quad) : Prop :=
  m * y.a = 3 * x.a + t.a ∧ m * y.b = 3 * x.b + t.b ∧
  m * y.c = 3 * x.c + t.c ∧ m * y.d = 3 * x.d + t.d

def nearest (m y : Int) := (m * y + 1) / 3

theorem flat_back {m : Int} {x t y : Quad}
    (step : update m x t y) (ht : tags t) (h : flat y) :
    flat x ∧ flat t := by
  unfold flat at *
  have eq : m * (y.a + y.d) = m * (y.b + y.c) := congrArg (fun k => m * k) h
  rw [Int.mul_add, Int.mul_add] at eq
  unfold update at step
  unfold tags at ht
  omega

theorem differences {m : Int} {x t y : Quad}
    (step : update m x t y) :
    m * u y = 3 * u x + u t ∧ m * v y = 3 * v x + v t := by
  unfold update at step
  unfold u v
  rw [Int.mul_sub m y.b y.a, Int.mul_sub m y.c y.a]
  omega

theorem rounding {m : Int} {x t y : Quad}
    (step : update m x t y) (ht : tags t) :
    u x = nearest m (u y) ∧ v x = nearest m (v y) := by
  have hd := differences step
  have hu : -1 ≤ u t ∧ u t ≤ 1 := by unfold u; unfold tags at ht; omega
  have hv : -1 ≤ v t ∧ v t ≤ 1 := by unfold v; unfold tags at ht; omega
  unfold nearest
  omega

theorem disjoint {x : Quad} (hx : tags x) (h : flat x) :
    u x = 0 ∨ v x = 0 := by
  unfold tags at hx
  unfold flat at h
  unfold u v
  omega

theorem triangle {x y : Quad} (hx : tags x) (hy : tags y)
    (hf : flat x) (hg : flat y) (hr : rising x y) :
    (u x = 0 ∧ u y = 0) ∨ (v x = 0 ∧ v y = 0) := by
  unfold tags at hx hy
  unfold flat at hf hg
  unfold rising at hr
  unfold u v
  omega

def allowed (i j : Int) : Prop :=
  (i = 0 ∧ j = 0) ∨ (i = 0 ∧ (j = 1 ∨ j = -1)) ∨
  (j = 0 ∧ (i = 1 ∨ i = -1)) ∨ (i = 1 ∧ j = 1) ∨ (i = -1 ∧ j = -1)

theorem legal_letter {x y : Quad} (hx : tags x) (hy : tags y) (hr : rising x y) :
    allowed (u x) (u y) ∧ allowed (v x) (v y) := by
  unfold tags at hx hy
  unfold rising at hr
  unfold u v allowed
  constructor <;> omega

theorem trit_power {n : Nat} {m z y : Int} (hm : m = 2 ∨ m = 4)
    (eq : m * y = 3 * z) (hd : (3:Int)^n ∣ z) :
    (3:Int)^(n+1) ∣ y := by
  have h : (3:Int)^(n+1) ∣ m*y := by
    rw [eq, Int.pow_succ, Int.mul_comm ((3:Int)^n)]
    exact Int.mul_dvd_mul_left 3 hd
  rw [← Int.natAbs_dvd_natAbs, Int.natAbs_pow, Int.natAbs_mul] at h
  rw [← Int.natAbs_dvd_natAbs, Int.natAbs_pow]
  have co : Nat.Coprime (3:Int).natAbs m.natAbs := by
    rcases hm with rfl | rfl <;> decide
  exact (co.pow_left (n+1)).dvd_of_dvd_mul_left h

structure History (N : Nat) (Y T : Nat → Quad) (m : Nat → Int) : Prop where
  start : flat (Y 0)
  clock : ∀ j, j < N → m j = 2 ∨ m j = 4
  tag : ∀ j, j < N → tags (T j)
  step : ∀ j, j < N → update (m j) (Y (j+1)) (T j) (Y j)
  order : ∀ j, j+1 < N → m (j+1) = 2 → rising (T (j+1)) (T j)

variable {N : Nat} {Y T : Nat → Quad} {m : Nat → Int}

theorem flat_labels (H : History N Y T m) (j : Nat) (hj : j ≤ N) :
    flat (Y j) := by
  induction j with
  | zero => exact H.start
  | succ j ih =>
    exact (flat_back (H.step j hj) (H.tag j hj) (ih (by omega))).1

theorem flat_tags (H : History N Y T m) (j : Nat) (hj : j < N) :
    flat (T j) :=
  (flat_back (H.step j hj) (H.tag j hj) (flat_labels H j (by omega))).2

theorem disjoint_letters (H : History N Y T m) (j : Nat)
    (hj : j+1 < N) (h : m (j+1) = 2) :
    (u (T (j+1)) = 0 ∧ u (T j) = 0) ∨
    (v (T (j+1)) = 0 ∧ v (T j) = 0) :=
  triangle (H.tag _ hj) (H.tag _ (by omega)) (flat_tags H _ hj)
    (flat_tags H _ (by omega)) (H.order j hj h)

theorem equal_forces_power (H : History N Y T m) (n j : Nat)
    (hj : j+n ≤ N) (eq : u (Y j) = v (Y j)) :
    (3:Int)^n ∣ u (Y j) := by
  induction n generalizing j with
  | zero => simp
  | succ n ih =>
    have lt : j < N := by omega
    have hu := H.step j lt
    have ht := H.tag j lt
    have hd := differences hu
    have he := rounding hu ht
    have hz : u (Y (j+1)) = v (Y (j+1)) := by
      rw [he.1, he.2, eq]
    have hor := disjoint ht (flat_tags H j lt)
    have hdv : m j * u (Y j) = 3 * u (Y (j+1)) := by
      rw [eq, hz] at hd
      rw [eq, hz]
      omega
    exact trit_power (H.clock j lt) hdv (ih (j+1) (by omega) hz)

theorem nondegenerate (H : History N Y T m)
    (hp : 0 < u (Y 0)) (hs : u (Y 0) < (3:Int)^N) :
    u (Y 0) ≠ v (Y 0) := by
  intro eq
  have hd := equal_forces_power H N 0 (by omega) eq
  exact (Int.not_le.mpr hs) (Int.le_of_dvd hp hd)

#print axioms flat_back
#print axioms rounding
#print axioms legal_letter
#print axioms disjoint_letters
#print axioms nondegenerate

end Independent12.Rectangles
