import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Int.Basic
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-! The two-arm grade distance and a binary disintegration of its potential.
No Haar probability or infinite-time limit is used in this file. -/

namespace GradeDistance

def T (x : ℤ) : ℤ := if x%2 = 0 then x/2 else (3*x+1)/2

structure State where
  k : ℕ
  c : ℤ
deriving DecidableEq

def next (s : State) (b : Bool) : State :=
  if s.c % 2 = 0 then
    if b then ⟨s.k, (3*s.c+1-3^s.k)/2⟩ else ⟨s.k,s.c/2⟩
  else if b then
    match s.k with
    | 0 => ⟨1,(1-3*s.c)/2⟩
    | l+1 => ⟨l,(s.c-3^l)/2⟩
  else ⟨s.k+1,(3*s.c+1)/2⟩

def linked (s : State) (x y : ℤ) : Prop :=
  y = 3^s.k*x+s.c

lemma power_mod_two (k : ℕ) : (3:ℤ)^k % 2 = 1 := by
  induction k with
  | zero => decide
  | succ k hk =>
    rw [pow_succ, Int.mul_emod, hk]
    decide

/-- Reorder the two arms just when the signed gap becomes negative. -/
theorem transition (k : ℕ) (c x y : ℤ) (h : y = 3^k*x+c) :
    let r := next ⟨k,c⟩ (decide (x%2 ≠ 0))
    if k = 0 ∧ c%2 ≠ 0 ∧ x%2 ≠ 0 then linked r (T y) (T x)
    else linked r (T x) (T y) := by
  subst y
  have hpar : (3^k*x+c) % 2 = (x+c)%2 := by
    rw [Int.add_emod, Int.mul_emod, power_mod_two, one_mul, Int.emod_emod,
        ← Int.add_emod]
  dsimp only [next, linked, T]
  by_cases hx : x%2 = 0
  · obtain ⟨u,hu⟩ : ∃ u : ℤ, x=2*u := ⟨x/2,by omega⟩
    subst x
    by_cases hc : c%2 = 0
    · have hy : (3^k*(2*u)+c)%2 = 0 := by omega
      simp [hy,hx,hc]
      rw [show (3:ℤ)^k*(2*u)+c = 2*(3^k*u)+c by ring]
      omega
    · have hy : (3^k*(2*u)+c)%2 ≠ 0 := by omega
      simp [hy,hx,hc]
      rw [show 3*((3:ℤ)^k*(2*u)+c)+1 = 2*(3^(k+1)*u)+(3*c+1) by
            rw [pow_succ]; ring]
      omega
  · have hw : 2*((3*x+1)/2) = 3*x+1 := by omega
    let z := (3*x+1)/2
    change 2*z = 3*x+1 at hw
    by_cases hc : c%2 = 0
    · have hy : (3^k*x+c)%2 ≠ 0 := by omega
      have eq : 3*(3^k*x+c)+1 = 2*(3^k*z)+(3*c+1-3^k) := by
        linear_combination -(3:ℤ)^k*hw
      simp [hy,hx,hc,eq]
      change _ = _*z+_
      omega
    · have hy : (3^k*x+c)%2 = 0 := by omega
      cases k with
      | zero =>
        simp [hx,hc]
        omega
      | succ k =>
        have eq : 3^(k+1)*x+c = 2*(3^k*z)+(c-3^k) := by
          rw [pow_succ]
          linear_combination -(3:ℤ)^k*hw
        simp [hx,hc,eq]
        change _ = _*z+_
        omega

def bonus (s : State) : ℤ := if s.k = 0 ∧ s.c%2 ≠ 0 then 1 else 0
def splitBit (s : State) : ℤ := if s.c%2 ≠ 0 then 1 else 0

theorem first (s : State) :
    ((next s false).k : ℤ) + (next s true).k = 2*(s.k+bonus s) := by
  obtain ⟨k,c⟩ := s
  cases k <;> by_cases h : c%2 = 0 <;> simp [next,bonus,h] <;> omega

theorem second (s : State) :
    ((next s false).k : ℤ)^2 + ((next s true).k : ℤ)^2 =
      2*((s.k : ℤ)^2+splitBit s) := by
  obtain ⟨k,c⟩ := s
  cases k <;> by_cases h : c%2 = 0 <;> simp [next,splitBit,h] <;> ring

def mass (f : State → ℤ) : ℕ → State → ℤ
  | 0,s => f s
  | n+1,s => mass f n (next s false) + mass f n (next s true)

theorem increment (n : ℕ) (s : State) :
    mass (fun a => a.k) (n+1) s =
      2*(mass (fun a => a.k) n s + mass bonus n s) := by
  induction n generalizing s with
  | zero => exact first s
  | succ n ih =>
    rw [mass, ih, ih]; simp only [mass]
    ring

theorem increment_sq (n : ℕ) (s : State) :
    mass (fun a => (a.k : ℤ)^2) (n+1) s =
      2*(mass (fun a => (a.k : ℤ)^2) n s + mass splitBit n s) := by
  induction n generalizing s with
  | zero => exact second s
  | succ n ih =>
    rw [mass, ih, ih]; simp only [mass]
    ring

#print axioms transition
#print axioms increment
#print axioms increment_sq

end GradeDistance
