# A lower bound for carries after leaving a small phase

**Proposed written theorem.** Put \(\gamma=\log_2 3\). Fix a
positive integer b and constants \(\gamma b<u<v\). Let
\(0=D_0<D_1<\cdots<D_L\) be integers satisfying
\[
     u(k-j)\le D_k-D_j\le v(k-j)
               \quad\text{whenever } k-j\ge L^{1/3}.              \tag{1}
\]
Consider any real phases \(|x_j|\le1/2\), \(0\le j\le L\), with
\[
        e_j=3^b x_{j+1}-2^{D_{j+1}-D_j}x_j\in\mathbb Z .
\]
Suppose
\[
       e_0\ne0,\qquad
       |x_0|\max_{1\le j\le L}\frac{2^{D_j}}{3^{bj}}\le1/4 .
                                                                    \tag{2}
\]
Then, for sufficiently large L, there are
\[
                         \gg (\log L)\log\log L                    \tag{3}
\]
nonzero carries \(e_j\) with \(L^{1/2}\le j<L\), at mutual
distances \(\gg L^{2/3}/\log\log L\). The constants and onset are
effective in terms of b,u,v.

For example take \(D_j=tj\), \(2^t>3^b\), and write
\(R=2^t/3^b\). The initial condition is
\(e_0\ne0,\ |x_0|\le R^{-L}/4\). Each selected carry forces
either \(|x_j|\) or \(|x_{j+1}|\) to be at least
\(1/(3^b+2^t)\). Thus even leaving the small phase early on one
step has a cost growing faster than \(\log L\). With variable totals,
a nonzero carry forces
\[
        |x_{j+1}|\ge1/(2\cdot3^b)\quad\text{or}\quad
        |x_j|\ge2^{-1-(D_{j+1}-D_j)}.
\]
The second threshold may be small, so a count of nonzero carries
alone need not give the same bound at one fixed phase threshold
with unbounded increments.

The proof uses the scale count of [LOGCAPACITY §§3–4](LOGCAPACITY.md),
with smallness at infinity in place of smallness at three. The
following details explain why the positions of the random totals
do not increase the number of exceptional scales.

## 1. Coarse blocks on a bad scale

Set \(a=u-\gamma b>0\). Choose a positive dyadic
\(\theta<a/(16v)\) and a fixed power of two P with
\(1/P<\theta\). For a power of two K, take dyadic integer scales M
with \(L^{2/3}\le M\le L\) and \(D=M/(PK)\) integral,
\(D\ge L^{1/3}\). We also take \(M\ge C_{b,u,v}(K+1)^2\)
for a sufficiently large constant. A bad scale is one for which
**some** allowed data have fewer than K occupied blocks of length D
in \([\theta M,M)\), where occupied means containing a nonzero carry.
Take these occupied blocks and the initial interval \([0,\theta M)\),
merging consecutive intervals that touch. Write \([l_i,r_i)\)
for the resulting intervals in order. They have total length
\(W\le2\theta M\) and gaps at least D.

Define
\[
  Y_i=\sum_{j=l_i}^{r_i-1}
                e_j3^{bj}2^{D_M-D_{j+1}}.
\]
Discard zero coordinates. The first is nonzero, since its first
summand has 3-adic valuation less than b by (2) and all the later
ones have valuation at least b. The same holds for the sum of all
coordinates. For any undiscarded interval we have the exact identity
\[
  Y_i=3^{b l_i}2^{D_M-D_{r_i}}\left(
         3^{b(r_i-l_i)} x_{r_i}
                -2^{D_{r_i}-D_{l_i}}x_{l_i}\right).
\]
The term inside parentheses is an integer, by the original sum.
Its absolute value is strictly less than \(2^{D_{r_i}-D_{l_i}}\)
by (1), since each interval has length at least D. Thus
\[
 \begin{split}
     &D_M-D_{r_i}\le v_2(Y_i)<D_M-D_{l_i},
                   \qquad v_3(Y_i)\ge b l_i,\\
     &|Y_i|\le 2^{D_M-A(l_i)},\qquad A(j)=D_j-\gamma b j .
 \end{split}                                                     \tag{4}
\]
In particular the 2-adic valuations are separated by at least
uD. By telescoping and (2),
\[
       0<\left|\sum_iY_i\right|
          =|3^{bM}x_M-2^{D_M}x_0|\le 3^{bM}.                       \tag{5}
\]
If \(U=\log_2\max|Y_i|\) and \(G=\log_2\gcd_i |Y_i|\), (5) gives
\(G\le\gamma b M\). The first coordinate in (4) gives
\(U\ge D_M-D_{r_1}\ge uM-vW\). Hence the dimension d of the
remaining vector is at least two, and
\[
                   aM/2\le h:=U-G\le vM .
\]

## 2. A uniform bound on exceptional scales

Divide the vector by its gcd to obtain a primitive vector of
height \(H=2^h\). Write \(g_p\) for the valuation of the gcd at p.
Use coordinate forms at two and three. At infinity replace the
first coordinate form by the sum. The ratios of absolute form
values to the local maximum coordinate of the primitive vector
are bounded above by \(H^{-f_{ip}}\) with the following exponents.
Take positive parts of the entries
\[
    \frac{U-D_M+A(l_i)}h,\qquad
    \frac{D_M-D_{r_i}-g_2}h,\qquad
    \frac{\gamma(b l_i-g_3)}h
\]
at infinity, two and three respectively, using \(A(M)\) in place of
\(A(l_1)\) in the first formula for the first coordinate. This
follows from (4)–(5). Since \(g_2+\gamma g_3\le G\), the total
of the exponents is at least
\[
      d+\frac{A(M)-\sum_i (D_{r_i}-D_{l_i})}{h}
                               \ge d+a/(2v) .
\]
The entries are uniformly bounded. Apart from the one replacement
at infinity they are monotone in i. In particular \(A(l_i)\) is
increasing on this list, even though the function A need not be
monotone on all dates.

