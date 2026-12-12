# Worst stopping times from the moments of the distance to a smaller partner

**Proposed written refinement of [PRESSURE §§5–6](PRESSURE.md).**
Use either of the two populations P in that note. For each
\(x>2\) in P write
\[
 r(x)=\min\{\max(i,j):\ T^i x=T^j y,\quad 0<y<x,\quad i,j\ge0\}.
\]
Use infinity if there is no meeting. Recall the quantities
\[
 a_*=\sup\{v>0:\sum_{x\in P,\ x>2,\ r(x)>g_0(x)} r(x)^v/x<\infty\},
 \qquad b_*=\inf\{b>0:r(x)\ll x^b\}.
\]
Here \(g_0(x)=4\lceil(1+\log_2 x)/3\rceil\). The exponents
\(\alpha,\beta\) measure the one-sided scalar decay at 4 and
the worst stopping time on P respectively. Let B be any exponent
in the lower bound
\[
           \|q\log_2 3\|\gg q^{-B}\qquad(q\ge1)
\]
from [CASCADE §1](../altitude/CASCADE.md).
Write \(S(X)=\max\{s(x):x\in P, x\le X\}\).
The following implication holds **at the indicated endpoints**
for any fixed \(v>0\), with \(p=\min\{v,(B+v)/(B+1)\}\).
\[
 \boxed{\quad
   \sum_{\substack{x\in P,\ x>2\\ r(x)>g_0(x)}}\frac{r(x)^v}{x}
              <\infty
   \quad\Longrightarrow\quad
   \sum_{k\ge1}\frac{S(2^k)^p}{2^k}<\infty .\quad}                \tag{A}
\]
In particular the hypothesis at \(v=1\) implies \(S(X)=o(X)\).
Equivalently the conclusion of (A) is summability of
\(S(n)^p/n^2\) over positive n, by monotonicity.

For \(0<a_*<\infty\) we have
\[
 \boxed{\quad
    \beta\le
    \begin{cases}
      1+(1-a_*)b_*\le 1/a_* & (0<a_*\le1),\\
      (B+1)/(B+a_*) & (1<a_*<\infty).
    \end{cases} \quad}                                           \tag{1}
\]
There is also a uniform version, where
\(\kappa=0.06102\) is as in [PRESSURE (5)](PRESSURE.md).
With \(D=\max\{B+1,1+(B+1)(1-\kappa)\}\),
\[
                         b_*\le\beta\le D b_* .                    \tag{2}
\]
In particular one may take \(D=B+1\) whenever \(B\ge 1/\kappa-1\).
The comparison in (1) works with any B as above and does not
require the sparse count from PRESSURE. Using also that count, (1) gives
the scalar comparison
\[
   \kappa\min\{a_*,(B+a_*)/(B+1)\}\le\alpha\le a_* .               \tag{3}
\]
The cases \(a_*=0,\infty\) of (3) follow from
[PRESSURE (10)](PRESSURE.md).

## 1. Accounting for a single decreasing chain

Assume each \(r(x)\) through X in P is finite. From any such
start select the least positive meeting partner within the
two clocks of cap \(r(x)\). Continue until reaching the pair
\(\{1,2\}\). This is a strictly decreasing list and every member
is in P. Retain witnessing paths on both sides of each edge.
All states on the two paths are at least the smaller endpoint,
by the least-partner choice. Call the sum of the two clocks the
cost of the edge.

On a sublist where each edge has equal dates and equal odd counts
on its two paths, replace the entire sublist by one edge of cost
at most twice the **maximum** date used. Indeed, on the shared
path between two consecutive meetings, extend the earlier meeting
to the later date by following the intervening path. The increase
of the odd count is the same on both sides. Induction gives the
claim. The same joining operation with arbitrary dates costs at
most the sum of the two previous costs. Thus an upper bound on the
total cost after any such groupings bounds \(s(x)\), since the
final pair is forward invariant. These finite compression steps
are also checked in [Minima.lean](Minima.lean).

