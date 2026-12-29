import Induction

/-!
Preserve both clocks at signed endpoints. Adding 2^b*d to the source
adds 3^a*d to the target. The lift here also preserves the two residue
indices. No assumption about the sign of an intermediate state is needed.
-/
namespace CapThree
set_option autoImplicit false
set_option maxHeartbeats 2000000

inductive Signed : Int → Int → Nat → Nat → Prop where
  | refl (x) : Signed x x 0 0
  | step {x y z : Int} {k a b : Nat} : k ≤ 3 → 4*y + 1 = 3^k * (2*x+1) →
      Signed y z a b → Signed x z (a+k) (b+1)

theorem Timed.translate {x y a b} (h : Timed x y a b) (d : Int) :
    Signed (x+2^b*d) (y+3^a*d) a b := by
  induction h generalizing d with
  | refl => simp only [Int.pow_zero]; exact .refl _
  | @step x y z k a b hk he _ ih =>
    rw [Int.pow_add 3 a k, Int.mul_assoc ((3 : Int)^a)]
    apply Signed.step hk _ (ih (3^k*d))
    have E : (4 : Int)*y+1 = 3^k*(2*(x : Int)+1) := by
      have eq := congrArg Int.ofNat he
      simpa [Int.ofNat_eq_natCast, Int.natCast_pow] using eq
    rw [Int.pow_succ]
    grind

private theorem grow {z t p : Int} (ht : 0 ≤ t) (hz : 0 < z+t)
    (hp : 0 < p) : 0 < z+p*t := by
  have := Int.mul_le_mul_of_nonneg_left (show 1 ≤ p by omega) ht
  rw [Int.mul_one,Int.mul_comm] at this
  omega

theorem solveSigned {t : ByteArray} (ok : checked t = true)
    (x y : Int) (a b c i j : Nat) (hy3 : y%3 ≠ 0)
    (hc : 0 < c) (he : 2^(b+1)*y = 3^a*(2*x+1)+c)
    (hi : i < 200) (hj : j < 180) (cell : Cell 20 20 i j (3^a) (2^(b+1)) c)
    (bit : readHit t i j (x%64).toNat (y%243).toNat = true) :
    Signed x y a b := by
  let w : Int := x.natAbs + (y.natAbs : Int) + 1
  let d : Int := 15552*w
  have hd : 0 ≤ d := by unfold d w; omega
  have hx : 0 < x+2^b*d := grow hd (by unfold d w; omega) (Int.pow_pos (by decide))
  have hy : 0 < y+3^a*d := grow hd (by unfold d w; omega) (Int.pow_pos (by decide))
  let X := (x+2^b*d).toNat
  let Y := (y+3^a*d).toNat
  have ex : (X : Int) = x+2^b*d := Int.toNat_of_nonneg (by omega)
  have ey : (Y : Int) = y+3^a*d := Int.toNat_of_nonneg (by omega)
  have ex' : (X : Int) = x+15552*(2^b*w) := by rw [ex]; unfold d; ac_rfl
  have ey' : (Y : Int) = y+15552*(3^a*w) := by rw [ey]; unfold d; ac_rfl
  have lifted : 2^(b+1)*Y = 3^a*(2*X+1)+c := by
    apply Int.ofNat_inj.mp
    simp only [Int.natCast_mul, Int.natCast_pow, Int.natCast_add, ex, ey]
    change (2 : Int)^(b+1)*(y+3^a*d) = 3^a*(2*(x+2^b*d)+1)+c
    rw [Int.pow_succ] at he ⊢
    grind
  simp only [checked,Bool.and_eq_true] at ok
  rw [show (x%64).toNat=X%64 by omega, show (y%243).toNat=Y%243 by omega] at bit
  have path := solveCells ok.1.2 ok.2 X Y a b c i j (by omega) (by omega)
    (by omega) hc lifted hi hj cell bit
  have res := path.translate (-d)
  simpa only [ex, ey, Int.mul_neg, Int.add_neg_cancel_right] using res

#print axioms CapThree.solveSigned
end CapThree
