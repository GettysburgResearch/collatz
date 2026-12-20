import Std

/-!
Finite signed comparison for SHARE §2b and BLOCK §3.
On the integral part the parities specify an integer recurrence, allowed
to start at either sign. Before integrality we use a common denominator
and run the affine recurrence backward. No analytic estimates are assumed
other than the explicit finite upper bound supplied to forcedOne.
-/

namespace WinningBlock

/-- Offset after the first date on which all denominators have cleared. -/
def step (x : Int) : Int := if x%2 = 0 then x/2 else (3*x-1)/2

def stop (x : Int) : Nat → Int
  | 0 => x
  | n+1 => stop (step x) n

def evens (x : Int) : Nat → Nat
  | 0 => 0
  | n+1 => evens (step x) n + if x%2 = 0 then 1 else 0

theorem zero (n : Nat) : evens 0 n = n := by
  induction n with
  | zero => rfl
  | succ i ih =>
    rw [evens, show step 0 = 0 by rfl, ih]
    rfl

theorem one (n : Nat) : stop 1 n = 1 := by
  induction n with
  | zero => rfl
  | succ i ih => exact ih

theorem expands {x : Int} {n : Nat} (nz : x ≠ 0) (ne : stop x n ≠ 1) :
    4^n*x.natAbs ≤ 3^(n+evens x n)*(stop x n).natAbs := by
  induction n generalizing x with
  | zero => simp [stop, evens]
  | succ n ih =>
    have s : x ≠ 1 := fun h => ne (by rw [h, one])
    have nz' : step x ≠ 0 := by unfold step; split <;> omega
    let b := if x%2 = 0 then 1 else 0
    have h : 4*x.natAbs ≤ 3^(1+b)*(step x).natAbs := by
      unfold b step
      split <;> simp <;> omega
    have nextBound := ih nz' ne
    change 4^(n+1)*x.natAbs ≤ 3^(n+1+(evens (step x) n+b))*(stop (step x) n).natAbs
    rw [show n+1+(evens (step x) n+b) = 1+b+(n+evens (step x) n) by omega,
        Nat.pow_add (3 : Nat) (1+b), Nat.pow_succ (4 : Nat) n,
        Nat.mul_assoc (4^n), Nat.mul_assoc (3^(1+b))]
    exact Nat.le_trans (Nat.mul_le_mul_left _ h)
      (by rw [Nat.mul_left_comm]; exact Nat.mul_le_mul_left _ nextBound)

theorem forcedOne {x : Int} {n : Nat} (few : evens x n < n)
    (small : 3^(n+evens x n)*(stop x n).natAbs < 4^n) : stop x n = 1 := by
  have nz : x ≠ 0 := by
    intro e
    rw [e, zero] at few
    omega
  apply Classical.byContradiction
  intro ne
  have h := Nat.lt_of_le_of_lt (expands nz ne) small
  have l := Nat.mul_le_mul_left (4^n) (Int.natAbs_pos.mpr nz)
  rw [Nat.mul_one] at l
  omega

/-- y_i is the residual multiplied by a common denominator M.
f counts the even steps. This includes the possibly nonintegral prefix. -/
inductive Path (M : Int) : Nat → Int → Int → Prop where
  | refl (v) : Path M 0 v v
  | even {v u w f} : v = 2*u → Path M f u w → Path M (f+1) v w
  | odd {v u w f} : 3*v = 2*u+M → Path M f u w → Path M f v w

theorem backward {M v w : Int} {f : Nat} (p : Path M f v w) (pos : M > 0)
    (endAt : w = M) : v ≥ M ∧ (f = 0 → v = M) := by
  induction p with
  | refl => omega
  | even e _ ih => have := ih endAt; omega
  | odd e _ ih => have := ih endAt; omega

/-- The remaining jumps once d ≤ 0 are impossible for all four residues.
At s = 4 the construction uses only y ≡ 7 (mod 9). -/
theorem noJump {y w J s f c : Nat}
    (res : y%9 = 1 ∨ y%9 = 4 ∨ y%9 = 5 ∨ y%9 = 7)
    (gap : 1 ≤ s ∧ s ≤ 4) (last : s = 4 → y%9 = 7)
    (odd : c%2 = 1) (jump : 2 ≤ J) (nonpos : J+f ≤ s)
    (eq : 2^s*y = 3^J*w+c) (size : 1 ≤ c ∧ 3*c ≤ 3^J)
    (path : Path (3^J) f ((2 : Int)^s+c) (3^J)) : False := by
  have pos : (3 : Int)^J > 0 := by
    rw [show (3 : Int) = ((3 : Nat) : Int) by rfl, ← Int.natCast_pow]
    have := Nat.pow_pos (by decide : 0 < 3) (n := J)
    omega
  have h := backward path pos rfl
  have sh : s = 2 ∨ s = 3 ∨ s = 4 := by omega
  have jh : J = 2 ∨ J = 3 ∨ J = 4 := by omega
  rcases sh with hs | hs | hs <;> rcases jh with hj | hj | hj <;>
    subst s <;> subst J <;> simp at * <;> omega

#print axioms expands
#print axioms forcedOne
#print axioms backward
#print axioms noJump

end WinningBlock
