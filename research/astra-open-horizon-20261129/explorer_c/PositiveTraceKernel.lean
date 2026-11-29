import Std

/- Cleared arithmetic of one arbitrary positive inverse path. The all-residue
   atom floor and its analytic consequences are written inputs. -/
namespace PositiveTraceKernel

structure Trace where
  gainNum : Nat
  gainDen : Nat
  tollNum : Nat
deriving Repr, DecidableEq

def initial : Trace := ⟨1, 1, 0⟩

def extend (r : Trace) (e : Nat) : Trace :=
  ⟨3 * r.gainNum, 2 ^ e * r.gainDen, 2 ^ e * r.tollNum + r.gainNum⟩

def balances (r : Trace) (a x : Nat) : Prop :=
  r.gainDen * a = r.gainNum * x + r.tollNum

theorem initial_balances (a : Nat) : balances initial a a := by
  simp [balances, initial]

theorem extend_balances (r : Trace) (a x y e : Nat)
    (edge : 2 ^ e * x = 3 * y + 1) (balance : balances r a x) :
    balances (extend r e) a y := by
  simp only [balances, extend] at *
  calc
    _ = 2 ^ e * (r.gainDen * a) := by ac_rfl
    _ = 2 ^ e * (r.gainNum * x + r.tollNum) := by rw [balance]
    _ = r.gainNum * (2 ^ e * x) + 2 ^ e * r.tollNum := by
      rw [Nat.mul_add]
      ac_rfl
    _ = _ := by rw [edge]; grind

-- Entries list the new parent and its exponent in outward order.
def legal : Nat → List (Nat × Nat) → Prop
  | _, [] => True
  | x, (y, e) :: tail => 2 ^ e * x = 3 * y + 1 ∧ legal y tail

def finish : Nat → List (Nat × Nat) → Nat
  | x, [] => x
  | _, (y, _) :: tail => finish y tail

def accumulate : Trace → List (Nat × Nat) → Trace
  | r, [] => r
  | r, (_, e) :: tail => accumulate (extend r e) tail

theorem path_balances (path : List (Nat × Nat)) (r : Trace) (a x : Nat)
    (edges : legal x path) (balance : balances r a x) :
    balances (accumulate r path) a (finish x path) := by
  induction path generalizing r x with
  | nil => exact balance
  | cons p tail ih =>
    rcases p with ⟨y, e⟩
    exact ih (extend r e) y edges.2 (extend_balances r a x y e edges.1 balance)

-- Show the unwrapped trace on the standard fixed odd cycle for 5 laps.
theorem standard_example :
    accumulate initial (List.replicate 5 (1, 2)) = ⟨243, 1024, 781⟩ := by decide

-- A positive path with four consecutive exponent-one edges shadows signed -1.
theorem negative_shadow :
    legal 485 [(323,1),(215,1),(143,1),(95,1)] ∧
    accumulate initial [(323,1),(215,1),(143,1),(95,1)] = ⟨81,16,65⟩ := by
  simp only [legal]
  decide

#print axioms extend_balances
#print axioms path_balances
#print axioms standard_example
#print axioms negative_shadow
end PositiveTraceKernel