As in [BASES §2](BASES.md), choose a fixed rational
\(0<\epsilon<a/(4v)\), round the exponents down to multiples
of \(\epsilon/(3d)\), and decrease them in deterministic order
to have sum \(d+\epsilon\). Each monotone list on this grid has
only \(\exp(O(d))\) possibilities, by counting its entry
multiplicities. For every resulting list apply
[Evertse–Ferretti, Theorem 3.1](https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf#page=12)
using the negatives of the entries. All forms have coefficient
height and degree one. The determinant factors are one, the
number of forms at most \(3d\), and \(H>d^{d/\epsilon}\) with
our lower bound on M. Formula (3.10) gives \(\exp(O(d))\)
proper rational subspaces per list. The union over dimensions
and lists has \(\exp(O(K))\) subspaces.

As in LOGCAPACITY §4, on one such subspace a fixed nonzero
rational equation forces two nonzero terms to tie in 2-adic
valuation. Their fixed coefficient valuation difference in
absolute value lies in \([uD,vM]\) by (4). This costs
\(O(1+\log K)\) dyadic scales per pair. Consequently there
are at most \(\exp(O(K))\) bad scales, uniformly in the data.

Choose K a power of two comparable to a sufficiently small
constant times \(\log\log L\), so the bad scale count is
\(o(\log L)\). Take every \(1+\log_2(1/\theta)\)-th dyadic M
in the specified range to keep the tested intervals disjoint
with gaps. There are \(\gg\log L\) good scales among them.
On each, take one change per occupied block of the more frequent
parity. This gives (3), with the asserted separation since
\(D\gg L^{2/3}/\log\log L\) and the selected ranges themselves
are farther apart. This proves the theorem.

## 3. Summing the costs of early departures

Here is a consequence for homogeneous totals \(D_j=tj\), with
\(P=2^t>Q=3^b\) and \(R=P/Q\). In this section take any finite
trajectory \(x_0,\ldots,x_n\) with transitions
\(Qx_{j+1}-Px_j=e_j\in\mathbb Z\), \(|x_j|\le1/2\).
Let \(\mathcal H=\{j:|x_j|\ge1/(P+Q)\}\).
At any collection of dates i with \(e_i\ne0\) assign positive
integers \(L_i\le n-i\) with \(|x_i|R^{L_i}\le1/4\).
For sufficiently large X one has
\[
       \boxed{\qquad
       \sum_{i:L_i\ge X}\log L_i \ll_{P,Q}
                         \frac{|\mathcal H|}{\log\log X} .
             \qquad}                                              \tag{6}
\]
The intervals giving the costs of (3) can overlap. This estimate
accounts for those overlaps.

Use only the indicated i, forming a set E. For distinct \(i<j\)
in E we have
\[
                      j-i\gg_{P,Q}\min(L_i,L_j).                 \tag{7}
\]
Indeed if \(r=j-i\le L_i\log R/\log P\), then
\(Q^r x_j-P^r x_i\) is an integer nonzero modulo Q, since
\(0<|e_i|<Q\) and \(P,Q\) are coprime. As \(|P^r x_i|\le1/4\),
this implies \(R^{L_j}\le Q^r/3\), which proves (7). The
complementary range is immediate.

For each i use the good scales for \(L=L_i\) of the preceding
proof on the trajectory starting at i. There are \(\gg\log L_i\)
dyadic M between \(L_i^{2/3}\) and \(L_i\) such that
\[
                    [i+\theta M,i+M]
\]
contains \(\gg\log\log L_i\) members of \(\mathcal H\).
Indeed a carry at a date in the corresponding half-open interval
forces one of the two adjacent phases into \(\mathcal H\), and one
phase accounts for at most two carries.

Call such a pair \((i,M)\) crowded if
\([i+\theta M/2,i+2M]\) contains a point of E. There are
\(O_{P,Q}(|E|)\) crowded pairs. One proof uses a dyadic grid on
the real line translated uniformly by an amount in \([0,16\cdot2^m)\),
where \(2^m\ge n\). A witnessing pair of points at distance between
\(\theta M/2\) and \(2M\) lies in a common cell of side \(16M\)
with probability at least \(7/8\). Whenever this happens, their
smallest common cell has width between \(\theta M/2\) and \(16M\),
and both its halves contain points of E. There are at most
\(|E|-1\) such branching cells in the whole grid when E is nonempty,
by counting binary splits of a finite set. Each accounts for
\(O(1)\) possible M and, by (7), \(O(1)\) possible i per M,
since \(L_i\ge M\). Taking expectations proves the bound.

For an uncrowded pair, every point of \(\mathcal H\) being counted
has distance between \(\theta M/2\) and M from E. Hence any one
such point is used only \(O(1)\) times, again by (7) and the
dyadic scales. Consequently
\[
          \sum_{i\in E}\log L_i
             \ll |E|+|\mathcal H|/(\log\log X).
\]
The first term is absorbed by the left side for sufficiently large
X. This proves (6). None of these written estimates assumes that
a prescribed phase path is generated by an actual integer orbit.
