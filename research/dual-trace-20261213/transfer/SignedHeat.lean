import Std

/-!
Finite cancellation, iteration and averaging used in ONE_OCTAVE.
The heat identity is written after clearing the binomial denominators.
-/

namespace Collatz.SignedHeat

variable {α : Type} (J : α → α → Int)

def gradient (anchor x y z : α) : Int :=
  2 * J anchor z - J anchor x - J anchor y

theorem twoVertices (antisym : ∀ x y, J x y = - J y x)
    (a b x y z : α) (hx : x = a ∨ x = b) (hy : y = a ∨ y = b)
    (hz : z = a ∨ z = b) :
    gradient J a x y z = gradient J b x y z := by
  have haa := antisym a a
  have hbb := antisym b b
  have hab := antisym a b
  unfold gradient
  rcases hx with rfl | rfl <;> rcases hy with rfl | rfl <;>
    rcases hz with rfl | rfl <;> omega

theorem localAnchor (antisym : ∀ x y, J x y = - J y x) (x y z : α) :
    gradient J z x y z = J x z + J y z := by
  have := antisym z z
  have := antisym z x
  have := antisym z y
  unfold gradient
  omega

/-- There are two halves and three thirds of the same cell. -/
theorem sixths (a x y z : α) :
    2 * (3 * J a z) - (2 * J a x + 2 * J a y + 2 * J a z) =
    2 * gradient J a x y z := by
  unfold gradient
  omega

/-- Sum over all binary words of length n with f evaluated at the count. -/
def level : Nat → (Nat → Int) → Int
  | 0, f => f 0
  | n+1, f => level n (fun q => f q + f (q+1))

private theorem linear (n : Nat) (f g : Nat → Int) :
    level n (fun q => 2*f q - g q) = 2*level n f - level n g := by
  induction n generalizing f g with
  | zero => rfl
  | succ n ih =>
    rw [level, level, level, ← ih]
    congr 1
    funext q
    omega

/-- At (n,q) the sampled time is s-n+γq and the sampled clock is h-q. -/
def defect (g : Nat → Nat → Int) (n q : Nat) : Int :=
  2*g n q - (g (n+1) q + g (n+1) (q+1))

def accumulated (g : Nat → Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => 2*accumulated g n + level n (defect g n)

theorem heat (n : Nat) (g : Nat → Nat → Int) :
    2^n * g 0 0 = level n (g n) + accumulated g n := by
  induction n with
  | zero => simp [level, accumulated]
  | succ n ih =>
    have he : level n (defect g n) = 2*level n (g n) - level (n+1) (g (n+1)) :=
      linear n (g n) _
    rw [Int.pow_succ', Int.mul_assoc, ih, accumulated, he]
    omega

/-- Unnormalized binomial multiplicity at a given count. -/
def binomial : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, q+1 => binomial n q + binomial n (q+1)

private theorem levelAdd (n : Nat) (f g : Nat → Int) :
    level n (fun q => f q + g q) = level n f + level n g := by
  induction n generalizing f g with
  | zero => rfl
  | succ n ih =>
    rw [level, level, level, ← ih]
    congr 1
    funext q
    omega

theorem multiplicity (n q : Nat) :
    level n (fun i => if i=q then 1 else 0) = (binomial n q : Int) := by
  induction n generalizing q with
  | zero => cases q <;> simp [level, binomial]
  | succ n ih =>
    cases q with
    | zero =>
      have hb : binomial n 0 = 1 := by cases n <;> rfl
      simp [level, ih, hb, binomial]
    | succ q =>
      rw [level, levelAdd]
      simp [ih, binomial, Int.add_comm]

def total : Nat → (Nat → Int) → Int
  | 0, _ => 0
  | n+1, f => total n f + f n

/-- The binomial differences can be moved onto the test. Here w may be
arbitrary integer weights, for instance probabilities times a common power
of two. U is the shifted primitive so that the sampled mass is U(i+1)-U(i). -/
theorem sumByParts (n : Nat) (w U : Nat → Int) :
    total (n+1) (fun i => w i * (U (i+1) - U i)) =
      w n * U (n+1) - w 0 * U 0 +
      total n (fun i => (w i - w (i+1)) * U (i+1)) := by
  induction n with
  | zero => simp [total, Int.mul_sub]
  | succ n ih =>
    rw [total, ih]
    rw [total]
    rw [Int.mul_sub, Int.sub_mul]
    omega

end Collatz.SignedHeat

#print axioms Collatz.SignedHeat.twoVertices
#print axioms Collatz.SignedHeat.localAnchor
#print axioms Collatz.SignedHeat.sixths
#print axioms Collatz.SignedHeat.heat
#print axioms Collatz.SignedHeat.multiplicity
#print axioms Collatz.SignedHeat.sumByParts
