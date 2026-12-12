import Std

/-!
Finite clock and variation facts for the ternary tangent criterion.
Coordinates in the variation bound are the masses of disjoint sets,
with denominators cleared. No measure-theoretic result is assumed in
the finite sum argument.
-/

namespace Pointwise63.Tangent

def sum (n : Nat) (f : Nat → Nat) : Nat :=
  match n with
  | 0 => 0
  | k+1 => sum k f + f k

theorem sum_add (n : Nat) (f g : Nat → Nat) :
    sum n (fun i => f i + g i) = sum n f + sum n g := by
  induction n with
  | zero => rfl
  | succ n ih => simp [sum,ih]; omega

theorem sum_le (n : Nat) (f g : Nat → Nat) (h : ∀ i, i<n → f i ≤ g i) :
    sum n f ≤ sum n g := by
  induction n with
  | zero => exact Nat.le_refl _
  | succ n ih =>
    exact Nat.add_le_add (ih (fun i hi => h i (by omega))) (h _ (by omega))

theorem sum_const (n k : Nat) : sum n (fun _ => k) = n*k := by
  induction n with
  | zero => simp [sum]
  | succ n ih => rw [sum,ih,Nat.succ_mul]

theorem sum_swap (n m : Nat) (f : Nat → Nat → Nat) :
    sum n (fun i => sum m (f i)) = sum m (fun j => sum n (fun i => f i j)) := by
  induction m with
  | zero => exact (sum_const n 0).trans (Nat.mul_zero _)
  | succ m ih =>
    change sum n (fun i => sum m (f i)+f i m) =
      sum m (fun j => sum n (fun i => f i j)) + sum n (fun i => f i m)
    rw [sum_add,ih]

def gain (p : Nat → Nat) (j : Nat) := p (j+1)-p j

theorem telescope (p : Nat → Nat) (t n : Nat) (h : t ≤ n) :
    p t ≤ p 0 + sum n (gain p) := by
  induction n with
  | zero => rw [show t=0 by omega]; exact Nat.le_add_right _ _
  | succ n ih =>
    by_cases ht : t ≤ n
    · have e := ih ht
      rw [sum]
      omega
    · have e : p n ≤ p 0 + sum n (gain p) := by
        clear ih ht h t
        induction n with
        | zero => exact Nat.le_add_right _ _
        | succ n ih =>
          rw [sum]
          unfold gain at *
          omega
      rw [show t=n+1 by omega,sum]
      unfold gain at *
      omega

/-- Inequality (8) after grouping into disjoint coordinates.
    Coordinate i can be sampled at its own date t i. -/
theorem sweep (p : Nat → Nat → Nat) (t tv : Nat → Nat)
    (K n mass : Nat)
    (time : ∀ i, i<K → t i ≤ n)
    (init : sum K (fun i => p i 0) ≤ mass)
    (cost : ∀ j, j<n → sum K (fun i => gain (p i) j) ≤ tv j) :
    sum K (fun i => p i (t i)) ≤ mass + sum n tv := by
  apply Nat.le_trans (sum_le K _ _
    (fun i h => telescope (p i) (t i) n (time i h)))
  rw [sum_add,sum_swap]
  exact Nat.add_le_add init (sum_le n _ _ cost)

theorem group_cost (p : Nat → Nat → Nat) (t tv : Nat → Nat)
    (K n mass w : Nat)
    (time : ∀ i, i<K → t i ≤ n)
    (init : sum K (fun i => p i 0) ≤ mass)
    (cost : ∀ j, j<n → sum K (fun i => gain (p i) j) ≤ tv j)
    (charge : ∀ i, i<K → w ≤ p i (t i)) :
    K*w ≤ mass + sum n tv := by
  rw [← sum_const]
  exact Nat.le_trans (sum_le K _ _ charge) (sweep p t tv K n mass time init cost)

/-- A clock starting at zero with no upward skips visits all nonnegative
    integer levels up to any of its values, in increasing first-hit order. -/
theorem visits (s : Nat → Int) (zero : s 0=0)
    (step : ∀ j, s (j+1) ≤ s j + 1)
    (n k : Nat) (high : (k:Int) ≤ s n) :
    ∃ j, j ≤ n ∧ s j = (k:Int) ∧ ∀ i, i<j → s i < (k:Int) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : ∃ i, i<n ∧ (k:Int) ≤ s i
    · obtain ⟨i,hi,u⟩ := h
      obtain ⟨j,hj,eq,small⟩ := ih i hi u
      exact ⟨j,by omega,eq,small⟩
    · have small (i : Nat) (hi : i<n) : s i<(k:Int) :=
        Int.lt_of_not_ge (fun h' => h ⟨i,hi,h'⟩)
      refine ⟨n,Nat.le_refl _,?_,small⟩
      cases n with
      | zero => omega
      | succ n =>
        have a := small n (by omega)
        have b := step n
        omega

theorem increasing (s : Nat → Int) (i j : Nat) (a : s i < s j)
    (first : ∀ k, k<i → s k < s i) : i<j := by
  by_cases eq : i=j
  · subst j; omega
  by_cases h : j<i
  · have b := first j h
    omega
  omega

end Pointwise63.Tangent

#print axioms Pointwise63.Tangent.visits
#print axioms Pointwise63.Tangent.increasing
#print axioms Pointwise63.Tangent.sweep
#print axioms Pointwise63.Tangent.group_cost
