import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
Finite arithmetic for FourForms.md, including the two operator
identities on unwrapped integer sequences.
-/
namespace FourForms
open Finset

abbrev Row := ℕ → ℤ
abbrev Op := Row → Row

def two (a b : ℕ) (f : Row) : Row := fun i => f (i+a) + f (i+b)
def four (a b c d : ℕ) (f : Row) : Row := two a b f - two c d f

def iter (T : Op) : ℕ → Op
  | 0 => id
  | n+1 => fun f => T (iter T n f)

theorem iter_add (T : Op) (n m : ℕ) (f : Row) :
    iter T (n+m) f = iter T m (iter T n f) := by
  induction m with
  | zero => rfl
  | succ m ih => rw [← Nat.add_assoc, iter, iter]; dsimp only; rw [ih]

theorem two_sub (a b : ℕ) (f g : Row) :
    two a b (f-g) = two a b f - two a b g := by
  funext i
  simp only [two, Pi.sub_apply]
  ring

theorem two_comm (a b c d : ℕ) (f : Row) :
    two c d (two a b f) = two a b (two c d f) := by
  funext i
  simp only [two, Nat.add_comm, Nat.add_left_comm]
  ring

theorem two_fifth (a b : ℕ) (f : Row) (i : ℕ) :
    (5:ℤ) ∣ iter (two a b) 5 f i - two (5*a) (5*b) f i := by
  rw [show 5*a = a+a+a+a+a by omega, show 5*b = b+b+b+b+b by omega]
  simp only [iter, id_eq, two, Nat.add_comm, Nat.add_left_comm]
  omega

theorem difference_fifth (A B : Op)
    (ha : ∀ f g, A (f-g) = A f - A g)
    (hb : ∀ f g, B (f-g) = B f - B g)
    (hc : ∀ f, B (A f) = A (B f)) (f : Row) (i : ℕ) :
    (5:ℤ) ∣ iter (fun h => A h - B h) 5 f i - (iter A 5 f i - iter B 5 f i) := by
  simp only [iter, id_eq, ha, hb, hc, Pi.sub_apply]
  omega

/-- The fifth power of the observation operator modulo five. -/
theorem fifth (a b c d : ℕ) (f : Row) (i : ℕ) :
    (5:ℤ) ∣ iter (four a b c d) 5 f i - four (5*a) (5*b) (5*c) (5*d) f i := by
  have h := difference_fifth _ _ (two_sub a b) (two_sub c d) (two_comm a b c d) f i
  have h1 := two_fifth a b f i
  have h2 := two_fifth c d f i
  unfold four
  simp only [Pi.sub_apply]
  omega

theorem square (a b c d : ℕ) (f : Row) (i : ℕ) :
    (2:ℤ) ∣ four a b c d (four a b c d f) i - four (2*a) (2*b) (2*c) (2*d) f i := by
  simp only [four, two, Pi.sub_apply, two_mul,
             Nat.add_comm, Nat.add_left_comm]
  omega

theorem transfer {f g : Row} (hf : ∀ i, (2:ℤ) ∣ f i - g i)
    (a b c d i : ℕ) : (2:ℤ) ∣ four a b c d f i - four a b c d g i := by
  have ha := hf (i+a)
  have hb := hf (i+b)
  have hc := hf (i+c)
  have hd := hf (i+d)
  simp only [four, two, Pi.sub_apply]
  omega

