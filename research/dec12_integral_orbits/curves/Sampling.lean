import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Finite arithmetic for SAMPLING.md, §4.
A time-aligned test on one anchor residue suffices for
the exact pair on all lifts. The carries may be negative.
-/

namespace IntegralOrbits.Sampling

/-- Shortcut dynamics extended to signed carries. -/
def T (x : ℤ) := if x % 2 = 0 then x/2 else (3*x+1)/2

def Q (x : ℤ) : ℕ → ℕ
  | 0 => 0
  | n+1 => (if x % 2 = 0 then 0 else 1) + Q (T x) n

/-- Record effective grade and exact final state at the same date. -/
def pair (x : ℤ) (k n : ℕ) : ℕ × ℤ := (k + Q x n, T^[n] x)

theorem Q_add (x : ℤ) (n m : ℕ) :
    Q x (n+m) = Q x n + Q (T^[n] x) m := by
  induction n generalizing x with
  | zero => simp [Q]
  | succ n ih =>
    rw [Nat.succ_add, Q, Q, Function.iterate_succ_apply, ih, Nat.add_assoc]

theorem pair_continue (x : ℤ) (k n m : ℕ) :
    pair x k (n+m) = pair (T^[n] x) (k + Q x n) m := by
  unfold pair
  rw [Q_add, Nat.add_assoc, Nat.add_comm n m, Function.iterate_add_apply]

theorem lift (x z : ℤ) (n : ℕ) :
    Q (x+2^n*z) n = Q x n ∧
    T^[n] (x+2^n*z) = T^[n] x + 3^(Q x n)*z := by
  induction n generalizing x z with
  | zero => simp [Q]
  | succ n ih =>
    let a := 2^n*z
    have h : x+2^(n+1)*z = x+2*a := by dsimp [a]; ring
    have hm : (x+2*a)%2 = x%2 := by omega
    rw [h, Q, hm, Q, Function.iterate_succ_apply, Function.iterate_succ_apply]
    by_cases he : x%2 = 0
    · have ht : T (x+2*a) = T x + 2^n*z := by
        change T (x+2*a) = T x + a
        unfold T
        rw [hm, ite_eq_left he, ite_eq_left he]
        omega
      simpa only [ite_eq_left he, zero_add, ht] using ih (T x) z
    · have ht : T (x+2*a) = T x + 2^n*(3*z) := by
        have hv : (2:ℤ)^n*(3*z) = 3*a := by dsimp [a]; ring
        unfold T
        rw [hm, ite_eq_right he, ite_eq_right he, hv]
        omega
      rw [ite_eq_right he, ht]
      obtain ⟨h1,h2⟩ := ih (T x) (3*z)
      rw [h1, h2, pow_add]
      exact ⟨rfl, by ring⟩

/-- Given the actual crossing state x at time t with grade k+g,
read e more steps, putting it at reference date d. -/
theorem align (x z c : ℤ) (k t d e g r : ℕ)
    (time : t+e = d) (hx : x = 2^e*3^g*z + c) :
    pair x (k+g) (d+r-t) =
      pair (3^(g+Q c e)*z + T^[e] c) (k+(g+Q c e)) r := by
  have eq : d+r-t = e+r := by omega
  have ex : x = c + 2^e*(3^g*z) := by rw [hx]; ring
  rw [eq, pair_continue, ex, (lift c (3^g*z) e).1, (lift c (3^g*z) e).2,
      Nat.add_assoc, pow_add]
  congr 1
  ring

def arm (z : ℤ) (h : ℕ) (a : ℤ) (r : ℕ) :=
  pair (3^h*z+a) h r

/-- The anchor can change by a multiple of the binary modulus. -/
theorem anchor_lift (z u a : ℤ) (h r : ℕ) :
    arm (z+2^r*u) h a r =
      ((arm z h a r).1, (arm z h a r).2 + 3^(arm z h a r).1*u) := by
  unfold arm pair
  simp only
  have eq : 3^h*(z+2^r*u)+a = (3^h*z+a)+2^r*(3^h*u) := by ring
  rw [eq, (lift (3^h*z+a) (3^h*u) r).1,
      (lift (3^h*z+a) (3^h*u) r).2, pow_add]
  congr 1
  ring

theorem anchor_iff (z u a b : ℤ) (h j r : ℕ) :
    arm (z+2^r*u) h a r = arm (z+2^r*u) j b r ↔
    arm z h a r = arm z j b r := by
  rw [anchor_lift, anchor_lift]
  constructor
  · intro he
    obtain ⟨h1,h2⟩ := Prod.mk.inj he
    rw [h1] at h2
    exact Prod.ext h1 (add_right_cancel h2)
  · intro he
    rw [he]

#print axioms lift
#print axioms align
#print axioms anchor_iff
end IntegralOrbits.Sampling
