import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Algebra.Ring.Int.Parity
import Mathlib.Tactic.Ring

/-! Finite template checks and the crossed-boundary argument in SHARP.md. -/

namespace ReturnSharp

structure State where
  e : ℕ
  f : ℕ
  d : ℤ
deriving DecidableEq

def A : State := ⟨3,0,1⟩
def B : State := ⟨2,0,-1⟩
def C : State := ⟨2,0,-3⟩
def D : State := ⟨2,1,-6⟩
def E : State := ⟨1,0,-5⟩
def F : State := ⟨2,2,-8⟩
def G : State := ⟨1,2,-6⟩
def H : State := ⟨1,1,-4⟩
def I : State := ⟨0,1,-3⟩
def J : State := ⟨1,2,-2⟩
def K : State := ⟨0,1,-1⟩
def L : State := ⟨0,3,-1⟩
def M : State := ⟨1,1,-8⟩
def N : State := ⟨0,0,-6⟩
def O : State := ⟨0,2,-9⟩

def check (target : State) : State → List ℕ → List State → Bool
  | s, [], [] => decide (s = target)
  | s, b::bs, u::us =>
    decide (s.e < b+u.e ∧ s.f < b+u.f ∧
            2^b * u.d = 3*s.d + 2^s.f - 2^s.e ∧
            ((u.e ≤ 2 ∧ u.f ≤ 2) ∨ (u = L ∧ us = []))) &&
    check target u bs us
  | _, _, _ => false

def short : List (List State) :=
  [[G,H,D,E,F], [D,E,M,G,F], [D,E,F,G,F]]

def long : List (List State) :=
  [[G,H,G,H,D,E,F], [G,H,D,E,M,G,F], [G,H,D,E,F,G,F],
   [D,E,M,N,O,G,F], [D,E,M,G,F,G,F], [D,E,F,G,F,G,F]]

theorem charts :
    check F A [2,1,2,2,1,2,1] [B,C,C,C,D,E,F] = true ∧
    check L F [2,2,1,2,1,2,1,2,2,1,2,1,2,2,1,2,1]
      [G,H,G,H,G,H,G,H,I,H,I,H,I,J,J,K,L] = true ∧
    short.length = 3 ∧ short.Nodup ∧ short.all (check F F [2,2,1,2,1]) = true ∧
    long.length = 6 ∧ long.Nodup ∧ long.all (check F F [2,2,1,2,1,2,1]) = true := by
  decide

/-- Signs are invariant under a homogeneous positive dilation. -/
theorem zero_of_crossing {P : ℕ} (b : ℕ → ℕ) (r : ℕ → ℤ)
    (step : ∀ i < P, 2^(b i) * r (i+1) = 3*r i)
    (last : r P = -r 0) : r 0 = 0 := by
  have aux (n : ℕ) (hn : n ≤ P) :
      (0 < r 0 → 0 < r n) ∧ (r 0 < 0 → r n < 0) := by
    induction n with
    | zero => simp
    | succ i ih =>
      obtain ⟨pos,neg⟩ := ih (by omega)
      have h := step i (by omega)
      have hp : (0:ℤ) < 2^(b i) := pow_pos (by decide) _
      constructor
      · intro he
        have hh := pos he
        exact pos_of_mul_pos_right (show 0 < 2^(b i)*r (i+1) by omega) hp.le
      · intro he
        have hh := neg he
        exact neg_of_mul_neg_right (show 2^(b i)*r (i+1) < 0 by omega) hp.le
  obtain ⟨pos,neg⟩ := aux P le_rfl
  omega

/-- A supplied crossed pair of lifted numerator sequences follows the
integer template, irrespective of the size of the common denominator. -/
theorem crossed {P : ℕ} (b : ℕ → ℕ) (s : ℕ → State) (x y : ℕ → ℤ) (q : ℤ)
    (left : ∀ i < P, 2^(b i) * x (i+1) = 3*x i + 2^(s i).e * q)
    (right : ∀ i < P, 2^(b i) * y (i+1) = 3*y i + 2^(s i).f * q)
    (path : ∀ i < P, 2^(b i) * (s (i+1)).d = 3*(s i).d + 2^(s i).f - 2^(s i).e)
    (cross₁ : x P = y 0) (cross₂ : y P = x 0)
    (start : s 0 = A) (finish : s P = L) :
    y 0 = x 0 + q := by
  let r := fun i => y i - x i - (s i).d*q
  have step (i : ℕ) (hi : i < P) :
      2^(b i) * r (i+1) = 3*r i := by
    dsimp [r]
    rw [mul_sub, mul_sub, ←mul_assoc, left i hi, right i hi, path i hi]
    ring
  have last : r P = -r 0 := by
    dsimp [r]
    rw [cross₁, cross₂, start, finish]
    dsimp [A,L]
    ring
  have hr := zero_of_crossing b r step last
  dsimp [r] at hr
  rw [start] at hr
  dsimp [A] at hr
  omega

#print axioms charts
#print axioms crossed

end ReturnSharp
