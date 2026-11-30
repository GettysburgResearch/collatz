import Std

namespace RoundedCofactor

def step (n : Nat) : Nat :=
  if n % 2 = 0 then n / 2 else (3 * n + 1) / 2

def run (n : Nat) : Nat → Nat
  | 0 => n
  | k + 1 => step (run n k)

/-- Taking the rounded quotient after native prefix cancellation. -/
theorem quotientLift (p c a z : Nat) (hp : 0 < p) :
    (p * (3^a*z) + c) / p = 3^a*z + c/p :=
  Nat.mul_add_div hp _ _

/-- The discarded remainder is fixed on an ordinary cofactor cylinder. -/
theorem remainderLift (p c a z : Nat) :
    (c + p * (3^a*z)) % p = c % p :=
  Nat.add_mul_mod_self_left _ _ _

theorem standardRun (k : Nat) : run 1 k = 1 ∨ run 1 k = 2 := by
  induction k with
  | zero => exact Or.inl rfl
  | succ k ih =>
    rcases ih with h | h <;> simp [run, h, step]

/-- A physical merger with the quotient on the terminal positive interval
gives a concrete subsequent visit to one. -/
theorem terminalInterval (p n q i j : Nat) (lo : p ≤ n) (hi : n < 2*p)
    (hmeet : run q i = run (n / p) j) : ∃ t, run q t = 1 := by
  have hq : n / p = 1 := Nat.div_eq_of_lt_le (by simpa using lo) hi
  rw [hq] at hmeet
  rcases standardRun j with h | h
  · exact ⟨i, hmeet.trans h⟩
  · exact ⟨i+1, by simp [run, hmeet, h, step]⟩

theorem positiveRun (q i : Nat) (hq : 0 < q) : 0 < run q i := by
  induction i with
  | zero => exact hq
  | succ i ih =>
    simp only [run, step]
    split <;> omega

/-- The same physical merger is impossible as soon as the floor is zero. -/
theorem noZeroQuotient (p n q i j : Nat) (hn : n < p) (hq : 0 < q) :
    run q i ≠ run (n / p) j := by
  have hz (k : Nat) : run 0 k = 0 := by
    induction k with
    | zero => rfl
    | succ k ih => simp [run, ih, step]
  rw [Nat.div_eq_of_lt hn, hz]
  exact Nat.ne_of_gt (positiveRun q i hq)

#print axioms quotientLift
#print axioms remainderLift
#print axioms standardRun
#print axioms terminalInterval
#print axioms positiveRun
#print axioms noZeroQuotient

end RoundedCofactor
