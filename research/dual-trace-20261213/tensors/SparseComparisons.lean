import Std

/-! Finite kernels in SPARSE_COMPARISONS.md. The reciprocal weights
can be taken with a single common denominator. -/

namespace SparseComparisons

/-- Maximum positive excess over all available prefixes, with a
per-date budget. -/
def excess (b : Nat) : List Nat → Nat
  | [] => 0
  | w :: ws => w + excess b ws - b

def badCount (b : Nat) : List Nat → Nat
  | [] => 0
  | w :: ws => (if excess b (w::ws) = 0 then 0 else 1) + badCount b ws

theorem detects (b : Nat) (xs : List Nat) (n : Nat)
    (h : b*n < (xs.take n).sum) : 0 < excess b xs := by
  suffices ∀ ws : List Nat, ∀ i, (ws.take i).sum ≤ b*i + excess b ws by
    have hb := this xs n
    omega
  intro ws
  induction ws with
  | nil => intro i; simp
  | cons w ws ih =>
    intro i
    cases i with
    | zero => simp
    | succ i =>
      have ht := ih i
      simp only [List.take_succ_cons, List.sum_cons, Nat.mul_succ, excess]
      omega

/-- One-sided maximal estimate, including the leftover excess. -/
theorem maximal (b : Nat) (xs : List Nat) :
    b*badCount b xs + excess b xs ≤ xs.sum := by
  induction xs with
  | nil => simp [excess, badCount]
  | cons x xs ih =>
    rw [badCount, List.sum_cons, Nat.mul_add]
    split <;> simp only [Nat.mul_zero, Nat.mul_one, excess] at * <;> omega

/-- Sum of all prefix costs with a moving start and prefix length h,
permitting truncated prefixes at the right. -/
def sliding : Nat → List Nat → Nat
  | 0, _ => 0
  | h+1, xs => xs.sum + sliding h xs.tail

theorem sliding_bound (xs : List Nat) (h : Nat) :
    sliding h xs ≤ h*xs.sum := by
  induction h generalizing xs with
  | zero => simp [sliding]
  | succ h ih =>
    have le : xs.tail.sum ≤ xs.sum := by cases xs <;> simp
    have hb := Nat.le_trans (ih xs.tail) (Nat.mul_le_mul_left h le)
    rw [sliding, Nat.succ_mul]
    omega

def squares : List Nat → Nat
  | [] => 0
  | r :: rs => r*r + squares rs

theorem runs (rs : List Nat) (k : Nat) :
    2*k*rs.sum ≤ squares rs + k*k*rs.length := by
  induction rs with
  | nil => simp [squares]
  | cons r rs ih =>
    have t : 2*k*r ≤ r*r + k*k := by
      rcases Nat.le_total k r with h|h
      · obtain ⟨d,e⟩ := Nat.exists_eq_add_of_le h
        rw [e]
        have : 2*k*(k+d)+d*d = (k+d)*(k+d)+k*k := by grind
        omega
      · obtain ⟨d,e⟩ := Nat.exists_eq_add_of_le h
        rw [e]
        have : 2*(r+d)*r+d*d = r*r+(r+d)*(r+d) := by grind
        omega
    rw [List.sum_cons, Nat.mul_add, squares, List.length_cons, Nat.mul_succ]
    omega

/-- A finite version of the passage from a mean common-length bound
to many mismatches. rs records the lengths of the matching runs. -/
theorem hamming (rs : List Nat) (m n k : Nat) (kp : 0 < k)
    (parts : rs.sum + m = n) (count : rs.length ≤ m+1)
    (bound : squares rs ≤ k*n) :
    n ≤ (k+2)*(m+1) := by
  have h := runs rs k
  have c := Nat.mul_le_mul_left (k*k) count
  have e : 2*k*rs.sum + 2*(k*m) = 2*(k*n) := by rw [← parts]; grind
  apply Nat.le_of_mul_le_mul_left _ kp
  rw [show k*((k+2)*(m+1)) = k*k*(m+1) + 2*(k*m) + 2*k by grind]
  omega

#print axioms detects
#print axioms maximal
#print axioms sliding_bound
#print axioms hamming

end SparseComparisons
