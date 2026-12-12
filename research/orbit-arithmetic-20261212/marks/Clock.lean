import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
A deterministic part of the moving marks argument.
A is the total number of halvings on the odd clock. A short-window
hypothesis about the dates in d is the only spacing assumption.
No Diophantine estimate is declared in this file.
-/
namespace OrbitMarks

theorem heightStep {x y a : ℕ} (hx : 0 < x) (hy : 0 < y)
    (edge : 2 ^ a * y = 3 * x + 1) :
    a + y.log2 ≤ x.log2 + 2 := by
  apply Nat.lt_succ_iff.mp
  apply (Nat.pow_lt_pow_iff_right (a := 2) (by decide)).mp
  calc
    2 ^ (a + y.log2) = 2 ^ a * 2 ^ y.log2 := Nat.pow_add _ _ _
    _ ≤ 2 ^ a * y := Nat.mul_le_mul_left _ (Nat.log2_self_le (by omega))
    _ ≤ 4 * x := by omega
    _ < 4 * 2 ^ (x.log2 + 1) := Nat.mul_lt_mul_of_pos_left Nat.lt_log2_self (by decide)
    _ = 2 ^ (x.log2 + 2 + 1) := by
      rw [show x.log2 + 2 + 1 = 2 + (x.log2 + 1) by omega, Nat.pow_add 2 2 (x.log2 + 1)]

theorem clockHeight (x a A : ℕ → ℕ) (N : ℕ) (start : A 0 = 0)
    (pos : ∀ i ≤ N, 0 < x i)
    (edge : ∀ i < N, 2 ^ a i * x (i+1) = 3 * x i + 1)
    (clock : ∀ i < N, A (i+1) = A i + a i) :
    ∀ i ≤ N, A i + (x i).log2 ≤ (x 0).log2 + 2 * i := by
  intro i
  induction i with
  | zero => simp [start]
  | succ i ih =>
    intro hi
    have h := heightStep (pos i (by omega)) (pos (i+1) hi) (edge i hi)
    have := ih (by omega)
    rw [clock i hi]
    omega

theorem sumBound (n : ℕ) (f g : ℕ → ℕ) (c : ℕ)
    (h : ∀ i < n, f i + g i ≤ g (i+1) + c) :
    (∑ i ∈ Finset.range n, f i) + g 0 ≤ g n + n * c := by
  induction n with
  | zero => simp
  | succ n ih =>
    have h₁ := ih (fun i hi => h i (by omega))
    have h₂ := h n (by omega)
    rw [Finset.sum_range_succ, Nat.succ_mul]
    omega

def window (B : ℕ → ℕ) (m i : ℕ) := ∑ j ∈ Finset.range m, B (i+j)

theorem slide (B : ℕ → ℕ) (m i : ℕ) :
    window B m i + B (i + m) = B i + window B m (i+1) := by
  have h := Finset.sum_range_add (fun j => B (i+j)) 1 m
  rw [Nat.add_comm 1 m, Finset.sum_range_succ] at h
  simpa [window, ← Nat.add_assoc] using h

theorem windowBound (B : ℕ → ℕ) (m i U : ℕ) (h : ∀ j, B j ≤ U) :
    window B m i ≤ m * U := by
  unfold window
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Finset.sum_range_succ, Nat.succ_mul]
    exact Nat.add_le_add ih (h _)

/-- d lists any n selected dates through N inclusive. The local estimate
states that m further selected dates require clock cost at least
(height - C) / K, with the convention that low heights cost nothing. -/
theorem totalHeight (x a A d : ℕ → ℕ) (n N m C K : ℕ)
    (start : A 0 = 0)
    (pos : ∀ i ≤ N, 0 < x i)
    (edge : ∀ i < N, 2 ^ a i * x (i+1) = 3 * x i + 1)
    (clock : ∀ i < N, A (i+1) = A i + a i)
    (dates : ∀ i < n, d i ≤ N)
    (localCost : ∀ i, i + m < n →
        (x (d i)).log2 + K * A (d i) ≤ K * A (d (i+m)) + C) :
    (∑ i ∈ Finset.range n, (x (d i)).log2)
      ≤ m * ((K + 1) * ((x 0).log2 + 2*N)) + n*C := by
  let U := (K+1) * ((x 0).log2 + 2*N)
  let B : ℕ → ℕ := fun i => if i < n then K * A (d i) else U
  have hb (i : ℕ) (hi : i < n) : (x (d i)).log2 + K * A (d i) ≤ U := by
    have hv := clockHeight x a A N start pos edge clock (d i) (dates i hi)
    have hd := dates i hi
    have hk := Nat.mul_le_mul_left K (show A (d i) ≤ (x 0).log2 + 2*N by omega)
    unfold U
    rw [Nat.succ_mul]
    omega
  have hu (i : ℕ) : B i ≤ U := by
    unfold B
    split
    · rename_i hi
      have := hb i hi
      omega
    · exact le_rfl
  have h := sumBound n (fun i => (x (d i)).log2) (window B m) C (by
    intro i hi
    have ht : (x (d i)).log2 + B i ≤ B (i + m) + C := by
      unfold B
      rw [ite_eq_left hi]
      split
      · rename_i hm
        exact localCost i hm
      · have := hb i hi
        omega
    have hs := slide B m i
    omega)
  have := windowBound B m n U hu
  change _ ≤ m * U + n*C
  omega

#print axioms totalHeight
end OrbitMarks
