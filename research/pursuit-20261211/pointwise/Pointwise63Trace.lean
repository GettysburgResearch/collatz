import Pointwise63Atoms

/-!
Finite checks for detecting a full shortcut escape using dyadic
cylinder traces. Compactness and the signed measures are external.
-/
namespace Pointwise63.Trace
open Pointwise63.Atoms

theorem run_add (x t s : Nat) : run x (t+s) = run (run x t) s := by
  induction s with
  | zero => rfl
  | succ s ih => rw [Nat.add_succ,run,ih,run]

theorem follows (x i : Nat) : run (T x) i = run x (i+1) := by
  rw [Nat.add_comm,run_add]
  rfl

theorem parity_mod {x y n : Nat}
    (same : ∀ i < n, run x i % 2 = run y i % 2) :
    2^n ∣ y - x := by
  induction n generalizing x y with
  | zero => simp
  | succ n ih =>
    have h : x % 2 = y % 2 := same 0 (by omega)
    have g := ih (x:=T x) (y:=T y) (fun i hi => by
      rw [follows,follows]
      exact same _ (by omega))
    have d : 2^(n+1) ∣ 2*(T y - T x) := by
      obtain ⟨z,hz⟩ := g
      exact ⟨z,by rw [hz,Nat.pow_succ]; ac_rfl⟩
    by_cases h0 : x%2 = 0
    · rw [show 2*(T y-T x) = y-x by unfold T; split <;> omega] at d
      exact d
    · rw [show 2*(T y-T x) = 3*(y-x) by unfold T; split <;> omega] at d
      exact (Nat.Coprime.pow_left (n+1) (by decide : Nat.Coprime 2 3)).dvd_of_dvd_mul_left d

theorem equal_states {x y : Nat} (same : ∀ i, run x i % 2 = run y i % 2) :
    x = y := by
  let n := x + y
  have hn : x+y < 2^n := Nat.lt_two_pow_self
  by_cases h : x < y
  · have d := parity_mod (x:=x) (y:=y) (n:=n) (fun i _ => same i)
    have := Nat.le_of_dvd (by omega : 0 < y-x) d
    omega
  · by_cases g : y < x
    · have d := parity_mod (x:=y) (y:=x) (n:=n) (fun i _ => (same i).symm)
      have := Nat.le_of_dvd (by omega : 0 < x-y) d
      omega
    · omega

theorem tail_period {x p j : Nat}
    (same : ∀ n ≥ j, run x n % 2 = run x (n+p) % 2) :
    run x j = run x (j+p) := by
  apply equal_states
  intro i
  rw [← run_add,← run_add,show j+p+i=j+i+p by omega]
  exact same _ (by omega)

/-- Integer version of the finite truncation argument.
    Each orbit point has positive mass a, the orbit has p points
    and at most L are covered. The absolute tail is at least (p-L)*a. -/
theorem period_bound {a p L tail : Nat}
    (tail_low : (p-L)*a ≤ tail) (small : 2*tail < p*a) :
    p ≤ 2*L := by
  by_cases h : p ≤ 2*L
  · exact h
  · have e := Nat.mul_le_mul_right a (show p ≤ (p-L)+(p-L) by omega)
    rw [Nat.add_mul] at e
    omega

def count (v : Nat → Nat) (N : Nat) : Nat :=
  ((List.range N).map v).sum

theorem count_zero (v : Nat → Nat) : count v 0 = 0 := by simp [count]

theorem count_next (v : Nat → Nat) (n : Nat) :
    count v (n+1) = count v n + v n := by simp [count,List.range_succ]

theorem count_le {u v : Nat → Nat} {N : Nat} (h : ∀ i < N, u i ≤ v i) :
    count u N ≤ count v N := by
  induction N with
  | zero => simp [count]
  | succ n ih =>
    rw [count_next,count_next]
    exact Nat.add_le_add (ih (fun i hi => h i (by omega))) (h n (by omega))

theorem count_split (v : Nat → Nat) (s N : Nat) :
    count v (s+N) = count v s + count (fun i => v (s+i)) N := by
  induction N with
  | zero => simp [count_zero]
  | succ n ih =>
    rw [Nat.add_succ,count_next,count_next _ n,ih,Nat.add_assoc]

theorem count_add (u v : Nat → Nat) (N : Nat) :
    count (fun i => u i + v i) N = count u N + count v N := by
  induction N with
  | zero => simp [count_zero]
  | succ n ih =>
    rw [count_next,ih,count_next u,count_next v]
    omega

/-- A discrepancy covered by a window of size w is charged at most
    w times to a detected difference. The left endpoint has already
    been shifted to make all clocks nonnegative. -/
theorem charge (miss alarm : Nat → Nat) (w N : Nat)
    (cover : ∀ i < N, miss i ≤ count (fun j => alarm (i+j)) w) :
    count miss N ≤ w * count alarm (N+w) := by
  apply Nat.le_trans (count_le cover)
  clear cover
  induction w with
  | zero =>
    induction N with
    | zero => simp [count_zero]
    | succ n ih =>
      rw [count_next, count_zero]
      simp at ih ⊢
      exact ih
  | succ w ih =>
    have e : (fun i => count (fun j => alarm (i+j)) (w+1)) =
        (fun i => count (fun j => alarm (i+j)) w + alarm (i+w)) := by
      funext i
      exact count_next _ _
    have r : count (fun i => alarm (i+w)) N ≤ count alarm (N+w) := by
      rw [Nat.add_comm N w,count_split alarm w N]
      simp [Nat.add_comm]
    rw [e,count_add,Nat.succ_mul]
    have z : count alarm (N+w) ≤ count alarm (N+w.succ) := by
      rw [Nat.add_succ,count_next]
      omega
    exact Nat.add_le_add (Nat.le_trans ih (Nat.mul_le_mul_left w z)) (Nat.le_trans r z)

end Pointwise63.Trace

#print axioms Pointwise63.Trace.parity_mod
#print axioms Pointwise63.Trace.tail_period
#print axioms Pointwise63.Trace.period_bound
#print axioms Pointwise63.Trace.charge
