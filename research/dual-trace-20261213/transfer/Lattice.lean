import Std

/-!
The dyadic displacement for the shortcut Collatz map.

At depth n, charge is 2^n times B_n in LATTICE.md.  The sign flag
selects positive arguments or absolute values of negative arguments.
All recursions are on the finite clock.  Only Lean's standard library
is needed.  The last theorem is a characterization, with no assertion
of the arithmetic inequality for all inputs.
-/

namespace Collatz.Lattice

def next (neg : Bool) (x : Nat) : Nat :=
  if x % 2 = 0 then x / 2
  else if neg then (3 * x - 1) / 2 else (3 * x + 1) / 2

def run : Nat → Nat → Nat
  | 0, x => x
  | t+1, x => run t (next false x)

def Hits (x : Nat) : Prop := ∃ t, run t x = 1

def charge (neg : Bool) : Nat → Nat → Nat
  | 0, _ => 0
  | n+1, x =>
    if x % 2 = 0 then 4 * charge neg n (next neg x)
    else 2^(n+1) + charge neg n (next neg x)

theorem next_pos {x : Nat} (hx : 0 < x) (neg : Bool) : 0 < next neg x := by
  unfold next
  split
  · omega
  · split <;> omega

theorem misses_tail {x : Nat} (h : ¬ Hits x) : ¬ Hits (next false x) := by
  rintro ⟨t, ht⟩
  exact h ⟨t+1, ht⟩

theorem misses_ne_one {x : Nat} (h : ¬ Hits x) : x ≠ 1 := by
  intro heq
  exact h ⟨0, heq⟩

/-- No negative argument can cross zero under the deformation u B_n
    for 0 < u < 1/2. The same size estimate applies to positive failures. -/
theorem bound (neg : Bool) (n x : Nat) (hx : 0 < x)
    (h : neg = false → ¬ Hits x) :
    charge neg n x ≤ 2^n * (2 * x) := by
  induction n generalizing x with
  | zero => simp [charge]
  | succ n ih =>
    have htail : neg = false → ¬ Hits (next neg x) := by
      intro hn
      subst neg
      exact misses_tail (h rfl)
    have hstep := ih (next neg x) (next_pos hx neg) htail
    rw [charge]
    split
    · have he : 2 * next neg x = x := by
        unfold next
        split <;> omega
      rw [he] at hstep
      rw [Nat.pow_succ, Nat.mul_assoc, ← Nat.mul_assoc 2 2 x,
          Nat.mul_left_comm (2^n) (2*2) x]
      exact Nat.mul_le_mul_left 4 hstep
    · have ho : 2 + 2 * next neg x ≤ 2 * (2 * x) := by
        cases neg
        · have hne := misses_ne_one (h rfl)
          unfold next
          simp
          split <;> omega
        · unfold next
          simp
          split <;> omega
      rw [Nat.pow_succ, Nat.mul_assoc]
      have aux := Nat.mul_le_mul_left (2^n) ho
      rw [Nat.mul_add] at aux
      omega

theorem lift_charge (neg : Bool) (n x k : Nat) :
    charge neg n (x + 2^n*k) = charge neg n x := by
  induction n generalizing x k with
  | zero => rfl
  | succ n ih =>
    have hp : 2^(n+1) * k = 2 * (2^n*k) := by
      rw [Nat.pow_succ, Nat.mul_comm (2^n), Nat.mul_assoc]
    rw [charge, charge, hp]
    have he : (x + 2*(2^n*k)) % 2 = x % 2 := Nat.add_mul_mod_self_left ..
    rw [he]
    split
    · have ha : next neg (x + 2 * (2^n*k)) = next neg x + 2^n*k := by
        unfold next
        rw [he]
        split <;> omega
      rw [ha, ih]
    · have ha : next neg (x + 2 * (2^n*k)) = next neg x + 2^n*(3*k) := by
        rw [Nat.mul_left_comm (2^n) 3 k]
        unfold next
        rw [he]
        split
        · omega
        · split <;> omega
      rw [ha, ih]

