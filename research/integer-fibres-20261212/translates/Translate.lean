import Mathlib.Logic.Function.Iterate
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
Exact spacing of powers of three added above a common binary suffix.
All statements refer to positive ordinary integers under the shortcut map.
-/
namespace Boreal

def T (x : ℕ) := if x % 2 = 0 then x/2 else (3*x+1)/2

def q (x : ℕ) : ℕ → ℕ
  | 0 => 0
  | t+1 => q (T x) t + x%2

lemma pos {x : ℕ} (hx : 0 < x) : 0 < T x := by unfold T; split <;> omega

lemma many_pos (k : ℕ) {x : ℕ} (hx : 0 < x) : 0 < T^[k] x := by
  induction k generalizing x with
  | zero => exact hx
  | succ k ih => rw [Function.iterate_succ_apply]; exact ih (pos hx)

lemma lift (k z x : ℕ) :
    T^[k] (2^k*z+x) = 3^(q x k)*z+T^[k] x := by
  induction k generalizing x z with
  | zero => simp [q]
  | succ k ih =>
    have step : T (2^(k+1)*z+x) = 2^k*(3^(x%2)*z)+T x := by
      rw [pow_succ, show 2^k*2*z = 2*(2^k*z) by ring]
      rcases Nat.mod_two_eq_zero_or_one x with h|h
      · rw [h,pow_zero,one_mul]; unfold T; split <;> omega
      · rw [h,pow_one, show 2^k*(3*z)=3*(2^k*z) by ring]
        unfold T; split <;> split <;> omega
    rw [Function.iterate_succ_apply, step, ih, q, pow_add, mul_assoc,
      Function.iterate_succ_apply]

lemma q_add (x k l : ℕ) : q x (k+l) = q x k + q (T^[k] x) l := by
  induction k generalizing x with
  | zero => simp [q]
  | succ k ih =>
    rw [Nat.succ_add, q, q, ih, Function.iterate_succ_apply]
    omega

lemma bound (x k : ℕ) :
    2^k * T^[k] x ≤ 3^(q x k)*(x + (2^k - 1)) := by
  induction k generalizing x with
  | zero => simp [q]
  | succ k ih =>
    have h := Nat.mul_le_mul_left 2 (ih (T x))
    have h1 : 2*T x ≤ 3^(x%2)*(x+1) := by
      rcases Nat.mod_two_eq_zero_or_one x with hp|hp <;>
        rw [hp] <;> simp only [pow_zero,one_mul,pow_one] <;> unfold T <;> split <;> omega
    rw [Function.iterate_succ_apply, pow_succ, q, pow_add, mul_assoc]
    rw [← mul_assoc, mul_comm 2, mul_assoc] at h
    refine h.trans ?_
    rw [mul_left_comm, mul_assoc _ (_^_) _]
    apply Nat.mul_le_mul_left
    have h2 : 0 < 2^k := by positivity
    have h3 : 0 < 3^(x%2) := by positivity
    have h4 : x + (2^k*2-1) = x+1+2*(2^k-1) := by omega
    rw [h4, mul_add (3^(x%2))]
    have h5 := Nat.mul_le_mul_right (2*(2^k-1)) h3
    omega

lemma small {x k : ℕ} (hx : x ≤ 2^k) : T^[k] x < 2*3^(q x k) := by
  apply Nat.lt_of_mul_lt_mul_left (a:=2^k)
  refine (bound x k).trans_lt ?_
  rw [show 2^k*(2*3^(q x k))=3^(q x k)*(2*2^k) by ring]
  exact Nat.mul_lt_mul_of_pos_left (by have : 0<2^k := pow_pos (by decide) _; omega) (by positivity)

lemma envelope {x : ℕ} (hx : 0 < x) (k : ℕ) : 2^k * T^[k] x ≤ 4^(q x k)*x := by
  induction k generalizing x with
  | zero => simp [q]
  | succ k ih =>
    have h := Nat.mul_le_mul_left 2 (ih (pos hx))
    rw [← mul_assoc, mul_comm 2, mul_assoc] at h
    rw [Function.iterate_succ_apply, pow_succ, q, pow_add, mul_assoc]
    refine h.trans ?_
    rw [mul_left_comm, mul_assoc _ (_^_) _]
    apply Nat.mul_le_mul_left
    rcases Nat.mod_two_eq_zero_or_one x with hp|hp <;> rw [hp] <;>
      simp only [pow_zero,one_mul,pow_one] <;> unfold T <;> split <;> omega

