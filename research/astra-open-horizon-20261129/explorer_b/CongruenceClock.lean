import Std

namespace CongruenceClock

def shortcut (x : Nat) : Nat :=
  if x % 2 = 0 then x / 2 else (3 * x + 1) / 2

def run : Nat → Nat → Nat
  | 0, x => x
  | t + 1, x => run t (shortcut x)

theorem shortcut_twice (n : Nat) : shortcut (2 * n) = n := by
  simp [shortcut]

theorem run_halves (n t : Nat) : run t (2 ^ t * n) = n := by
  induction t with
  | zero => simp [run]
  | succ t ih =>
    rw [Nat.pow_succ]
    have h : (2 ^ t * 2) * n = 2 * (2 ^ t * n) := by ac_rfl
    rw [h, run, shortcut_twice, ih]

theorem exact_letter (x y t : Nat) (hodd : x % 2 = 1)
    (hedge : 3 * x + 1 = 2 ^ (t + 1) * y) : run (t + 1) x = y := by
  have h : 2 ^ (t + 1) * y = 2 * (2 ^ t * y) := by
    rw [Nat.pow_succ]
    ac_rfl
  rw [run]
  have hs : shortcut x = 2 ^ t * y := by simp [shortcut, hodd, hedge, h]
  rw [hs, run_halves]

theorem run_add (x a b : Nat) : run (a+b) x = run b (run a x) := by
  induction a generalizing x with
  | zero => simp [run]
  | succ a ih => rw [Nat.succ_add, run, run, ih]

/-- A list of positive gaps, each stored one below its actual value. -/
inductive Route : List Nat → Nat → Nat → Prop where
  | nil (x : Nat) : Route [] x x
  | cons (x y z t : Nat) (tail : List Nat)
      (odd : x % 2 = 1) (edge : 3*x+1 = 2^(t+1)*y)
      (rest : Route tail y z) : Route (t :: tail) x z

def rawClock : List Nat → Nat
  | [] => 0
  | t :: tail => (t+1) + rawClock tail

theorem route_shortcut {w : List Nat} {x z : Nat} (p : Route w x z) :
    run (rawClock w) x = z := by
  induction p with
  | nil => rfl
  | cons x y z t tail odd edge _ ih =>
    rw [rawClock, run_add, exact_letter x y t odd edge, ih]

/-- Each formal prefix alteration is carried once positively and once negatively. -/
def shiftedTotal (scale current : Int) : List (Int × Int) → Int
  | [] => 0
  | (e, next) :: tail =>
    e + 2*scale + scale*(next-current) + shiftedTotal scale next tail

def baseTotal (scale : Int) : List (Int × Int) → Int
  | [] => 0
  | (e, _) :: tail => e+2*scale+baseTotal scale tail

def terminal (current : Int) : List (Int × Int) → Int
  | [] => current
  | (_, next) :: tail => terminal next tail

theorem boundary_clock (scale current : Int) (letters : List (Int × Int)) :
    shiftedTotal scale current letters =
      baseTotal scale letters + scale*(terminal current letters-current) := by
  induction letters generalizing current with
  | nil => simp [shiftedTotal, baseTotal, terminal]
  | cons p tail ih =>
    rcases p with ⟨e, next⟩
    simp only [shiftedTotal, baseTotal, terminal, ih, Int.mul_sub]
    omega

theorem no_clock_change (scale : Int) (letters : List (Int × Int))
    (closed : terminal 0 letters = 0) :
    shiftedTotal scale 0 letters = baseTotal scale letters := by
  rw [boundary_clock, closed]
  simp

theorem three_distinct_choices :
    ∀ t a b : Fin 3, t ≠ 0 → ∃ j : Fin 3, (a.val+t.val*j.val)%3=b.val := by
  decide

#print axioms exact_letter
#print axioms route_shortcut
#print axioms no_clock_change
#print axioms three_distinct_choices

end CongruenceClock
