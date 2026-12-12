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
as used also in [PR229, signed occupation](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/arithmetic/OCCUPATION.md). In octave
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
are bounded uniformly in \(j\ge1\) and integer r. They tend to \(1/b\)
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

## 5. Square sampling and the formalized implication

For each fixed positive integer A, \(n_m=A m^2\) and
\(1/2<\beta<\rho\), the criterion can be thinned to **square dates**.
For any \(k_m=\beta n_m+O(1)\),
\[
 \begin{split}
  \text{all positive starts visit 1}
   &\Longleftrightarrow\liminf_m M_{n_m}(k_m)=0\\
   &\Longleftrightarrow
       M^{-1}\sum_{m=1}^M M_{n_m}(k_m)\longrightarrow0.              \tag{6}
 \end{split}
\]
The direction from thinness is immediate from the simultaneous
lower bound in §4. The proof of the converse below uses the
margin \(\beta<\rho\) and does not assert a square-date conclusion
at \(\beta_*\).

Let \(t(x)\) be the first visit to 1, allowing infinity. Split
\(S_j\) at \(t(x)=j\), grouping the sources with \(t(x)>j\) by grade
\(q_j(x)\) as before, and the others by \((t(x),q_{t(x)}(x))\).
Each of these two signed arrays has tail above X of sum norm
\(O_B((1+\log X)^{-B})\) for every B, uniformly in j. This holds
for the second array even without an upper time cutoff on finite t.

Indeed, in an octave of index l, take \(d=\lfloor l/4\rfloor\).
At sufficiently large l there can be no visit through d by the
height lower bound. The entire remaining clock and grade upon
arrival are functions of \((T^d x,q_d(x))\), as are the required
pre-arrival observations if \(j\ge d\). Apply
[PR225, local progression law (1)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md)
at modulus three on subintervals of length at least \(2^{l/2}\).
Use trivial bounds on shorter intervals, partial summation with
\(b_x=(3\mathbf1_{x\equiv2\ (3)}-1)/(2x)+O(x^{-2})\), and sum the
resulting arbitrary inverse powers over octaves. For \(j<d\) the
pre-arrival label is just the grade and one can use the complete
period \(3\cdot 2^j\) directly.

In the renewal formula, consider first a finite arrival label
\((t,g)\). At all \(j\ge t\) the grade equals
\(g+\lceil(j-t)/2\rceil\). Writing \(v=\beta-1/2\) and
\(D'=g-t/2\), the binomial point bound and summation over
\(t\le j<n_m\) give a contribution per unit signed mass at most
\[
     C m\exp\big(-c(vA m^2-D')^2/m^2\big).
\]
In fact the displacement from the binomial center is
\(vA m^2-D'+O(1)\), and the sum of the inverse square roots of
one plus the residual times is \(O(m)\). The exponential is bounded
by \(C\exp(-c'(m-m_0)^2)\) with
\(m_0=\sqrt{\max(D',0)/(vA)}\). Thus the sum over \(m\le M\) is
\(O(M)\) uniformly in the label and \(O_{t,g}(1)\) for each fixed
label. Its average tends to zero by absolute summability over labels.

For the pre-arrival part fix \(v/(\rho-1/2)<\sigma<1\).
Terms with \(j\ge\sigma n_m\) contribute less than every inverse
power of m. For \(x\le\exp(\delta n_m)\), with sufficiently small
\(\delta>0\), we have
\[
 q_j(x)-j/2\ge(\rho-1/2)j-\log x/\log(10/3)
                        \ge (v+c')n_m
\]
for a fixed positive \(c'\). Binomial suppression is exponential
and the absolute sum of \(|b_x|\) in this cutoff is \(O(n_m)\).
For larger x use the uniform signed-array tail above.

For the remaining terms and each j, uniformly over grades r,
\[
 \sum_{m\le M:\,j<\sigma n_m}\pi_{n_m-1-j}(k_m-1-r)
                          \ll (1+j)^{-1/2}.                         \tag{7}
\]
Here the same Gaussian estimate with \(D'=r-j/2\) applies.
The prefactor for each m is now \(O(1/m)\), since the remaining
time plus one is comparable to \(m^2\), and
\(m\gg\sqrt{1+j}\). Summing the Gaussian proves (7).
Thus the cost of deleting \(x>X\) in the pre-arrival part of the
average over squares is
\[
  O_B\left(\frac{(1+\log X)^{-B}}{M}
                    \sum_{j\le AM^2}(1+j)^{-1/2}\right)
               =O_B((1+\log X)^{-B}).
\]
Under convergence each retained x contributes at only finitely
many pre-arrival dates j, giving zero normalized limit by (7).
The elementary terms of RENEWAL vanish exponentially along these
grades. This proves (6).

### Lean scope

[Ray.lean](Ray.lean) checks the implication from a zero liminf to
convergence on **exactly** the subsequence
\(n_m=112m^2,\ k_m=63m^2\), of slope \(9/16\). It uses only the
stated hypothesis `OrdinaryRay.Arrival`, a central first-arrival
floor for each supplied positive ternary unit y. This is furnished
in the written argument by [FLOOR (1)–(2)](../arrival/FLOOR.md).
Indeed \(7m^2\le s\le112m^2\), \(|2r-s|\le m+1\) give
\(r\asymp m^2\) and \(|2r-s|\ll\sqrt r\). With \(Y=2^s/3^r\)
there are \(\gg Y/\sqrt r\) first arrivals in the interval there,
each of reciprocal weight at least \(1/(Y y)\) and within the
finite cutoff \(2^s y\).

The Lean result uses \(2^7>(10/3)^4\) to force a crossing before
\(105m^2\) on any avoiding start, leaving at least \(7m^2\) dates
for inverse arrivals. It also checks selection of a ternary unit,
the exact parity arithmetic, disjointness and reciprocal summation.
The analytic arrival input, the reverse implication and the
asymptotic statements of this note are written mathematics.
