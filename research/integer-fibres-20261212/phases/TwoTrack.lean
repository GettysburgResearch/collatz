import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.LinearCombination

/-!
Finite steps in TWO_TRACK.md.  The input to the rank accounting is a
prefix inequality for the number of independent rows retained so far.
There is no assumption that the restricted forms are independent as
a combined family. The global subspace theorem is not formalized here.
-/

namespace TwoTrack
open Finset

def T (x : ℕ) := if x%2 = 0 then x/2 else (3*x+1)/2
def U (x : ℕ) : ℤ := 2*x+1

theorem branches (x : ℕ) : 2*U (T x) = 3^(x%2)*U x + 1 := by
  rcases show x%2 = 0 ∨ x%2 = 1 by omega with h|h
  · simp only [T,U,h,ite_true,pow_zero]
    omega
  · simp only [T,U,h,one_ne_zero, ite_false,pow_one]
    omega

def ones (e : ℕ → ℕ) (l : ℕ) : ℕ := ∑ j ∈ range l, e j

theorem ones_succ (e : ℕ → ℕ) (l : ℕ) :
    ones e (l+1) = ones e l + e l := sum_range_succ e l

/-- Unroll an entire block, including the case of a single empty side. -/
theorem block {z : ℕ → ℤ} {e : ℕ → ℕ} {l : ℕ}
    (h : ∀ i < l, 2*z (i+1) = 3^(e i)*z i + 1)
    (he : ∀ i < l, e i ≤ 1) :
    ones e l ≤ l ∧ ∃ c : ℤ, 0 ≤ c ∧
    c ≤ (l : ℤ)*2^(l-ones e l)*3^(ones e l) ∧
    2^l*z l = 3^(ones e l)*z 0 + c := by
  induction l with
  | zero => simp [ones]
  | succ l ih =>
    obtain ⟨hq,c,hc,hb,hz⟩ :=
      ih (fun i hi => h i (by omega)) (fun i hi => he i (by omega))
    have hl := he l (by omega)
    have hc' : (2:ℤ)^l ≤ 2^(l-ones e l)*3^(ones e l) := by
      have hp : (2:ℤ)^(ones e l) ≤ 3^(ones e l) :=
        pow_le_pow_left₀ (by decide) (by decide) _
      refine le_trans ?_ (mul_le_mul_of_nonneg_left hp
        (by positivity : (0:ℤ) ≤ 2^(l-ones e l)))
      rw [← pow_add, Nat.sub_add_cancel hq]
    rw [ones_succ]
    refine ⟨by omega, 3^(e l)*c+2^l, by positivity, ?_, ?_⟩
    · have hp : (2:ℤ)^(l-ones e l)*3^(ones e l) ≤
          2^(l+1-(ones e l+e l))*3^(ones e l) :=
        mul_le_mul_of_nonneg_right
          (pow_le_pow_right₀ (by decide) (by omega)) (by positivity)
      have hh := mul_le_mul_of_nonneg_left hp (by positivity : (0:ℤ) ≤ l)
      have hk := hb.trans (by simpa only [mul_assoc] using hh)
      have hv : (2:ℤ)^l ≤ 2^(l+1-(ones e l+e l))*3^(ones e l+e l) :=
        (hc'.trans hp).trans (mul_le_mul_of_nonneg_left
          (pow_le_pow_right₀ (by decide) (Nat.le_add_right _ _)) (by positivity))
      have hm := mul_le_mul_of_nonneg_left hk (by positivity : (0:ℤ) ≤ 3^(e l))
      push_cast
      rw [pow_add] at hv ⊢
      linarith
    · rw [pow_succ, mul_assoc, h l (by omega), pow_add]
      linear_combination (3:ℤ)^(e l) * hz

