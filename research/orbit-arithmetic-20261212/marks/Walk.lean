import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Marking all neighbors in a ball for the undirected shortcut Collatz graph.
The step relation is given by either nonnegative affine branch in either
direction. Over naturals, the equations themselves force source parity.
-/
namespace OrbitMarks

def Unit6 (n : ℕ) := n.Coprime 2 ∧ n.Coprime 3

def Smooth (n : ℕ) := 0 < n ∧ ∀ u, Unit6 u → u.Coprime n

theorem prodSmooth {x y : ℕ} (hx : Smooth x) (hy : Smooth y) : Smooth (x*y) :=
  ⟨Nat.mul_pos hx.1 hy.1, fun u hu => (hx.2 u hu).mul_right (hy.2 u hu)⟩

theorem oneSmooth : Smooth 1 := ⟨by decide, fun u _ => Nat.coprime_one_right u⟩
theorem twoSmooth : Smooth 2 := ⟨by decide, fun _ hu => hu.1⟩
theorem threeSmooth : Smooth 3 := ⟨by decide, fun _ hu => hu.2⟩

inductive Edge (x y : ℕ) : Prop
  | half (h : 2*y = x)
  | rise (h : 2*y = 3*x+1)
  | double (h : y = 2*x)
  | back (h : 3*y+1 = 2*x)

inductive Walk (X : ℕ) : ℕ → ℕ → Prop
  | here : Walk X 0 X
  | step {n x y} : Walk X n x → Edge x y → Walk X (n+1) y

/-- D*y = A*X + C - B, written without truncated subtraction. -/
structure Mark (X n y : ℕ) where
  A : ℕ
  D : ℕ
  C : ℕ
  B : ℕ
  sa : Smooth A
  sd : Smooth D
  ha : A ≤ 4^n
  hd : D ≤ 4^n
  hc : C + B ≤ 4^n
  eqn : D*y + B = A*X + C

theorem nextMark {X n x y} (r : Mark X n x) (e : Edge x y) :
    Nonempty (Mark X (n+1) y) := by
  have ea := r.ha
  have ed := r.hd
  have ec := r.hc
  have eq := r.eqn
  cases e with
  | half h =>
    refine ⟨⟨r.A, 2*r.D, r.C, r.B, r.sa, prodSmooth twoSmooth r.sd,
      by rw [pow_succ]; omega, by rw [pow_succ]; omega, by rw [pow_succ]; omega, ?_⟩⟩
    rw [mul_comm 2 r.D, mul_assoc, h]
    exact eq
  | rise h =>
    refine ⟨⟨3*r.A, 2*r.D, 3*r.C+r.D, 3*r.B, prodSmooth threeSmooth r.sa,
      prodSmooth twoSmooth r.sd, by rw [pow_succ]; omega,
      by rw [pow_succ]; omega, by rw [pow_succ]; omega, ?_⟩⟩
    rw [mul_comm 2 r.D, mul_assoc, h]
    nlinarith
  | double h =>
    refine ⟨⟨2*r.A, r.D, 2*r.C, 2*r.B, prodSmooth twoSmooth r.sa,
      r.sd, by rw [pow_succ]; omega, by rw [pow_succ]; omega,
      by rw [pow_succ]; omega, ?_⟩⟩
    rw [h]
    nlinarith
  | back h =>
    refine ⟨⟨2*r.A, 3*r.D, 2*r.C, 2*r.B+r.D, prodSmooth twoSmooth r.sa,
      prodSmooth threeSmooth r.sd, by rw [pow_succ]; omega,
      by rw [pow_succ]; omega, by rw [pow_succ]; omega, ?_⟩⟩
    have eh := congrArg (fun u => r.D*u) h
    nlinarith

theorem walkMark {X n y} (w : Walk X n y) : Nonempty (Mark X n y) := by
  induction w with
  | here => exact ⟨⟨1, 1, 0, 0, oneSmooth, oneSmooth, by simp, by simp, by simp, by simp⟩⟩
  | step _ e ih =>
    obtain ⟨r⟩ := ih
    exact nextMark r e

/-- Equality of the projective zeros forces equality of the endpoints
when those endpoints are prime to six. -/
theorem separate {X n m y z} (r : Mark X n y) (s : Mark X m z)
    (hy : Unit6 y) (hz : Unit6 z)
    (same : s.A*r.C + r.A*s.B = r.A*s.C + s.A*r.B) : y = z := by
  have h1 := congrArg (fun t => s.A*t) r.eqn
  have h2 := congrArg (fun t => r.A*t) s.eqn
  have h : (s.A*r.D)*y = (r.A*s.D)*z := by nlinarith
  apply Nat.dvd_antisymm
  · apply ((prodSmooth r.sa s.sd).2 y hy).dvd_of_dvd_mul_left
    rw [← h]
    exact dvd_mul_left _ _
  · apply ((prodSmooth s.sa r.sd).2 z hz).dvd_of_dvd_mul_left
    rw [h]
    exact dvd_mul_left _ _

#print axioms walkMark
#print axioms separate
end OrbitMarks
