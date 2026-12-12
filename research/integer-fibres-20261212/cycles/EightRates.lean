import Std

/-!
Finite rate checks for EightShifts.md. The 20-date count uses the rational
slope 485/306 with half-turn cuts. The exact floor comparisons are included.
-/
namespace EightRates

def floorCheck (i : Nat) : Bool :=
  let r := 2*i*485 % 306
  let a := 2*i*485 / 306
  0 < r && 2^a < 3^(2*i) && 3^(2*i) < 2^(a+1)

theorem slopes :
    2^19 < (3:Nat)^12 ∧ 3^41 < (2:Nat)^65 ∧
    (List.range 19).all (fun i => floorCheck (i+1)) = true := by
  decide +kernel

structure Counts where
  zero : Nat
  one : Nat
  two : Nat

def total (x : Counts) := x.zero + x.one + x.two

def start (r : Nat) : Counts := ⟨1, 1, if 153 ≤ r then 1 else 0⟩

def next (r : Nat) : Nat := (r+485)%306

def step (r : Nat) (x : Counts) : Counts :=
  let first := if r+485 < 612 then x.zero else x.zero + x.one
  let second := if r+485 < 612 then x.zero + x.one else total x
  let third := if next r ≥ 153 then total x else 0
  ⟨first, second, third⟩

def run : Nat → Nat → Counts → Nat
  | 0, _, x => total x
  | n+1, r, x => run n (next r) (step r x)

def cut (i : Nat) : Nat := (153*(i%2) + 306 - ((i/2)*485)%306)%306

def cost (i : Nat) := run 19 (cut i) (start (cut i))

set_option maxHeartbeats 1000000 in
theorem twentyDates :
    (List.range 40).all (fun i => cost i ^ 3 < 3^40) = true := by
  decide +kernel

/-- The two parity classes of a 32-element list separate at most 256 pairs. -/
theorem splitPairs (k : Nat) (hk : k ≤ 32) : k * (32 - k) ≤ 256 := by
  have h : (List.range 33).all (fun j => j * (32-j) ≤ 256) = true := by
    decide +kernel
  simpa using List.all_eq_true.mp h k (by simp; omega)

/-- The strict ceiling 19/36 works in the remaining cases, using
19/12 < log₂ 3 < 65/41. -/
theorem fractions :
    16*36 < 31*19 ∧ 36 < 2*19 ∧
    11*(2*41+65)*36 < 19*25*3*41 ∧ 118*36 < 225*19 ∧
    65*36 < 41*5*19 ∧ 49*36 < 100*19 := by
  decide +kernel

#print axioms slopes
#print axioms twentyDates
#print axioms splitPairs
#print axioms fractions
end EightRates