/-- Three-adic divisibility at the end of a common suffix. -/
theorem suffix {x y : ℕ → ℤ} {e : ℕ → ℕ} {l : ℕ}
    (hx : ∀ i < l, 2*x (i+1) = 3^(e i)*x i+1)
    (hy : ∀ i < l, 2*y (i+1) = 3^(e i)*y i+1) :
    (3:ℤ)^(ones e l) ∣ x l-y l := by
  have hh : 2^l*(x l-y l) = 3^(ones e l)*(x 0-y 0) := by
    induction l with
    | zero => simp [ones]
    | succ l ih =>
      have eq := ih (fun i hi => hx i (by omega)) (fun i hi => hy i (by omega))
      rw [ones_succ, pow_succ, mul_assoc, mul_sub, hx l (by omega), hy l (by omega),
          pow_add]
      linear_combination (3:ℤ)^(e l) * eq
  have h : IsCoprime (3:ℤ) 2 := ⟨1,-1,by decide⟩
  have hh' : IsCoprime ((3:ℤ)^(ones e l)) (2^l) := h.pow_left.pow_right
  apply hh'.dvd_of_dvd_mul_left
  rw [hh]
  exact dvd_mul_right _ _

def W (t r : ℕ) (x : ℤ) := 2^t*3^r*x

theorem backward {t r l q : ℕ} {x y c : ℤ}
    (h : 2^l*y = 3^q*x+c) :
    W (t+l) r y - W t (r+q) x = 2^t*3^r*c := by
  unfold W
  rw [pow_add,pow_add]
  linear_combination (2:ℤ)^t*3^r * h

def f (t r u v a b : ℕ) (x y : ℤ) :=
  2^(t-u)*3^(r-a)*W u a x - 2^(t-v)*3^(r-b)*W v b y

/-- The row survives any restriction containing the witness. -/
theorem gain {t r u v a b m : ℕ} {x y : ℤ}
    (hu : u ≤ t) (hv : v ≤ t) (ha : a ≤ r) (hb : b ≤ r)
    (hn : x ≠ y) (hs : (3:ℤ)^m ∣ x-y) :
    f t r u v a b x y ≠ 0 ∧ (3:ℤ)^(r+m) ∣ f t r u v a b x y := by
  have hl (i j : ℕ) (w : ℤ) (hi : i ≤ t) (hj : j ≤ r) :
      2^(t-i)*3^(r-j)*W i j w = 2^t*3^r*w := by
    unfold W
    calc
      _ = (2^(t-i)*2^i)*(3^(r-j)*3^j)*w := by ring
      _ = _ := by rw [← pow_add,← pow_add,Nat.sub_add_cancel hi,Nat.sub_add_cancel hj]
  rw [f,hl u a x hu ha,hl v b y hv hb,← mul_sub]
  refine ⟨mul_ne_zero (by positivity) (sub_ne_zero.mpr hn), ?_⟩
  obtain ⟨c,hc⟩ := hs
  exact ⟨2^t*c, by rw [hc,pow_add]; ring⟩

/-- Integer partial summation for the retained row counts minus the
target increments, including the extra unit at the first stage. -/
theorem rank_savings (a q : ℕ → ℤ) (s : ℕ)
    (h : ∀ i < s, 0 ≤ ∑ j ∈ range (i+1), a j)
    (hm : ∀ i < s, q (i+1) ≤ q i) (hp : 0 ≤ q s) :
    0 ≤ ∑ i ∈ range s, q i * a i := by
  have hh (n : ℕ) (hn : n ≤ s) :
      q n * (∑ j ∈ range n, a j) ≤ ∑ j ∈ range n, q j * a j := by
    induction n with
    | zero => simp
    | succ n ih =>
      have hk := mul_le_mul_of_nonneg_right (hm n hn) (h n hn)
      refine hk.trans ?_
      rw [sum_range_succ,sum_range_succ,mul_add]
      exact add_le_add_left (ih (by omega)) _
  cases s with
  | zero => simp
  | succ s => exact (mul_nonneg hp (h s (by omega))).trans (hh _ le_rfl)

#print axioms branches
#print axioms backward
#print axioms block
#print axioms suffix
#print axioms gain
#print axioms rank_savings
end TwoTrack
