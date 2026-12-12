import Std

/-!
Integer steps for nearest-neighbor separation at an intermediate floor.
The distributional transfer, large-deviation bounds, and logarithmic
separation of actual clocks are external.
-/
namespace Pointwise63.Floor

/-- First crossing by an ideal multiplicative walk.
    Scaling X and H by the same positive integer is allowed. -/
def First (X H : Nat) (q : Nat → Nat) (r : Nat) : Prop :=
  3^(q r) * X < 2^r * H ∧ ∀ s < r, 2^s * H ≤ 3^(q s) * X

theorem compare {X H l r : Nat} {p q : Nat → Nat}
    (p0 : p 0 = 0) (q0 : q 0 = 0) (above : H ≤ X)
    (mono : ∀ i j, i ≤ j → p i ≤ p j)
    (extra : ∀ i > 0, q i = p i + 1)
    (left : First X H p l) (right : First X H q r) :
    0 < l ∧ l ≤ r ∧ p l + 1 ≤ q r := by
  have a : 0 < l := by
    apply Classical.byContradiction
    intro z
    have h := left.1
    rw [show l = 0 by omega,p0] at h
    simp at h
    omega
  have b : 0 < r := by
    apply Classical.byContradiction
    intro z
    have h := right.1
    rw [show r = 0 by omega,q0] at h
    simp at h
    omega
  have c : l ≤ r := by
    apply Classical.byContradiction
    intro h
    have t := left.2 r (by omega)
    have v := right.1
    rw [extra r b,Nat.pow_succ,Nat.mul_comm (3^p r),Nat.mul_assoc] at v
    omega
  have := mono _ _ c
  rw [extra r b]
  omega

def clip (lo width q : Nat) := min width (q-lo)

theorem gain {lo width p q : Nat} (ord : p + 1 ≤ q) :
    clip lo width p + (if lo ≤ p ∧ p < lo+width then 1 else 0)
          ≤ clip lo width q := by
  unfold clip
  split <;> omega

theorem charge (lo width p q : Nat) :
    clip lo width q ≤ clip lo width p + (if p = q then 0 else width) := by
  unfold clip
  split <;> omega

def InBand (H x : Nat) := H ≤ 2*x ∧ x < H

theorem one_scale {H x j k : Nat} (a : InBand H (2^j*x))
    (b : InBand H (2^k*x)) : j = k := by
  unfold InBand at *
  have strict (u v : Nat) (lt : u < v) : 2*(2^u*x) ≤ 2^v*x := by
    rw [←Nat.mul_assoc,Nat.mul_comm 2,←Nat.pow_succ]
    exact Nat.mul_le_mul_right x (Nat.pow_le_pow_right (by decide) lt)
  by_cases h : j < k
  · have := strict _ _ h
    omega
  by_cases e : k < j
  · have := strict _ _ e
    omega
  omega

/-- If both low labels come from the same high band by lifting along
    doublings, the doubling edge preserves them. -/
theorem double {H x j k : Nat} {f : Nat → Bool}
    (a : InBand H (2^j*x)) (b : InBand H (2^k*(2*x)))
    (u : f x = f (2^j*x)) (v : f (2*x) = f (2^k*(2*x))) : f (2*x) = f x := by
  have eq : 2^k * (2*x) = 2^(k+1)*x := by rw [Nat.pow_succ,Nat.mul_assoc]
  rw [eq] at b v
  rw [u,v,one_scale a b]

end Pointwise63.Floor

#print axioms Pointwise63.Floor.compare
#print axioms Pointwise63.Floor.gain
#print axioms Pointwise63.Floor.charge
#print axioms Pointwise63.Floor.double
