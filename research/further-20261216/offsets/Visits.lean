import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
An elementary count on an injective shortcut orbit.
The weight 2^q and blocks of five bits avoid an entropy function.
All the constants below are absolute.
-/
namespace LaunchCount
open Finset
def T (x : ℕ) := if x % 2 = 0 then x / 2 else (3*x+1) / 2

def q (x : ℕ) : ℕ → ℕ
  | 0 => 0
  | n+1 => q x n + (T^[n] x) % 2

theorem q_le (x n : ℕ) : q x n ≤ n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [q]; omega

theorem T_pos {x : ℕ} (h : 0 < x) : 0 < T x := by
  unfold T; split <;> omega

theorem step (x : ℕ) : 2 * T x = 3^(x%2) * x + x%2 := by
  unfold T; split
  next h => rw [h]; simp; omega
  next h => rw [show x%2=1 by omega]; simp; omega

theorem iter_pos {x : ℕ} (h : 0 < x) (n : ℕ) : 0 < T^[n] x := by
  induction n with
  | zero => exact h
  | succ n ih => rw [Function.iterate_succ_apply']; exact T_pos ih

private theorem shiftStep (x v : ℕ) : T (x + 2*v) = T x + 3^(x%2)*v := by
  have e : (x + 2*v)%2 = x%2 := by omega
  have h := step (x+2*v)
  rw [e, mul_add, mul_left_comm (3^(x%2)) 2] at h
  have := step x
  omega

theorem shift (x n v : ℕ) :
    q (x+2^n*v) n = q x n ∧
    T^[n] (x+2^n*v) = T^[n] x + 3^(q x n)*v := by
  induction n generalizing v with
  | zero => simp [q]
  | succ n ih =>
    obtain ⟨a,b⟩ := ih (2*v)
    rw [pow_succ 2, mul_assoc, q, q, Function.iterate_succ_apply',
      Function.iterate_succ_apply', a, b, mul_left_comm (3^q x n) 2, shiftStep]
    exact ⟨by omega, by rw [pow_add]; ring⟩

theorem weight_sum (n : ℕ) : ∑ x ∈ range (2^n), 2^(q x n) = 3^n := by
  induction n with
  | zero => simp [q]
  | succ n ih =>
    rw [pow_succ 2, mul_two, sum_range_add, ← sum_add_distrib, pow_succ 3, ← ih,
      sum_mul]
    refine sum_congr rfl ?_
    intro x _
    have ⟨a,b⟩ := shift x n 1
    simp only [mul_one] at a b
    rw [Nat.add_comm (2^n) x, q, q, a, b, pow_add, pow_add]
    have hu := Nat.odd_iff.mp ((show Odd 3 by decide).pow (n:=q x n))
    rcases show (T^[n] x)%2 = 0 ∨ (T^[n] x)%2 = 1 by omega with h | h
    · rw [h, show (T^[n] x+3^q x n)%2 = 1 by omega]; ring
    · rw [h, show (T^[n] x+3^q x n)%2 = 0 by omega]; ring

theorem size (x n : ℕ) : 2^n * T^[n] x ≤ 3^q x n * (x + 2^n) := by
  induction n with
  | zero => simp [q]
  | succ n ih =>
    let y := T^[n] x
    have h1 : y%2 ≤ 3^q x (n+1) := by
      have : 0 < 3^q x (n+1) := by positivity
      omega
    calc
      _ = 3^(y%2) * (2^n * T^[n] x) + 2^n * (y%2) := by
        rw [pow_succ, Function.iterate_succ_apply', mul_assoc, step]
        dsimp [y]; ring
      _ ≤ 3^(y%2) * (3^q x n * (x+2^n)) + 2^n * 3^q x (n+1) :=
        Nat.add_le_add (Nat.mul_le_mul_left _ ih) (Nat.mul_le_mul_left _ h1)
      _ = _ := by rw [q, pow_add, pow_succ 2]; dsimp [y]; ring

/-- Both the original dates and their translates by any fixed number of
shortcut steps sample distinct integers. -/
def Simple (x : ℕ) : Prop := Function.Injective (fun n : ℕ => T^[n] x)

theorem count (x : ℕ) (hx : Simple x) (s : Finset ℕ) (k : ℕ)
    (hs : ∀ i ∈ s, T^[i] x < 32^k) : s.card ≤ 3*31^k := by
  classical
  let n := 5*k
  have he : 32^k = 2^n := by dsimp [n]; rw [pow_mul]; norm_num
  let high := fun i : ℕ => 3*k ≤ q (T^[i] x) n
  have hhigh : (s.filter high).card ≤ 31^k := by
    let r := (s.filter high).image (fun i => T^[i] x)
    have hr : r ⊆ range (2^n) := by
      intro y hy
      obtain ⟨i,hi,rfl⟩ := mem_image.mp hy
      exact mem_range.mpr (he ▸ hs i (mem_filter.mp hi).1)
    have ht : (s.filter high).card * 2^(3*k) ≤ 3^n := by
      rw [← weight_sum]
      have hc : r.card = (s.filter high).card := card_image_of_injective _ hx
      calc
        _ = ∑ _y ∈ r, 2^(3*k) := by rw [sum_const, smul_eq_mul, hc]
        _ ≤ ∑ y ∈ r, 2^(q y n) := by
          refine sum_le_sum ?_
          intro y hy
          obtain ⟨i,hi,rfl⟩ := mem_image.mp hy
          exact Nat.pow_le_pow_right (by decide) (mem_filter.mp hi).2
        _ ≤ _ := sum_le_sum_of_subset_of_nonneg hr (by intros; exact Nat.zero_le _)
    apply Nat.le_of_mul_le_mul_right _ (show 0 < 2^(3*k) by positivity)
    refine ht.trans ?_
    dsimp [n]; rw [pow_mul, pow_mul 2, ← mul_pow]
    exact Nat.pow_le_pow_left (by decide) _
  have hlow : (s.filter fun i => ¬high i).card ≤ 2*31^k := by
    rw [← card_range (2*31^k)]
    refine card_le_card_of_injOn (fun i => T^[n+i] x) ?_ ?_
    · intro i hi
      obtain ⟨hm,hq⟩ := mem_filter.mp hi
      apply mem_range.mpr
      change T^[n+i] x < _
      rw [Function.iterate_add_apply]
      have hm' := hs i hm
      rw [he] at hm'
      have hq' : q (T^[i] x) n ≤ 3*k := (lt_of_not_ge hq).le
      have hb : 3^q (T^[i] x) n ≤ 31^k := calc
        _ ≤ 3^(3*k) := Nat.pow_le_pow_right (by decide) hq'
        _ ≤ _ := by rw [pow_mul]; exact Nat.pow_le_pow_left (by decide) _
      apply (Nat.mul_lt_mul_left (show 0 < 2^n by positivity)).mp
      calc
        _ ≤ _ := size _ _
        _ ≤ 31^k * (T^[i] x + 2^n) := Nat.mul_le_mul_right _ hb
        _ < 31^k * (2^n + 2^n) := Nat.mul_lt_mul_of_pos_left (by omega) (by positivity)
        _ = _ := by ring
    · intro i _ j _ h
      exact Nat.add_left_cancel (hx h)
  have := filter_card_add_filter_neg_card_eq_card (s:=s) high
  omega

end LaunchCount

namespace LaunchCount
open Finset

/-- Uniform reciprocal bound on an arbitrary finite set of dates
above a prescribed floor. The orbit may dip below the floor elsewhere. -/
private theorem shells (x : ℕ) (hx : Simple x) (k L : ℕ) (s : Finset ℕ)
    (lo : ∀ i ∈ s, 32^k ≤ T^[i] x) (hi : ∀ i ∈ s, T^[i] x < 32^(k+L)) :
    ∑ i ∈ s, (T^[i] x : ℝ)⁻¹ ≤ 2976 * (31/32:ℝ)^k := by
  classical
  induction L generalizing k s with
  | zero =>
    have he : s = ∅ := by
      apply eq_empty_of_forall_notMem
      intro i hi'
      exact not_lt_of_ge (lo _ hi') (hi _ hi')
    rw [he, sum_empty]; positivity
  | succ L ih =>
    let r := fun i : ℕ => T^[i] x < 32^(k+1)
    have hc := count x hx (s.filter r) (k+1) (fun _ hu => (mem_filter.mp hu).2)
    have hfirst : ∑ i ∈ s.filter r, (T^[i] x : ℝ)⁻¹ ≤ 93*(31/32:ℝ)^k := by
      calc
        _ ≤ ∑ _i ∈ s.filter r, ((32:ℝ)^k)⁻¹ := by
          refine sum_le_sum ?_
          intro i hi'
          rw [← one_div, ← one_div]
          refine one_div_le_one_div_of_le (by positivity) ?_
          exact_mod_cast lo i (mem_filter.mp hi').1
        _ = ((s.filter r).card : ℝ) * ((32:ℝ)^k)⁻¹ := by rw [sum_const, nsmul_eq_mul]
        _ ≤ (3*31^(k+1):ℝ) * ((32:ℝ)^k)⁻¹ := by
          apply mul_le_mul_of_nonneg_right _ (by positivity)
          exact_mod_cast hc
        _ = _ := by rw [pow_succ, div_pow, div_eq_mul_inv]; ring
    have hrest := ih (k+1) (s.filter fun i => ¬r i)
      (fun _ hu => le_of_not_gt (mem_filter.mp hu).2)
      (fun i hu => by
        rw [show k+1+L=k+(L+1) by omega]
        exact hi i (mem_filter.mp hu).1)
    rw [← sum_filter_add_sum_filter_not s r]
    rw [pow_succ (31/32:ℝ)] at hrest
    linarith

theorem harmonic (x : ℕ) (hx : Simple x) (k : ℕ) (s : Finset ℕ)
    (lo : ∀ i ∈ s, 32^k ≤ T^[i] x) :
    ∑ i ∈ s, (T^[i] x : ℝ)⁻¹ ≤ 2976 * (31/32:ℝ)^k := by
  obtain ⟨N,hN⟩ := exists_nat_subset_range (s.image fun i => T^[i] x)
  refine shells x hx k N s lo ?_
  intro i hi
  have h : T^[i] x < N := mem_range.mp (hN (mem_image_of_mem _ hi))
  exact h.trans_le ((show N ≤ k+N by omega).trans (Nat.lt_two_pow_self (n:=k+N)).le |>.trans
    (Nat.pow_le_pow_left (by decide) _))

#print axioms harmonic
end LaunchCount
