# Individual supercentral grades, including the critical slope

**Proposed written theorem, using the written inputs below.**
Let \(T(2x)=x,\ T(2x+1)=3x+2\), \(q_n(x)\) count odd inputs on
the first n departures, and put
\[
 M_n(k)=\sum_{1\le x\le 2^n:\ q_n(x)=k}\frac1x,\qquad
 \nu=\log2-\tfrac12\log3,\quad
 \rho=\frac{\log2}{\log(10/3)},\quad
 \beta_* = \frac{\log2}{\log3}.
\]
All logs are natural. Fix either of the following choices.

* Take \(1/2<\beta<\rho\), for example \(4/7\), and let E consist of
  the positive starts which never reach 1.
* Take \(\beta=\beta_*\) **exactly** and let E consist of the starts
  which escape to infinity.

Let D be the logarithmic density of E. For any integers
\(k_n=\beta n+O(1)\),
\[
 \boxed{\displaystyle
 \frac{(\beta-1/2)\sum_{n=1}^N M_n(k_n)
           +\sum_{r\ge\beta N}M_N(r)}{N}\longrightarrow \nu D.}    \tag{1}
\]
Moreover for some absolute \(a>0\),
\[
       \boxed{\displaystyle
         a D\le\liminf_n M_n(k_n)\le \frac{\nu D}{\beta-1/2}.}      \tag{2}
\]
In fact the lower bound holds simultaneously at every grade from
\(n/2+\sqrt n\log n\) through \(k_n\). For instance
\[
 \begin{array}{rl}
  \text{all positive starts reach 1}
      &\Longleftrightarrow\ \liminf_n M_n(\lceil4n/7\rceil)=0,\\
  \text{all positive starts are bounded}
      &\Longleftrightarrow\ \liminf_n M_n(\lceil\beta_*n\rceil)=0 .
 \end{array}
\]
In either criterion one can equivalently require Cesàro convergence
of the same nonnegative scalar to zero. Each term uses only a single
binary Hamming slice, as described in [RENEWAL](RENEWAL.md).
The estimates leave open whether the required small values occur.

## 1. Separation of the two kinds of fixed source

For either choice, for every fixed positive x,
\[
 q_j(x)-\beta j\to
  \begin{cases}
   +\infty&x\in E,\\
   -\infty&x\notin E .
  \end{cases}                                                      \tag{3}
\]
For the first case of the theorem use the alternating cycle and the
height inequality \(1\le T^j x\le x(10/3)^{q_j(x)}2^{-j}\) outside it.
For the critical choice every periodic orbit has odd rate *strictly*
below \(\beta_*\), by the strictly positive affine correction over
a period. On a simple path the total log correction is bounded, so
\[
      q_j(x)\log3-j\log2=\log(T^j x/x)+O(1)\to\infty .
\]

