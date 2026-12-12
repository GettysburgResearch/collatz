import Pointwise63Window

/-!
A compressed label of a rational path yields a simultaneous
reflected integer path at the very same two clocks.
-/
namespace Pointwise63.Reflected
open Pointwise63Window

theorem reflectPath {D s d : Nat} (hd : D % 2 = 1)
    {p x b y : Int}
    (link : p + (D:Int)*x = 2^s*b)
    (cnt : odds D p s = d)
    (endpt : run D p s = (D:Int)*y) :
    odds 1 (-x) s = d ∧
    (D:Int)*run 1 (-x) s = (D:Int)*y - 3^d*b := by
  have h := lift hd p (-b) s
  have e : p + 2^s*(-b) = (D:Int)*(-x) := by
    rw [Int.mul_neg,Int.mul_neg]; omega
  rw [e,(run_scale hd (-x) s).1,(run_scale hd (-x) s).2,endpt,cnt,
      Int.mul_neg] at h
  exact ⟨h.2, by rw [Int.sub_eq_add_neg]; exact h.1⟩

theorem reflectPower {l s d : Nat} {p x b y : Int}
    (link : p + (3:Int)^l*x = 2^s*b)
    (cnt : odds (3^l) p s = l+d)
    (endpt : run (3^l) p s = (3:Int)^l*y) :
    odds 1 (-x) s = l+d ∧ run 1 (-x) s = y - 3^d*b := by
  have hd : (3:Nat)^l % 2 = 1 := by
    clear link cnt endpt
    induction l with
    | zero => rfl
    | succ n ih => rw [Nat.pow_succ,Nat.mul_mod,ih]
  have e : ((3^l:Nat):Int) = (3:Int)^l := by simp
  have h := reflectPath hd (x:=x) (p:=p) (y:=y) (b:=b)
    (by rw [e]; exact link) cnt (by rw [e]; exact endpt)
  rw [e,Int.pow_add,Int.mul_assoc,← Int.mul_sub] at h
  exact ⟨h.1,Int.eq_of_mul_eq_mul_left (Int.ne_of_gt (Int.pow_pos (by decide : (3:Int)>0))) h.2⟩

theorem basePrefix {D p s b x : Nat}
    (eq : p + D * x = 2^s * b) (small : p < D) :
    (2^s * b) / D = x := by
  rw [← eq, Nat.add_mul_div_left _ _ (show 0 < D by omega),
      Nat.div_eq_of_lt small, Nat.zero_add]

end Pointwise63.Reflected

#print axioms Pointwise63.Reflected.reflectPath
#print axioms Pointwise63.Reflected.reflectPower
#print axioms Pointwise63.Reflected.basePrefix
