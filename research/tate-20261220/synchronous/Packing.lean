import winners.Align
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.GCongr
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Nat.Log
import Mathlib.Analysis.SpecialFunctions.Log.Basic

open IncomingClock Finset
namespace Synchronous

theorem liftEq (n x : ℕ) :
    E n (x+2^n) = E n x + 3^Q n x ∧ Q n (x+2^n) = Q n x := by
  induction n generalizing x with
  | zero => simp [E,Q]
  | succ n ih =>
    have aux (a b : ℕ) :
        T (a+2*b) = T a + (3^(a%2))*b := by
      have h : a%2 = 0 ∨ a%2 = 1 := by omega
      unfold T
      rw [show (a+2*b)%2 = a%2 by omega]
      rcases h with h|h
      · rw [if_pos h, if_pos h, h, pow_zero, Nat.one_mul]
        omega
      · rw [if_neg (by omega), if_neg (by omega), h, pow_one]
        omega
    rw [pow_succ', E, Q, E, Q, aux, show (x+2*2^n)%2 = x%2 by omega]
    have h : E n (T x + 3^(x%2)*2^n) = E n (T x) + 3^(x%2)*3^(Q n (T x)) ∧
        Q n (T x + 3^(x%2)*2^n) = Q n (T x) := by
      generalize 3^(x%2) = k
      induction k with
      | zero => simp
      | succ k hk =>
        rw [Nat.succ_mul, ← Nat.add_assoc, (ih _).1, (ih _).2, hk.1, hk.2, Nat.succ_mul]
        omega
    rw [h.1, h.2, pow_add]
    exact ⟨rfl,rfl⟩

theorem moment (n b : ℕ) :
    ∑ x ∈ range (2^n), 2^Q n (b+x) = (3:ℕ)^n := by
  induction n with
  | zero => simp [Q]
  | succ n ih =>
    have last (x : ℕ) : Q (n+1) x = Q n x + E n x%2 := by
      simpa [Q] using (splitClock n 1 x).2
    rw [pow_succ, Nat.mul_two, sum_range_add, ← sum_add_distrib, pow_succ, ← ih,
      sum_mul]
    refine sum_congr rfl fun x _ => ?_
    rw [show b+(2^n+x) = b+x+2^n by omega, last, last, (liftEq n (b+x)).1,
        (liftEq n (b+x)).2, pow_add, pow_add, ← Nat.mul_add]
    have odd3 (d : ℕ) : 3^d%2 = 1 := by
      induction d with
      | zero => rfl
      | succ d hd => rw [pow_succ]; omega
    have h := odd3 (Q n (b+x))
    rcases show E n (b+x)%2 = 0 ∨ E n (b+x)%2 = 1 by omega with h'|h'
    · rw [h', show (E n (b+x) + 3^Q n (b+x))%2 = 1 by omega]
      rfl
    · rw [h', show (E n (b+x) + 3^Q n (b+x))%2 = 0 by omega]
      rfl


def Simple (y n : ℕ) := ∀ i < n, ∀ j < n, E i y = E j y → i = j

theorem high (y n m : ℕ) (hy : Simple y n) (s : Finset ℕ)
    (hs : ∀ i ∈ s, i < n ∧ E i y < 32^(m+1) ∧ 3*m ≤ Q (5*m) (E i y)) :
    s.card * 8^m ≤ 243^(m+1) := by
  let k := 5*(m+1)
  have hinj : Set.InjOn (fun i => E i y) ↑s :=
    fun i hi j hj h => hy i (hs i hi).1 j (hs j hj).1 h
  have hsub : s.image (fun i => E i y) ⊆ range (2^k) := by
    intro x hx
    obtain ⟨i, hi, rfl⟩ := mem_image.mp hx
    rw [mem_range, show 2^k = 32^(m+1) by unfold k; rw [pow_mul]; rfl]
    exact (hs i hi).2.1
  let f := fun x => (2:ℕ)^Q k x
  calc
    _ = ∑ _i ∈ s, 8^m := by simp
    _ ≤ ∑ i ∈ s, f (E i y) := by
      refine sum_le_sum fun i hi => ?_
      have a : 3*m ≤ Q k (E i y) := by
        rw [show k = 5*m+5 by unfold k; omega, (splitClock _ _ _).2]
        exact Nat.le_add_right_of_le (hs i hi).2.2
      change (2^3)^m ≤ 2^Q k (E i y)
      rw [← pow_mul]
      exact Nat.pow_le_pow_right (by decide) a
    _ = ∑ x ∈ s.image (fun i => E i y), f x := (sum_image hinj).symm
    _ ≤ ∑ x ∈ range (2^k), f x := sum_le_sum_of_subset_of_nonneg hsub (by intros; omega)
    _ = 243^(m+1) := by
      have a := moment k 0
      simp only [Nat.zero_add] at a
      change (∑ x ∈ range (2^k), 2^Q k x) = _
      rw [a]
      unfold k
      rw [pow_mul]
      rfl

theorem low (y n m : ℕ) (hy : Simple y n) (s : Finset ℕ)
    (hs : ∀ i ∈ s, i < n ∧ E i y < 32^(m+1) ∧ Q (5*m) (E i y) < 3*m) :
    s.card ≤ 27^m * 32 + 5*m := by
  let b := 27^m*32
  let k := 5*m
  let f := fun i => if i+k<n then E (i+k) y else b+(n-1-i)
  have hlow (i : ℕ) (hi : i ∈ s) : E (i+k) y < b := by
    obtain ⟨_, hx, hq⟩ := hs i hi
    rw [pow_succ, show 32^m = 2^k by unfold k; rw [pow_mul]; rfl] at hx
    rw [(splitClock _ _ _).1]
    have a := below k 32 _ hx
    apply a.trans_le
    change 3^Q (5*m) (E i y)*32 ≤ (3^3)^m * 32
    rw [← pow_mul]
    exact Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by decide) hq.le)
  have into : Set.MapsTo f ↑s ↑(range (b+k)) := by
    intro i hi
    have a := hlow i hi
    have d := (hs i hi).1
    rw [mem_coe, mem_range]
    unfold f
    split <;> omega
  have inj : Set.InjOn f ↑s := by
    intro i hi j hj h
    have a := hlow i hi
    have d := (hs i hi).1
    have a' := hlow j hj
    have d' := (hs j hj).1
    unfold f at h
    split at h <;> split at h
    · have hp := hy (i+k) (by omega) (j+k) (by omega) h
      omega
    all_goals omega
  simpa [k,b] using card_le_card_of_injOn f into inj

theorem shellCard (y n m : ℕ) (hy : Simple y n) (s : Finset ℕ)
    (hs : ∀ i ∈ s, i < n ∧ E i y < 32^(m+1)) :
    s.card * 8^m ≤ 280 * 243^m := by
  let p := fun i => 3*m ≤ Q (5*m) (E i y)
  have a := high y n m hy (s.filter p) (by
    intro i hi
    obtain ⟨u,v⟩ := mem_filter.mp hi
    exact ⟨(hs i u).1, (hs i u).2, v⟩)
  have b := low y n m hy (s.filter fun i => ¬p i) (by
    intro i hi
    obtain ⟨u,v⟩ := mem_filter.mp hi
    exact ⟨(hs i u).1, (hs i u).2, Nat.lt_of_not_ge v⟩)
  have d : m ≤ 27^m :=
    (Nat.lt_two_pow_self (n := m)).le.trans (Nat.pow_le_pow_left (by decide) _)
  have e : (s.filter fun i => ¬p i).card * 8^m ≤ 37*243^m := by
    calc
      _ ≤ 37*27^m * 8^m := Nat.mul_le_mul_right _ (by omega)
      _ = 37*(27*8)^m := by rw [Nat.mul_assoc, mul_pow]
      _ ≤ _ := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by decide) _)
  rw [pow_succ] at a
  have add := sum_filter_add_sum_filter_not s p (fun _ => (1:ℕ))
  simp only [sum_const,smul_eq_mul, mul_one] at add
  rw [← add, Nat.add_mul]
  exact (Nat.add_le_add a e).trans (by omega)

