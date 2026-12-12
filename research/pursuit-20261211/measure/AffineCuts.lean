import Orbit12Clocks

/-!
Cleared affine comparisons. W is written in physical bit order.
S/T is the external slope multiplied by the clock ratio 2^l.
C/T is the external translation multiplied by that same ratio.
-/
namespace AffineCuts

open Orbit12.Clocks

variable {u v a r : Word} {P Q B S T C : Int}

structure Align (u v : Word) (P Q B S T C : Int) : Prop where
  slope : T * (3:Int)^wt v * P = S * 3^wt u * Q
  offset : T * (3:Int)^wt v * B =
    S * Q * num u - T * Q * num v + Q * 2^u.length * C

theorem from_lift (X Y : Int)
    (line : Q * Y = P * X + B)
    (slope : T * (3:Int)^wt v * P = S * 3^wt u * Q)
    (ends : T * ((3:Int)^wt v*Y + num v) =
      S * (3^wt u * X + num u) + 2^u.length * C) :
    Align u v P Q B S T C := by
  refine ⟨slope, ?_⟩
  have e1 := congrArg (fun z : Int => Q*z) ends
  have e2 := congrArg (fun z : Int => T*3^wt v*z) line
  have e3 := congrArg (fun z : Int => z*X) slope
  grind

/-- Exact real target after the common initial block, including the
nonzero translation. The right side is controlled by the two tails. -/
theorem target (h : Align (a++u) (a++v) P Q B S T C) :
    T * 3^wt v * (3^wt a * B - (P-Q) * num a) =
    (2:Int)^a.length * (S * Q * num u - T * Q * num v + Q * 2^u.length * C) := by
  obtain ⟨hs,ho⟩ := h
  simp only [List.length_append, wt_append, Int.pow_add, num_append] at ho hs
  have pos : 0 < (3:Int)^wt a := Int.pow_pos (by decide)
  have rel : T * 3^wt v * P = S * 3^wt u * Q := by
    apply Int.eq_of_mul_eq_mul_left (Int.ne_of_gt pos)
    grind
  have rr := congrArg (fun z : Int => z * num a) rel
  grind

theorem overlapping (h : Align u (u++r) Q Q 0 S T C) (hq : Q ≠ 0) :
    S = T * 3^wt r ∧ C = T * num r := by
  obtain ⟨hs,ho⟩ := h
  rw [wt_append,Int.pow_add] at hs ho
  have pos : 0 < (3:Int)^wt u := Int.pow_pos (by decide)
  have pos2 : 0 < (2:Int)^u.length := Int.pow_pos (by decide)
  have e : S = T * 3^wt r := by
    apply Int.eq_of_mul_eq_mul_left hq
    apply Int.eq_of_mul_eq_mul_left (Int.ne_of_gt pos)
    grind
  refine ⟨e,?_⟩
  rw [num_append,e] at ho
  apply Int.eq_of_mul_eq_mul_left hq
  apply Int.eq_of_mul_eq_mul_left (Int.ne_of_gt pos2)
  grind

#print axioms from_lift
#print axioms target
#print axioms overlapping

end AffineCuts
