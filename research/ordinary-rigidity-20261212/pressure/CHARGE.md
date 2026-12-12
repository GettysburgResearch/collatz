# Positive signed mass from three intervals

[Charge.lean](Charge.lean) proves a finite form of the positivity
argument used in [HARDY](../ramanujan/HARDY.md). In particular
the signed lower bound in the earlier Lean equivalence can be
replaced with an ordinary lower density. No logarithmic density
or logarithmic integration is required.

Write \(C\) for any forward and backward invariant class on the
positive integers, \(N(X)\) for its count up to X and
\[
 H(X)=\sum_{i\in C,\ i\le X}\frac1i,\qquad
 B(X)=\sum_{i\in C,\ i\le X}
          \left(\frac{3\mathbf1_{i\equiv2\bmod 3}}{2i-1}
                    -\frac1{2i}\right),\qquad
 L(X)=H(2X)-H(X).
\]
The coefficient in parentheses is precisely the seed in HARDY.
At integer X the exact flux identity is
\[
     2B(3X)=2H(2X)-H(X)-H(3X).
\]
Indeed the positive part comes from odd inputs through \(2X\),
and the even part of \(H(2X)\) is \(H(X)/2\). Rearrange as
\[
     H(4X)-H(3X)=L(2X)-L(X)+2B(3X).
\]
Use the three scales \(3X,4X,5X\). The intervals \((9X,12X]\),
\((12X,16X]\), \((15X,20X]\) together cover \((9X,18X]\).
Putting \(R(X)=L(3X)+L(4X)+L(5X)\) gives
\[
     L(9X)\le R(2X)-R(X)+2[B(9X)+B(12X)+B(15X)].
\]
On the other hand
\[
     L(9X)\ge\frac{N(18X)-N(9X)}{18X}.
\]
If \(N(9X)/(9X)\ge d>0\) and all three B terms are at most
\(d/24\), it follows that
\[
   V(2X)\le V(X)-d/4,\qquad V(X)=N(9X)/(9X)-R(X)\ge -3 .
\]
This is impossible on all sufficiently large doublings. Thus a
uniform lower density d forces arbitrarily late signed partial
sums above \(d/24\).

The Tail input of [Hardy.lean](../ramanujan/Hardy.lean) makes
these partial sums Cauchy, by testing on the invariant class
inside the finite set of possible output values. The formal
proof gets a uniform eventual lower bound \(d/48\).
The theorem OrdinaryCharge.equivalence consequently needs
only Tail and DensityInput as hypotheses. DensityInput follows
from the lower bound for visiting an odd unit in
[RELATIVE §1](../ramanujan/RELATIVE.md), since any nonempty
invariant class contains such a unit. This last input and the
analytic estimates supplying Tail are external to the Lean
proof. In particular no vanishing for the nontrivial coefficients
of the iterated seed is assumed as a theorem.

