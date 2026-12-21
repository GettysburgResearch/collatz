import Std

/-! Signed core of PAIRS §2 and ESCAPE §2. A positive magnitude v
represents the negative input -v. All powers and divisions below are
natural numbers. The estimate from the incoming floor is a hypothesis. -/
namespace SignedRun

def T (w : Nat) : Nat := if w % 2 = 0 then w/2 else (3*w+1)/2
def V (v : Nat) : Nat := if v % 2 = 0 then v/2 else (3*v-1)/2

def run (f : Nat → Nat) (v : Nat) : Nat → Nat
  | 0 => v
  | n+1 => run f (f v) n

def zeros (v : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => zeros (V v) n + (if v % 2 = 0 then 1 else 0)

def ones (w : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => ones (T w) n + (w % 2)

theorem pos {v : Nat} (hv : 0 < v) : 0 < V v := by
  unfold V
  split <;> omega

theorem fixed (n : Nat) : run V 1 n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => exact ih

/-- For w+v divisible by 2^n the signed inputs follow the same parities.
The sum of the two magnitudes is multiplied by 3 on odd steps before
halving. -/
theorem align {v w z n : Nat} (hv : 0 < v) (hs : w+v = 2^n*z) :
    ones w n + zeros v n = n ∧
    run T w n + run V v n = 3^(ones w n)*z := by
  induction n generalizing v w z with
  | zero => simpa [run,ones,zeros] using hs
  | succ n ih =>
    rw [Nat.pow_succ, Nat.mul_right_comm] at hs
    have same : w%2 = v%2 := by omega
    by_cases even : v%2 = 0
    · have next : T w + V v = 2^n*z := by
        unfold T V
        rw [if_pos even, if_pos (same.trans even)]
        omega
      obtain ⟨a,b⟩ := ih (pos hv) next
      simp only [ones,zeros,run,same,even,if_true,Nat.add_zero]
      exact ⟨by omega,b⟩
    · have odd : v%2 = 1 := by omega
      have next : T w + V v = 2^n*(3*z) := by
        rw [Nat.mul_left_comm]
        unfold T V
        split <;> omega
      obtain ⟨a,b⟩ := ih (pos hv) next
      simp [ones,zeros,run,same,odd]
      exact ⟨by omega,by simpa [Nat.pow_succ,Nat.mul_assoc] using b⟩

theorem budget (v n : Nat) : v ≤ 2^(zeros v n)*run V v n := by
  induction n generalizing v with
  | zero => simp [zeros,run]
  | succ n ih =>
    have h := ih (V v)
    rw [zeros,run]
    split
    · rw [Nat.pow_succ,Nat.mul_right_comm]
      have b : v ≤ V v * 2 := by unfold V; split <;> omega
      omega
    · rw [Nat.add_zero]
      apply Nat.le_trans _ h
      unfold V
      split <;> omega

theorem expands {v n : Nat} (hv : 0 < v) (ne : run V v n ≠ 1) :
    4^n*v ≤ 3^(n+zeros v n)*run V v n := by
  induction n generalizing v with
  | zero => simp [zeros,run]
  | succ n ih =>
    have big : v > 1 := by
      by_cases e : v = 1
      · subst v
        exact False.elim (ne (fixed _))
      omega
    let a := if v%2 = 0 then 1 else 0
    have step : 4*v ≤ 3^(1+a)*V v := by
      unfold a V
      split <;> simp <;> omega
    have h := ih (pos hv) ne
    change 4^(n+1)*v ≤ 3^(n+1+(zeros (V v) n + a))*run V (V v) n
    rw [show n+1+(zeros (V v) n + a) = 1+a+(n+zeros (V v) n) by omega,
        Nat.pow_add (3 : Nat) (1+a), Nat.pow_succ (4 : Nat) n, Nat.mul_assoc (4^n), Nat.mul_assoc (3^(1+a))]
    exact Nat.le_trans (Nat.mul_le_mul_left _ step)
      (by rw [Nat.mul_left_comm]; exact Nat.mul_le_mul_left _ h)

/-- The cross-multiplied endpoint bound forces a fixed negative
magnitude and strictly more zeros than the aligned count deficit. -/
theorem deletion {j v n : Nat} (large : 3^j < v)
    (floorBound : 3^(n+zeros v n)*run V v n ≤ 4^n*3^j) :
    run V v n = 1 ∧ j < zeros v n := by
  have eq : run V v n = 1 := by
    apply Classical.byContradiction
    intro ne
    have h := Nat.le_trans (expands (Nat.lt_trans (Nat.pow_pos (by decide)) large) ne) floorBound
    exact Nat.not_lt_of_le h (Nat.mul_lt_mul_of_pos_left large (Nat.pow_pos (by decide)))
  have h := budget v n
  rw [eq, Nat.mul_one] at h
  refine ⟨eq,?_⟩
  have l := Nat.lt_of_le_of_lt (Nat.pow_le_pow_left (by decide : 2 ≤ 3) j)
    (Nat.lt_of_lt_of_le large h)
  exact (Nat.pow_lt_pow_iff_right (by decide : 1 < 2)).mp l

#print axioms align
#print axioms deletion
end SignedRun
