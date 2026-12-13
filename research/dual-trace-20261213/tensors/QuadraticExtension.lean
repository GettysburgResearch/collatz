import Std

/-! Arithmetic steps for QUADRATIC_EXTENSION.md. We work with
integer lifts and use an explicit shortcut iteration. Cayley–Hamilton,
the linear recurrence argument and the rank bounds are written. -/

namespace QuadraticExtension

def step (x : Nat) : Nat :=
  if x % 2 = 0 then x/2 else (3*x+1)/2

def orbit (x : Nat) : Nat → Nat
  | 0 => x
  | n+1 => step (orbit x n)

/-- The integer projection onto the 3/2 mode has large 2-divisibility. -/
theorem geometric (v : Nat → Int) (N : Nat)
    (h : ∀ t, t < N → 2*v (t+1) = 3*v t)
    (bound : (v 0).natAbs < 2^N) : v 0 = 0 := by
  have eqn : (2 : Int)^N*v N = 3^N*v 0 := by
    suffices ∀ t, t ≤ N → (2 : Int)^t*v t = 3^t*v 0 from this N (Nat.le_refl N)
    intro t
    induction t with
    | zero => simp
    | succ t ih =>
      intro ht
      rw [Int.pow_succ, Int.mul_assoc, h _ ht,
          Int.mul_left_comm, ih (by omega), Int.pow_succ]
      grind
  have dv : (2 : Int)^N ∣ 3^N*v 0 := ⟨v N, eqn.symm⟩
  rw [← Int.natAbs_dvd_natAbs, Int.natAbs_pow, Int.natAbs_mul, Int.natAbs_pow] at dv
  have cp := ((by decide : Nat.Coprime 2 3).pow_left N).pow_right N
  exact Int.natAbs_eq_zero.mp (Nat.eq_zero_of_dvd_of_lt
      (cp.dvd_of_dvd_mul_left dv) bound)

/-- The two lifted equations force the correct shortcut branch. -/
theorem forced (x : Nat) (g h Z k : Int) (odd : g = 2*k+1)
    (ratio : h = g ∨ h = 3*g)
    (rel : 4*Z = 6*g*(x+1) + 3*(h-g)) :
    Z = h*((step x : Int) + 1) ∧ (∃ l, h = 2*l+1) := by
  by_cases par : x % 2 = 0
  · let u := x/2
    have ex : (x : Int) = 2*(u : Int) := by unfold u; omega
    have es : step x = u := by simp [step, par, u]
    rw [es]
    rcases ratio with hg | hg
    · rw [hg, odd, ex] at rel
      have bad : 4*Z = 2*(2*(6*k*(u : Int) + 3*(u : Int) + 3*k+1)+1) := by grind
      omega
    · exact ⟨by grind, 3*k+1, by omega⟩
  · let u := x/2
    have ex : (x : Int) = 2*(u : Int)+1 := by unfold u; omega
    have es : (step x : Int) = 3*(u : Int)+2 := by
      simp only [step, par, ↓reduceIte]
      unfold u
      omega
    rw [es]
    rcases ratio with hg | hg
    · exact ⟨by grind, k, by omega⟩
    · rw [hg, odd, ex] at rel
      have bad : 4*Z = 2*(2*(6*k*(u : Int)+3*(u : Int)+9*k+4)+1) := by grind
      omega

/-- If the lifts are integral, their continuation agrees at every
future date with the actual positive-integer iteration from x. -/
theorem continuation (x : Nat) (g Y : Nat → Int)
    (one : g 0 = 1) (launch : Y 0 = (x : Int)+1)
    (ratio : ∀ t, g (t+1) = g t ∨ g (t+1) = 3*g t)
    (rel : ∀ t, 4*Y (t+1) = 6*Y t + 3*(g (t+1)-g t)) (n : Nat) :
    Y n = g n * ((orbit x n : Int)+1) ∧ ∃ k, g n = 2*k+1 := by
  induction n with
  | zero => exact ⟨by simp [orbit, one, launch], 0, by omega⟩
  | succ t ih =>
    obtain ⟨eqn, k, odd⟩ := ih
    have h := rel t
    rw [eqn, ← Int.mul_assoc] at h
    exact forced _ _ _ _ k odd (ratio t) h

theorem returns (x : Nat) (g Y : Nat → Int)
    (one : g 0 = 1) (launch : Y 0 = (x : Int)+1)
    (ratio : ∀ t, g (t+1) = g t ∨ g (t+1) = 3*g t)
    (rel : ∀ t, 4*Y (t+1) = 6*Y t + 3*(g (t+1)-g t)) (n : Nat)
    (period : Y n = g n * Y 0) : orbit x n = x := by
  obtain ⟨eqn, k, odd⟩ := continuation x g Y one launch ratio rel n
  rw [period, launch] at eqn
  have h := Int.eq_of_mul_eq_mul_left (by omega : g n ≠ 0) eqn
  omega

/-- The increasing 3-adic divisibility survives division by 3X-2. -/
theorem filtration (u q : Nat → Int)
    (h : ∀ i, q (i+1) = 3*u i-2*u (i+1))
    (d : ∀ i, (3 : Int)^i ∣ q i) (n : Nat) :
    (3 : Int)^n ∣ u n := by
  induction n with
  | zero => simp
  | succ n ih =>
    have h1 : (3 : Int)^(n+1) ∣ 3*u n := by
      rw [Int.pow_succ, Int.mul_comm ((3 : Int)^n)]
      exact Int.mul_dvd_mul_left _ ih
    have h2 : (3 : Int)^(n+1) ∣ 2*u (n+1) := by
      have ds := Int.dvd_sub h1 (d (n+1))
      rwa [h n, Int.sub_sub_self] at ds
    rw [← Int.natAbs_dvd_natAbs, Int.natAbs_pow, Int.natAbs_mul] at h2
    rw [← Int.natAbs_dvd_natAbs, Int.natAbs_pow]
    exact ((by decide : Nat.Coprime 3 2).pow_left _).dvd_of_dvd_mul_left h2

#print axioms geometric
#print axioms returns
#print axioms filtration

end QuadraticExtension