lemma stay (k : ℕ) {x : ℕ} (hx : x ≤ 2) : T^[k] x ≤ 2 := by
  induction k generalizing x with
  | zero => exact hx
  | succ k ih => rw [Function.iterate_succ_apply]; apply ih; unfold T; split <;> omega

lemma strict {x k : ℕ} (hx : 0 < x) (hh : 2 < T^[k] x) (ho : 0 < q x k) :
    2^k * T^[k] x < 4^(q x k)*x := by
  induction k generalizing x with
  | zero => simp [q] at ho
  | succ k ih =>
    have hbig : 2 < x := by
      by_contra! h
      exact (Nat.not_le_of_gt hh) (stay _ h)
    rw [Function.iterate_succ_apply] at hh
    rw [q] at ho
    rw [Function.iterate_succ_apply, pow_succ, q, pow_add, mul_assoc]
    rcases Nat.mod_two_eq_zero_or_one x with hp|hp
    · rw [hp] at ho
      have h := Nat.mul_lt_mul_of_pos_left (ih (pos hx) hh (by omega)) (by decide : 0 < 2)
      rw [← mul_assoc, mul_comm 2, mul_assoc, mul_left_comm 2] at h
      rw [hp,pow_zero,mul_one]
      have he : 2*T x=x := by unfold T; split <;> omega
      rwa [he] at h
    · have h := Nat.mul_le_mul_left 2 (envelope (pos hx) k)
      rw [← mul_assoc, mul_comm 2, mul_assoc] at h
      refine h.trans_lt ?_
      rw [mul_left_comm,hp,pow_one,mul_assoc]
      exact Nat.mul_lt_mul_of_pos_left (by unfold T; split <;> omega) (by positivity)

lemma lap {x : ℕ} (hx : 0 < x) (hs : x ≤ 2) (d : ℕ) :
    T^[2*d] x = x ∧ q x (2*d) = d := by
  induction d with
  | zero => simp [q]
  | succ d ih =>
    rw [Nat.mul_succ,q_add,Function.iterate_add_apply,ih.1,ih.2]
    have a : T^[2] x=x ∧ q x 2=1 := by
      rcases show x=1 ∨ x=2 by omega with rfl|rfl <;> decide
    exact ⟨by rw [a.1,ih.1],by rw [a.2]⟩

lemma less {a b : ℕ} (hab : a < b) : 3 * 3^a ≤ 3^b := by
  rw [mul_comm,←pow_succ]
  exact Nat.pow_le_pow_right (by decide) hab

/-- A cell has binary clock k, ternary exponent p, shared offset x
and high coefficient t. -/
def cell (x t k p : ℕ) := T^[k] (2^k*(3^p*t)+x)

lemma form (x t k p : ℕ) : cell x t k p = 3^(q x k + p)*t+T^[k] x := by
  unfold cell
  rw [lift,pow_add,mul_assoc]

/-- A larger total exponent orders the cells, even before an asymptotic
limit. Only the offset size at the lower cell matters. -/
theorem ordered {x t k l p r : ℕ} (hs : x ≤ 2^k) (ht : 0 < t)
    (he : q x k+p < q x l+r) :
    cell x t k p < cell x t l r := by
  have h1 : 3^(q x k) ≤ 3^(q x k + p)*t := by
    exact (Nat.pow_le_pow_right (by decide : 0 < 3) (Nat.le_add_right _ p)).trans
      (Nat.le_mul_of_pos_right _ ht)
  have h2 := Nat.mul_le_mul_right t (less he)
  rw [mul_assoc] at h2
  have h3 := small hs
  rw [form, form]
  omega

/-- At equal total exponent, the later cell on this line is strictly
smaller if the earlier unshifted orbit has not yet reached 1 or 2. -/
theorem reversed {x t k d p : ℕ} (hx : 0 < x) (hd : 0 < d) (hy : 2 < T^[k] x)
    (he : q x (k+2*d)+p = q x k+(d+p)) :
    cell x t (k+2*d) p < cell x t k (d+p) := by
  rw [form,form,he]
  apply Nat.add_lt_add_left
  rw [q_add] at he
  have hc : q (T^[k] x) (2*d) = d := by omega
  rw [Nat.add_comm k,Function.iterate_add_apply]
  by_cases h : 2 < T^[2*d] (T^[k] x)
  · have hh := strict (many_pos k hx) h (by omega)
    rw [hc,pow_mul,show (2:ℕ)^2=4 by decide] at hh
    exact Nat.lt_of_mul_lt_mul_left hh
  · omega

