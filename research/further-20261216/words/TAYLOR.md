# A Taylor bound for a common divisor of several offsets

**Proposed written result.** Under the hypotheses of
[MovingSix](MOVINGSIX.md), the ratio \(\kappa\) there satisfies
\[
                           \boxed{\ \kappa>0.96\ } .
\]
Consequently both bounds in MovingSix (1) hold with 0.04 in place
of 0.06. This leaves the near-unit parameter case open. The
common-divisor estimate in §1 also applies without the relative
dimension hypothesis, on a generic sequence whose locus contains
the full diagonal.

## 1. A test in arbitrary dimension

Take a fixed finite list of comparable dates as in [Path](PATH.md),
on a sequence generic in a locus containing the full diagonal,
with the normalized heights, orders, and real bounds of that note.
Write \(Y_i=2^{A_{n_i}}x_{n_i}/(3^{n_i}X)\), \(M_i=1-Y_i\), and let
\(H_*=(\log_2 3)N\) be the scale used for the weights \(L_i,K_i\).
For a set S of at least two earlier labels than j, put
\[
 Q=\lim H_*^{-1}\log_2\gcd
       \left(C_{n_j},\prod_{i\in S} C_{n_i}\right),
\]
taking a subsequence for the limit. Then for any positive integer r,
\[
 Q+\min\{K_j,rK_{\min S}\}\le
 \max\left\{L_j,\sum_{i\in S}L_i+(r-1)L_{\max S}\right\}.        \tag{1}
\]
In particular this bounds the gcd *with the whole product*
without charging repeated primes at the terminal label more than
their available order.

Take the rational function
\[
       G=M_j-\left(\prod_{i\in S} M_i\right)
            \sum_{\substack{a\in\mathbb Z_{\ge0}^S\\ |a|<r}}Y^a .
\]
It is nonzero on the generic diagonal. There the first term has a
simple zero at the common value 1 and the subtracted term vanishes
at least twice. Genericity therefore ensures nonzero evaluations.
The second term is 1 up to terms of total degree at least r in Y
by the geometric series. This gives the second summand on the left
of (1) as a lower bound for the normalized two-order. The gcd,
prime to six, contributes at least Q to the orders away from two
and three, with error \(o(1)\). Indeed clearing a fixed power of X
and of three leaves a numerator divisible by this gcd, and
\(\log_2 X=o(N)\). The three-adic pole costs at most the right
side of (1), with the same limiting convention. Real log sizes
from above are negligible by the bounds on the coordinates.
The product formula proves (1).

More generally the sum can run over any nonempty finite set A of
nonnegative exponent vectors closed under coordinatewise decrease.
Replace \(rK_{\min S}\) by
\(\min_{a\notin A}\sum_{i\in S}a_i K_i\), and
\((r-1)L_{\max S}\) by
\(\max_{a\in A}\sum_{i\in S}a_i L_i\). In the product of the
geometric series truncation and \(\prod M_i\), each nonconstant
coefficient indexed by A vanishes by inclusion-exclusion.

## 2. On the generic polynomial line

Use \(Y_i=P_i(t), M_i=1-P_i(t)\), and \(d_i,m_i,e_i\) as
in MovingSix §1. At the geometric roots z of the product of
all six \(M_i\) use the orders \(a_i(z)\) from MovingSix §2.
Now define the polynomial count
\[
       Q_{j,S}=\sum_z \min\left(a_j(z),\sum_{i\in S}a_i(z)\right).
\]
The corresponding inequality on the generic line is
\[
 Q_{j,S}+\min\{m_j,rm_{\min S}\}\le
 \max\left\{d_j,\sum_{i\in S}d_i+(r-1)d_{\max S}\right\}.        \tag{2}
\]
The same G is a nonzero polynomial in t by the diagonal condition
on the original rational locus, since that polynomial identity
would also hold at generic samples. At \(t=0\) its order is at
least the displayed minimum. At the other roots it vanishes to
at least the orders counted by \(Q_{j,S}\), and the displayed
maximum bounds its degree.

We need one further differential count. In the notation of
MovingSix §2 let \(W_0=W\), and let \(W_4\) count the union of
the finite supports of
\[
              M_4,\qquad M_0M_1M_2M_3/M_5.
\]
Then \(W_4\ge m_4+m_0\). Indeed these two functions are independent
over the rationals. Otherwise the diagonal gives the identity that
the second is the cube of the first. Their respective differences
from 1 would have equal two-orders, whereas the two-orders are
\(A_{n_0}\) for that quotient minus 1 and \(A_{n_4}\) for
\(M_4^3-1\). Apply the differential count of MovingSix §2.

## 3. The finite combinations

By MovingSix we need only exclude \(94000\le100000\kappa\le96000\).
On a subinterval \([l,h]\) of this range, use the following rows,
each at most zero.
\[
\begin{aligned}
 a &: 63092d_0-hm_0,\\
 b_{ij}&: E_{ij}-e_i-e_j,\\
 k_i &: le_i+(100000-h)m_{i-1}-36908(d_i-d_{i-1})\quad(1\le i\le5),\\
 w_0 &: m_0+m_1-W_0,\qquad w_4 : m_0+m_4-W_4 .
\end{aligned}
\]
Here \(E_{ij}\) is the joint excess of MovingSix §2. In the clock
bounds of that note one may use \(0.63092<1/\log_2 3\) in place of
0.63, by \(3^{63092}<2^{100000}\).

At any split with data \((j,S,r)\), (2) implies at least one of
the four rows
\[
       Q_{j,S}+u-v,\qquad
       u\in(m_j,rm_{\min S}),\quad
       v\in(d_j,\sum_{i\in S}d_i+(r-1)d_{\max S})
\]
is at most zero. Branch in the listed order, varying v first.
Each leaf gives a positive integer combination of the fixed rows
and those selected on the path. Each combination is **strictly
positive** on all 83 columns below.

* Use one column for each pair and triple of labels with repetitions.
  At that root take the orders to be the multiplicities in the
  pair or triple. Use \(d_i=a_i,\ e_i=0\) and the root contributions
  to the excess, support and gcd counts.
* Use six more columns for \(d=0\), the counts zero and e a standard
  basis vector.

In each column \(m_i=d_i-e_i\). As in MovingSix §3 all the rows
are superadditive on orders at a root when \(e=0\). This includes
the new gcd count because the minimum of two linear forms is
superadditive. Every root has total order at least two and can be
split into pairs and triples. The linear contributions from e are
then added separately. Thus a strictly positive combination on the
columns is strictly positive globally, since \(d_5>0\). This gives
the contradiction at every leaf.

The [certificate](taylor_certificates.json) lists the fixed row
descriptors first, with the two support rows encoded by the
signed groups of their two monomials. For each interval the fixed
rows are divided by the gcd of their 83 entries. The branch rows
are used without division. Leaf entries are pairs of a row index
and a positive multiplier. Nonnegative indices start at zero in the
fixed list, while \(-1,-2,\ldots\) number the selected rows on the
path from the root. The [checker](check_taylor.py) verifies all five
trees and 140 leaves using Python standard-library integers.
