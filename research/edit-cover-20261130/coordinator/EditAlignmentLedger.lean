import Std

namespace CollatzEditCover

inductive Letter where
  | hold | even | odd
  deriving DecidableEq

def factor : Letter → Rat
  | .hold => 1
  | .even => 2
  | .odd => 2/3

def toll (a b : Letter) : Nat := if a = b then 0 else 1

/-- Exact reversed shortcut equations, including an alignment hold.
Actual ordinary inverse paths satisfy these equations and positivity.
The theorem below needs no converse claim about parity legality. -/
def Reverse : Letter → Rat → Rat → Prop
  | .hold, z, u => u = z
  | .even, z, u => u = 2*z
  | .odd, z, u => 3*u+1 = 2*z

theorem factor_nonneg (a : Letter) : 0 ≤ factor a := by
  cases a <;> simp [factor] <;> grind

theorem column_factor (a b : Letter) :
    factor b ≤ (3:Rat)^(toll a b) * factor a := by
  cases a <;> cases b <;> simp [factor, toll] <;> grind

theorem rational_power_add (x : Rat) (m n : Nat) :
    x^(m+n) = x^m * x^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.add_succ, Rat.pow_succ, Rat.pow_succ, ih]
    grind

theorem reverse_upper (a : Letter) (z u : Rat) (h : Reverse a z u) :
    u ≤ factor a * z := by
  cases a <;> simp [Reverse, factor] at h ⊢ <;> grind

def edits : List (Letter × Letter) → Nat
  | [] => 0
  | (a,b)::rest => toll a b + edits rest

def sourceFactor : List (Letter × Letter) → Rat
  | [] => 1
  | (a,_)::rest => factor a * sourceFactor rest

theorem sourceFactor_nonneg (cs : List (Letter × Letter)) :
    0 ≤ sourceFactor cs := by
  induction cs with
  | nil => simp [sourceFactor]; decide
  | cons c cs ih =>
    exact Rat.mul_nonneg (factor_nonneg c.1) ih

/-- Columns are traversed from the terminal target backwards. -/
inductive AlignedInverse : List (Letter × Letter) → Rat → Rat → Prop
  | nil (z : Rat) : AlignedInverse [] z z
  | cons {a b : Letter} {rest : List (Letter × Letter)} {z u v : Rat}
      (nonneg : 0 ≤ u) (edge : Reverse b z u)
      (tail : AlignedInverse rest u v) :
      AlignedInverse ((a,b)::rest) z v

theorem aligned_suffix_bound {cs : List (Letter × Letter)} {z v : Rat}
    (run : AlignedInverse cs z v) (hz : 0 ≤ z) :
    v ≤ z * (3:Rat)^(edits cs) * sourceFactor cs := by
  induction run with
  | nil z => simp [edits, sourceFactor]
  | @cons a b rest z u v hu edge tail ih =>
    have hi := ih hu
    have h1 := reverse_upper b z u edge
    have h2 := Rat.mul_le_mul_of_nonneg_right (column_factor a b) hz
    have h3 : u ≤ (3:Rat)^(toll a b) * factor a * z :=
      Rat.le_trans h1 h2
    have hm : 0 ≤ (3:Rat)^(edits rest) * sourceFactor rest :=
      Rat.mul_nonneg (Rat.pow_nonneg (by decide)) (sourceFactor_nonneg rest)
    have h4 := Rat.mul_le_mul_of_nonneg_right h3 hm
    simp only [edits, sourceFactor, rational_power_add]
    grind

/-- The analytic/finite proof must supply the displayed source-factor cap.
For the simple height-record application it is N+1. -/
theorem aligned_capped_bound {cs : List (Letter × Letter)} {z v cap : Rat}
    (run : AlignedInverse cs z v) (hz : 0 ≤ z)
    (hcap : sourceFactor cs ≤ cap) :
    v ≤ z * (3:Rat)^(edits cs) * cap := by
  have h := aligned_suffix_bound run hz
  have hp : 0 ≤ z * (3:Rat)^(edits cs) :=
    Rat.mul_nonneg hz (Rat.pow_nonneg (by decide))
  exact Rat.le_trans h (Rat.mul_le_mul_of_nonneg_left hcap hp)

#print axioms column_factor
#print axioms reverse_upper
#print axioms aligned_suffix_bound
#print axioms aligned_capped_bound

end CollatzEditCover
