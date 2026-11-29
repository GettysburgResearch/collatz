import Std

namespace CollatzOpenRange.SparseEditBlocks

/-- Columns are listed starting at the forward-terminal end of the alignment.
    A comparison step has r = 1, a hold r = 0, and an odd step e = 1. -/
structure Column where
  r : Nat
  e : Nat
  c : Int

/-- Later comparison state v becomes earlier state v'.  On a hold both
    exponents are zero. The correction uses the two actual native states. -/
theorem differenceColumn {r e : Nat} {u u' v v' : Int}
    (h : (3 : Int)^e * v' = 2^r * v - e) :
    (3 : Int)^e * (v' - u') =
      2^r * (v-u) + (2^r * u - e - 3^e * u') := by
  grind

theorem matchedCorrection {r e : Nat} {u u' : Int}
    (h : (3 : Int)^e * u' = 2^r * u - e) :
    2^r * u - e - 3^e * u' = 0 := by omega

def length : List Column → Nat
  | [] => 0
  | q :: qs => q.r + length qs

def grade : List Column → Nat
  | [] => 0
  | q :: qs => q.e + grade qs

/-- Weight every edit by the powers of two following its column and the
    powers of three preceding its column in the reverse ordering. -/
def noise : List Column → Int
  | [] => 0
  | q :: qs => 2^(length qs) * q.c + 3^q.e * noise qs

inductive Trace : List Column → Int → Int → Prop where
  | nil (d : Int) : Trace [] d d
  | cons {q : Column} {qs : List Column} {d mid last : Int}
      (step : (3 : Int)^q.e * mid = 2^q.r * d + q.c)
      (tail : Trace qs mid last) : Trace (q :: qs) d last

theorem sparseIdentity {qs : List Column} {d last : Int} (h : Trace qs d last) :
    (3 : Int)^(grade qs) * last = 2^(length qs) * d + noise qs := by
  induction h with
  | nil d => simp [grade, length, noise]
  | @cons q qs d mid last step tail ih =>
    simp only [grade, length, noise, Int.pow_add]
    have h1 := congrArg (fun z : Int => (3 : Int)^q.e * z) ih
    have h2 := congrArg (fun z : Int => (2 : Int)^(length qs) * z) step
    grind

#print axioms differenceColumn
#print axioms matchedCorrection
#print axioms sparseIdentity

end CollatzOpenRange.SparseEditBlocks