Fix a dyadic octave \([U,2U)\) with U sufficiently large. Consider
only edges with **both** endpoints in that octave, and choose a
threshold
\[
            1\le M\le c U^{1/(B+1)}
\]
for a sufficiently small constant c. The edges starting at w with
\(r(w)>M\) cost at most \(2r(w)\) each. Among all remaining edges,
those with unequal dates or unequal odd counts have positive
logarithmic decrement \(\gg M^{-B}\), by
[PRESSURE (8)](PRESSURE.md) and our choice of c. There are
\(O(M^B)\) of these, whether interrupted by other edges or not,
since all decrements in the octave sum to at most \(\log 2\).
The number of uninterrupted runs of remaining equal-clock,
equal-count edges is at most one plus the total number of
interruptions of both kinds. Charge each run at most \(2M\),
absorbing the charges for interruptions with \(r(w)>M\) into
the costs already allowed for these w. There is at most one edge
exiting the octave. Its cost is at most \(2M\) or it too starts
at a w in the sum below.

Consequently all edges starting in the octave can be joined at
total cost
\[
             \ll M^{B+1}
             +\sum_{\substack{w\in P\cap[U,2U)\\w>2,\ r(w)>M}}r(w).
                                                                    \tag{4}
\]
One may restrict that sum to \(w\le X\).
The constant in (4) is independent of the starting list.
Finitely many small octaves contribute bounded cost for a fixed P.

## 2. Choosing the threshold

Assume the hypothesis of (A), and put
\[
   W_U=\sum_{\substack{w\in P\cap[U,2U)\\w>2,\ r(w)>g_0(w)}}
                           r(w)^v/w .
\]
These numbers are summable over the dyadic U, so in particular
they tend to zero. Write \(H_U=g_0(2U)\). For all sufficiently
large U the following choices of M are admissible in (4).
Denote the resulting octave bound by \(C_U\), with fixed
constants enlarged to include bounded costs at small U.

* For \(0<v\le1\), take \(M=H_U\). The v-th power of the sum
  in (4) is at most the sum of the v-th powers, hence at most
  \(2U W_U\).
* For \(v>1\), take
  \(M=\max\{H_U,(U W_U)^{1/(B+v)}\}\).
  This is eventually below \(cU^{1/(B+1)}\).
  The sum in (4) is at most
  \(2M^{1-v} U W_U\le 2 M^{B+1}\).

In either case
\[
       C_U^p\ll_v (1+\log U)^{p(B+1)}+ U W_U ,
       \qquad
       \sum_{U\text{ dyadic}}C_U^p/U<\infty .                     \tag{5}
\]
For the smaller population P all its starting points have finite
r. For the full population this is forced by the hypothesis of
(A). Hence \(S(2^k)\le \sum_{0\le j\le k}C_{2^j}\).
For \(p\le1\) use subadditivity of the p-th power and sum the
resulting geometric series against \(2^{-k}\). For \(p>1\),
\(2^{-k/p}S(2^k)\) is bounded by the convolution of the
summable sequence \((2^{-j/p})_{j\ge0}\) with the
\(\ell^p\) sequence \((2^{-j/p}C_{2^j})_{j\ge0}\).
The triangle inequality in \(\ell^p\) now proves (A).

## 3. The exponent bounds

For \(1<a_*<\infty\), take v up to \(a_*\) in (A) to get (1).
For \(0<a_*\le1\), (A) already gives \(\beta\le1/a_*\).
For the sharpening take \(0<v<a_*\) and \(b>b_*\).
Indeed \(b_*\le1/a_*\), by bounding individual terms of the
v moment, using the logarithmic bound on omitted terms and
letting v increase to \(a_*\). With \(M=H_U\), the sum in
(4) is at most \(O_b(U^{(1-v)b})\) times \(2U W_U\).
Sum up to X, let v increase to \(a_*\), and then decrease b
to \(b_*\). This gives (1), and (3) follows from
\(\kappa/\beta\le\alpha\le a_*\) in PRESSURE.

For (2) take a cap \(R\ge1\) for all these r through X. In
octaves with \(U\ge (R/c)^{B+1}\), use (4) with \(M=R\).
They cost \(O(R^{B+1}(1+\log X))\) together. On all lower
octaves the total cost of the edges at which \(r(w)\le g_0(w)\)
is at most \(O(R^{B+1}(1+\log X))\) simply by strict decrease.
The other starting points satisfy the sparse count of
[PRESSURE (5)](PRESSURE.md), since they admit no strict descent
by time \(g_0(w)\). Their total cost is
\(O(R^{1+(B+1)(1-\kappa)})\). This gives (2) on taking R of order
\(X^b\) for each \(b>b_*\). The lower bound follows from
\(r\le s\), which also handles \(b_*=\infty\).

None of these estimates supplies a positive moment of r or rules
out a nontrivial absolute minimum of a component.
