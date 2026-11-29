import Std

/- Finite future minima and the initial ternary-nonunit charge. Every finite
   rational sequence can be multiplied by a common positive denominator. -/
namespace ForwardChargeKernel

def futureMin (p : Nat → Int) (i : Nat) : Nat → Int
  | 0 => p i
  | n + 1 => min (p i) (futureMin p (i + 1) n)

def credit (p : Nat → Int) (i n : Nat) : Int :=
  futureMin p (i + 1) n - futureMin p i (n + 1)

def totalCredit (p : Nat → Int) (i : Nat) : Nat → Int
  | 0 => 0
  | n + 1 => credit p i n + totalCredit p (i + 1) n

theorem futureMin_le_start (p : Nat → Int) (i n : Nat) :
    futureMin p i n ≤ p i := by
  cases n with
  | zero => exact Int.le_refl _
  | succ n => exact Int.min_le_left _ _

theorem futureMin_le_at (p : Nat → Int) (i n j : Nat) (hj : j ≤ n) :
    futureMin p i n ≤ p (i + j) := by
  induction n generalizing i j with
  | zero =>
    have h : j = 0 := by omega
    simp [h, futureMin]
  | succ n ih =>
    cases j with
    | zero => simpa using futureMin_le_start p i (n + 1)
    | succ j =>
      have h := ih (i + 1) j (by omega)
      have u : i + 1 + j = i + (j + 1) := by omega
      rw [u] at h
      exact Int.le_trans (Int.min_le_right _ _) h

theorem nonnegative (p : Nat → Int) (i n : Nat) : 0 ≤ credit p i n := by
  have h := Int.min_le_right (p i) (futureMin p (i + 1) n)
  change 0 ≤ futureMin p (i + 1) n - min (p i) (futureMin p (i + 1) n)
  omega

theorem every_prefix_bounds_positive_credit (p : Nat → Int) (i n j : Nat)
    (hj : j ≤ n) (hc : 0 < credit p i n) :
    credit p i n ≤ p (i + (j + 1)) - p i := by
  have h := futureMin_le_at p (i + 1) n j hj
  have u : i + 1 + j = i + (j + 1) := by omega
  rw [u] at h
  simp only [credit, futureMin, Int.min_def] at hc ⊢
  split at hc <;> rename_i hmin
  · simp [hmin]; omega
  · omega

theorem telescopes (p : Nat → Int) (i n : Nat) :
    totalCredit p i n = p (i + n) - futureMin p i n := by
  induction n generalizing i with
  | zero => simp [totalCredit, futureMin]
  | succ n ih =>
    simp only [totalCredit, credit, ih]
    have h : i + 1 + n = i + (n + 1) := by omega
    rw [h]
    omega

theorem covers_endpoint_growth (p : Nat → Int) (i n : Nat) :
    p (i+n) - p i ≤ totalCredit p i n := by
  rw [telescopes]
  have h := futureMin_le_start p i n
  omega

-- At an odd nonunit x, T(x) has residue 5 modulo 9 and potential 447/64.
-- For potential zero at x the proposed extra charge is nonpositive.
theorem nonunit_residue (x : Nat) (h3 : x % 3 = 0) (ho : x % 2 = 1) :
    ((3*x+1)/2) % 9 = 5 := by omega

theorem nonunit_charge (x : Nat) (hx : 1 ≤ x) : 64*(3*x+1) ≤ 894*x := by omega

theorem sample : totalCredit (fun i => ([1, -2, 3, 0, 7] : List Int)[i]!) 0 4 = 9 := by decide

end ForwardChargeKernel
