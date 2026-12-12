import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
A separated forward-invariant set for the two affine branches
has no distinct points differing by an integer. After projection
modulo integers its iterates by multiplication by 3 are disjoint.
The argument works in any commutative ring where the branch maps
are specified and division by two is unique.
-/
namespace Erasure.Wandering

variable {R : Type} [CommRing R]

structure Branches (R : Type) [CommRing R] where
  E : R → R
  O : R → R
  S : R → Prop
  two : ∀ {x y : R}, 2*x = 2*y → x=y
  even : ∀ x, 2*E x = x
  odd : ∀ x, 2*O x = 3*x+1
  e : ∀ {x}, S x → S (E x)
  o : ∀ {x}, S x → S (O x)
  sep : ∀ {x y}, S x → S y → O x ≠ E y

namespace Branches

variable (b : Branches R)
include b

lemma four {x y : R} (h : 4*x=4*y) : x=y :=
  b.two (b.two (by linear_combination h))
lemma eight {x y : R} (h : 8*x=8*y) : x=y :=
  b.two (b.four (by linear_combination h))

lemma near {x y : R} (hx : b.S x) (hy : b.S y) (h : y=x+1) : False := by
  apply b.sep (b.e (b.e hx)) (b.e (b.o hy))
  apply b.eight
  linear_combination 4 * b.odd (b.E (b.E x)) + 6 * b.even (b.E x)
    + 3 * b.even x - 4 * b.even (b.E (b.O y)) - 2 * b.even (b.O y)
    - b.odd y - 3 * h

lemma step01 (x : R) : 4*b.O (b.E x) = 3*x+2 := by
  linear_combination 2 * b.odd (b.E x) + 3 * b.even x

lemma step10 (x : R) : 4*b.E (b.O x) = 3*x+1 := by
  linear_combination 2 * b.even (b.O x) + b.odd x

theorem positive (n : ℕ) (hn : 0 < n) {x y : R}
    (hx : b.S x) (hy : b.S y) (h : y=x+n) : False := by
  induction n using Nat.strong_induction_on generalizing x y with
  | ind n ih =>
    by_cases h1 : n = 1
    · subst n
      exact b.near hx hy (by simpa using h)
    by_cases he : n%2 = 0
    · apply ih (n/2) (by omega) (by omega) (b.e hx) (b.e hy)
      have ee : 2 * ((n/2 : ℕ) : R) = n := by
        simpa using congrArg (fun k : ℕ => (k : R)) (show 2 * (n/2) = n by omega)
      apply b.two
      linear_combination b.even y - b.even x + h - ee
    by_cases hr : n%4 = 3
    · let m := (3*n-1)/4
      apply ih m (by unfold m; omega) (by unfold m; omega) (b.o (b.e hx)) (b.e (b.o hy))
      have ee : 4 * (m : R) + 1 = 3*n := by
        simpa using congrArg (fun k : ℕ => (k : R)) (show 4 * m + 1 = 3*n by unfold m; omega)
      apply b.four
      linear_combination b.step10 y - b.step01 x + 3 * h - ee
    · let m := (3*n+1)/4
      apply ih m (by unfold m; omega) (by unfold m; omega) (b.e (b.o hx)) (b.o (b.e hy))
      have ee : 4 * (m : R) = 3*n+1 := by
        simpa using congrArg (fun k : ℕ => (k : R)) (show 4 * m = 3*n + 1 by unfold m; omega)
      apply b.four
      linear_combination b.step01 y - b.step10 x + 3 * h - ee

theorem integer (n : ℤ) {x y : R}
    (hx : b.S x) (hy : b.S y) (h : y=x+n) : n=0 := by
  by_cases hp : n > 0
  · exfalso
    apply b.positive n.toNat (by omega) hx hy
    rw [← Int.cast_natCast, Int.toNat_of_nonneg (by omega)]
    exact h
  by_cases hn : n < 0
  · exfalso
    apply b.positive (-n).toNat (by omega) hy hx
    rw [← Int.cast_natCast, Int.toNat_of_nonneg (by omega), Int.cast_neg]
    linear_combination -h
  omega

lemma trit (k : ℕ) (ih : ∀ (m : ℤ) {u v : R}, b.S u → b.S v →
    v=3^k*u+m → k=0 ∧ m=0) (n : ℤ) (hn : n ≠ 0) {x y : R}
    (hx : b.S x) (hy : b.S y) (h : y=3^(k+1)*x+n) : False := by
  induction nn : n.natAbs using Nat.strong_induction_on generalizing x y n with
  | ind r rec =>
    by_cases he : n%2 = 0
    · apply rec (n/2).natAbs (by omega) (n/2) (by omega) (b.e hx) (b.e hy) _ rfl
      have ee : 2 * ((n/2 : ℤ) : R) = n := by
        simpa using congrArg (fun i : ℤ => (i : R)) (show 2*(n/2)=n by omega)
      apply b.two
      linear_combination b.even y - 3^(k+1) * b.even x + h - ee
    have ho : (3:ℤ)^k%2=1 := by
      clear h ih rec
      induction k with
      | zero => decide
      | succ k hk =>
        rw [pow_succ]
        omega
    let m := (n-3^k)/2
    have hee : 2 * (m : R) + 3^k = n := by
      simpa using congrArg (fun i : ℤ => (i : R))
        (show 2*m+3^k=n by unfold m; omega)
    have eq : b.E y = 3^k*b.O x + m := by
      apply b.two
      linear_combination b.even y - 3^k * b.odd x + h - hee
    have hm := ih m (b.o hx) (b.e hy) eq
    rw [hm.1, hm.2, pow_zero, one_mul, Int.cast_zero, add_zero] at eq
    exact b.sep hx hy eq.symm

theorem no_alias (k : ℕ) (n : ℤ) {x y : R} (hx : b.S x) (hy : b.S y)
    (h : y=3^k*x+n) : k=0 ∧ n=0 := by
  induction k generalizing n x y with
  | zero => exact ⟨rfl,b.integer n hx hy (by simpa using h)⟩
  | succ k ih =>
    exfalso
    by_cases hn : n = 0
    · subst n
      let m := (1 - (3 : ℤ)^(k+1))/2
      have hp : (3 : ℤ)^(k+1) ≥ 3 ∧ (3 : ℤ)^(k+1)%2=1 := by
        clear h ih m
        induction k with
        | zero => decide
        | succ k hk =>
          rw [pow_succ _ (k+1)]
          omega
      apply b.trit k ih m (by unfold m; omega) (b.o hx) (b.o hy)
      have he : 2 * (m : R) + 3^(k+1) = 1 := by
        simpa using congrArg (fun i : ℤ => (i : R))
          (show 2*m+3^(k+1)=1 by unfold m; omega)
      rw [Int.cast_zero,add_zero] at h
      apply b.two
      linear_combination b.odd y - 3^(k+1) * b.odd x + 3 * h - he
    exact b.trit k ih n hn hx hy h

end Branches
end Erasure.Wandering
