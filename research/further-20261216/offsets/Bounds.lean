import Std

/-!
Arithmetic last steps of CLASSES.md. s,t,r count divisions by 2.
d is floor(1000 log₂ D), h is ceil(1000 log₂ x_l).
The inequalities are hypotheses. This file imports no version of abc.
-/
namespace OffsetBounds

theorem noHigherReturn (s t d : Nat)
    (ht : t > 0) (hfirst : d ≤ 1585*s) (hlast : 706*t ≤ d)
    (hcomp : 1415*s + 2*d ≤ 1588*t) : False := by
  omega

theorem noThreeSquares (s t r d : Nat)
    (hr : r ≥ 10000) (hfirst : d ≤ 1585*s) (hlast : 414*r ≤ d)
    (hpair : 2000*s + d ≤ 1585*t + 4000)
    (hnext : 2000*t + d ≤ 1585*r + 4000) : False := by
  omega

theorem clocksSeparate (s t d : Nat)
    (ht : t ≥ 10000) (hlast : 414*t ≤ d)
    (hpair : 2000*s + d ≤ 1585*t + 4000) : 1000*s < 586*t := by
  omega

theorem growth (s t d h : Nat)
    (ht : t ≥ 10000) (hfirst : d ≤ 1585*s)
    (hrad : 1999*t ≤ d + 1000*t + h + 1)
    (hpair : 2000*s + d ≤ 1000*t + h + 4000) : 386*t < h := by
  omega

#print axioms noHigherReturn
#print axioms noThreeSquares
#print axioms clocksSeparate
#print axioms growth
end OffsetBounds
