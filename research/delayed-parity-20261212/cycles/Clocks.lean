import Mathlib.Data.Int.ModEq
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
A finite step in DIFFERENCES §4. An entry a in a word prescribes
a+1 divisions by two. The final state must also be odd.
All equations are over ℤ. A positive initial value makes every
successive value positive by the displayed recurrence.
-/

namespace OddClock

def bits : List ℕ → ℕ
  | [] => 1
  | a :: w => a + 1 + bits w

def plays (x : ℤ) : List ℕ → Prop
  | [] => x ≡ 1 [ZMOD 2]
  | a :: w => ∃ y : ℤ, 3*x+1 = 2^(a+1)*y ∧ plays y w

theorem odd_start {x : ℤ} {w : List ℕ} (h : plays x w) :
    x ≡ 1 [ZMOD 2] := by
  cases w with
  | nil => exact h
  | cons a w =>
    obtain ⟨y,hy,_⟩ := h
    rw [pow_succ, mul_comm _ (2:ℤ), mul_assoc] at hy
    change x % 2 = 1 % 2
    omega

theorem pullback (a b : ℕ) (x z : ℤ) :
    (∃ y : ℤ, 3*x+1 = 2^(a+1)*y ∧ y ≡ z [ZMOD (2:ℤ)^b]) ↔
    (3*x+1 ≡ 2^(a+1)*z [ZMOD (2:ℤ)^(a+1+b)]) := by
  rw [pow_add (2:ℤ) (a+1) b]
  constructor
  · rintro ⟨y, hy, h⟩
    rw [hy]
    exact h.mul_left'
  · intro h
    obtain ⟨k, hk⟩ := h.dvd
    refine ⟨z - (2:ℤ)^b * k, ?_, ?_⟩
    · rw [mul_sub, ← mul_assoc, ← hk]
      ring
    · rw [Int.modEq_iff_dvd]
      exact ⟨k, by ring⟩

theorem one_class (w : List ℕ) :
    ∃ z : ℤ, ∀ x : ℤ, plays x w ↔ x ≡ z [ZMOD (2:ℤ)^bits w] := by
  induction w with
  | nil => exact ⟨1, by intro x; simp [plays, bits]⟩
  | cons a w ih =>
    obtain ⟨z, hz⟩ := ih
    let n := a+1+bits w
    have inv : ∃ u : ℤ, 3*u ≡ 1 [ZMOD (2:ℤ)^n] := by
      simpa using Int.mod_coprime (Nat.Coprime.pow_right n (by decide : Nat.Coprime 3 2))
    obtain ⟨u, hu⟩ := inv
    let v := (2:ℤ)^(a+1)*z - 1
    refine ⟨u*v, fun x => ?_⟩
    simp only [plays, hz, pullback, bits]
    have hv : 3*(u*v)+1 ≡ (2:ℤ)^(a+1)*z [ZMOD (2:ℤ)^n] := by
      have e := (hu.mul_right v).add_right 1
      rw [mul_assoc, one_mul, show v+1 = 2^(a+1)*z by unfold v; ring] at e
      exact e
    constructor
    · intro h
      have h3 := Int.ModEq.add_right_cancel' 1 (h.trans hv.symm)
      have hh := h3.mul_left u
      rw [← mul_assoc, ← mul_assoc, mul_comm u (3:ℤ)] at hh
      have h' := ((hu.mul_right x).symm.trans hh).trans (hu.mul_right (u*v))
      simpa using h'
    · intro h
      exact ((h.mul_left 3).add_right 1).trans hv

theorem shared_word {x y : ℤ} {w : List ℕ} (hx : plays x w) (hy : plays y w) :
    (2:ℤ)^bits w ∣ y-x := by
  obtain ⟨z, hz⟩ := one_class w
  exact (((hz x).mp hx).trans ((hz y).mp hy).symm).dvd

#print axioms odd_start
#print axioms one_class
#print axioms shared_word

end OddClock
