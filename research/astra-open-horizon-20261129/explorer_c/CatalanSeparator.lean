import Std

namespace CatalanSeparator

-- Integer certificates for the rational Chernoff choice a=7/4, s=77/108.
theorem catalan_generating_root :
    3*6*11*108 = 11^2*108 + 3*77*6^2 := by decide

theorem chernoff_decay : 6^4 * 108^7 < 11^4 * 77^7 := by decide

-- Equivalently log(3/2)/log(4/3) < 141/100.
set_option exponentiation.threshold 2000 in
theorem real_budget_comparison : 3^241 < 2^382 := by decide

def above (k : Nat) : List Nat → Nat
  | [] => 0
  | x :: xs => (if k < x then 1 else 0) + above k xs

theorem finite_cost_count (k : Nat) (xs : List Nat) :
    (k+1) * above k xs ≤ xs.sum := by
  induction xs with
  | nil => simp [above]
  | cons x xs ih =>
    simp only [above, List.sum_cons, Nat.mul_add]
    split <;> simp_all <;> omega

-- Forward shortcut word 110 acts by (9x+5)/8.
theorem negative_five :
    9 * (-5 : Int) + 5 = 8 * (-5) ∧ (-5 : Int) % 3 = 1 := by decide

#print axioms catalan_generating_root
#print axioms chernoff_decay
#print axioms real_budget_comparison
#print axioms finite_cost_count
#print axioms negative_five

end CatalanSeparator
