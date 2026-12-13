import Std

/-!
Integer identities in DYADIC_CURRENT and CURRENT_SPECTRUM.
The two threshold lemmas use integer magnitudes after clearing
a common denominator. The drop lemma uses squared magnitudes.
-/

namespace Collatz.DyadicCurrent

def shortcut (x : Nat) : Nat :=
  if x % 2 = 0 then x / 2 else (3*x+1)/2

def bit : Nat → Nat → Int
  | 0, x => (x % 2 : Nat)
  | n+1, x => bit n (shortcut x)

def count : Nat → Nat → Int
  | 0, _ => 0
  | n+1, x => (x % 2 : Nat) + count n (shortcut x)

theorem increment (n x : Nat) :
    count (n+1) x = count n x + bit n x := by
  induction n generalizing x with
  | zero => simp [count, bit]
  | succ n ih => rw [count, ih, bit, count]; omega

def gap (n x : Nat) : Int := 1 + count n (3*x+2) - count n x

theorem dyadicStep (n x : Nat) :
    count (n+1) x = count n (x/2) +
      if x % 2 = 0 then 0 else gap n (x/2) := by
  rw [count]
  unfold shortcut gap
  split
  · omega
  · have h : (3*x+1)/2 = 3*(x/2)+2 := by omega
    rw [h]
    omega

/-- The dataset has the recovered signed increment for each binary
prefix. At x its high bit has already selected the appropriate child. -/
def gapFrom (data : Nat → Nat → Int) : Nat → Nat → Int
  | 0, _ => 1
  | n+1, x => gapFrom data n x + data n x

def countFrom (data : Nat → Nat → Int) : Nat → Nat → Int
  | 0, _ => 0
  | n+1, x => countFrom data n (x/2) +
      if x % 2 = 0 then 0 else gapFrom data n (x/2)

def accurate (data : Nat → Nat → Int) (N : Nat) : Prop :=
  ∀ n, n < N → ∀ x, data n x = bit n (3*x+2) - bit n x

theorem recoverGap (data : Nat → Nat → Int) (N : Nat) (h : accurate data N)
    (n x : Nat) (hn : n ≤ N) : gapFrom data n x = gap n x := by
  induction n with
  | zero => simp [gapFrom, gap, count]
  | succ n ih =>
    rw [gapFrom, ih (by omega), h n hn]
    unfold gap
    rw [increment, increment]
    omega

theorem recoverCount (data : Nat → Nat → Int) (N : Nat) (h : accurate data N)
    (n x : Nat) (hn : n ≤ N+1) : countFrom data n x = count n x := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
    rw [countFrom, ih (x/2) (by omega),
      recoverGap data N h n (x/2) (by omega), dyadicStep]

/-- An oriented sum across consecutive grades uses the same primitive
for positive and negative gaps. -/
def primitive (w : Nat → Int) : Nat → Int
  | 0 => 0
  | i+1 => primitive w i + w i

def across (w : Nat → Int) (a b : Nat) : Int := primitive w b - primitive w a

theorem siblings (w : Nat → Int) (a b p q : Nat) (hp : p ≤ 1) (hq : q ≤ 1) :
    across w (a+p) (b+q) - across w (a+(1-p)) (b+(1-q)) =
      (2*(q:Int)-1)*w b - (2*(p:Int)-1)*w a := by
  have ep : p = 0 ∨ p = 1 := by omega
  have eq : q = 0 ∨ q = 1 := by omega
  rcases ep with rfl | rfl <;> rcases eq with rfl | rfl <;>
    simp [across, primitive] <;> omega

/-- More than half a unit of separation between possible rounded
answers is enough to identify each signed difference. -/
theorem roundUnique (u d m z : Int)
    (lo : -d < 2*(u-d*m)) (hi : 2*(u-d*m) < d)
    (lo' : -d < 2*(u-d*z)) (hi' : 2*(u-d*z) < d) : m = z := by
  have hd : d > 0 := by omega
  rcases Int.lt_trichotomy m z with h | h | h
  · have hs := Int.mul_le_mul_of_nonneg_left (show m+1 ≤ z by omega)
      (show 0 ≤ d by omega)
    rw [Int.mul_add, Int.mul_one] at hs
    omega
  · exact h
  · have hs := Int.mul_le_mul_of_nonneg_left (show z+1 ≤ m by omega)
      (show 0 ≤ d by omega)
    rw [Int.mul_add, Int.mul_one] at hs
    omega

def potential (t x : Nat) : Nat := x-t

/-- Here t is the squared threshold. Inputs a,b and outputs u,v
are squared norms satisfying the parallelogram identity. -/
theorem thresholdDrop (t a b u v : Nat) (h : a+b = 2*(u+v)) :
    2*(potential t u + potential t v +
      if t ≤ u ∧ t ≤ v then t else 0) ≤ potential t a + potential t b := by
  unfold potential
  split <;> omega

/-- Given the two-step phase inequality and the two inverse triangle
bounds, one of the three pairs must incur a full drop. -/
theorem charge (t u v a b sa sb : Nat) (hu : 2*t < u)
    (ha : u ≤ a+v) (hb : u ≤ b+v) (h : 4*t < 2*v+sa+sb) :
    (t ≤ u ∧ t ≤ v) ∨ (t ≤ a ∧ t ≤ sa) ∨ (t ≤ b ∧ t ≤ sb) := by
  omega

def total (w : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => total w n + w n

theorem allLayers (cost level : Nat → Nat)
    (h : ∀ n, level (n+1) + cost n ≤ level n) (n : Nat) :
    total cost n + level n ≤ level 0 := by
  induction n with
  | zero => simp [total]
  | succ n ih => have := h n; rw [total]; omega

end Collatz.DyadicCurrent

#print axioms Collatz.DyadicCurrent.increment
#print axioms Collatz.DyadicCurrent.dyadicStep
#print axioms Collatz.DyadicCurrent.recoverGap
#print axioms Collatz.DyadicCurrent.recoverCount
#print axioms Collatz.DyadicCurrent.siblings
#print axioms Collatz.DyadicCurrent.roundUnique
#print axioms Collatz.DyadicCurrent.thresholdDrop
#print axioms Collatz.DyadicCurrent.charge
#print axioms Collatz.DyadicCurrent.allLayers
