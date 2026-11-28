# A smaller positive integer with prescribed relative clock and odd count

Let \(T\) be the positive shortcut map and \(Q_j(x)\) its odd count
through the first \(j\) departures. Choose \(n\) uniformly from the
integers in \([X,2X)\). For integers \(t\ge0\) and \(r\ge0\), put
\[
       A=3^r2^{-t},\qquad m(n)=\lfloor A n\rfloor .
\]
Assume \(X\ge2^{t+1}\), so all the compared states are positive.
For every integer \(J\ge1\), except with probability
\[
 C\min\!\left(1,
       \sqrt{\frac{1+t+(r-t/2)^2}{J+1}}\right)
                      +O(2^{t+J}/X),                                  \tag{1}
\]
the following two literal equalities hold:
\[
 T^{t+J}(n)=T^J(m(n)),\qquad
 Q_{t+J}(n)=r+Q_J(m(n)).                                             \tag{2}
\]
Thus (2) also holds after any common extension of the deadline.

For \(r=\lfloor t/2\rfloor\), \(t\to\infty\), and
\(t=o(\log X)\), take \(J=\lfloor(\log_2 X)/2\rfloor\).
The failure tends to zero although the starting height ratio
\(3^r/2^t\to0\). For small fixed \(t/\log X\) the quantitative
error is of square-root order in this fraction. This comparison specifies
the two physical sources, the clock difference and the odd-count
difference before drawing the source. On a hypothetical escaping component,
the corrected height \(\xi(x)\), characterized along an orbit by
\(\xi(T^j x)=3^{Q_j(x)}2^{-j}\xi(x)\), therefore satisfies
\(\xi(m(n))=A\xi(n)\) on the event in (2).

The scalar input is [Weaver 124 v1, Lemma 2 and its cited Leen
estimate](https://rstation.ai/problems/collatz/papers/124/v1). The prior
bound for a single fixed displacement already directly implies
density-one counted fusion of \(n,n+h\), uniformly for deterministic
\(|h|=X^{o(1)}\). A simultaneous every-member block has a different
quantifier. The calculation below uses the scalar result at a nonzero
initial grade, on the two true affine lines after the first clock.

## Conditional comparison

Write \(n=2^t s+b\), \(0\le b<2^t\). A fixed residue \(b\) determines
its entire parity word and grade \(q=Q_t(b)\), with the usual
extension \(T(0)=0\). For \(u=T^t(b)\) and
\(v=\lfloor 3^r b/2^t\rfloor\), the two states to compare are
\[
             3^q s+u,\qquad 3^r s+v.                              \tag{3}
\]
Give these states initial formal odd counts \(q,r\), respectively.
Their literal later counted equality is precisely (2).

The scalar estimate says that if the lower-count state is the Haar
anchor \(z\), the other is \(3^k z+c\) with excess count \(k\ge0\),
and \(U=|c|/3^k\), the probability of no counted fusion by \(J\)
is at most
\[
 \min\{1,C\sqrt{(1+k^2+\log(2+U))/(J+1)}\}.                    \tag{4}
\]
At equal counts interchange the states if necessary to use the smaller
state. Conditional on \(b\), the lower-count line in (3) has odd
coefficient of \(s\); its residues modulo \(2^J\) are a permutation
on each full block of \(2^J\) quotients. Its finite source law costs
\(O(2^{t+J}/X)\) in total variation uniformly in \(b\). The event
in (4) through \(J\) is determined by the anchor modulo \(2^J\):
given both parity words, equality of final formal counts makes the two
endpoint slopes equal.

Here \(k=|q-r|\). Let \(B\) be the positive affine intercept of the
first word, allowing zero for the all-even word. We have
\(u=3^q b/2^t+B\) and \(0\le B\le (3/2)^t-1\) by induction. For
\(q\ge r\) use \(c=u-3^{q-r}v\), and for \(q<r\) use
\(c=v-3^{r-q}u\). In both cases \(U\le1+B\), so its logarithm
costs \(O(1+t)\). A uniform binary residue makes \(q\) exactly
binomial \((t,1/2)\). Averaging the bounded estimate (4) over residues
costs another \(O(2^t/X)\), and concavity of the square root gives (1).

Two variations use the same proof. One can replace \(m(n)\) by
\(3^r\lfloor n/2^t\rfloor\) when \(0\le r\le t\); replacing
\(v\) by zero costs only \(O(1+t)\) in the logarithmic offset bound.
Thus the reference may ignore all \(t\) low binary digits and still
give the same literal common future and calibrated grades for most
sources. Secondly, on **one specified low binary word** of grade \(q\)
the same conditional estimate holds with \((q-r)^2\) replacing
\(t+(r-t/2)^2\) in the contribution from the grade difference, while
the logarithmic offset still costs \(O(1+t)\). Its finite error is
relative to the population in that residue, however rare the residue is
before conditioning.

## The remaining physical scale

The scales in (2) are \(3^r2^{-t}\). They form a countable group under
ratios. Although the unrestricted group is dense among positive reals,
agreement at its elements need not give agreement for almost every real
dilation. The interpolated label \(u\mapsto f(\lfloor Xu\rfloor)\)
does not have an available modulus of continuity uniform in \(X\) for
macroscopic shifts in \(u\). Averaging over a continuous interval of
dilations as if it were covered by the calibrated comparisons would
therefore be an unjustified change of scale.
