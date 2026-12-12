# Binary changes on high ordinary paths and on powers of three

**PROPOSED mathematical proof.** Put \(\gamma=\log_2 3\). For an integer \(z\ge1\), write \(R(z)\) for the number of adjacent unequal digits of its binary expansion after putting one zero at each end. Multiple occurrences in the same row count separately.

1. For every \(m\ge1\),
   \[
      \sum_{0\le t<m} R(3^t)\ \ge\ m^\gamma/16.                 \tag{1}
   \]
2. Uniformly for **every real** \(1\le X<2\),
   \[
      F_X(m):=\sum_{0\le t<m} R(\lfloor 3^t X\rfloor)
                      \ \ge\ 2^{-23}m^\gamma .                 \tag{2}
   \]
3. Let \(x_t\) be \(m\) successive positive odd states on an ordinary Collatz path, with \(2^{e_t}x_{t+1}=3x_t+1,\ e_t\ge1\). If each is at least \(2^{4m}\), the total number of occurrences of **any specified nonempty binary word** in the leading \(\lceil\gamma m\rceil+O_W(1)\) digits of these states is
   \[
                                 \gg_W m^\gamma                 \tag{3}
   \]
   for all sufficiently large \(m\). The constants do not depend on the starting integer, the history or the intervening halving counts. The count uses actual digits, with no padding. In particular a cycle with minimum odd state at least \(2^{4m}\) has mean count per odd state \(\gg_W m^{\gamma-1}\), by averaging over all starting phases. Every escaping ordinary orbit would satisfy the estimate in every sufficiently late block, for each fixed admissible \(m\).

The estimates leave open the crucial distribution at the **least** significant end and the actual halving rate. They do not establish convergence.

## Background and proof idea

