import TritTrace
import Mathlib.Logic.Function.Iterate
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
Finite ingredients in PRELUDE.md and BUDGET.md.
These include recovering a fixed-grade word from the residual
trits, the quadratic energy identity for one trit convolution,
and the exact time adjustment used for the first-entry atom.
-/
namespace Collatz.Budget

open TritTrace

theorem offset_bound (w : Word) :
    degree w ≤ w.length ∧ offset w < 3 ^ w.length := by
  induction w with
  | nil => simp [degree, offset]
  | cons b w ih =>
    have hp := Nat.pow_le_pow_right (show 3 > 0 by decide) ih.1
    rw [degree, offset, List.length_cons, Nat.pow_succ]
    split <;> omega

theorem residual_bound (w : Word) :
    offset w / 3 ^ degree w < 3 ^ (w.length - degree w) := by
  apply (Nat.div_lt_iff_lt_mul (by positivity)).mpr
  rw [← Nat.pow_add, Nat.sub_add_cancel (offset_bound w).1]
  exact (offset_bound w).2

theorem residual_injection {u v : Word}
    (hl : u.length = v.length) (hd : degree u = degree v)
    (h₁ : offset u % 3 ^ degree u = offset v % 3 ^ degree v)
    (h₂ : (offset u / 3 ^ degree u) % (3 ^ (u.length - degree u)) =
      (offset v / 3 ^ degree v) % (3 ^ (v.length - degree v))) : u = v := by
  rw [Nat.mod_eq_of_lt (residual_bound u), Nat.mod_eq_of_lt (residual_bound v)] at h₂
  apply offset_injective hl hd
  have h := Nat.mod_add_div (offset u) (3 ^ degree u)
  rw [h₁, h₂, hd, Nat.mod_add_div] at h
  exact h.symm

/-- For probabilities (x,y,z) and (a,b,c), this identity gives a
quantitative version of the strict mixing test on one trit. -/
theorem trit_energy {K : Type*} [CommRing K] (x y z a b c : K) :
    (a+b+c)^2 * (x^2+y^2+z^2) -
      ((a*x+b*z+c*y)^2 + (a*y+b*x+c*z)^2 + (a*z+b*y+c*x)^2) =
      (a*b+b*c+c*a) * ((x-y)^2+(y-z)^2+(z-x)^2) := by
  ring

def T (x : ℕ) := if x % 2 = 0 then x / 2 else (3*x+1)/2

theorem undo_twos (j x : ℕ) : T^[j] (2 ^ j * x) = x := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [Function.iterate_succ_apply, Nat.pow_succ, Nat.mul_right_comm]
    have hm (a : ℕ) : T (a*2) = a := by simp [T]
    exact (congrArg (T^[j]) (hm _)).trans ih

theorem undo_gap {j x y : ℕ} (hj : 1 ≤ j) (h : 3*x+1 = 2 ^ j * y) :
    x % 2 = 1 ∧ T^[j] x = y := by
  cases j with
  | zero => omega
  | succ j =>
    rw [Nat.pow_succ, Nat.mul_right_comm] at h
    have ho : x % 2 = 1 := by omega
    have hm : T x = 2 ^ j * y := by
      rw [T, ite_eq_right (by omega), h]
      simp
    exact ⟨ho, by rw [Function.iterate_succ_apply, hm, undo_twos]⟩

private theorem two_unit (j : ℕ) : 2^j % 3 = 1 ∨ 2^j % 3 = 2 := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [Nat.pow_succ, Nat.mul_mod]
    omega

private theorem first_gap {v r : ℕ} (hv : v % 3 ≠ 0)
    (hr : r = 1 ∨ r = 2) :
    ∃ i : ℕ, 1 ≤ i ∧ i ≤ 6 ∧ (2 ^ i * v) % 9 = 3*r+1 := by
  have hor : (2*v) % 9 = 3*r+1 ∨ (4*v) % 9 = 3*r+1 ∨
      (8*v) % 9 = 3*r+1 ∨ (16*v) % 9 = 3*r+1 ∨
      (32*v) % 9 = 3*r+1 ∨ (64*v) % 9 = 3*r+1 := by
    have hs : v%9=1 ∨ v%9=2 ∨ v%9=4 ∨ v%9=5 ∨ v%9=7 ∨ v%9=8 := by
      have hz := Nat.mod_mul_right_mod v 3 3
      change (v % 9) % 3 = v % 3 at hz
      omega
    rw [Nat.mul_mod 2 v, Nat.mul_mod 4 v, Nat.mul_mod 8 v, Nat.mul_mod 16 v,
      Nat.mul_mod 32 v, Nat.mul_mod 64 v]
    rcases hs with k|k|k|k|k|k <;> rcases hr with h|h <;> rw [k,h] <;> decide
  rcases hor with h | h | h | h | h | h
  · exact ⟨1, by decide, by decide, h⟩
  · exact ⟨2, by decide, by decide, h⟩
  · exact ⟨3, by decide, by decide, h⟩
  · exact ⟨4, by decide, by decide, h⟩
  · exact ⟨5, by decide, by decide, h⟩
  · exact ⟨6, by decide, by decide, h⟩