noncomputable def r : ℝ := 243/256

theorem r0 : 0 < r := by unfold r; norm_num

theorem r1 : r < 1 := by unfold r; norm_num

theorem shellSum (y n m : ℕ) (hy : Simple y n) (s : Finset ℕ)
    (hs : ∀ i ∈ s, i < n ∧ 32^m ≤ E i y ∧ E i y < 32^(m+1)) :
    ∑ i ∈ s, (1:ℝ)/E i y ≤ 280 * r^m := by
  have a := shellCard y n m hy s (fun i hi => ⟨(hs i hi).1,(hs i hi).2.2⟩)
  have ha : (s.card:ℝ) * 8^m ≤ 280 * 243^m := by exact_mod_cast a
  calc
    _ ≤ ∑ _i ∈ s, (1:ℝ)/32^m := by
      refine sum_le_sum fun i hi => one_div_le_one_div_of_le (by positivity) ?_
      exact_mod_cast (hs i hi).2.1
    _ = (s.card:ℝ) * 8^m / 256^m := by
      rw [sum_const, nsmul_eq_mul, show (256:ℝ) = 32*8 by norm_num, mul_pow]
      field_simp
    _ ≤ 280*243^m / 256^m := div_le_div_of_nonneg_right ha (by positivity)
    _ = _ := by rw [r, div_pow, mul_div_assoc]