/-- Visit detection using any displacement d and any positive multiplier t. -/
theorem collision {x t k d p : ℕ} (hx : 0 < x) (hs : x ≤ 2^k) (ht : 0 < t)
    (hd : 0 < d) :
    cell x t (k+2*d) p = cell x t k (d+p) ↔ T^[k] x ≤ 2 := by
  constructor
  · intro h
    have hs' : x ≤ 2^(k+2*d) :=
      hs.trans (Nat.pow_le_pow_right (by decide) (Nat.le_add_right _ _))
    rcases lt_trichotomy (q x (k+2*d)+p) (q x k+(d+p)) with hlt|he|hgt
    · exact False.elim ((ordered hs' ht hlt).ne h)
    · by_contra! hy
      exact (reversed hx hd hy he).ne h
    · exact False.elim ((ordered hs ht hgt).ne h.symm)
  · intro hy
    have hh := lap (many_pos k hx) hy d
    rw [form,form,q_add,hh.2,add_assoc (q x k),Nat.add_comm k,Function.iterate_add_apply,hh.1]

/-- In the whole quadrant above the input bit length, every collision
recovers the two unshifted states and the total ternary exponent. -/
theorem decode {x t k l p r : ℕ} (hk : x ≤ 2^k) (hl : x ≤ 2^l) (ht : 0 < t) :
    cell x t k p = cell x t l r ↔
    q x k + p = q x l + r ∧ T^[k] x = T^[l] x := by
  constructor
  · intro h
    rcases lt_trichotomy (q x k+p) (q x l+r) with hlt|he|hgt
    · exact False.elim ((ordered hk ht hlt).ne h)
    · rw [form,form,he] at h
      exact ⟨he,Nat.add_left_cancel h⟩
    · exact False.elim ((ordered hl ht hgt).ne h.symm)
  · rintro ⟨he,hy⟩
    rw [form,form,he,hy]

def row (x t k m i : ℕ) := cell x t (k+2*i) (m-i)

/-- Every row is a list of distinct points followed by a constant tail.
The first repeated index identifies the first sampled visit to the pair. -/
theorem row_collision {x t k m i j : ℕ} (hx : 0 < x) (hs : x ≤ 2^k) (ht : 0 < t)
    (hij : i < j) (hjm : j ≤ m) :
    row x t k m i = row x t k m j ↔ T^[k+2*i] x ≤ 2 := by
  have hs' : x ≤ 2^(k+2*i) :=
    hs.trans (Nat.pow_le_pow_right (by decide) (Nat.le_add_right _ _))
  have h := collision (p:=m-j) hx hs' ht (show 0 < j-i by omega)
  rw [show k+2*i+2*(j-i)=k+2*j by omega, show j-i+(m-j)=m-i by omega] at h
  exact eq_comm.trans h

/-- The exact exceptional parameter in translating a change in the high
binary block is the actual visit time of the low offset. -/
theorem translate {x t k d p : ℕ} (hx : 0 < x) (hs : x ≤ 2^k) (ht : 0 < t)
    (hd : 0 < d) (f : ℕ → Bool) (hf : ∀ u, 0 < u → f (T u) = f u)
    (hy : T^[k] x ≤ 2) :
    f (2^(k+2*d)*(3^p*t)+x) = f (2^k*(3^(d+p)*t)+x) := by
  have keep (n u : ℕ) (hu : 0 < u) : f (T^[n] u) = f u := by
    induction n generalizing u with
    | zero => rfl
    | succ n ih => rw [Function.iterate_succ_apply,ih _ (pos hu),hf _ hu]
  have h := congrArg f ((collision (p:=p) hx hs ht hd).mpr hy)
  unfold cell at h
  rwa [keep _ _ (by positivity), keep _ _ (by positivity)] at h

end Boreal
#print axioms Boreal.decode
#print axioms Boreal.row_collision
#print axioms Boreal.translate
