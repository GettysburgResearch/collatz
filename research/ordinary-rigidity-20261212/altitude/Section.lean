import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Vertical sections of disjoint run triangles

Finite order and gap inequalities for QUADRATIC.md. These use real
coordinates. No formal form of the p-adic Subspace Theorem is assumed.
-/
namespace RunTile

structure Tile where
  h : ℝ
  a : ℝ
  b : ℝ

def Tile.has (p : Tile) (u v : ℝ) : Prop :=
  0 < u ∧ 0 < v ∧ u < p.h ∧ v < p.a ∧ p.b < u + v

structure Slice where
  lo : ℝ
  hi : ℝ

/-- A positive interval clipped from a vertical section of p,
where at least d units of rightward travel are available. -/
def Live (p : Tile) (u d : ℝ) (I : Slice) : Prop :=
  0 < u ∧ 0 ≤ I.lo ∧ I.lo < I.hi ∧ I.hi ≤ p.a ∧ p.b ≤ u + I.lo ∧
  u + d ≤ p.h

def Apart (p q : Tile) : Prop :=
  ∀ u v, p.has u v → q.has u v → False

/-- Even when the tiles are clipped to a small square, increasing
the first coordinate can detect an overlap outside that square. -/
theorem persistent_gap {p q : Tile} {u d : ℝ} {I J : Slice}
    (h : Apart p q) (hp : Live p u d I) (hq : Live q u d J)
    (order : I.hi ≤ J.lo) : I.hi + d ≤ J.lo := by
  obtain ⟨up, lp, pp, ap, bp, rp⟩ := hp
  obtain ⟨_, _, pq, aq, bq, rq⟩ := hq
  by_contra! gap
  let δ := (d + J.lo - I.hi)/2
  let e := min ((I.hi - I.lo)/2) ((I.hi + δ - J.lo)/2)
  have hd : 0 < δ := by unfold δ; linarith
  have hd' : δ < d := by unfold δ; linarith
  have he : 0 < e := by
    unfold e
    apply lt_min
    · linarith
    · unfold δ
      linarith
  have ea : e ≤ (I.hi - I.lo)/2 := min_le_left _ _
  have eb : e ≤ (I.hi + δ - J.lo)/2 := min_le_right _ _
  apply h (u+δ) (I.hi-e)
  · unfold Tile.has
    refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith
  · unfold Tile.has
    refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith

def ordered (d A B : ℝ) : List Slice → Prop
  | [] => A ≤ B+d
  | i::t => A ≤ i.lo ∧ i.lo ≤ i.hi ∧ i.hi ≤ B ∧ ordered d (i.hi+d) B t

def lengths : List Slice → ℝ
  | [] => 0
  | i::t => (i.hi-i.lo) + lengths t

theorem room {d A B : ℝ} {l : List Slice} (h : ordered d A B l) :
    lengths l + (l.length:ℝ)*d ≤ B - A + d := by
  induction l generalizing A with
  | nil =>
    simp [lengths,ordered] at h ⊢
    linarith
  | cons i l ih =>
    obtain ⟨a,_,_,t⟩ := h
    have b := ih t
    simp only [lengths,List.length_cons,Nat.cast_add,Nat.cast_one]
    linarith

/-- If there are at least two intervals, the new length charged
to this bin cannot consume almost all of the earlier gap. -/
theorem multiple {d A B S prev : ℝ} {l : List Slice}
    (h : ordered d A B l) (n : 2 ≤ l.length) (hd : 0 ≤ d)
    (thin : S ≤ 1000*d)
    (added : prev - (B - A - lengths l) ≤ (l.length:ℝ)*S) :
    prev ≤ 4000 * (B - A - lengths l) := by
  have nn : (2:ℝ) ≤ (l.length:ℝ) := by exact_mod_cast n
  have h1 := room h
  have h2 := mul_le_mul_of_nonneg_left thin (show (0:ℝ) ≤ l.length by positivity)
  have h3 := mul_le_mul_of_nonneg_right nn hd
  linarith

/-- The two alternatives for one clipped interval, respectively
a descendant square and the initial square against v=0. -/
theorem single {T w s d bottom : ℝ} (hd : s ≤ 1000*d)
    (hl : w ≤ s-d)
    (choice : s ≤ T ∨ (d ≤ bottom ∧ bottom + w ≤ T)) (ht : 0 ≤ T) :
    T ≤ 4000 * (T-w) := by
  rcases choice with h | ⟨a,b⟩ <;> linarith

/-- Every admissible section retains a fixed fraction, independently
of the number of triangles in it and the size cutoff. -/
theorem retained (U : ℕ → ℝ) {n : ℕ} (hn : n ≤ 100)
    (h : ∀ i < n, U i ≤ 4000*U (i+1)) (hp : 0 ≤ U 0) :
    U 0 ≤ 4000^100 * U n := by
  have aux : U 0 ≤ 4000^n * U n := by
    induction n with
    | zero => simp
    | succ k ih =>
      have hk := ih (by omega) (fun i hi => h i (by omega))
      rw [pow_succ,mul_assoc]
      exact hk.trans (mul_le_mul_of_nonneg_left (h k (by omega)) (by positivity))
  have un : 0 ≤ U n := by
    by_contra! lt
    exact (mul_neg_of_pos_of_neg (show (0:ℝ) < 4000^n by positivity) lt).not_ge (hp.trans aux)
  exact aux.trans (mul_le_mul_of_nonneg_right
    (pow_le_pow_right₀ (show (1:ℝ) ≤ 4000 by norm_num) hn) un)

#print axioms persistent_gap
#print axioms room
#print axioms multiple
#print axioms single
#print axioms retained

end RunTile