noncomputable def tail (y n m : ℕ) :=
    ∑ i ∈ range n, if 32^m ≤ E i y then (1:ℝ)/E i y else 0

theorem tailStep (y n m : ℕ) (hy : Simple y n) :
    tail y n m ≤ 280 * r^m + tail y n (m+1) := by
  let p := fun i => 32^m ≤ E i y ∧ E i y < 32^(m+1)
  have a := shellSum y n m hy ((range n).filter p) (by
    intro i hi
    obtain ⟨u,v⟩ := mem_filter.mp hi
    exact ⟨mem_range.mp u,v⟩)
  rw [sum_filter] at a
  refine le_trans ?_ (add_le_add_right a (tail y n (m+1)))
  unfold tail
  rw [← sum_add_distrib]
  refine sum_le_sum fun i hi => ?_
  have nn : (0:ℝ) ≤ 1/(E i y:ℝ) := by positivity
  split_ifs <;> first | linarith | omega

theorem tailBound (y n m : ℕ) (hy : Simple y n) : tail y n m ≤ 6000 * r^m := by
  suffices ∀ d : ℕ, (∀ i < n, E i y < 32^(m+d)) → tail y n m ≤ 6000 * r^m by
    let d := ∑ i ∈ range n, E i y
    apply this d
    intro i hi
    have a : E i y ≤ d := single_le_sum (f := fun j => E j y)
        (fun _ _ => Nat.zero_le _) (mem_range.mpr hi)
    exact (a.trans (Nat.le_add_left _ _)).trans_lt
      ((Nat.lt_two_pow_self (n:=m+d)).trans_le (Nat.pow_le_pow_left (by decide) _))
  intro d
  induction d generalizing m with
  | zero =>
    intro h
    rw [Nat.add_zero] at h
    unfold tail
    rw [sum_eq_zero (by intro i hi; exact if_neg (not_le.mpr (h i (mem_range.mp hi))))]
    have := r0
    positivity
  | succ d ih =>
    intro h
    have a := ih (m+1) (by rw [show m+1+d = m+d.succ by omega]; exact h)
    refine (tailStep y n m hy).trans ((add_le_add_left a _).trans ?_)
    rw [pow_succ]
    have hn := pow_pos r0 m
    unfold r at *
    linarith

#print axioms tailBound
end Synchronous