theorem signed_lift (n x y k : Nat) (h : x + y = 2^n * k) :
    charge false n x = charge true n y := by
  induction n generalizing x y k with
  | zero => rfl
  | succ n ih =>
    rw [Nat.pow_succ, Nat.mul_comm (2^n), Nat.mul_assoc] at h
    have he : x % 2 = y % 2 := by omega
    rw [charge, charge, he]
    split
    · have hh : next false x + next true y = 2^n*k := by
        unfold next
        rw [he]
        split <;> omega
      rw [ih _ _ k hh]
    · have hh : next false x + next true y = 2^n*(3*k) := by
        rw [Nat.mul_left_comm (2^n) 3 k]
        unfold next
        rw [he]
        simp
        split <;> omega
      rw [ih _ _ (3*k) hh]

theorem charge_one (m : Nat) : charge false (2*m) 1 = 2^(2*m) * m := by
  induction m with
  | zero => simp [charge]
  | succ m ih =>
    rw [Nat.mul_succ, charge]
    have h : next false 1 = 2 := by decide
    have hh : next false 2 = 1 := by decide
    rw [ite_eq_right (by decide), h, charge, ite_eq_left (by decide), hh, ih,
        Nat.mul_succ, Nat.pow_add 2 (2*m) 2, Nat.mul_comm (2^(2*m)) (2^2),
        Nat.mul_assoc]
    exact Nat.add_comm ..

theorem charge_tail (n t x : Nat) :
    charge false n (run t x) ≤ charge false (t+n) x := by
  induction t generalizing x with
  | zero => simp [run]
  | succ t ih =>
    have h := ih (next false x)
    rw [run, Nat.succ_add, charge]
    split
    · exact Nat.le_trans h (Nat.le_mul_of_pos_left _ (by decide))
    · exact Nat.le_trans h (Nat.le_add_left ..)

theorem increasing (neg : Bool) (n x : Nat) :
    2 * charge neg n x ≤ charge neg (n+1) x := by
  induction n generalizing x with
  | zero => simp [charge]
  | succ n ih =>
    have h := ih (next neg x)
    rw [charge, charge]
    split
    · omega
    · rw [Nat.pow_succ 2 (n+1), Nat.mul_add, Nat.mul_comm 2 (2^(n+1))]
      exact Nat.add_le_add_left h _

/-- A finite amplification of a visit to 1. -/
theorem witness (x t m : Nat) (ht : run t x = 1) :
    2^(2*m) * m ≤ charge false (t+2*m) x := by
  have h := charge_tail (2*m) t x
  rw [ht, charge_one] at h
  exact h

theorem linear_tail (x t n : Nat) (ht : run t x = 1) :
    2^n * (n / 2) ≤ charge false (t+n) x := by
  have hw := witness x t (n/2) ht
  by_cases h : n = 2 * (n / 2)
  · rwa [← h] at hw
  · have ho : n = 2 * (n/2) + 1 := by omega
    have hi := Nat.le_trans (Nat.mul_le_mul_left 2 hw)
      (increasing false (t + 2*(n/2)) x)
    rw [← Nat.mul_assoc, Nat.mul_comm 2 (2^(2*(n/2))), ← Nat.pow_succ,
      Nat.add_assoc, ← ho] at hi
    have he : (2 * (n / 2)).succ = n := by omega
    rwa [he] at hi

theorem hits_iff_charge (x : Nat) (hx : 0 < x) :
    Hits x ↔ ∃ n, 2^n * (2 * x) < charge false n x := by
  constructor
  · rintro ⟨t, ht⟩
    let m := 2^t * (2*x) + 1
    refine ⟨t + 2*m, ?_⟩
    have hh := witness x t m ht
    rw [Nat.pow_add, Nat.mul_comm (2^t), Nat.mul_assoc]
    exact Nat.lt_of_lt_of_le
      (Nat.mul_lt_mul_of_pos_left (Nat.lt_succ_self _) (Nat.pow_pos (by decide))) hh
  · rintro ⟨n, hn⟩
    apply Classical.byContradiction
    intro h
    exact (Nat.not_le_of_gt hn) (bound false n x hx (fun _ => h))

end Collatz.Lattice
