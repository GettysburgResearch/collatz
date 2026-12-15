import Witness

/-!
Exact arithmetic used by NORMAL.md. The statistical estimates, the construction
of the free congruence classes, and the asymptotic rank obstruction are separate
written arguments.
-/
namespace Collatz.Gaps.Shadow

theorem rise (n d : Nat) (hd : 0 < d) :
    iter (2^n*d-1) n = 3^n*d-1 := by
  induction n generalizing d with
  | zero => simp [iter]
  | succ n ih =>
    have hn := Nat.mul_pos (Nat.pow_pos (by decide : 0 < 2) (n := n)) hd
    have e : T (2^(n+1)*d-1) = 2^n*(3*d)-1 := by
      rw [Nat.pow_succ, Nat.mul_right_comm (2^n) 2 d, Nat.mul_left_comm (2^n) 3 d]
      unfold T
      split <;> omega
    rw [iter,e, ih (3*d) (by omega), Nat.pow_succ, Nat.mul_assoc]

theorem shadow {s t k d : Nat} (hd : 0 < d) (hk : 0 < k)
    (h : 2^(t+1)*k = 3^s*d+1) :
    iter (2^s*d-1) (s+1+t) = 3^t*k-1 := by
  have e : T (3^s*d-1) = 2^t*k-1 := by
    have hn := Nat.mul_pos (Nat.pow_pos (by decide : 0 < 2) (n := t)) hk
    rw [Nat.pow_succ,Nat.mul_right_comm (2^t) 2 k] at h
    unfold T
    split <;> omega
  rw [iter_add, iter_add, rise _ _ hd, iter, iter,e,rise _ _ hk]

def count (x : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => (x%2) + count (T x) n

theorem count_le (x n : Nat) : count x n ≤ n := by
  induction n generalizing x with
  | zero => simp [count]
  | succ n ih =>
    rw [count]
    have := ih (T x)
    omega

private theorem step (x : Nat) :
    2*T x = 3^(x%2)*x+x%2 := by
  unfold T
  rcases (show x%2 = 0 ∨ x%2 = 1 by omega) with h|h <;> simp [h] <;> omega

theorem translate (x n r : Nat) :
    count (x+2^n*r) n = count x n ∧
    iter (x+2^n*r) n = iter x n + 3^(count x n)*r := by
  induction n generalizing x r with
  | zero => simp [count,iter]
  | succ n ih =>
    have h : (x+2^(n+1)*r)%2 = x%2 := by
      rw [Nat.pow_succ,Nat.mul_right_comm (2^n) 2 r]
      omega
    have e : T (x+2^(n+1)*r) = T x + 2^n*(3^(x%2)*r) := by
      apply Nat.mul_left_cancel (show 0 < 2 by decide)
      rw [step, h, Nat.mul_add 2 (T x), step, Nat.pow_succ]
      grind
    obtain ⟨hcount,himage⟩ := ih (T x) (3^(x%2)*r)
    rw [count, count, h, e, hcount, iter, iter, e, himage, Nat.pow_add]
    exact ⟨rfl, by ac_rfl⟩

theorem lower (x n : Nat) : 3^(count x n)*x ≤ 2^n*iter x n := by
  induction n generalizing x with
  | zero => simp [count,iter]
  | succ n ih =>
    have e : 3^(x%2)*x ≤ 2*T x := by rw [step]; omega
    rw [count, Nat.pow_add, iter,Nat.pow_succ]
    calc
      _ = 3^(count (T x) n)*(3^(x%2)*x) := by ac_rfl
      _ ≤ 3^(count (T x) n)*(2*T x) := Nat.mul_le_mul_left _ e
      _ = 2*(3^(count (T x) n)*T x) := by ac_rfl
      _ ≤ 2*(2^n*iter (T x) n) := Nat.mul_le_mul_left _ (ih (T x))
      _ = _ := by ac_rfl

/-- The integer D of the continuation, shifted by 3^n to avoid signs. -/
def mark (x n : Nat) := 2^n*iter x n + 3^n - 3^(count x n)*(x+1)

theorem mark_eq (x n : Nat) :
    2^n*iter x n + 3^n = mark x n + 3^(count x n)*(x+1) := by
  have h := lower x n
  have h' := Nat.pow_le_pow_right (by decide : 0 < 3) (count_le x n)
  rw [mark, Nat.mul_add, Nat.mul_one]
  omega

theorem mark_injective {x y n : Nat} (hq : count x n = count y n)
    (hd : mark x n = mark y n) : x % 2^n = y % 2^n := by
  suffices h : ∀ a b : Nat, count a n = count b n →
      mark a n = mark b n → b ≤ a → a%2^n = b%2^n by
    rcases Nat.le_total y x with hxy | hyx
    · exact h x y hq hd hxy
    · exact (h y x hq.symm hd.symm hyx).symm
  intro a b heq hm hle
  obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le hle
  have ea := mark_eq (b+j) n
  have eb := mark_eq b n
  rw [heq,hm,Nat.add_right_comm b j 1,Nat.mul_add] at ea
  have e : 2^n*iter (b+j) n - 2^n*iter b n = 3^(count b n)*j := by omega
  have hg : (2^n).Coprime (3^(count b n)) :=
    ((show Nat.Coprime 2 3 by decide).pow_left n).pow_right _
  have hdv : 2^n ∣ j := by
    apply hg.dvd_of_dvd_mul_left
    exact ⟨iter (b+j) n - iter b n, by rw [Nat.mul_sub,e]⟩
  obtain ⟨r,rfl⟩ := hdv
  simp

/-- Any rule allowed to choose a bounded positive number of steps from each
earlier state must land in the prescribed final interval. -/
theorem adaptive {x a b : Nat} (r : Nat → Nat) (hab : a ≤ b)
    (h : ∀ i < a, ∃ k, 0 < k ∧ k ≤ b-a ∧ r (iter (iter x i) k) ≤ r (iter x i)) :
    ∃ j, a ≤ j ∧ j ≤ b ∧ r (iter x j) ≤ r x := by
  have aux : ∀ d i : Nat, a ≤ i+d → i ≤ b →
      ∃ j, a ≤ j ∧ j ≤ b ∧ r (iter x j) ≤ r (iter x i) := by
    intro d
    induction d with
    | zero =>
      intro i h0 h1
      exact ⟨i,by omega,h1,Nat.le_refl _⟩
    | succ d ih =>
      intro i h0 h1
      by_cases hi : i < a
      · obtain ⟨k,hk,hbound,hr⟩ := h i hi
        obtain ⟨j,hj,hb,hj'⟩ := ih (i+k) (by omega) (by omega)
        rw [iter_add] at hj'
        exact ⟨j,hj,hb,Nat.le_trans hj' hr⟩
      exact ⟨i,by omega,h1,Nat.le_refl _⟩
  exact aux a 0 (by omega) (by omega)

end Collatz.Gaps.Shadow