theorem two_odd_steps {v d : ℕ} (hv : v % 3 ≠ 0) (hd : 7 ≤ d) :
    ∃ x : ℕ, x % 2 = 1 ∧ x < 2 ^ d * v ∧ T^[d] x = v := by
  let r := (2 ^ d * v) % 3
  have hr : r = 1 ∨ r = 2 := by
    have hm : v % 3 = 1 ∨ v % 3 = 2 := by omega
    unfold r
    rw [Nat.mul_mod]
    rcases two_unit d with h | h <;> rcases hm with k | k <;> rw [h,k] <;> decide
  obtain ⟨i, hi, hi', he⟩ := first_gap hv hr
  let y := (2 ^ i * v - 1) / 3
  have hy : 3*y+1 = 2 ^ i * v := by unfold y; omega
  have hry : y % 3 = r := by unfold y; omega
  have he' : (2 ^ i * v) % 3 = 1 := by omega
  have hs : d-i+i=d := Nat.sub_add_cancel (by omega)
  have ha : 2 ^ (d-i) * (2 ^ i * v) = 2 ^ d * v := by
    rw [← Nat.mul_assoc, ← Nat.pow_add, hs]
  have hr' : 2 ^ (d-i) % 3 = r := by
    have hh := congrArg (fun n : ℕ ↦ n % 3) ha
    change (2 ^ (d-i) * (2 ^ i * v)) % 3 = r at hh
    rw [Nat.mul_mod, he', Nat.mul_one, Nat.mod_mod] at hh
    exact hh
  have hj : (2 ^ (d-i) * y) % 3 = 1 := by
    rw [Nat.mul_mod, hr', hry]
    rcases hr with h | h <;> rw [h]
  let x := (2 ^ (d-i) * y - 1) / 3
  have hx : 3*x+1 = 2 ^ (d-i) * y := by unfold x; omega
  obtain ⟨ho,ho'⟩ := undo_gap (by omega) hx
  refine ⟨x,ho,?_,?_⟩
  · have hlt : 2 ^ (d-i) * y < 2 ^ d * v := by
      rw [← ha]
      exact Nat.mul_lt_mul_of_pos_left (by omega) (by positivity)
    omega
  · have hm := Function.iterate_add_apply T i (d-i) x
    rw [show i+(d-i)=d by omega, ho'] at hm
    exact hm.trans (undo_gap hi hy).2

def Enters (S : ℕ → Prop) (v h : ℕ) : Prop :=
  S (T^[h] v) ∧ ∀ j, j < h → ¬ S (T^[j] v)

theorem entry_shift {S : ℕ → Prop} (hf : ∀ x, S x → S (T x))
    {v h n : ℕ} (hh : 0 < h) (he : Enters S (T^[n] v) h) :
    Enters S v (n+h) := by
  have forward : ∀ a i j, i ≤ j → S (T^[i] a) → S (T^[j] a) := by
    intro a i j hij hi
    induction j, hij using Nat.le_induction with
    | base => exact hi
    | succ j _ ih => rw [Function.iterate_succ_apply']; exact hf _ ih
  constructor
  · rw [Nat.add_comm, Function.iterate_add_apply]
    exact he.1
  · intro i hi hx
    by_cases hn : i ≤ n
    · exact he.2 0 hh (forward v i n hn hx)
    · have hm := Function.iterate_add_apply T (i-n) n v
      rw [Nat.sub_add_cancel (by omega)] at hm
      exact he.2 (i-n) (by omega) (hm ▸ hx)

#print axioms residual_injection
#print axioms trit_energy
#print axioms two_odd_steps
#print axioms entry_shift
end Collatz.Budget
