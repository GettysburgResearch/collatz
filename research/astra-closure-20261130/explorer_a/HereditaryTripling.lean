import Std

namespace HereditaryTripling

/-- All hypotheses apply to ordinary values, including the value zero if used.
One can extend a mark given only on positive values by an arbitrary value at zero. -/
structure Mark (α : Type) where
  color : Nat → α
  even (n : Nat) : color (2*n) = color n
  odd (n : Nat) : color (2*n+1) = color (3*n+2)

/-- An odd left endpoint keeps its mark under the unhalved odd branch. -/
theorem oddLeft {α : Type} (F : Mark α) (p : Nat) :
    F.color (3*(2*p+1)+1) = F.color (2*p+1) := by
  calc
    F.color (3*(2*p+1)+1) = F.color (2*(3*p+2)) := by congr 1 <;> omega
    _ = F.color (3*p+2) := F.even _
    _ = F.color (2*p+1) := (F.odd _).symm

/-- Local identities at a zero followed by one. -/
theorem zeroOne {α : Type} (F : Mark α) (a : Nat) :
    F.color (3*a+1) = F.color (4*a+1) ∧
    F.color (3*a+2) = F.color (2*a+1) := by
  constructor
  · calc
      F.color (3*a+1) = F.color (2*(3*a+1)) := (F.even _).symm
      _ = F.color (3*(2*a)+2) := by congr 1 <;> omega
      _ = F.color (2*(2*a)+1) := (F.odd _).symm
      _ = F.color (4*a+1) := by congr 1 <;> omega
  · exact (F.odd _).symm

/-- The unconditional floor-color transport, after the numerical floor formula.
When the new bit is zero, the preceding bit is one. -/
theorem floorColor {α : Type} (F : Mark α) (a b : Nat) (L : α)
    (hb : b = 0 ∨ b = 1)
    (zeroBit : b = 0 → (∃ p, a = 2*p+1) ∧ F.color a = L)
    (oneBit : b = 1 → F.color (2*a+1) = L) :
    F.color (3*a+1+b) = L := by
  rcases hb with h | h
  · obtain ⟨⟨p, hp⟩, hc⟩ := zeroBit h
    subst a
    simpa [h] using (oddLeft F p).trans hc
  · have mid := (F.odd a).symm.trans (oneBit h)
    simpa [h, Nat.add_assoc] using mid

/-- The carry in binary multiplication by three when consecutive input digits
cannot both vanish. -/
theorem carryStep (a b c : Nat) (hb : b ≤ 1) (hc : c ≤ 1)
    (no00 : 1 ≤ b+c) :
    3*(2*a+b)+1+c = 2*(3*a+1+b)+(b+c-1) ∧ b+c-1 ≤ 1 := by
  omega

/-- In a run of ones after a zero, the old and tripled right endpoints
have the indicated common primitive factor. -/
theorem rightRun (a u : Nat) (h : 1 ≤ 2^u*a) :
    3*(2^u*a-1)+2+1 = 2^u*(3*a) := by
  rw [Nat.mul_comm 3 a, ← Nat.mul_assoc]
  omega

#print axioms oddLeft
#print axioms zeroOne
#print axioms floorColor
#print axioms carryStep
#print axioms rightRun

end HereditaryTripling
