import Mathlib.Data.Int.GCD
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Affine word calculations in SCALES.md, including the wraparound
case where an observed string is shorter than the chosen period. -/
namespace OrdinaryDescent.Climb

structure Block where
  a : ℤ
  d : ℤ
  c : ℤ

def Block.thenB (w v : Block) : Block :=
  ⟨w.a * v.a, w.d * v.d, v.a * w.c + w.d * v.c⟩

def single : Bool → Block
  | false => ⟨1,2,0⟩
  | true => ⟨3,2,1⟩

def encode : List Bool → Block
  | [] => ⟨1,1,0⟩
  | b::w => (single b).thenB (encode w)

def Block.realizes (w : Block) (x y : ℤ) := w.d*y = w.a*x + w.c

theorem follows {w v : Block} {x y z : ℤ}
    (h : w.realizes x y) (g : v.realizes y z) :
    (w.thenB v).realizes x z := by
  unfold Block.realizes at *
  simp only [Block.thenB]
  linear_combination w.d*g + v.a*h

theorem den (w : List Bool) : (encode w).d = (2:ℤ)^w.length := by
  induction w with
  | nil => rfl
  | cons b w ih =>
    cases b <;> simp only [encode,single,Block.thenB,ih,List.length_cons,pow_succ] <;> ring

theorem numer (w : List Bool) : ∃ q : ℕ, (encode w).a = (3:ℤ)^q := by
  induction w with
  | nil => exact ⟨0,rfl⟩
  | cons b w ih =>
    obtain ⟨q,h⟩ := ih
    cases b
    · exact ⟨q, by simp [encode,single,Block.thenB,h]⟩
    · exact ⟨q+1, by simp [encode,single,Block.thenB,h,pow_succ,mul_comm]⟩

theorem append (w v : List Bool) :
    encode (w++v) = (encode w).thenB (encode v) := by
  induction w with
  | nil => simp [encode,Block.thenB]
  | cons b w ih =>
    simp only [List.cons_append,encode,ih,Block.thenB,Block.mk.injEq]
    exact ⟨by ring,by ring,by ring⟩

def copies (w : List Bool) : ℕ → List Bool
  | 0 => []
  | n+1 => copies w n ++ w

theorem clocks (w : List Bool) (n : ℕ) :
    (encode (copies w n)).a = (encode w).a^n ∧
    (encode (copies w n)).d = (encode w).d^n := by
  induction n with
  | zero => simp [copies,encode]
  | succ n ih => simp [copies,append,Block.thenB,ih,pow_succ]

theorem powers (w : List Bool) (n : ℕ) :
    ((encode w).a - (encode w).d)*(encode (copies w n)).c =
    (encode w).c*((encode w).a^n-(encode w).d^n) := by
  induction n with
  | zero => simp [copies,encode]
  | succ n ih =>
    rw [copies,append]
    simp only [Block.thenB,(clocks w n).2,pow_succ]
    linear_combination (encode w).a*ih

/-- Two ordered terms after clearing the denominator in equation (3). -/
theorem two_terms (w v : List Bool) (n : ℕ) :
    let W := encode w
    let V := encode v
    (W.a-W.d)*(encode (copies w n ++ v)).c =
    W.c*W.a^n*V.a + ((W.a-W.d)*V.c-V.a*W.c)*W.d^n := by
  dsimp
  rw [append]
  simp only [Block.thenB,(clocks w n).2]
  linear_combination (encode v).a * powers w n

/-- Equation (8) with a signed denominator. -/
theorem repeated_state {w : List Bool} {n : ℕ} {x y : ℤ}
    (h : (encode (copies w n)).realizes x y) :
    let W := encode w
    W.d^n*((W.a-W.d)*y+W.c) = W.a^n*((W.a-W.d)*x+W.c) := by
  unfold Block.realizes at h
  rw [(clocks w n).1,(clocks w n).2] at h
  dsimp
  linear_combination ((encode w).a-(encode w).d)*h + powers w n

theorem period_divides {w : List Bool} {n : ℕ} {x y : ℤ}
    (h : (encode (copies w n)).realizes x y) :
    (2:ℤ)^(w.length*n) ∣ ((encode w).a - (encode w).d)*x+(encode w).c := by
  have ht := repeated_state h
  dsimp only at ht
  obtain ⟨q,hq⟩ := numer w
  rw [mul_comm ((encode w).a^n),den,hq,←pow_mul,←pow_mul] at ht
  rw [hq,den]
  apply Int.dvd_of_dvd_mul_left_of_gcd_one (c:=(3:ℤ)^(q*n))
  · rw [←ht]
    exact dvd_mul_right _ _
  · unfold Int.gcd; rw [Int.natAbs_pow,Int.natAbs_pow]
    exact Nat.Coprime.pow _ _ (by decide : Nat.Coprime 2 3)

theorem length_cap {w : List Bool} {n : ℕ} {x y : ℤ}
    (h : (encode (copies w n)).realizes x y)
    (hn : ¬ (encode w).realizes x x) :
    (2:ℕ)^(w.length*n) ≤ (((encode w).a - (encode w).d)*x+(encode w).c).natAbs := by
  have nz : ((encode w).a-(encode w).d)*x+(encode w).c ≠ 0 := by
    unfold Block.realizes at hn
    intro hz
    apply hn
    linarith
  simpa [Int.natAbs_pow] using Int.natAbs_le_of_dvd_ne_zero (period_divides h) nz

#print axioms two_terms
#print axioms repeated_state
#print axioms length_cap
end OrdinaryDescent.Climb
