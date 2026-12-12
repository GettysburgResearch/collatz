import Translate
import Mathlib.Basic.Real.Basic

/-!
Integer transport under different launch dates, and selection of
a launch with one of two specified terminal suffix lengths.
See ONE_DATE.md and OCTAVE.md. The limit arguments are separate.
-/
namespace Collatz.OneDate
open Boreal

def First (x b l : ℕ) : Prop :=
  T^[l] x = b ∧ ∀ u < l, T^[u] x ≠ b

/-- A prescribed low word fixes its count on the entire cylinder. -/
theorem lift_count (n x z : ℕ) :
    q (2^n*z+x) n = q x n := by
  induction n generalizing x z with
  | zero => simp [q]
  | succ n ih =>
    have hs : T (2^(n+1)*z+x) = 2^n*(3^(x%2)*z)+T x := by
      rw [pow_succ, show 2^n*2*z = 2*(2^n*z) by ring]
      rcases Nat.mod_two_eq_zero_or_one x with h|h
      · rw [h,pow_zero,one_mul]; unfold T; split <;> omega
      · rw [h,pow_one, show 2^n*(3*z)=3*(2^n*z) by ring]
        unfold T; split <;> split <;> omega
    have hm : (2^(n+1)*z+x)%2 = x%2 := by
      rw [pow_succ, show 2^n*2*z = 2*(2^n*z) by ring]
      omega
    rw [q,hs,ih,hm,q]

/-- A lift shared between arms that have run for different durations. -/
theorem shared (x y a b u v w : ℕ) :
    (T^[u] (2^u*(3^a*w)+x) = T^[v] (2^v*(3^b*w)+y) ∧
      a + q (2^u*(3^a*w)+x) u = b + q (2^v*(3^b*w)+y) v) ↔
    (T^[u] x = T^[v] y ∧ a + q x u = b + q y v) := by
  rw [lift, lift, lift_count, lift_count, ← mul_assoc, ← mul_assoc,
      ← pow_add, ← pow_add, add_comm (q x u), add_comm (q y v)]
  constructor
  · rintro ⟨h,e⟩
    rw [e] at h
    exact ⟨Nat.add_left_cancel h,e⟩
  · rintro ⟨h,e⟩
    exact ⟨by rw [e,h],e⟩

/-- If a late-launched arm is aligned at h, it reaches the same
first target j ticks sooner, with exactly k fewer odd departures. -/
theorem move (x y b l h j k : ℕ)
    (hx : First x b l) (hj : j ≤ h) (hl : h ≤ l)
    (hy : ∀ n < h-j, T^[n] y ≠ b)
    (he : T^[h-j] y = T^[h] x)
    (hg : k + q y (h-j) = q x h) :
    First y b (l-j) ∧ k + q y (l-j) = q x l := by
  have next (w : ℕ) : T^[h-j+w] y = T^[h+w] x := by
    rw [Nat.add_comm (h-j), Nat.add_comm h w, Function.iterate_add_apply,
      Function.iterate_add_apply, he]
  have eq : h-j+(l-h) = l-j := by omega
  have eq' : h+(l-h) = l := by omega
  refine ⟨⟨?_,?_⟩,?_⟩
  · rw [←eq, next, eq', hx.1]
  · intro u hu
    by_cases hsmall : u < h-j
    · exact hy u hsmall
    have hc : h-j+(u-(h-j))=u := by omega
    rw [← hc, next]
    exact hx.2 _ (by omega)
  · have a := q_add x h (l-h)
    have c := q_add y (h-j) (l-h)
    rw [eq'] at a
    rw [eq,he] at c
    omega

/-- Arithmetic of the rotation into the original octave. -/
theorem gap (γ v : ℝ) (j : ℕ → ℕ) (hg : 1 < γ ∧ γ < 2)
    (hv : 0 ≤ v ∧ v < 1)
    (hf : ∀ k : ℕ, (j k : ℝ) ≤ v + γ*k ∧ v + γ*k < (j k : ℝ) + 1) :
    j 0 = 0 ∧ ∀ k, j k + 1 ≤ j (k+1) ∧ j (k+1) ≤ j k + 2 := by
  constructor
  · have a := (hf 0).1
    simp only [Nat.cast_zero, mul_zero, add_zero] at a
    have h : (j 0 : ℝ) < (1:ℕ) := by push_cast; linarith
    have e : j 0 < 1 := by exact_mod_cast h
    omega
  · intro k
    have a := hf k
    have b := hf (k+1)
    rw [Nat.cast_succ, mul_add, mul_one] at b
    have e : (j k : ℝ) < (j (k+1) : ℝ) := by linarith
    have f : (j (k+1) : ℝ) < ((j k + 3 : ℕ) : ℝ) := by push_cast; linarith
    have u : j k < j (k+1) := by exact_mod_cast e
    have w : j (k+1) < j k + 3 := by exact_mod_cast f
    omega

/-- No pair of consecutive candidate dates is skipped. -/
theorem select (j : ℕ → ℕ) (h0 : j 0 = 0)
    (step : ∀ k, j k + 1 ≤ j (k+1) ∧ j (k+1) ≤ j k + 2)
    (d K : ℕ) (h : d ≤ K) :
    ∃ k ≤ K, j k = d ∨ j k = d+1 := by
  have aux : ∀ n, n ≤ j n := by
    intro n
    induction n with
    | zero => omega
    | succ n ih => have := step n; omega
  suffices H : ∀ n, d ≤ j n → ∃ k ≤ n, j k = d ∨ j k = d+1 from
    H K (h.trans (aux K))
  intro n
  induction n with
  | zero => intro hd; exact ⟨0,le_rfl,Or.inl (by omega)⟩
  | succ n ih =>
    intro hd
    by_cases hn : d ≤ j n
    · obtain ⟨k,hk,hk'⟩ := ih hn
      exact ⟨k,by omega,hk'⟩
    · have := step n
      exact ⟨n+1,le_rfl,by omega⟩

/-- The exact observed output and grade after appending a suffix. -/
theorem suffix (x y b l j k t i : ℕ)
    (hy : First y b (l-j)) (hq : k + q y (l-j) = q x l)
    (h : t = l-j+i) :
    T^[t] y = T^[i] b ∧ k + q y t = q x l + q b i := by
  rw [h, q_add, hy.1, ← Nat.add_assoc, hq]
  exact ⟨by rw [Nat.add_comm, Function.iterate_add_apply, hy.1],rfl⟩

/-- The rounding error in the multiplicative correction at that date.
The ratio of observed to predicted products is 3^k*x/(2^j*y). -/
theorem ratio (x y b l j k t i : ℕ) (hj : j ≤ l)
    (h : t = l-j+i) (he : T^[t] y = T^[i] b)
    (hq : k + q y t = q x l + q b i)
    (hy : y = 3^k*x/2^j) :
    2^t * T^[t] y * (3^(q x l + q b i)*x) * (2^j*y) =
      2^(l+i) * T^[i] b * (3^(q y t)*y) * (3^k*x) ∧
    2^j*y ≤ 3^k*x ∧ 3^k*x < 2^j*(y+1) := by
  have hd : t+j = l+i := by omega
  constructor
  · rw [he, ← hq, ← hd, pow_add, pow_add]
    ring
  · rw [hy]
    exact ⟨Nat.mul_div_le _ _, Nat.lt_mul_div_succ _ (by positivity)⟩

#print axioms lift_count
#print axioms shared
#print axioms move
#print axioms gap
#print axioms select
#print axioms suffix
#print axioms ratio
end Collatz.OneDate
