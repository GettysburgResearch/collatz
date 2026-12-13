import Std

/-!
Finite identities for the signed first-hit current. Odd departures at
1 are treated as ordinary shortcut departures when computing a raw grade.
The hitting clocks are separate and can include a miss.
-/

namespace Collatz.Cocycle

def T (x : Nat) : Nat := if x % 2 = 0 then x/2 else (3*x+1)/2

def state : Nat → Nat → Nat
  | 0, x => x
  | n+1, x => T (state n x)

def grade : Nat → Nat → Nat
  | 0, _ => 0
  | n+1, x => grade n x + state n x % 2

private theorem step (x k : Nat) : T (x+2*k) = T x + 3^(x%2)*k := by
  unfold T
  have hm : (x+2*k)%2 = x%2 := by omega
  rw [hm]
  by_cases h : x%2 = 0
  · simp [h]
    omega
  · have h1 : x%2 = 1 := by omega
    simp [h1]
    omega

theorem lift (n x k : Nat) :
    grade n (x+2^n*k) = grade n x ∧
    state n (x+2^n*k) = state n x + 3^(grade n x)*k := by
  induction n generalizing k with
  | zero => simp [grade, state]
  | succ n ih =>
    have h := ih (2*k)
    have hs : 3^(grade n x)*(2*k) = 2*(3^(grade n x)*k) := by
      rw [Nat.mul_left_comm]
    rw [hs] at h
    have hm : (state n x + 2*(3^(grade n x)*k))%2 = state n x%2 := by omega
    rw [Nat.pow_succ, Nat.mul_assoc]
    constructor
    · rw [grade, grade, h.1, h.2, hm]
    · rw [state, state, h.2, step, grade, Nat.pow_add, Nat.mul_assoc,
        Nat.mul_left_comm (3^(state n x%2))]

private theorem oddPower (n : Nat) : (3^n)%2 = 1 := by
  induction n with
  | zero => decide
  | succ n ih => rw [Nat.pow_succ]; omega

private theorem branch (n x k : Nat) (hk : k%2=1) :
    grade (n+1) x + grade (n+1) (x+2^n*k) = 2*grade n x + 1 := by
  have h := lift n x k
  have hodd : (3^(grade n x)*k)%2=1 := by
    rw [Nat.mul_mod, oddPower, hk]
  rw [grade, grade, h.1, h.2]
  omega

/-- The two starts are x with grade zero and 3x+2 with grade one. -/
def gap (n x : Nat) : Int := 1 + (grade n (3*x+2) : Int) - grade n x

theorem gapStep (n x : Nat) :
    gap (n+1) x + gap (n+1) (x+2^n) = 2*gap n x := by
  have h := branch n x 1 (by decide)
  rw [Nat.mul_one] at h
  have j := branch n (3*x+2) 3 (by decide)
  have he : 3*(x+2^n)+2 = 3*x+2+2^n*3 := by omega
  unfold gap
  rw [he]
  omega

/-- Sum over the complete binary grid, splitting off the highest bit. -/
def grid : Nat → (Nat → Int) → Int
  | 0, f => f 0
  | n+1, f => grid n (fun x => f x + f (x+2^n))

private theorem gridDouble (n : Nat) (f : Nat → Int) :
    grid n (fun x => 2*f x) = 2*grid n f := by
  induction n generalizing f with
  | zero => simp [grid]
  | succ n ih =>
    rw [grid, grid, ← ih]
    congr 1
    funext x
    omega

/-- The signed grade discrepancy has exact mean one at each binary depth. -/
theorem signedTotal (n : Nat) : grid n (gap n) = 2^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [grid]
    simp only [gapStep]
    rw [gridDouble, ih, Int.pow_succ']

inductive Clock where
  | hit (q : Nat)
  | miss
  deriving DecidableEq

open Clock

def advance : Clock → Clock
  | hit q => hit (q+1)
  | miss => miss

def above (h : Nat) : Clock → Bool
  | hit q => decide (q>h)
  | miss => true

/-- The coefficient of a directed edge at level h. -/
def edge (h : Nat) (u v : Clock) : Int :=
  (if u=hit h ∧ above h v then 1 else 0) -
  (if v=hit h ∧ above h u then 1 else 0)

@[simp] theorem loop (h : Nat) (u : Clock) : edge h u u = 0 := by simp [edge]

theorem reversal (h : Nat) (u v : Clock) : edge h u v = -edge h v u := by
  unfold edge
  omega

@[simp] theorem zeroAdvance (u v : Clock) :
    edge 0 (advance u) (advance v) = 0 := by
  cases u <;> cases v <;> simp [edge, advance]

@[simp] theorem shift (h : Nat) (u v : Clock) :
    edge (h+1) (advance u) (advance v) = edge h u v := by
  cases u <;> cases v <;> simp [edge, advance, above]

/-- Every coefficient through H is read by stopping at H+1 odd departures. -/
def clip (H : Nat) : Clock → Clock
  | hit q => if q ≤ H then hit q else miss
  | miss => miss

theorem finiteTest {h H : Nat} (hh : h ≤ H) (u v : Clock) :
    edge h (clip H u) (clip H v) = edge h u v := by
  have he (w : Clock) : clip H w = hit h ↔ w = hit h := by
    cases w <;> simp [clip]
    split <;> simp_all <;> omega
  have ha (w : Clock) : above h (clip H w) = above h w := by
    cases w <;> simp [clip]
    split <;> simp [above] <;> omega
  simp only [edge, he, ha]

theorem square (h : Nat) (x y a b c d : Clock)
    (ha : a=x ∨ a=y) (hb : b=x ∨ b=y) (hc : c=x ∨ c=y) (hd : d=x ∨ d=y) :
    edge h a b + edge h b c + edge h c d + edge h d a = 0 := by
  have he := reversal h x y
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;>
    rcases hc with rfl | rfl <;> rcases hd with rfl | rfl <;>
    (try simp only [loop]) <;> omega

/-- Sum on all edges of a path through date k. -/
def along (h : Nat) (u : Nat → Clock) : Nat → Int
  | 0 => 0
  | k+1 => along h u k + edge h (u k) (u (k+1))

/-- The two paths in the rotation identity, with their last connector. -/
def current (h k : Nat) (u v : Nat → Clock) : Int :=
  along h u k + edge h (u k) (advance (v k)) - along h (advance ∘ v) k

theorem increment (h k : Nat) (u v : Nat → Clock) :
    current h (k+1) u v - current h k u v =
      edge h (u k) (u (k+1)) + edge h (u (k+1)) (advance (v (k+1))) +
      edge h (advance (v (k+1))) (advance (v k)) + edge h (advance (v k)) (u k) := by
  simp only [current, along, Function.comp_apply]
  have := reversal h (advance (v k)) (u k)
  have := reversal h (advance (v (k+1))) (advance (v k))
  omega

theorem coefficient (h k : Nat) (u v : Nat → Clock) :
    current (h+1) k u v =
      along (h+1) u k + edge (h+1) (u k) (advance (v k)) - along h v k := by
  have he : along (h+1) (advance ∘ v) k = along h v k := by
    induction k with
    | zero => rfl
    | succ k ih => simp [along, ih]
  simp [current, he]

end Collatz.Cocycle

#print axioms Collatz.Cocycle.signedTotal
#print axioms Collatz.Cocycle.finiteTest
#print axioms Collatz.Cocycle.square
#print axioms Collatz.Cocycle.increment
#print axioms Collatz.Cocycle.coefficient
