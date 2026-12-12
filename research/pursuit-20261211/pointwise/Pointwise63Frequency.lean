import Pointwise63Slide

/-!
Finite hit-free pieces in the odd-state equations. The rounding
premise in the last theorem comes from the written finite circle test.
-/

namespace Pointwise63.Frequency

open Pointwise63Slide

/-- In the absence of a short window of n coasts, every consecutive
sublist with k+1 odd dates has the stated minimum duration. -/
theorem sparse_clock (d : Nat → Nat) (hd : ∀ i j, i ≤ j → d i ≤ d j)
    {n : Nat} (hn : 0 < n) (i k : Nat)
    (slow : ∀ j, i ≤ j → j + n ≤ i + k → d j + 8*n < d (j+n)) :
    d i + 8*(k+1) ≤ d (i+k) + 8*n := by
  by_cases h : k < n
  · have := hd i (i+k) (by omega)
    omega
  have h₁ := slow i (by omega) (by omega)
  have h₂ := sparse_clock d hd hn (i+n) (k-n) (by
    intro j h1 h2
    exact slow j (by omega) (by omega))
  rw [show i+n+(k-n) = i+k by omega] at h₂
  omega
termination_by k
decreasing_by omega

/-- Starting at a short window, finite avoidance keeps every
subsequent complete n-coast window bounded, up to the specified stop. -/
theorem finite_windows {x e : Nat → Nat} (path : OddPath x e)
    {n len w A B i Q h : Nat} (large : 4*2^len ≤ 3^(n+1)) (hw : w < 2^len)
    (floor : level n len A ≤ Q) (wide : Q + (n+1)*margin n len ≤ B+1)
    (short : span e i n ≤ Q)
    (miss : ∀ j, i ≤ j → j < i+h → ¬ Hit (x j) A B len w)
    (t : Nat) (ht : t ≤ h) :
    span e (i+t) n ≤ Q + n * margin n len := by
  have all (j : Nat) (hj : j ≤ h) : Safe e (i+j) n Q (margin n len) := by
    induction j with
    | zero => exact safe_start _ (by simpa)
    | succ j ih =>
      have hs := ih (by omega)
      rw [← Nat.add_assoc]
      apply safe_step hs
      intro coast
      have small := hs (i+j) n (by omega) rfl
      rw [Nat.succ_mul] at wide
      apply Nat.lt_of_not_ge
      intro after
      exact miss (i+j) (by omega) (by omega)
        (crossing path large hw (by omega) (by omega) coast (by omega))
  exact all t ht (i+t) n (by omega) rfl

theorem first_bound (e : Nat → Nat) (i n : Nat) (hn : 0 < n) :
    e i ≤ span e i n := by
  cases n with
  | zero => omega
  | succ n =>
    rw [span_shift]
    omega

/-- Two bounded signed remainders suffice for the entire central piece.
The equation between the high parts is homogeneous. -/
theorem central {x e : Nat → Nat} (path : OddPath x e)
    {n len w A B i Q h D a b E : Nat} (hn : 0 < n)
    (large : 4*2^len ≤ 3^(n+1)) (hw : w < 2^len)
    (floor : level n len A ≤ Q) (wide : Q + (n+1)*margin n len ≤ B+1)
    (limit : Q+n*margin n len ≤ E)
    (short : span e i n ≤ Q)
    (miss : ∀ j, i ≤ j → j < i+h → ¬ Hit (x j) A B len w)
    (sep : D+(3+2^E)*2^a < 2^b)
    (test : ∀ j, i ≤ j → j ≤ i+h → span e j n ≤ E →
      ∃ U, 0 < U ∧ Rounded D a b (x j) U) :
    ∃ U V, 0 < U ∧ 0 < V ∧ Rounded D a b (x i) U ∧
      Rounded D a b (x (i+h)) V ∧ 2^(span e i h) * V = 3^h * U := by
  have bounds (t : Nat) (ht : t ≤ h) : span e (i+t) n ≤ E :=
    Nat.le_trans (finite_windows path large hw floor wide short miss t ht) limit
  obtain ⟨U,pu,hu⟩ := test i (by omega) (by omega) (by simpa using bounds 0 (by omega))
  have link (t : Nat) (ht : t ≤ h) :
      ∃ V, 0 < V ∧ Rounded D a b (x (i+t)) V ∧ 2^(span e i t)*V = 3^t*U := by
    induction t with
    | zero => exact ⟨U, pu, hu, by simp [span]⟩
    | succ t ih =>
      obtain ⟨V,pv,hv,eq⟩ := ih (by omega)
      obtain ⟨W,pw,hw'⟩ := test (i+(t+1)) (by omega) (by omega) (bounds _ ht)
      have step := rounded_step
        (Nat.le_trans (first_bound e (i+t) n hn) (bounds t (by omega)))
        (path.step (i+t)) sep hv hw'
      refine ⟨W,pw,hw',?_⟩
      rw [span, Nat.pow_add, Nat.mul_assoc, step, Nat.pow_succ, ← Nat.mul_assoc]
      grind
  obtain ⟨V,pv,hv,eq⟩ := link h (by omega)
  exact ⟨U,V,pu,pv,hu,hv,eq⟩

end Pointwise63.Frequency

#print axioms Pointwise63.Frequency.sparse_clock
#print axioms Pointwise63.Frequency.finite_windows
#print axioms Pointwise63.Frequency.central
