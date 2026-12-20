import Mathlib.Data.Finset.Card
import Mathlib.Data.Nat.Log
import Mathlib.Algebra.Order.Ring.Nat
import Mathlib.Logic.Function.Iterate

/-!
An elementary four-date proof of the polynomial rank bound of ANCESTORS.
No hypothesis about eventual convergence is used. The formal result uses
the rank among ordinary integers visiting the specified target by a budget.
-/

namespace InverseRank

def T (x : ℕ) : ℕ := if x % 2 = 0 then x / 2 else (3*x+1) / 2

theorem evenStep (x : ℕ) : T (2*x) = x := by
  unfold T
  split <;> omega

theorem oddStep (x : ℕ) (h : x % 2 = 1) : T x = (3*x+1)/2 := by
  unfold T
  split <;> omega

theorem oddFree (x : ℕ) (h : x % 2 = 1) : T x % 3 ≠ 0 := by
  rw [oddStep x h]
  omega

theorem staysFree (x : ℕ) (h : x % 3 ≠ 0) : T x % 3 ≠ 0 := by
  unfold T
  split <;> omega

theorem afterOdd (x : ℕ) (h : x % 2 = 1) (s : ℕ) :
    T^[s+1] x % 3 ≠ 0 := by
  induction s with
  | zero => exact oddFree x h
  | succ s ih =>
    rw [Function.iterate_succ_apply']
    exact staysFree _ ih

theorem height (s x : ℕ) : x ≤ 2^s * T^[s] x := by
  induction s with
  | zero => simp
  | succ s ih =>
    rw [Function.iterate_succ_apply', Nat.pow_succ, Nat.mul_assoc]
    apply Nat.le_trans ih
    apply Nat.mul_le_mul_left
    generalize T^[s] x = y
    unfold T
    split <;> omega

theorem double4 (w : ℕ) : T^[4] (16*w) = w := by
  have e : 16*w = 2*(2*(2*(2*w))) := by omega
  rw [e]
  change T (T (T (T _))) = _
  simp only [evenStep]

/-- A second unit ancestor of a unit terminal in four steps. -/
theorem other (w : ℕ) (h : w % 3 ≠ 0) :
    ∃ z : ℕ, 0 < z ∧ z < 16*w ∧ z % 3 ≠ 0 ∧ T^[4] z = w := by
  have cases : w%9=2 ∨ w%9=8 ∨ w%9=1 ∨ w%9=4 ∨ w%9=5 ∨ w%9=7 := by omega
  rcases cases with h'|h'|h'|h'|h'|h'
  · refine ⟨2*(2*(2*((2*w-1)/3))), by omega, by omega, by omega, ?_⟩
    change T (T (T (T _))) = _
    rw [evenStep, evenStep, evenStep, oddStep _ (by omega)]
    omega
  · refine ⟨2*(2*(2*((2*w-1)/3))), by omega, by omega, by omega, ?_⟩
    change T (T (T (T _))) = _
    rw [evenStep, evenStep, evenStep, oddStep _ (by omega)]
    omega
  · refine ⟨2*(2*((4*w-1)/3)), by omega, by omega, by omega, ?_⟩
    change T (T (T (T _))) = _
    rw [evenStep, evenStep, oddStep ((4*w-1)/3) (by omega)]
    rw [show (3*((4*w-1)/3)+1)/2 = 2*w by omega, evenStep]
  · refine ⟨2*(2*((4*w-1)/3)), by omega, by omega, by omega, ?_⟩
    change T (T (T (T _))) = _
    rw [evenStep, evenStep, oddStep ((4*w-1)/3) (by omega)]
    rw [show (3*((4*w-1)/3)+1)/2 = 2*w by omega, evenStep]
  · refine ⟨2*((8*w-1)/3), by omega, by omega, by omega, ?_⟩
    change T (T (T (T _))) = _
    rw [evenStep, oddStep ((8*w-1)/3) (by omega)]
    rw [show (3*((8*w-1)/3)+1)/2 = 2*(2*w) by omega, evenStep, evenStep]
  · refine ⟨(16*w-1)/3, by omega, by omega, by omega, ?_⟩
    change T (T (T (T _))) = _
    rw [oddStep ((16*w-1)/3) (by omega)]
    rw [show (3*((16*w-1)/3)+1)/2 = 2*(2*(2*w)) by omega,
      evenStep, evenStep, evenStep]

theorem many (r w : ℕ) (h : w % 3 ≠ 0) :
    ∃ A : Finset ℕ, A.card = 2^r ∧ ∀ x ∈ A, 0 < x ∧ T^[4*r] x = w := by
  induction r generalizing w with
  | zero =>
    refine ⟨{w}, by simp, ?_⟩
    intro x hx
    simp only [Finset.mem_singleton] at hx
    subst x
    exact ⟨by omega, by simp⟩
  | succ r ih =>
    obtain ⟨z, _, hz, hfree, he⟩ := other w h
    obtain ⟨A, ca, ha⟩ := ih z hfree
    obtain ⟨B, cb, hb⟩ := ih (16*w) (by omega)
    have dis : Disjoint A B := by
      apply Finset.disjoint_left.mpr
      intro x xa xb
      have a := (ha x xa).2
      have b := (hb x xb).2
      omega
    refine ⟨A ∪ B, ?_, ?_⟩
    · rw [Finset.card_union_of_disjoint dis, ca, cb, Nat.pow_succ]
      omega
    intro x hx
    rw [show 4*(r+1) = 4+4*r by omega, Function.iterate_add_apply]
    rcases Finset.mem_union.mp hx with xa|xb
    · exact ⟨(ha x xa).1, by rw [(ha x xa).2, he]⟩
    · exact ⟨(hb x xb).1, by rw [(hb x xb).2, double4]⟩

/-- A direct finite-set formulation avoids sorting conventions and tie rules. -/
def RankAtMost (u v t k : ℕ) : Prop :=
  ∀ A : Finset ℕ, (∀ x ∈ A, 0 < x ∧ x ≤ u ∧ ∃ i ≤ t, T^[i] x = v) → A.card ≤ k

/-- At every date through a hit in budget, the whole trajectory of a
top-k odd ancestor remains above the rank-implied floor. -/
theorem rankFloor {u v t k s j : ℕ} (hu : u % 2 = 1) (hk : 0 < k)
    (hr : RankAtMost u v t k) (hb : s+j ≤ t) (hv : T^[s+j] u = v) :
    u < 16 * k^4 * T^[s] u := by
  have hk4 : 1 ≤ k^4 := by
    simpa using Nat.pow_le_pow_left hk 4
  cases s with
  | zero =>
    rw [Function.iterate_zero_apply]
    have hp : 2*u ≤ 16*k^4*u := Nat.mul_le_mul_right _ (by omega)
    omega
  | succ s =>
    let w := T^[s+1] u
    have hw : w%3 ≠ 0 := afterOdd u hu s
    have hpos : 0 < w := by omega
    let r := Nat.log 2 k + 1
    have more : k < 2^r := Nat.lt_pow_succ_log_self (by decide) k
    have upper : 2^r ≤ 2*k := by
      unfold r
      rw [Nat.pow_succ, Nat.mul_comm]
      exact Nat.mul_le_mul_left 2 (Nat.pow_log_le_self 2 (by omega))
    have mult : 2^(4*r) ≤ 16*k^4 := by
      rw [Nat.mul_comm 4 r, Nat.pow_mul]
      simpa only [Nat.mul_pow, show (2:ℕ)^4 = 16 by decide] using Nat.pow_le_pow_left upper 4
    apply Nat.lt_of_not_ge
    intro h
    have h1 : 2^(4*r) * w ≤ u := Nat.le_trans (Nat.mul_le_mul_right w mult) h
    have h2 : u ≤ 2^(s+1) * w := height _ _
    have dates : 4*r ≤ s+1 := (Nat.pow_le_pow_iff_right (by decide : 1 < (2:ℕ))).mp
      (Nat.le_of_mul_le_mul_right (Nat.le_trans h1 h2) hpos)
    obtain ⟨A, ca, ha⟩ := many r w hw
    have hc : A.card ≤ k := by
      apply hr
      intro x hx
      obtain ⟨xp, xt⟩ := ha x hx
      have small := height (4*r) x
      rw [xt] at small
      refine ⟨xp, Nat.le_trans small h1, 4*r+j, by omega, ?_⟩
      rw [Nat.add_comm, Function.iterate_add_apply, xt]
      rw [Nat.add_comm, Function.iterate_add_apply] at hv
      exact hv
    omega

#print axioms rankFloor

/-- Odd multiples of three have only the all-even ray of incoming paths.
Here we allow the endpoint to be even as well. -/
theorem ray (x s : ℕ) (h : T^[s] x % 3 = 0) :
    x = 2^s * T^[s] x := by
  induction s generalizing x with
  | zero => simp
  | succ s ih =>
    have hx : x%2 = 0 := by
      by_contra he
      exact afterOdd x (by omega) s h
    rw [Function.iterate_succ_apply] at h ⊢
    have he : x = 2*T x := by
      unfold T
      split <;> omega
    rw [Nat.pow_succ', Nat.mul_assoc, ← ih _ h]
    exact he

/-- Exact description of every start whose trajectory changes at any time.
The hypothesis on the support is the sole input about the modified rule. -/
theorem divergence (W : ℕ → ℕ) (support : ∀ x, W x ≠ T x → x%3 = 0 ∧ x%2 = 1)
    (x : ℕ) :
    (∃ i : ℕ, W^[i] x ≠ T^[i] x) ↔
    ∃ r z : ℕ, x = 2^r*z ∧ W z ≠ T z := by
  constructor
  · rintro ⟨i, hi⟩
    induction i with
    | zero => exact False.elim (hi rfl)
    | succ i ih =>
      by_cases he : W^[i] x = T^[i] x
      · rw [Function.iterate_succ_apply', Function.iterate_succ_apply', he] at hi
        exact ⟨i, T^[i] x, ray x i (support _ hi).1, hi⟩
      · exact ih he
  · rintro ⟨r, z, rfl, hz⟩
    induction r with
    | zero => exact ⟨1, by simpa using hz⟩
    | succ r ih =>
      obtain ⟨i, hi⟩ := ih
      have hw : ∀ y, W (2*y) = y := by
        intro y
        have he : W (2*y) = T (2*y) := by
          by_contra hh
          have := (support _ hh).2
          omega
        rw [he, evenStep]
      refine ⟨i+1, ?_⟩
      rw [Nat.pow_succ', Nat.mul_assoc, Function.iterate_succ_apply,
          Function.iterate_succ_apply, hw, evenStep]
      exact hi

#print axioms divergence

end InverseRank
