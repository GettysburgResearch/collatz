import Std

namespace SchurCarry

/-- Odd dates are counted from the initial time, starting at zero. -/
def carry (dates : List Nat) := dates.foldl (fun c d => 3*c+2^d) 0

def step (n : Nat) : Nat := if n % 2 = 0 then n/2 else (3*n+1)/2

/-- This trace uses the true integer step for every successive word symbol. -/
def Trace : List Bool → Nat → Nat → Prop
  | [], x, y => x = y
  | b::w, x, y => x % 2 = (if b then 1 else 0) ∧ Trace w (step x) y

def grade : List Bool → Nat
  | [] => 0
  | b::w => grade w + (if b then 1 else 0)

def intercept : List Bool → Nat
  | [] => 0
  | b::w => 2*intercept w + (if b then 3^(grade w) else 0)

private theorem oddPower (g : Nat) : 3^g % 2 = 1 := by
  induction g with
  | zero => decide
  | succ g ih => rw [Nat.pow_succ, Nat.mul_mod]; omega

/-- An exact ordinary affine equality suffices for the entire native path. -/
theorem traceOfEquation (w : List Bool) (x y : Nat)
    (h : 3^(grade w)*x + intercept w = 2^w.length*y) : Trace w x y := by
  induction w generalizing x with
  | nil => simpa [Trace, grade, intercept] using h
  | cons b w ih =>
    have hp (z : Nat) : (3^(grade w)*z)%2 = z%2 := by
      rw [Nat.mul_mod, oddPower]
      simp
    cases b with
    | false =>
      simp only [grade, intercept, Bool.false_eq_true, ↓reduceIte, Nat.add_zero,
        List.length_cons, Nat.pow_succ] at h
      have he : x%2=0 := by
        have heq : 3^(grade w)*x + 2*intercept w = 2*(2^w.length*y) := by grind
        have hz := hp x
        omega
      refine ⟨he, ih _ ?_⟩
      simp [step, he]
      have hx : x = 2*(x/2) := by omega
      conv at h => lhs; rw [hx]
      grind
    | true =>
      simp only [grade, intercept, ↓reduceIte, List.length_cons, Nat.pow_succ] at h
      have ho : x%2=1 := by
        have heq : 3^(grade w)*(3*x+1) + 2*intercept w = 2*(2^w.length*y) := by grind
        have hz := hp (3*x+1)
        omega
      refine ⟨ho, ih _ ?_⟩
      have hn : x%2 ≠ 0 := by omega
      simp only [step, hn, ↓reduceIte]
      have hx : 2*((3*x+1)/2)=3*x+1 := by omega
      grind

theorem twoOddSum (a b : Nat) :
    carry [a,b] + carry [b,b+2] = carry [a,b+3] := by
  simp [carry, Nat.pow_add]
  omega

theorem swapResidue (a b : Nat) (hu : a%3 ≠ 0) (he : a%3 = b%3) :
    ((7*a)%3 = b%3 ∧ (7*a)%9 ≠ b%9) ∨
    ((7*b)%3 = a%3 ∧ (7*b)%9 ≠ a%9) := by omega

/-- A finite witness lists four strict odd dates on each of three actual words. -/
def validFour (dates : List Nat) : Bool :=
  let tape := (List.range 11).map (fun i => dates.contains i)
  dates.length == 4 && dates.all (fun i => i < 11) &&
    (dates.zip (dates.drop 1)).all (fun p => p.1 < p.2) &&
    grade tape == 4 && intercept tape == carry dates

def resets : List (Int × List Nat × List Nat × List Nat) := [
  (-9, [0, 1, 2, 4], [0, 1, 2, 4], [0, 4, 6, 9]),
  (-8, [0, 1, 2, 4], [0, 1, 2, 4], [1, 2, 6, 9]),
  (-7, [0, 2, 3, 6], [0, 1, 3, 4], [0, 3, 6, 9]),
  (-6, [0, 2, 3, 4], [0, 1, 2, 4], [1, 5, 6, 7]),
  (-5, [0, 2, 3, 4], [0, 1, 2, 4], [0, 1, 3, 9]),
  (-4, [0, 1, 2, 5], [0, 1, 2, 3], [1, 3, 5, 8]),
  (-3, [0, 1, 2, 5], [0, 1, 2, 3], [0, 1, 5, 8]),
  (-2, [0, 1, 2, 3], [0, 1, 2, 3], [2, 3, 4, 6]),
  (-1, [0, 1, 2, 3], [0, 1, 2, 3], [0, 3, 4, 6]),
  (0, [0, 1, 2, 3], [0, 1, 2, 3], [1, 2, 3, 4]),
  (1, [0, 1, 2, 4], [0, 1, 2, 4], [0, 1, 2, 3]),
  (2, [1, 2, 4, 5], [0, 1, 2, 3], [0, 1, 2, 4]),
  (3, [1, 2, 3, 6], [1, 2, 3, 4], [0, 1, 2, 3]),
  (4, [1, 3, 5, 6], [0, 2, 3, 4], [0, 1, 2, 3]),
  (5, [2, 3, 5, 6], [1, 2, 3, 4], [0, 1, 2, 3]),
  (6, [2, 3, 5, 6], [0, 3, 4, 6], [0, 1, 2, 3]),
  (7, [2, 3, 5, 6], [2, 3, 4, 6], [0, 1, 2, 3]),
  (8, [2, 3, 6, 8], [0, 1, 3, 4], [0, 1, 2, 3]),
  (9, [0, 4, 6, 8], [0, 2, 4, 6], [0, 1, 2, 3])]

def validReset (v : Int × List Nat × List Nat × List Nat) : Bool :=
  let (d,a,b,c) := v
  validFour a && validFour b && validFour c &&
    ((carry a : Int) + carry b - carry c == 81*d)

theorem resetValues : resets.map Prod.fst = (List.range 19).map (fun (v : Nat) => (v : Int)-9) := by decide
theorem resetEquations : resets.all validReset = true := by decide

#print axioms traceOfEquation
#print axioms twoOddSum
#print axioms swapResidue
#print axioms resetValues
#print axioms resetEquations

end SchurCarry
