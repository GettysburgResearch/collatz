import Gaps

/-!
Two-stage grouping in LINEAR. The remaining binary period is
preserved after freezing the starting trit within a group.
-/
namespace Erasure.Linear

def oddCount : ℕ → ℕ → ℕ
  | 0, _ => 0
  | k+1, r => r%2 + oddCount k (T r)

theorem one (r t : ℕ) :
    T (r+2*t) = T r + 3^(r%2)*t := by
  unfold T
  rcases Nat.mod_two_eq_zero_or_one r with h|h
  · rw [h, show (r+2*t)%2 = 0 by omega]
    simp
    omega
  · rw [h, show (r+2*t)%2 = 1 by omega]
    simp
    omega

theorem block (k r u : ℕ) :
    oddCount k (r+2^k*u) = oddCount k r ∧
    steps T k (r+2^k*u) = steps T k r + 3^(oddCount k r)*u := by
  induction k generalizing r u with
  | zero => simp [steps,oddCount]
  | succ k ih =>
    have er : (r+2^(k+1)*u)%2 = r%2 := by
      rw [pow_succ',mul_assoc]; omega
    have et : T (r+2^(k+1)*u) = T r + 2^k*(3^(r%2)*u) := by
      rw [pow_succ',mul_assoc, one]; ring
    have h := ih (T r) (3^(r%2)*u)
    rw [oddCount,oddCount,steps,steps,er,et,h.1,h.2,pow_add]
    constructor
    · rfl
    · ring

theorem shifted (k r u v : ℕ) :
    oddCount k (r+2^k*u+2^k*v) = oddCount k r ∧
    steps T k (r+2^k*u+2^k*v) =
      steps T k (r+2^k*u) + 3^(oddCount k r)*v := by
  rw [add_assoc,← mul_add,(block k r (u+v)).1,(block k r (u+v)).2,
    (block k r u).2,mul_add,add_assoc]
  exact ⟨rfl,rfl⟩

theorem period (k r u i : ℕ) :
    (r+2^k*(u+3*i))%3 = (r+2^k*u)%3 ∧
    steps T k (r+2^k*(u+3*i)) =
      steps T k (r+2^k*u) + 3^(oddCount k r + 1)*i := by
  constructor
  · rw [mul_add,←mul_assoc, mul_comm (2^k) 3, mul_assoc]
    omega
  · rw [(block k r (u+3*i)).2,(block k r u).2,pow_succ]
    ring

/-- One full batch of 2^b block quotients in a fixed class mod 3
gives all distinct counted outputs modulo the remaining binary period. -/
theorem fresh (k b r u : ℕ) {i j : ℕ} (hi : i < 2^b) (hj : j < 2^b)
    (h : steps T k (r+2^k*(u+3*i)) ≡
         steps T k (r+2^k*(u+3*j)) [MOD 2^b]) : i = j := by
  rw [(period k r u i).2,(period k r u j).2] at h
  have cp : Nat.Coprime (2^b) (3^(oddCount k r + 1)) :=
    Nat.Coprime.pow_right _ (Nat.Coprime.pow_left _ (by decide))
  exact (Nat.ModEq.cancel_left_of_coprime cp
    (Nat.ModEq.add_left_cancel (Nat.ModEq.refl _) h)).eq_of_lt_of_lt hi hj

/-- Agreement is preserved by any common change of the high digits. -/
theorem common {k r s : ℕ} (hc : oddCount k r = oddCount k s)
    (he : steps T k r = steps T k s) (u : ℕ) :
    oddCount k (r+2^k*u) = oddCount k (s+2^k*u) ∧
    steps T k (r+2^k*u) = steps T k (s+2^k*u) := by
  rw [(block k r u).1,(block k s u).1,(block k r u).2,(block k s u).2,hc,he]
  exact ⟨rfl,rfl⟩

#print axioms shifted
#print axioms common
#print axioms fresh
end Erasure.Linear