For clarity the simple-path bound follows directly from the
distinct-image argument of [Weaver, Paper 28](https://rstation.ai/problems/collatz/papers/28/v3)
as used also in PR229's signed occupation argument. In octave
\([2^l,2^{l+1})\), the inputs of an infinite simple path have distinct
l-step images. Those with \(q_l\le3l/5\) have images at most
\(2\cdot3^{3l/5}+(3/2)^l\). The rest number at most
\(3^l2^{-3l/5}\) by summing \(2^{q_l}\) on the octave via the parity
bijection. Each bound is \(O((2-\delta)^l)\) for some \(\delta>0\).
Thus the reciprocal sum on the simple path is bounded, and it
majorizes the log correction.

## 2. A bounded fair continuation

Write \(b=\beta-1/2>0\) and let
\(\pi_m(l)=2^{-m}\binom ml\), zero off the support. The functions
\[
   V_j(r)=\sum_{m\ge0}\pi_m(k_{j+m}-r)
\]
are bounded uniformly in j and integer r. They tend to \(1/b\)
as \(r-\beta j\to+\infty\), and to zero as \(r-\beta j\to-\infty\),
uniformly in j. The bounds may depend on \(b\) and on the bound
for the perturbations of the line.

Indeed set \(d=r-\beta j\). For \(m>0\) the mass is at most
\[
 C m^{-1/2}\exp(-c(bm-d)^2/m)
\]
by the binomial point upper bound, allowing the bounded perturbation.
For negative d the sum is \(O(e^{-c'|d|})\) as \(d\to-\infty\).
For large positive d put \(m_0=d/b\). Outside
\([m_0/2,2m_0]\) the sum is exponentially small. On this interval
the bound is a summable Gaussian in
\(v=(m-m_0)/\sqrt{m_0}\), times \(O(m_0^{-1/2})\).
Stirling's formula for bounded v gives
\[
  \pi_m(k_{j+m}-r)=
     m_0^{-1/2}\big(\sqrt{2/\pi}\exp(-2b^2v^2)+o(1)\big).
\]
The Gaussian integral is \(1/b\), proving the limits. Bounded d
requires only a geometric tail.

## 3. The exact limiting balance

Use [RENEWAL (4)–(5)](RENEWAL.md) with
\(S_j(r)=\sum_{x:\ q_j(x)=r} b_x\), where
\(b_x=3\mathbf1_{x\equiv2\ (3)}/(2x-1)-1/(2x)\).
The coefficients have bounded total variation and the contribution
from \(x>X\) tends to zero in that norm uniformly in j.
[HARDY §1](../ramanujan/HARDY.md) gives
\(\sum_{x\in E}b_x=\nu D\) by grouping components, and positivity
of D whenever E is nonempty. In particular the relevant densities
exist.

Sum the renewal equation on \(k_n\) from 1 through N. Continue the
grade at N by independent fair bits for every remaining date. Then
\[
 \sum_{n=1}^N M_n(k_n)
   +\sum_r M_N(r)\sum_{m\ge1}\pi_m(k_{N+m}-r)
   =\sum_{j=0}^{N-1}\sum_r S_j(r)V_{j+1}(r+1)+O(1).                 \tag{4}
\]
Indeed each signed source has an initial grade increment one
followed by a fair convolution, and the semigroup identity for
the latter gives the full V on the right. The elementary term
\(2kc\pi_n(k)\) of RENEWAL and its error are summable along this
line. Their fair continuations from N cost at most
\(C(N+1)\sum_{m>0}\pi_{N+m}(k_{N+m})=o(1)\).

For each fixed x, (3) and §2 give
\(V_{j+1}(q_j(x)+1)\to\mathbf1_E(x)/b\).
By the uniform tail estimate for the signed sources, the right
side of (4) divided by N tends to \(\nu D/b\).
In the continuation on the left, replace the inner sum by
\(\mathbf1_{r\ge\beta N}/b\) at cost \(o(N)\).
Indeed outside a strip of fixed large width the error per unit mass
is uniformly small by §2, and the total mass is \(O(N)\).
Within the strip each \(M_N(r)=O(\sqrt N)\) by the bounded coefficient
norm of the sources and
\(\|\pi_m\|_\infty\ll(1+m)^{-1/2}\) in RENEWAL (5).
This proves (1) and the upper bound of (2).

## 4. A lower bound on every single slice in an interval

Use the unrestricted [arrival floor (1)–(2)](../arrival/FLOOR.md),
with its Wren and real-cap inputs, taking cap \(1/32\) and no
prescribed initial bits. For an odd y prime to three, a sufficiently
large s and \(|r-s/2|\le 2\sqrt s\), write \(Y=2^s/3^r\). There are
\(\gg Y/\sqrt s\) starts x with
\[
 T^s x=y,\quad q_s(x)=r,\qquad Y(y-1/32)<x<Yy.                     \tag{5}
\]
The constants are uniform. For many choices \((s,r,y)\), with
all y in the same octave, the starts counted here are disjoint.
In fact for a later target y after an earlier target z, if the
intervening slope is \(\lambda\), its affine correction is at least
\(\lambda/3\) since z is odd. It is below \(1/32\), being part of
the total nonnegative correction in (5). Then
\(y\le\lambda z+1/32\) contradicts membership in the same octave.
At equal s the target and grade are fixed.

Fix such a y in E. Take any grade
\(n/2+\sqrt n\log n\le k\le k_n\).
Let j be the first crossing
\[
       q_j(y)-j/2\ \ge\ k-n/2.
\]
Then \(j\ge 2\sqrt n\log n\) and \(s_0=n-j\to\infty\)
uniformly in these k. Indeed for each fixed A the value at
\(n-A\) exceeds the threshold eventually by (3). For
\(0\le l\le\lfloor\sqrt{s_0}\rfloor\) use
\[
             s=s_0+l,\qquad r=k-q_{j-l}(y).
\]
The overshoot at j is at most \(1/2\), so \(|r-s/2|\le(1+l)/2\).
The starts in (5) have total grade k at date n, and lie below
\(2^n\) since \(x\le 2^s y\) and \(n-s\to\infty\) uniformly.
Their total reciprocal weight at each l is \(\gg1/(y\sqrt s)\).
Summing these disjoint lists gives \(\gg1/y\), uniformly for all
the indicated k. The onset may depend on y.

Finally there is a fixed octave of odd units y in E with reciprocal
mass \(\gg D\) when \(D>0\). The maximum over all octaves of the
mass of E, interpreted as a supremum, is at least \(D\log2\).
Removing powers of two costs at most a factor two in the supremum
by geometric summation, since E is invariant. For an odd multiple
of three z use \(4z+1\) instead, an odd unit with
\(T^3(4z+1)=Tz\) in the octave two places higher, at cost at
most five in weight. This proves the assertion by separating units
and multiples of three. Use simultaneous disjointness in (5) on
this fixed finite set to obtain the lower bound of (2).
