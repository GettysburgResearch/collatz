import Std

/-! Finite rounding and digit identities in ARC_ENTROPY.md. -/

namespace ArcEntropy

/-- If a fixed pair of labels gives the same scaled center C
for two defects, and both errors are less than half a unit,
the integer defects are identical. -/
theorem unique (D E C : Int) (M : Nat)
    (h : 2 * ((M : Int)*D-C).natAbs < M)
    (g : 2 * ((M : Int)*E-C).natAbs < M) :
    D = E := by
  have p := Int.natAbs_sub_le ((M : Int)*D-C) ((M : Int)*E-C)
  rw [show (M : Int)*D-C-((M : Int)*E-C) = (M : Int)*(D-E) by grind,
      Int.natAbs_mul, Int.natAbs_natCast] at p
  apply Int.eq_of_sub_eq_zero
  apply Classical.byContradiction
  intro hne
  have hm := Nat.le_mul_of_pos_right M (Int.natAbs_pos.mpr hne)
  omega

/-- Exact scaled error formula for rounded endpoint labels. -/
theorem error (P Q M x y u v D E : Int)
    (first : M*x + u = D)
    (last : M*y + v = E) :
    M*(P*y-Q*x) - (Q*u-P*v) = P*E-Q*D := by
  rw [← first, ← last]
  grind

/-- A pair of words in least-significant digit first order. -/
abbrev Word := List (Bool × Bool)

def numeral (f : Bool × Bool → Int) : Word → Int
  | [] => 0
  | p :: ps => f p + 2*numeral f ps

def delta (p : Bool × Bool) : Int := (p.1.toNat : Int) - p.2.toNat

def dist : Word → Nat
  | [] => 0
  | p :: ps => (if p.1 = p.2 then 0 else 1) + dist ps

def support : Word → Nat
  | [] => 0
  | p :: ps => (delta p).natAbs + support ps

theorem difference (w : Word) :
    numeral (fun p => p.1.toNat) w - numeral (fun p => p.2.toNat) w =
         numeral delta w := by
  induction w with
  | nil => simp [numeral]
  | cons p w ih =>
    simp only [numeral]
    have := show delta p = (p.1.toNat : Int) - p.2.toNat from rfl
    omega

theorem signedSupport (w : Word) : support w = dist w := by
  induction w with
  | nil => rfl
  | cons p w ih =>
    rcases p with ⟨a,b⟩
    cases a <;> cases b <;> simp [support, dist, delta, ih]

#print axioms unique
#print axioms error
#print axioms difference
#print axioms signedSupport

end ArcEntropy
