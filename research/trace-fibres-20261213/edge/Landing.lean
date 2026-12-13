import Exchange

/-! Landing and the actual remaining grade on the modular progression of EDGE. -/
namespace Exchange

theorem grade_add (d x : ℤ) (t s : ℕ) :
    grade d x (t+s) = grade d x t + grade d (orbit d x t) s := by
  induction t generalizing x with
  | zero => simp [grade, orbit]
  | succ t ih => rw [Nat.succ_add, grade, ih, grade, orbit, add_assoc]

theorem oddPower (m : ℕ) : (3:ℤ)^m % 2 = 1 := by
  induction m with
  | zero => decide
  | succ m ih => rw [pow_succ, Int.mul_emod, ih]; decide

theorem pos_orbit (d x : ℤ) (hd : 0 < d) (hx : 0 < x) (t : ℕ) :
    0 < orbit d x t := by
  induction t generalizing x with
  | zero => exact hx
  | succ t ih =>
    apply ih (step d x)
    unfold step bit
    split <;> omega

def intercept (x : ℤ) : ℕ → ℤ
  | 0 => 0
  | t+1 => 3^grade 1 (step 1 x) t * (bit x : ℤ) + 2 * intercept (step 1 x) t

theorem equation (x : ℤ) (t : ℕ) :
    2^t * orbit 1 x t = 3^grade 1 x t * x + intercept x t := by
  induction t generalizing x with
  | zero => simp [grade, orbit, intercept]
  | succ t ih =>
    have hh : 2 * step 1 x = 3^bit x * x + (bit x : ℤ) := by
      unfold step
      split
      · next h => rw [h, pow_zero]; unfold bit at h; omega
      · next h =>
        have h1 : bit x = 1 := by unfold bit at *; omega
        rw [h1, pow_one]
        unfold bit at h
        omega
    rw [pow_succ', orbit, mul_assoc, ih, grade, intercept, pow_add]
    linear_combination (3^grade 1 (step 1 x) t) * hh

/-- The congruence is parametrized by the signed lift b.
Once grade m is reached, the remaining s steps use a positive ordinary integer. -/
theorem landing (m t s : ℕ) (a x b : ℤ)
    (ha : 0 < a) (hx : a = 3^m*x + 2^(t+s)*b)
    (hg : grade 1 x t = m) :
    ∃ y : ℤ, 0 < y ∧ orbit (3^m) a t = 3^m*y ∧
             2^t*y = a + intercept x t ∧
             grade 1 x (t+s) = m + grade 1 y s := by
  let y := orbit 1 x t + 2^s*b
  have he : orbit (3^m) a t = 3^m*y := by
    rw [hx, pow_add (2:ℤ), mul_assoc (2^t)]
    rw [(scaled _ x _ (oddPower m) t).2, hg]
    unfold y
    ring
  have hy : 0 < y := by
    have hd : (0:ℤ) < 3^m := pow_pos (by decide) _
    have hp := pos_orbit _ _ hd ha t
    rw [he] at hp
    exact pos_of_mul_pos_right hp hd.le
  refine ⟨y, hy, he, ?_, ?_⟩
  · unfold y
    rw [mul_add, equation, hg, hx, pow_add]
    ring
  · have hy' : y = 1 * orbit 1 x t + 2^s*b := by unfold y; ring
    rw [grade_add, hg, hy', (scaled 1 (orbit 1 x t) b (by decide) s).1]

/-- The landing equation locates the unique representative in a short interval. -/
theorem window (m t s N : ℕ) (a x b : ℤ)
    (ha : 0 < a) (hb : a ≤ 2^N)
    (hx : a = 3^m*x + 2^(t+s)*b) (hg : grade 1 x t = m) :
    ∃ y : ℤ, 0 < y ∧ 2^t*y - 2^N ≤ intercept x t ∧ intercept x t < 2^t*y ∧
             grade 1 x (t+s) = m + grade 1 y s := by
  obtain ⟨y, hy, _, he, hgr⟩ := landing m t s a x b ha hx hg
  exact ⟨y, hy, by omega, by omega, hgr⟩

#print axioms equation
#print axioms landing
#print axioms window
end Exchange
