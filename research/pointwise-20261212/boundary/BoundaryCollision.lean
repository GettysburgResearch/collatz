import Mathlib.Logic.Function.Iterate
import Mathlib.Tactic.Ring

/-!
The finite symbolic obstruction for a persistent boundary.
The entropy argument and the external normality and fusion results are separate.
-/
namespace BoundaryCollision

def T (x : ℕ) := if x % 2 = 0 then x/2 else (3*x+1)/2

def invariant (f : ℕ → Bool) := ∀ x, 0 < x → f (T x) = f x

lemma positive {x : ℕ} (h : 0 < x) : 0 < T x := by
  unfold T
  split <;> omega

lemma keep {f : ℕ → Bool} (hf : invariant f) (t x : ℕ) (hx : 0 < x) :
    f (T^[t] x) = f x := by
  induction t generalizing x with
  | zero => rfl
  | succ t ih =>
      rw [Function.iterate_succ_apply, ih _ (positive hx), hf _ hx]

def count (x : ℕ) : ℕ → ℕ
  | 0 => 0
  | t+1 => count (T x) t + x%2

lemma one (t z b : ℕ) :
    T (2^(t+1)*z+b) = 2^t*(3^(b%2)*z)+T b := by
  rw [pow_succ]
  have h : 2^t*2*z = 2*(2^t*z) := by ring
  rw [h]
  unfold T
  rcases Nat.mod_two_eq_zero_or_one b with hb|hb
  · rw [ite_eq_left hb, ite_eq_left (by omega : (2*(2^t*z)+b)%2 = 0), hb]
    simp only [pow_zero, one_mul]
    omega
  · rw [ite_eq_right (by omega : b%2 ≠ 0),ite_eq_right (by omega : (2*(2^t*z)+b)%2 ≠ 0), hb]
    rw [pow_one,show 2^t*(3*z)=3*(2^t*z) by ring]
    omega

lemma affine (t z b : ℕ) :
    T^[t] (2^t*z+b) = 3^(count b t)*z+T^[t] b := by
  induction t generalizing z b with
  | zero => simp [count]
  | succ t ih =>
      rw [Function.iterate_succ_apply, one, ih, count, pow_add, Nat.mul_assoc,
        Function.iterate_succ_apply]

def path (w : ℕ → Bool) (x : ℕ) : ℕ → ℕ
  | 0 => x
  | t+1 => 2*path w x t + (w t).toNat

def tail (w : ℕ → Bool) (k : ℕ) : ℕ → Bool := fun i ↦ w (k+i)

lemma cut (w : ℕ → Bool) (k i x : ℕ) :
    path w x (k+i) = 2^i*path w x k + path (tail w k) 0 i := by
  induction i with
  | zero => simp [path]
  | succ i ih =>
      rw [Nat.add_succ,path,ih,path,pow_succ]
      unfold tail
      ring

lemma path_pos (w : ℕ → Bool) (i : ℕ) {x : ℕ} (hx : 0 < x) :
    0 < path w x i := by
  induction i with
  | zero => exact hx
  | succ i ih => rw [path]; omega

def low (w : ℕ → Bool) (i : ℕ) := 3*path w 0 i + 2

def grade (w : ℕ → Bool) (i : ℕ) := count (low w i) i + 1

def offset (w : ℕ → Bool) (i : ℕ) := T^[i] (low w i)

/-- The endpoints are affine in the unknown integer above the cut.
Only the preceding digits of the word enter the grade and offset. -/
theorem endpoint (w : ℕ → Bool) (k i x : ℕ) :
    T^[i] (3*path w x (k+i)+2) =
      3^grade (tail w k) i * path w x k + offset (tail w k) i := by
  rw [cut]
  have h : 3*(2^i*path w x k + path (tail w k) 0 i)+2 =
      2^i*(3*path w x k)+low (tail w k) i := by
    unfold low
    ring
  rw [h,affine]
  unfold grade offset
  rw [pow_succ,Nat.mul_assoc]

/-- A true digit tells us that the inserted midpoint has the left color. -/
def follows (f : ℕ → Bool) (w : ℕ → Bool) (x : ℕ) :=
  ∀ i, f (3*path w x i+2) = w i

theorem brackets {f : ℕ → Bool} {w : ℕ → Bool} {x : ℕ}
    (hf : invariant f) (hx : 0 < x) (hl : f x = true) (hr : f (x+1) = false)
    (rule : follows f w x) (i : ℕ) :
    f (path w x i) = true ∧ f (path w x i+1) = false := by
  induction i with
  | zero => exact ⟨hl,hr⟩
  | succ i ih =>
      let z := path w x i
      have hz : 0 < z := path_pos w i hx
      have hE (n : ℕ) (hn : 0 < n) : f (2*n) = f n := by
        have h := hf (2*n) (by omega)
        rw [show T (2*n) = n by unfold T; split <;> omega] at h
        exact h.symm
      have hO : f (2*z+1) = w i := by
        have h := hf (2*z+1) (by omega)
        rw [show T (2*z+1) = 3*z+2 by unfold T; split <;> omega] at h
        exact h.symm.trans (rule i)
      rw [path]
      cases he : w i with
      | false =>
          simp only [Bool.toNat_false, Nat.add_zero]
          exact ⟨(hE _ hz).trans ih.1,hO.trans he⟩
      | true =>
          simp only [Bool.toNat_true]
          constructor
          · exact hO.trans he
          · rw [show 2*path w x i+1+1=2*(z+1) by unfold z; omega, hE _ (by omega)]
            exact ih.2

/-- Equality of the two finite labels after a common cut forces equal symbols. -/
theorem no_conflict {f : ℕ → Bool} {w : ℕ → Bool} {x : ℕ}
    (hf : invariant f) (rule : follows f w x) (k i j : ℕ)
    (hg : grade (tail w k) i = grade (tail w k) j)
    (hb : offset (tail w k) i = offset (tail w k) j) :
    w (k+i) = w (k+j) := by
  rw [← rule (k+i), ← rule (k+j), ← keep hf i _ (by omega : 0 < 3*path w x (k+i)+2),
      ← keep hf j _ (by omega : 0 < 3*path w x (k+j)+2),
      endpoint,endpoint,hg,hb]

end BoundaryCollision

#print axioms BoundaryCollision.brackets
#print axioms BoundaryCollision.no_conflict