[Jessica Liu, aiXiv 2612.03224](https://aixiv.online/pdf/2612.03224), Theorem 8, reports the exponent \(3/2\) for (1) with constant \(1/35\). Section 11 asks about improvements up to \(\log_2 3\). That paper supplied the idea of following a signed distance through a run of equal digits. We replace the layer count by an area inequality for larger regions in front of each run. It closes at the dyadic factor \(4/3\). No result of the paper is assumed. Single-power digit statistics and an order \(m^2\) lower bound remain outside this argument.

A real starting value requires an extra correction. A string of zeros or ones can extend below the binary point. This gives a rectangle before some of the triangles. The time lengths of these rectangles have sum at most \(m\). We exploit that fact across several different scales.

## 1. Geometry

Use coordinates \((t,s)\), where time goes to the right and bit position, divided by \(\gamma\), goes up. The board is
\[
                     0\le t<m,\qquad 0<s<t.
\]
Ignore boundaries of area zero. Consider a finite family of pairwise interior-disjoint regions. One region is specified by a birth time \(0\le b<m\), a base interval \((l,h)\) with \(0\le l<h\le b\), and a wait \(w\in[0,m-b]\) allowed to be positive only if \(l=0\). Its vertical interval at time \(t\ge b\) is
\[
                    \big(l+(t-b-w)_+,\ h\big)
\]
until empty. Put \(r=h-l\). Each region consists of a rectangle of width \(w\) in time followed by a triangle of side \(r\). Complete all the triangles even past time \(m\). Let \(E\) be the area of the board outside the regions. Define
\[
 g(r,J)=\tfrac12\{r^2-(r-J)_+^2\},\qquad
 G(J)=\sum g(r,J),\qquad S=\sum r .
\]
Thus \(g\) counts the first \(J\) time units of the triangular part, truncated at its full area.

**Packing inequality.** For every real \(J>0\),
\[
 3G(J)\le 4G(J/2)+E+\sum_{r<J}wr .                             \tag{4}
\]

For the region born at \(b\), use the following strip before its birth. At time \(t=b-a\) use the interval
\[
   l<s<h-a\quad\text{when}\quad 0<a<J,\quad r+a>J.           \tag{5}
\]
It lies in the board because \(h\le b\) and a nonempty interval requires \(a<r\le b\).

These strips are disjoint up to boundaries. Suppose a common point belongs to strips for births \(b\le b'\), with delays \(a\le a'\). The earlier region is still present at time \(b'\), since
\[
                  b'-b=a'-a<J-a<r.
\]
Its lower endpoint then is at most \(l+a'-a<s+a'\), and its upper endpoint exceeds \(s\). The newer interval contains all of \([s,s+a']\), giving an interior overlap. All inequalities are strict, so the overlap persists for a positive duration.

If a strip point is inside any actual region, that region has at most \(a\) time remaining. Otherwise, at the birth time \(t+a\) its upper endpoint would still be above \(s\) and its lower endpoint below \(s+a\), contradicting disjointness from the new interval. Thus all strip points lie either in the uncovered part of the board or in the final \(J\) time units of some region.

The strip area for side \(r\) is
\[
 \int_{\max(0,J-r)}^{\min(r,J)}(r-a)\,da
       =4\{g(r,J)-g(r,J/2)\}-J(r-J)_+ ,
\]
taking the integral as zero for an empty interval. Indeed it is \(Jr-J^2/2\) for \(r\ge J\), and \((2r-J)_+^2/2\) otherwise. The available final area of that region is
\[
 \tfrac12\min(r,J)^2+r\min(w,(J-r)_+)
      =g(r,J)-J(r-J)_++r\min(w,(J-r)_+).
\]
Summation and cancellation prove (4). Keeping the portion \(J/2<r<J\) of (5) is important for the exponent.

## 2. Constructing the regions

Set \(Y_t=X3^t\), \(z_t=\lfloor Y_t\rfloor\). A run is a maximal interval of equal binary digits in \(z_t\), including the lowest digit and stopping at its leading digit. Write its positions as \([u,v)\), so bit \(v\) differs from bit \(v-1\), with the upper padding zero allowed at \(v\). The number of runs is at most \(R(z_t)\). Write \(Y_t=q2^v+d\) using the nearest odd multiple of \(2^v\) corresponding to that change. More explicitly, take the center at the left endpoint of the block of length \(2^v\) when bit \(v\) is one, and at the right endpoint when it is zero. The lower \(v\) bits then give
\[
  2^{u-1}\le |d|\le 2^u\quad(u\ge1),\qquad |d|\le1\quad(u=0).
\]
For example, if the run consists of zeros and \(u\ge1\), bit \(u-1\) is one and \(d\) lies in \([2^{u-1},2^u)\). For ones one takes the distance to the right endpoint. The fractional part in \([0,1)\) respects these bounds.

Take \(c=1\) for \(X=1\) and \(c=2\) otherwise. Associate the interval
\[
  (l,h)=\left(\frac{\max(0,\log_2(2|d|))}{\gamma},
                    \frac{v-c}{\gamma}\right),
\]
taking the first coordinate as zero when \(d=0\) and discarding empty intervals. The lower endpoint lies in \([u/\gamma,(u+1)/\gamma]\). The upper endpoint is at most \(t\), since the bit length is at most \(\gamma t+1\) if \(X=1\) and less than \(\gamma t+2\) otherwise. Intervals in the same row are disjoint.

At each integer row start a region at every interval not already carried from the preceding row. Give it wait
\[
  w=\min\big(m-t,\max(0,-\log_2(2|d|)/\gamma)\big),
\]
using \(m-t\) for \(d=0\). The resulting region has exactly the required intervals for as long as it is nonempty at integer times before \(m\). Indeed if it remains nonempty at the next integer, the new distance \(3d\) from the odd multiple \(3q2^v\) has magnitude less than \(2^{v-c-1}\), so there is still a change at \(v\), and the formula for its lower end advances as specified. Between consecutive integers intervals only shrink. After \(m\) there are no new births and all intervals shrink, preserving disjointness. At \(m\) each remaining region is in its triangular part, since waits were truncated there. For \(X=1\) all relevant distances are nonzero integers, hence all waits vanish.

The following elementary bounds hold with \(F=F_X(m)\).
\[
 E\le4F,\qquad S\le F+m\le 2F,\qquad \sum w\le m,\qquad
 \tfrac12m^2\le E+G(m)+\sum wr .                              \tag{6}
\]
At row \(t\) the binary expansion has length at least \(\gamma t\). The intervals discard at most \(3/\gamma\) units of length per run. Before the next row each interval loses at most one more unit and the board gains at most one. Since \(\gamma>3/2\), integration proves the first bound. A region's side is at most its number of active integer dates before \(m\) plus its width remaining at time \(m\). The latter widths together are at most \(m\), giving the second bound. Every positive wait is a rectangle along the bottom edge, so the wait intervals are disjoint in time. The last bound counts all complete regions and the uncovered area, using \(r\le m\).

## 3. Iterating at the critical exponent

Let \(N=\lceil\log_2 m\rceil\). For \(X=1\), (4) reads \(G(J)+E\le(4/3)(G(J/2)+E)\). Consequently
\[
 m^2/2\le G(m)+E\le(4/3)^N(S+E)
          \le 8m^{2-\gamma} F ,
\]
which gives (1).

For general \(X\) put \(J_i=m2^{-i}\), \(g_i=G(J_i)/(mJ_i)\). If \(E\ge m^2/128\), (2) follows at once. Otherwise \(g_0\ge1/12\). In fact \(\max r\le\sqrt{2G(m)}\), so (6) implies
\[
                  1/2\le 1/128+g_0+\sqrt{2g_0}.
\]
The right side at \(g_0=1/12\) is strictly below \(1/2\). Since \(g(r,J)/J\) is nonincreasing in \(J\), all \(g_i\ge1/12\).

Divide (4) by \(3mJ_i\) and iterate to index \(N\). The result is
\[
 g_i\le 10(3/2)^i F/m^\gamma+D_i,\qquad
 D_i=\sum_{j=i}^{N-1}(2/3)^{j-i}\frac{1}{3m}
                        \sum_{r<J_j}w\frac{r}{J_j}.             \tag{7}
\]
Indeed the terminal term is at most \((2/3)^{N-i}S/m\). The uncovered-area terms sum to at most \((2/3)^{N-i}E/(mJ_N)\) by the geometric sum \(\sum_{h\ge1}(3/4)^h=3\). Now \(J_N>1/2\), \((2/3)^N\le m^{1-\gamma}\) and (6) give (7). The crucial total is
\[
  \sum_{i=0}^{N} D_i\le\frac1m\sum w\sum_{j:r<J_j} r/J_j
                     \le\frac2m\sum w\le2 .
\]
Here the outside geometric sum in (7) is at most 3, and for each single rectangle the inner terms double while remaining below one.

If \(N\ge27\), sum (7) for \(i=0,\ldots,26\) to obtain
\[
 27/12\le 20(3/2)^{27} F/m^\gamma+2 .
\]
This gives \(F\ge(2/3)^{27}m^\gamma/80>2^{-23}m^\gamma\). For smaller \(N\), even \(F\ge m\) suffices.

## 4. Transferring the count to every fixed word

We give the elementary finite circle argument, following the route in [PR229, Section 1](https://github.com/GettysburgResearch/collatz/blob/0ef38ad5a2843bd892590e89bf2aca6f3032a391/research/pursuit-20261211/pointwise/Pointwise63Window.md). Take a word \(W\) of length \(d>0\). Apply the argument to the longer word \(1W\) and let \(I\) be the **open** dyadic arc of fractions beginning with \(1W\). The extra initial one prevents an occurrence from relying on leading padding.

The closed circle set of points whose images under every \(2^u3^j\), \(u,j\ge0\), avoid \(I\) is finite and rational. For clarity, suppose it is infinite. Its nonempty set of accumulation points is compact and forward invariant by local injectivity. Choose a nonempty minimal compact invariant subset \(A\) in that set, by the nested intersection property. For every positive integer \(p\), the products \(2^{pu}3^{pj}\) approximate any real targets tending to infinity with relative error tending to zero. Indeed \(\log 3/\log 2\) is irrational, so finitely many nonnegative multiples of \(p\log 3\) form arbitrarily fine nets modulo \(p\log 2\). Then add nonnegative multiples of \(p\log 2\) to reach large target logarithms.

If \(A\) is finite, both maps permute it. Choose \(p\) fixing all these points under both powers. At any point of \(A\), scale arbitrarily small nonzero differences from points of the original closed set by \(2^{pu}3^{pj}\). The approximation just proved and compactness give the entire circle in the original set, impossible. If \(A\) is infinite, choose any large integer \(q\) prime to six, take \(p\) with \(2^p,3^p\equiv1\pmod q\), and choose a minimal nonempty compact subset \(C\subset A\) invariant under these two powers. It is infinite, since otherwise its images by \(2^i3^j\) for \(0\le i,j<p\) would have finite invariant union in \(A\). Scaling differences of nearby pairs in \(C\) gives \(C-C\) equal to the circle. Hence \(C\cap(C+1/q)\) is a nonempty compact invariant subset of \(C\), and minimality gives \(C\subset C+1/q\). Thus \(C\) contains a translated grid of mesh \(1/q\). Arbitrarily fine grids again contradict omission of \(I\). A finite exceptional set consists of rational points by its finite doubling orbits.

Choose an integer \(D\ge1\) clearing their denominators. Compactness gives constants \(M\) and \(\eta>0\) such that
\[
  \|Dz\|\ge 1/4\quad\Longrightarrow\quad
  \text{some }2^u3^j z,\quad 0\le u,j\le M,
  \text{ lies in }I\text{ at distance }>\eta\text{ from its complement}.    \tag{8}
\]
Here \(\|\cdot\|\) denotes distance to the nearest integer. Use finitely many open preimages covering the compact set on the left, then minimize the maximum of the finitely many distances to the complement.

Write \(DX=2^b X'\) where \(b\ge0\) and \(1\le X'<2\). Apply (2) to \(X'\). Discard changes at positions \(v\le M+d+2\) and the last \(M\) rows. This costs \(O_W(m)\) changes since each row has length at most \(\gamma m+2\). For each remaining change at \(v\) of row \(t\), put \(z=3^tX/2^{b+v+1}\). The first two fractional bits of \(Dz\) differ. In particular \(\|Dz\|\ge1/4\), and (8) locates the longer word at a cut
\[
              \frac{3^{t+j} X}{2^{b+v+1-u}},\qquad
              t+j<m,\quad b+v+1-u\ge d+1.                    \tag{9}
\]
For each output row and cut there were at most \((M+1)^2\) input changes, since fixing \(j,u\) determines \(t,v\). This proves \(\gg_W m^\gamma\) genuine occurrences on the real-seed rows. It still works if the real numbers \(3^t X\) are perturbed by less than \(\eta\), by the margin in (8).

## 5. Actual Collatz states

Put \(H_t=\sum_{i<t}e_i\), \(L=\lfloor\log_2 x_0\rfloor\) and \(X=x_0/2^L\). Exactly,
\[
 Y_t=2^{H_t-L}x_t
    =3^t X\prod_{i<t}(1+1/(3x_i)).
\]
For \(x_i\ge2^{4m}\) throughout, \(0\le Y_t-3^tX\le 2\cdot3^m(\exp(m/2^{4m})-1)=o(1)\), uniformly for \(t<m\). In particular \(Y_t\le 2\cdot3^m+1 < 2^{4m}\) for all sufficiently large \(m\), whence \(H_t<L\). The integer part of \(Y_t\) is exactly a prefix of the actual binary expansion of \(x_t\) of length at most \(\lceil\gamma m\rceil+3\). Equations (8)–(9) survive this perturbation. This proves (3).

For quantitative clarity, (1) and (2) count changes with padding. The finite circle argument loses constants depending on the chosen word and gives no numerical onset in (3). It does not require an asymptotic frequency hypothesis on the orbit.
