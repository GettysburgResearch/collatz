import Linear
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Finite law comparison and arithmetic of the cut in DIRECTIONS.
All laws below are raw mass functions on a finite alphabet.
-/
namespace Erasure.Directions
open Linear Finset
noncomputable section

def dist {G : Type} [Fintype G] (f g : G → ℝ) := ∑ x, |f x - g x|

theorem compare {G : Type} [Fintype G]
    (P Q R : G ≃ G) (h : ∀ x, P (R x) = Q x)
    (f g f' g' u v : G → ℝ) (hp : ∀ x, f' (P x) = f x)
    (hq : ∀ x, g' (Q x) = g x) :
    dist u (u ∘ R) ≤ dist g u + dist f u + dist g' v + dist f' v := by
  have hs : ∀ x, |u x - u (R x)| ≤ |g x - u x| + |f (R x) - u (R x)|
      + |g' (Q x) - v (Q x)| + |f' (Q x) - v (Q x)| := by
    intro x
    have hh : f' (Q x) = f (R x) := by rw [←h, hp]
    rw [hh, hq]
    apply abs_sub_le_iff.mpr
    have h₁ := abs_le.mp (le_refl |g x - u x|)
    have h₂ := abs_le.mp (le_refl |f (R x) - u (R x)|)
    have h₃ := abs_le.mp (le_refl |g x - v (Q x)|)
    have h₄ := abs_le.mp (le_refl |f (R x) - v (Q x)|)
    constructor <;> linarith
  unfold dist
  simp only [Function.comp_apply]
  have t := sum_le_sum (s := Finset.univ) (fun x _ => hs x)
  simp only [sum_add_distrib] at t
  rw [Equiv.sum_comp R (fun x => |f x - u x|),
      Equiv.sum_comp Q (fun x => |g' x - v x|),
      Equiv.sum_comp Q (fun x => |f' x - v x|)] at t
  exact t

/-- Changing the initial slope A to A + 2^r w after a shift by
D leaves the new low word unchanged. Pull back the changed
endpoint by the old lift. The source displacement is 3^g w D. -/
theorem swap (r y A w D : ℕ) :
    oddCount r (y+(A+2^r*w)*D) = oddCount r (y+A*D) ∧
    steps T r (y+(A+2^r*w)*D) = steps T r ((y+2^r*(w*D))+A*D) ∧
    steps T r (y+2^r*(w*D)) = steps T r y + 3^(oddCount r y)*w*D ∧
    oddCount r (y+2^r*(w*D)) = oddCount r y := by
  have e : y+(A+2^r*w)*D = y+A*D+2^r*(w*D) := by ring
  rw [e, (block r (y+A*D) (w*D)).1, (block r y (w*D)).2,
      (block r y (w*D)).1]
  exact ⟨rfl, by congr 1; ring, by ring, rfl⟩

theorem odd_output (g w D : ℕ) (hw : w%2=1) (hd : D%2=1) :
    (3^g*w*D)%2=1 := by
  have h : 3^g%2=1 := by
    induction g with
    | zero => rfl
    | succ g ih => rw [pow_succ, Nat.mul_mod, ih]
  rw [Nat.mul_mod,hd,Nat.mul_mod (3^g) w,hw,h]

/-- An actual common translation after shifting the clocks gives
a uniform reference and no change in the other relative data. -/
theorem reference (s t x y c d k : ℕ) :
    let a := 3^(oddCount s x)*c
    let b := 3^(oddCount t y)*d
    steps T s (x+2^s*(c*k)) = steps T s x + a*k ∧
    b * steps T s (x+2^s*(c*k)) + a * steps T t y =
      b * steps T s x + a * steps T t (y+2^t*(d*k)) := by
  dsimp only
  rw [(block s x (c*k)).2, (block t y (d*k)).2]
  constructor <;> ring

#print axioms compare
#print axioms swap
#print axioms odd_output
#print axioms reference
end
end Erasure.Directions
