import Std

/-!
For each bit position use its own odd multiplier and integral carry.
Taking the bit at that position after this affine change permutes all
binary strings of any given width. A fixed fractional input tail can
be included by taking the integer part of each multiplied tail.
This verifies the finite permutation in Digits §3, not the analytic
equidistribution theorem.
-/
namespace Collatz.Mantissa

def readBit (a b : Nat → Nat) (i x : Nat) : Nat :=
  (a i * x + b i) / 2^i % 2

variable (a b : Nat → Nat)

theorem shifted (i x z : Nat) :
    readBit a b i (x + 2^i * z) = (readBit a b i x + a i * z) % 2 := by
  have h : a i * (x + 2^i * z) + b i = (a i * x + b i) + 2^i * (a i * z) := by
    rw [Nat.mul_add, ← Nat.mul_assoc, Nat.mul_comm (a i) (2^i), Nat.mul_assoc]
    omega
  unfold readBit
  rw [h, Nat.add_mul_div_left _ _ (Nat.pow_pos (by decide : 0 < 2))]
  omega

theorem lower {i n : Nat} (hi : i < n) (x : Nat) :
    readBit a b i (x + 2^n) = readBit a b i x := by
  obtain ⟨j,h⟩ := Nat.exists_eq_add_of_le (show i+1 ≤ n by omega)
  have hp : 2^n = 2^i * (2 * 2^j) := by
    rw [h, Nat.pow_add, Nat.pow_succ, Nat.mul_assoc]
  rw [hp, shifted, ← Nat.mul_assoc, Nat.mul_comm (a i) 2, Nat.mul_assoc]
  have h2 : readBit a b i x < 2 := Nat.mod_lt _ (by decide)
  omega

theorem flip (odd : ∀ i, a i % 2 = 1) (i x : Nat) :
    readBit a b i (x + 2^i) ≠ readBit a b i x := by
  have h := shifted a b i x 1
  simp only [Nat.mul_one] at h
  have h' := odd i
  have h'' : readBit a b i x < 2 := Nat.mod_lt _ (by decide)
  omega

def Fits (v : Nat → Nat) (n x : Nat) : Prop :=
  x < 2^n ∧ ∀ i < n, readBit a b i x = v i

theorem uniqueWord (odd : ∀ i, a i % 2 = 1) (v : Nat → Nat)
    (hv : ∀ i, v i < 2) (n : Nat) :
    ∃ x, Fits a b v n x ∧ ∀ y, Fits a b v n y → y = x := by
  induction n with
  | zero =>
    refine ⟨0, ⟨by decide, by intro i hi; omega⟩, ?_⟩
    intro y hy
    have := hy.1
    simp at this
    exact this
  | succ n ih =>
    obtain ⟨x, hx, only⟩ := ih
    have hx' := hx.1
    have casesY : ∀ y, Fits a b v (n+1) y → y = x ∨ y = x + 2^n := by
      intro y hy
      have h := hy.1
      rw [Nat.pow_succ] at h
      by_cases he : y < 2^n
      · exact Or.inl (only y ⟨he, fun i hi => hy.2 i (by omega)⟩)
      · have ht : y-2^n = x := by
          apply only
          refine ⟨by omega, ?_⟩
          intro i hi
          rw [← lower a b hi (y-2^n), Nat.sub_add_cancel (by omega)]
          exact hy.2 i (by omega)
        omega
    have hd := flip a b odd n x
    by_cases hb : readBit a b n x = v n
    · refine ⟨x, ⟨by rw [Nat.pow_succ]; omega, ?_⟩, ?_⟩
      · intro i hi
        by_cases h : i = n
        · exact h.symm ▸ hb
        · exact hx.2 i (by omega)
      · intro y hy
        rcases casesY y hy with h | h
        · exact h
        · subst y
          exact False.elim (hd ((hy.2 n (by omega)).trans hb.symm))
    · refine ⟨x+2^n, ⟨by rw [Nat.pow_succ]; omega, ?_⟩, ?_⟩
      · intro i hi
        by_cases h : i = n
        · subst i
          have hx0 : readBit a b n x < 2 := Nat.mod_lt _ (by decide)
          have hx1 : readBit a b n (x+2^n) < 2 := Nat.mod_lt _ (by decide)
          have := hv n
          omega
        · rw [lower a b (show i < n by omega)]
          exact hx.2 i (by omega)
      · intro y hy
        rcases casesY y hy with h | h
        · subst y
          exact False.elim (hb (hy.2 n (by omega)))
        · exact h

#print axioms uniqueWord

end Collatz.Mantissa
