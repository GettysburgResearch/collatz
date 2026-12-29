import Std

/-!
Each ordinary shortcut reads one parity bit. The integer two-block
recurrence encodes precisely the aligned words 101 and 110. No
exhaustive search, infinite-orbit exclusion or asymptotic claim is
imported in this file.
-/
namespace Collatz.TwoBlock

def T (x : Nat) := if x % 2 = 0 then x / 2 else (3*x+1) / 2
def block (x : Nat) := T (T (T x))
def reads (x : Nat) : Prop :=
  x % 2 = 1 ∧ block x % 2 = 1 ∧ ((T x % 2 = 0 ∧ T (T x) % 2 = 1) ∨
               (T x % 2 = 1 ∧ T (T x) % 2 = 0))
def next (m : Nat) := m + m / 8
def code (m : Nat) := 2*m - 7

theorem decode {x : Nat} (h : x % 2 = 1) :
    (x+7)/2 ≥ 4 ∧ code ((x+7)/2) = x := by unfold code; omega

theorem test {m : Nat} (hm : m ≥ 4) : reads (code m) ↔ m % 8 ≤ 1 := by
  unfold reads block T code
  repeat' first | omega | split

theorem transition {m : Nat} (hm : m ≥ 4) (h : m % 8 ≤ 1) :
    block (code m) = code (next m) ∧ m < next m := by
  unfold block T code next
  repeat' first | omega | split

def run (f : Nat → Nat) (x : Nat) : Nat → Nat
  | 0 => x
  | n+1 => f (run f x n)

theorem correspondence {m : Nat} (hm : m ≥ 4) (n : Nat) :
    (∀ i < n, reads (run block (code m) i)) ↔
    (∀ i < n, run next m i % 8 ≤ 1) := by
  suffices aux : ∀ k : Nat,
      ((∀ i < k, reads (run block (code m) i)) ↔ (∀ i < k, run next m i % 8 ≤ 1)) ∧
      ((∀ i < k, run next m i % 8 ≤ 1) →
        run block (code m) k = code (run next m k) ∧ m + k ≤ run next m k) from (aux n).1
  intro k
  induction k with
  | zero => simp [run]
  | succ k ih =>
    have step (h : ∀ i < k, run next m i % 8 ≤ 1) :
        reads (run block (code m) k) ↔ run next m k % 8 ≤ 1 := by
      rw [(ih.2 h).1]
      have := (ih.2 h).2
      exact test (by omega)
    constructor
    · constructor
      · intro h
        have h' := ih.1.mp (fun i hi => h i (by omega))
        intro i hi
        by_cases e : i = k
        · subst i; exact (step h').mp (h k (by omega))
        · exact h' i (by omega)
      · intro h
        have h' : ∀ i < k, run next m i % 8 ≤ 1 := fun i hi => h i (by omega)
        intro i hi
        by_cases e : i = k
        · subst i; exact (step h').mpr (h k (by omega))
        · exact ih.1.mpr h' i (by omega)
    · intro h
      obtain ⟨e, b⟩ := ih.2 (fun i hi => h i (by omega))
      obtain ⟨f, c⟩ := transition (m := run next m k) (by omega) (h k (by omega))
      simp only [run, e, f, true_and]
      omega

theorem divergence {m : Nat} (hm : m ≥ 4)
    (h : ∀ i, reads (run block (code m) i)) (n : Nat) :
    code m + 2*n ≤ run block (code m) n := by
  have aux : run block (code m) n = code (run next m n) ∧ m+n ≤ run next m n := by
    induction n with
    | zero => simp [run]
    | succ n ih =>
      have b := ih.2
      have e := (correspondence hm (n+1)).mp (fun i _ => h i) n (by omega)
      obtain ⟨f,c⟩ := transition (m := run next m n) (by omega) e
      simp only [run, ih.1, f, true_and]
      omega
  rw [aux.1]
  have := aux.2
  unfold code
  omega

#print axioms correspondence
#print axioms divergence

end Collatz.TwoBlock
