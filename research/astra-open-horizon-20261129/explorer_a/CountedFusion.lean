import Std

namespace OpenHorizon.CountedFusion

def shortcut (n : Nat) : Nat :=
  if n % 2 = 0 then n / 2 else (3 * n + 1) / 2

def state : Nat → Nat → Nat
  | 0, n => n
  | t + 1, n => state t (shortcut n)

def oddCount : Nat → Nat → Nat
  | 0, _ => 0
  | t + 1, n => n % 2 + oddCount t (shortcut n)

theorem step_lift (n k : Nat) :
    shortcut (n + 2 * k) = shortcut n + 3 ^ (n % 2) * k := by
  have hp : (n + 2 * k) % 2 = n % 2 := by omega
  by_cases he : n % 2 = 0
  · simp [shortcut, hp, he]
    omega
  · have ho : n % 2 = 1 := by omega
    simp [shortcut, hp, ho]
    omega

/-- The same high input digits advance the two outputs by the same amount
exactly when their odd counts agree. -/
theorem lift (t n k : Nat) :
    state t (n + 2 ^ t * k) = state t n + 3 ^ oddCount t n * k ∧
    oddCount t (n + 2 ^ t * k) = oddCount t n := by
  induction t generalizing n k with
  | zero => simp [state, oddCount]
  | succ t ih =>
    have hd : 2 ^ (t + 1) * k = 2 * (2 ^ t * k) := by
      simp [Nat.pow_succ, Nat.mul_comm, Nat.mul_left_comm]
    have hp : (n + 2 * (2 ^ t * k)) % 2 = n % 2 := by omega
    have hm : 3 ^ (n % 2) * (2 ^ t * k) =
        2 ^ t * (3 ^ (n % 2) * k) := by
      simp [Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc]
    obtain ⟨hs, hc⟩ := ih (shortcut n) (3 ^ (n % 2) * k)
    simp only [state, oddCount, hd, hp, step_lift, hm, hs, hc]
    simp [Nat.pow_add, Nat.mul_comm, Nat.mul_assoc]

theorem counted_fusion_cylinder (t x y k : Nat)
    (s : state t x = state t y) (g : oddCount t x = oddCount t y) :
    state t (x + 2 ^ t * k) = state t (y + 2 ^ t * k) :=
  ((lift t x k).1).trans (by rw [s, g, (lift t y k).1])

theorem state_add (t u n : Nat) : state (t + u) n = state u (state t n) := by
  induction t generalizing n with
  | zero => simp [state]
  | succ t ih =>
    rw [Nat.succ_add]
    exact ih (shortcut n)

theorem common_deadline {t x y : Nat} (h : state t x = state t y)
    (u : Nat) : state (t + u) x = state (t + u) y := by
  rw [state_add, state_add, h]

def visitsBy (n z deadline : Nat) : Prop := ∃ i ≤ deadline, state i n = z

/-- A mark of an early visit is transportable when neither individual
prefix already visited the target before the certified common clock. -/
theorem visits_after_fusion {t x y z : Nat} (h : state t x = state t y)
    (beforeX : ∀ i < t, state i x ≠ z)
    (beforeY : ∀ i < t, state i y ≠ z) (u : Nat) :
    visitsBy x z (t + u) ↔ visitsBy y z (t + u) := by
  have transport {a b : Nat} (e : state t a = state t b)
      (before : ∀ i < t, state i a ≠ z) :
      visitsBy a z (t + u) → visitsBy b z (t + u) := by
    rintro ⟨i, hi, ei⟩
    have hn : ¬ i < t := fun early => before i early ei
    have ht : t ≤ i := by omega
    have split : t + (i - t) = i := by omega
    have same := common_deadline e (i - t)
    rw [split] at same
    exact ⟨i, hi, same.symm.trans ei⟩
  exact ⟨transport h beforeX, transport h.symm beforeY⟩

#print axioms OpenHorizon.CountedFusion.lift
#print axioms OpenHorizon.CountedFusion.counted_fusion_cylinder
#print axioms OpenHorizon.CountedFusion.common_deadline
#print axioms OpenHorizon.CountedFusion.visits_after_fusion

end OpenHorizon.CountedFusion