/-- The 2^n-th power of the observation operator modulo two. -/
theorem dyadic (n a b c d : ℕ) (f : Row) (i : ℕ) :
    (2:ℤ) ∣ iter (four a b c d) (2^n) f i -
        four (2^n*a) (2^n*b) (2^n*c) (2^n*d) f i := by
  induction n generalizing f i with
  | zero => simp [iter]
  | succ n ih =>
    let q := 2^n
    let F := four a b c d
    have h1 := ih (iter F q f) i
    have h2 := transfer (ih f) (q*a) (q*b) (q*c) (q*d) i
    have h3 := square (q*a) (q*b) (q*c) (q*d) f i
    rw [pow_succ', two_mul, iter_add]
    rw [← two_mul, Nat.mul_assoc, Nat.mul_assoc, Nat.mul_assoc, Nat.mul_assoc]
    dsimp only [q, F] at h1 h2 h3
    omega

/-- Telescoping XOR of all adjacent pairs. -/
theorem telescope (j k : ℕ) (f : Row) (i : ℕ) :
    (2:ℤ) ∣ (∑ m ∈ range k, (f (i+m*j) + f (i+m*j+j))) - (f i + f (i+k*j)) := by
  induction k with
  | zero => simp; omega
  | succ k ih =>
    rw [sum_range_succ, Nat.succ_mul, ← Nat.add_assoc]
    omega

/-- Count ordered disagreements of a binary list. -/
theorem plotkin {n : ℕ} (x : Fin n → ℤ) (h : ∀ i, x i = -1 ∨ x i = 1) :
    2 * (∑ i, ∑ j, if x i = x j then (0:ℤ) else 1) ≤ (n:ℤ)^2 := by
  have he (i j : Fin n) :
      2 * (if x i = x j then (0:ℤ) else 1) = 1 - x i * x j := by
    rcases h i with h1|h1 <;> rcases h j with h2|h2 <;> rw [h1, h2] <;> norm_num
  have hh : 2 * (∑ i, ∑ j, if x i = x j then (0:ℤ) else 1)
                  = (n:ℤ)^2 - (∑ i, x i)^2 := by
    simp only [mul_sum, he, sum_sub_distrib,
               sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul, mul_one, sq]
    simp only [sum_mul]
    rw [sum_comm]
  rw [hh]
  exact sub_le_self _ (sq_nonneg _)

section Interval
variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

def W (x y : K) := x^5 - 5*y*x^3 + 5*y^2*x

def D (x t y : K) :=
    (x^4+x^3*t+x^2*t^2+x*t^3+t^4) - 5*y*(x^2+x*t+t^2) + 5*y^2
omit [LinearOrder K] [IsStrictOrderedRing K] in

theorem W_add (x y : K) : W (x+y) (x*y) = x^5+y^5 := by
  unfold W
  ring

theorem D_bound {x t y : K} (hx : 2 ≤ x) (ht : 2 ≤ t) (hy : 1 ≤ y)
    (hx' : x ≤ 4) (ht' : t ≤ 4) (hy' : y ≤ 4) : |D x t y| ≤ 2400 := by
  have x0 : 0 ≤ x := by linarith
  have t0 : 0 ≤ t := by linarith
  have y0 : 0 ≤ y := by linarith
  have bound2 : ∀ {u v : K}, 0 ≤ u → u ≤ 4 → 0 ≤ v → v ≤ 4 → u*v ≤ 16 := by
    intro u v hu hu' hv hv'
    calc
      _ ≤ (4:K)*4 := mul_le_mul hu' hv' hv (by norm_num)
      _ = 16 := by norm_num
  have xx := bound2 x0 hx' x0 hx'
  have tt := bound2 t0 ht' t0 ht'
  have xt := bound2 x0 hx' t0 ht'
  have yy := bound2 y0 hy' y0 hy'
  have bound4 : ∀ {u v : K}, 0 ≤ u → u ≤ 16 → 0 ≤ v → v ≤ 16 → u*v ≤ 256 := by
    intro u v hu hu' hv hv'
    calc
      _ ≤ (16:K)*16 := mul_le_mul hu' hv' hv (by norm_num)
      _ = 256 := by norm_num
  have x2 := mul_nonneg x0 x0
  have t2 := mul_nonneg t0 t0
  have x1 := mul_nonneg x0 t0
  have hup := mul_le_mul_of_nonneg_right hy' (show 0 ≤ x^2+x*t+t^2 by
      linarith only [x2,x1,t2])
  have hpos := mul_nonneg y0 (show 0 ≤ x^2+x*t+t^2 by linarith only [x2,x1,t2])
  unfold D
  apply abs_le.mpr
  constructor
  · linarith only [mul_nonneg x2 x2, mul_nonneg x2 x1, mul_nonneg x2 t2,
       mul_nonneg x1 t2, mul_nonneg t2 t2, mul_nonneg y0 y0, hup, xx, xt, tt]
  · linarith only [bound4 x2 xx x2 xx, bound4 x2 xx x1 xt, bound4 x2 xx t2 tt,
       bound4 x1 xt t2 tt, bound4 t2 tt t2 tt, hpos, yy]

/-- Pair sums and fifth powers control the product, with no separation
assumption between the two arguments within a pair. -/
theorem product_bound {S T P Q : K}
    (hs : 2 ≤ S) (hs' : S ≤ 4)
    (ht : 2 ≤ T) (ht' : T ≤ S)
    (hq : 1 ≤ Q) (hq' : Q ≤ 4)
    (hp : 4*P ≤ S^2) (hq'' : 4*Q ≤ T^2) :
    20*|P-Q| ≤ |W S P - W T Q| + 2400*|S-T| := by
  have he : W S P - W S Q = (5*S*(S^2-P-Q)) * (Q-P) := by
    unfold W
    ring
  have hd : W S Q - W T Q = D S T Q * (S-T) := by
    unfold W D
    ring
  have ht2 : T^2 ≤ S^2 := pow_le_pow_left₀ (by linarith) ht' 2
  have hs2 : (2:K)^2 ≤ S^2 := pow_le_pow_left₀ (by norm_num) hs 2
  have hsq : 2 ≤ S^2-P-Q := by linarith
  have hcoef : 20 ≤ 5*S*(S^2-P-Q) := by
    calc
      _ = (5:K)*2*2 := by norm_num
      _ ≤ _ := mul_le_mul (by linarith) hsq (by norm_num) (by linarith)
  calc
    _ ≤ |W S P - W S Q| := by
      rw [he, abs_mul, abs_of_nonneg (by linarith : 0 ≤ 5*S*(S^2-P-Q)), abs_sub_comm Q]
      exact mul_le_mul_of_nonneg_right hcoef (abs_nonneg _)
    _ ≤ |W S P - W T Q| + |W T Q - W S Q| := abs_sub_le _ _ _
    _ ≤ _ := by
      rw [abs_sub_comm (W T Q) (W S Q), hd, abs_mul]
      exact add_le_add le_rfl
        (mul_le_mul_of_nonneg_right (D_bound hs ht hq hs' (ht'.trans hs') hq') (abs_nonneg _))

end Interval

theorem margins :
    (2:ℕ)^19 < 3^12 ∧ (2:ℕ)^2 > 3 ∧
    (19/12/3 : ℚ) > 32768 / 65536 ∧
    (19/12/3 : ℚ) > 64 / 65536 + 65/128 + 1/256 ∧
    (1/8 - 10/128 : ℚ) / 256 > 1/2^36 ∧
    (1/24800 : ℚ) > 1/2^36 ∧ (2401:ℕ) < 10 * 300 := by norm_num

end FourForms
