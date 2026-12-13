import Landing

/-! Signed shifts and the exact date window of TRIADIC (2). -/
namespace Exchange

theorem grade_mono (d x : ℤ) {i j : ℕ} (h : i ≤ j) :
    grade d x i ≤ grade d x j := by
  rw [← Nat.add_sub_of_le h, grade_add]
  exact Nat.le_add_right _ _

theorem after_odd (d x : ℤ) (s t : ℕ) (ho : bit (orbit d x s) = 1) :
    grade d x s < grade d x t ↔ s < t := by
  constructor
  · intro h
    by_contra! ht
    exact (not_lt.mpr (grade_mono d x ht)) h
  · intro h
    have h₁ := grade_mono d x (show s+1 ≤ t from h)
    rw [grade_add] at h₁
    simp [grade, ho] at h₁
    omega

theorem odd_lift (p a : ℤ) (d t : ℕ) (hp : p%2 = 1) :
    (3^d*p+2^(t+1)*a)%2 = 1 := by
  rw [pow_succ' (2:ℤ), mul_assoc, Int.add_mul_emod_self_left, Int.mul_emod,
      hp, oddPower]
  decide

/-- The two dates may be very far apart. No progress after the second
    endpoint is assumed. The start p on the left can be negative. -/
theorem triadic_window (d h t s l : ℕ) (u a p : ℤ)
    (shift : u = 3^d*p+2^t*a)
    (start : grade (3^d) u s = d)
    (stop : grade (3^d) u l = d+h)
    (so : bit (orbit (3^d) u s) = 1)
    (lo : bit (orbit (3^d) u l) = 1) :
    (d < grade 1 p t ∧ grade 1 p t ≤ d+h) ↔ (s < t ∧ t ≤ l) := by
  have hs := after_odd _ _ s t so
  have hl := after_odd _ _ l t lo
  have eq := (scaled _ p a (oddPower d) t).1
  rw [← shift] at eq
  rw [start, eq] at hs
  rw [stop, eq] at hl
  omega

theorem unique_signed (d t : ℕ) (u a : ℤ) (hu : (3:ℤ)^d ∣ u-2^t*a) :
    ∃! p : ℤ, u = 3^d*p + 2^t*a := by
  obtain ⟨p,hp⟩ := hu
  refine ⟨p, by omega, ?_⟩
  intro q hq
  apply mul_left_cancel₀ (show (3:ℤ)^d ≠ 0 by positivity)
  omega

#print axioms grade_mono
#print axioms after_odd
#print axioms odd_lift
#print axioms triadic_window
#print axioms unique_signed
end Exchange
