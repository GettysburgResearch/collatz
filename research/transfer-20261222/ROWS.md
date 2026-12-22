# Almost every row of an odd multiple of the powers of three

**PROPOSED.** This is a number-theoretic claim for independent review. Put $\gamma=\log_2 3$. Write $s_m(x)$ for the number of places $1\le i<m$ where bits $i-1,i$ of x differ. For every fixed $\epsilon>0$,
$$
   \boxed{\displaystyle \sup_{k\ {\rm odd}}
     \frac{\#\{0\le q<m:s_m(3^q k)<m^{1-\epsilon}\}}m\ \longrightarrow\ 0.}       \tag{1}
$$
The multiplier can change with m, including arbitrary odd residues modulo $2^m$. Thus an arbitrary interval of m consecutive nonnegative exponents works. Even for $k=1$ a bound for the **sum** over q with exponent $2-o(1)$ would not imply (1). No assertion about a specified exponent or positive limiting transition density follows.

[PR 230, Triangles][Tr], [Quadratic][Q] and [Slices][S] supply the starting ideas. We include the proof because three changes matter. We work against the **bottom** of an integer expansion with no bound on the seed size. We slice at the exact exponent, where a run can appear abruptly along an entire edge. We control the expected number of refinements lost to these births by integrating over the exponent. We need only row counts, allowing an average bound on lost levels. The sole deep arithmetic input here is the [p-adic Subspace Theorem][ST].

## 1. The array

Replace k by a positive odd representative. Use coordinates $u,v$ with time $t=u+v$ and bit position $\gamma u$. Make a finite family of open triangles from the integer rows $q=0,\ldots,m-1$. For every change at position j of $3^q k$, including a change at the top into zero padding, let C be the nearest odd multiple of $2^j$ and $d=3^q k-C$. We use $j\ge1$. The change condition gives $0<|d|\le2^{j-1}$. The nonzero inequality uses oddness. Use the interval
$$
          (l,h)=(\log_3(2|d|),(j-1)/\gamma)
$$
when nonempty. If the run ending at $j-1$ starts at i, then $2^{i-1}\le|d|\le2^i$ (also valid for $i=0$). Thus only bounded lengths at run ends are lost. These intervals are disjoint within a row.

At each q start a triangle for each interval not carried from the preceding row. At birth $b=q$ put $a=b-l$, $s=h+a-b$, $Z=3^{-b}C$. The open triangle is
$$
              u<h,\qquad v<a,\qquad t>b .                            \tag{2}
$$
For later time t its interval in u is $(t-a,h)$ until empty. This gives exactly the claimed persistence at integer times. Indeed a surviving interval at the next date has $|3d|<2^{j-2}$ so $3C$ is still the center at a change and the lower endpoint advances by one. Between integers the intervals only shrink. Completing past m preserves disjoint interiors. These are **full** triangles in $u>0$, since $l\ge0$. They can extend to $v<0$.

For nonintegral $t\in(0,m)$, $0<u<t$, every point outside the open triangles is within an absolute constant in bit position of a change on row $\lfloor t\rfloor$ or the bottom boundary. Indeed $3^{\lfloor t\rfloor} k\ge 3^{\lfloor t\rfloor}$, the interval losses at both ends are bounded and the left endpoint has moved by at most one. The upper padding change is allowed here.

The centers satisfy
$$
        |Z-k|=3^{-a}/2,\qquad |Z|_2=\tfrac12 3^{-h},
          \qquad |Z|_3\le 3^b.                                      \tag{3}
$$
The triangle side s can be arbitrarily large compared to the board.

## 2. Packing of separated right edges

In any square in $(u,v)$ of side R, take triangles meeting the square, of sides $s_i\le 2R$, with $|h_i-h_j|\ge\rho R$ for $i\ne j$. For every fixed $\rho>0$ and sufficiently large R,
$$
                         \sum_i s_i\le 9R .                          \tag{4}
$$
We also allow **separation in a instead of h**. This extends the local argument of [Quadratic §2][Q]. In particular the size of k does not enter the local height.

If (4) fails for arbitrarily large R, pass to a subsequence of fixed cardinality N, bounded by $1+3/\rho$ and at least five. If the lower corner is $(u_0,v_0)$, then
$$
 u_0<h_i\le u_0+3R,\quad v_0<a_i\le v_0+3R,\quad
             u_0+v_0-2R\le b_i\le u_0+v_0+2R .
$$
Use the vector of differences $Z_i-Z_1$, $2\le i\le N$. At infinity use as linear forms the differences to an anchor maximizing a, at two maximizing h and at three minimizing b. Each system is a basis. Pass to a further subsequence to fix the anchors. By (3) the product of the absolute values of all forms over the three places is at most
$$
            O_N(1)\,3^{-\sum_i s_i+\max a_i+\max h_i-\min b_i}
                  \ll_N 3^{-R}.
$$
Multiply the vector by $3^{\max b_i}2^{-\min j_i}$ where $j_i=1+\gamma h_i$. This clears denominators, preserves the product and gives height at most $2\cdot 3^{\max b_i-\min h_i-\min a_i}\le2\cdot3^{2R}$. Removing a common integer gcd cannot increase the product. The Subspace Theorem, e.g. with exponent $1/4$, now gives a fixed nonzero rational relation $\sum c_i Z_i=0$, $\sum c_i=0$, on a subsequence. At two the valuations of the nonzero terms are separated by $\gamma\rho R-O(1)$, an impossibility, in the case of h separation. With a separation instead, use $\sum c_i=0$ to write the relation as $\sum c_i(Z_i-k)=0$. The term with smallest a among nonzero coefficients dominates the others exponentially in real absolute value by (3), again impossible.

## 3. Two orientations of a box

Fix $\beta=1/32$. Choose $x=u$ or $x=v$, writing the other coordinate as $t-x$. Work in a rectangle
$$
        Q=\{x_0<x<x_0+T,\ t_0<t<t_0+\beta T\}.
$$
On any time line inside Q the full triangle interval is $(t-A,H)$ with $(H,A)=(h,a)$ or $(a,h)$, respectively, for $b<t<H+A$. Call Q admissible if either **all** meeting triangles have side at most T (normal), or **all** have $b-A\ge x_0$ (protected). A box in u starting at zero is protected. Two facts will be used repeatedly.

1. In any box of diameter $O(R)$ the sum over meeting triangles of $\min(s_i,R)^2$ is $O(R^2)$. Each contains a triangle of side $\min(s_i,R)/4$ near the contact, by shrinking about an interior point there. Use disjointness. Distances and area in all coordinates here are comparable.
2. In an admissible box the times where any one triangle covers more than $(1-e)T$ of the section, $0<e<1/10$, lie in $O(1)$ intervals of length $eT$. Only $O(1)$ triangles have sufficient size. For each, either $s\le T$ so its remaining length $s-(t-b)$ requires $t-b<eT$, or protection gives the same restriction on its moving left endpoint.

**Placing a child.** Suppose a triangle's right edge $x=H$ is active throughout a time interval J of height $\beta r$, and for at least $2r$ before J. Then the rectangle $H<x<H+r$ over J is protected, when contained in Q. Any triangle meeting it at time w has right endpoint greater than H. If its birth is before $\inf J-2r$, its left endpoint at $\inf J-2r$ is less than H, contradicting disjointness just after that time. If its birth is later, the left endpoint at birth must be at least H by disjointness just after birth. The same construction applies outside the moving left edge $x=t-A$ by using the **other coordinate** $t-x$ and its fixed right edge A.

## 4. A uniform area gap at a finite resolution

For the next two sections we allow any finite family of full disjoint triangles as in (2). Retain triangles down to a side cutoff $L>0$. Assume the following local packing condition at this resolution. In every square of side R in $(u,v)$ with $L\le R\le 10T$, any subfamily meeting it of sides in $[L,R]$ whose h values or whose a values are separated by $\rho L$ has sum of sides at most $10R$. Here $\rho>0$ is sufficiently small and absolute. The condition is inherited on smaller boxes with the same L. For the actual triangles and any fixed $L/T>0$ it follows for large T from (4) with separation parameter $\rho L/(10T)$.

There is an absolute $c>0$ such that these retained tiles leave area at least $cT^2$ in any admissible Q, independent of L. We give details since the time direction differs from [Slices][S].

First consider sides at least $\beta T/10$. Their number is bounded by §3. They leave a uniform positive fraction of area. Otherwise rescale and translate to a fixed box, taking limits of the bounded number of half-plane boundaries with offsets in the extended reals. Areas converge by dominated convergence. A cover up to measure zero by the resulting disjoint-interior polygons requires one polygon to cover the box. Indeed an interior edge of a positive-area polygon missing part of the box would require an opposite normal from another polygon across a nonvertex point, while the three allowed normals have no opposite pair. One polygon alone is impossible by §3 fact 2 with e sufficiently small, which bounds its covered area strictly away from full uniformly.

Fix the orientation x of Q. On vertical lines of fixed x the section in the other coordinate has length $\beta T$. Thus a set of x of length $\gg T$ has remaining section gap $\gg T$. Remove neighborhoods of radius $\eta T$ of H for the large tiles, retaining a positive proportion by small fixed $\eta$.

Bin the remaining retained tiles meeting Q by H in intervals $[H_g,H_g+\rho L)$, and let $S_g$ be the largest side in such a bin. Representatives from even bins, and separately odd bins, give $\sum_g S_g\le 200T$ by local packing in one square of side $10T$. A bin can contribute only at $x\in[H_g-S_g,H_g+\rho L]$. Remove x in more than M such intervals and x within $2\theta S_g$ of any $H_g$. By summation we retain length $\gg T$ for an absolute large M and small $\theta$, taking $\rho<\theta/10$. These choices are independent of L. Each remaining active bin has $d_g=H_g-x\ge\theta S_g$.

Insert active bins in decreasing order of $d_g$. At each insertion suppose N vertical intervals, including those of the large tiles already present, have positive length in the section. Their full intervals $(b_i-x,A_i)$ persist as x increases by any amount less than $\min(d_g,\eta T)$, expanding downwards at unit speed. Thus each internal gap has length at least this minimum, by disjointness in the entire plane. For $N\ge2$ the remaining gap is at least $(N-1)\min(d_g,\eta T)$ while the newly covered length is at most $NS_g$. The gap retains a fixed fraction of its previous size since $\min(d_g,\eta T)\ge\min(\theta,\eta)S_g$. For $N=1$ and a new interval, the previous section was empty of tiles and the new interval covers at most $\beta T/10$. After at most M insertions integration proves the asserted area gap.

## 5. Most times have a gap

In the class of §4, for every $\delta>0$ some $c_\delta>0$ works uniformly so that at all but a $\delta$ fraction of times in Q the retained triangles leave length at least $c_\delta T$. To see this let d be the supremum of limiting densities $|W|/(\beta T)$ over sequences of admissible instances and time sets W whose uncovered area over W is $D=o(T^2)$. If the assertion fails then $d>0$. Take a diagonal sequence attaining d. Write $P_i$ for the intersection of Q with a retained triangle, $\sigma_i=\min(T,s_i)$. By §4,
$$
      \sum_i\iint_{P_i}(1_W(t)-d)\,dx\,dt\ge cdT^2-o(T^2).
$$
Since $|P_i|\ll\sigma_i^2$ and $\sum\sigma_i^2\ll T^2$, for a fixed $\lambda>0$ the indices with integral at least $\lambda\sigma_i^2$ have total $\sum\sigma_i^2\gg T^2$.

For such an index put $\sigma=\sigma_i$. The length of its section is zero before birth and afterwards is
$$
      l(t)=(\min(H,x_0+T)-\max(t-A,x_0))_+ .
$$
It is at most $\sigma$ and supported on a time interval of length at most $\sigma$. Remove times within $10e\sigma$ of birth or death and those where $l(t)\le 10e\sigma$. If $H>x_0+T-e\sigma$, remove also times when $t-A<x_0+e\sigma$. This last removal within the support costs $O(e\sigma)$ in length by §3 fact 2 with parameter $2e\sigma/T$. The total lost integral is $O(e\sigma^2)$. What remains has a bounded number of components with $l$ 1-Lipschitz. On each such interval either the right edge H is interior with margin $e\sigma$, or the left edge $t-A$ is, using the opposite orientation in the latter case.

Divide these components into intervals of length $\kappa\sigma$ with fixed $\kappa\ll e\beta$. The remainders cost $O(\kappa\sigma^2)$. If none of the full intervals had density of W above $d+\lambda'$ then freezing l at one endpoint on each would bound the original integral by $O(e+\kappa+\lambda')\sigma^2$, impossible on choosing the constants small enough in order. Use §3 to place an admissible child $Q_i'$ over a selected interval with width $\kappa\sigma/\beta$, inside Q and outside this triangle.

The children need not be disjoint. Each lies in a box of size $O(\sigma_i)$ containing also the disjoint small triangle from §3 fact 1. These boxes have multiplicity function N with $\int N^2\ll T^2$. For each box, all meeting boxes of no greater size have total area $O(\sigma_i^2)$ by packing their small triangles inside a constant enlargement. Count intersections in this order. Thus the sum of uncovered W areas over the children is at most $O(T\sqrt D)=o(T^2)$. Their areas sum to $\gg T^2$. Pick one with vanishing relative uncovered W area. The same L and triangles obey the inherited local condition there, even if the child width is less than L. The new limiting density along a subsequence exceeds d, a contradiction.

## 6. Refinement and the cost of births

We return to the actual finite triangles. Uniformly on sufficiently large admissible boxes the following two rules hold.

**Many choices.** Given $\delta>0$ and arbitrarily large fixed $k_0$, one can choose $k_0\le k\le k_1(\delta,k_0)$ so that except on a fraction $\delta$ of time bands in the dyadic subdivision of depth k, there are at least $c'_\delta 2^k$ disjoint normal children per band, each of width $r=T2^{-k}$. Use the grid in the parent's orientation. Discard boxes meeting any triangle of side at least r. The excess area discarded beyond those triangles is $O(r\sum_{s_i\ge r}\sigma_i)$ by perimeter, counting only triangles meeting Q. Sum over dyadic r to get $O(T^2)$ by §3 fact 1. Choose $k_1$ large enough to make this excess on some level at most $\delta\beta c_{\delta/2}T^2/8$. Section 5 with $L=r$ applies simultaneously to the finitely many levels by (4). At all but $\delta$ of times at least $c_{\delta/2}T/2$ of width survives in full grid boxes. This count is constant on each band.

**One choice after a delay.** At each dyadic depth j call a time bad if there is no admissible child of width $r=T2^{-j}$ over its whole band, contained in Q. We permit any horizontal placement and either orientation. For uniform t in the parent,
$$
             \sum_{j\ge1}\Pr(t\text{ bad at depth }j)\ll1 .           \tag{5}
$$
The constant is absolute. Here it matters that we integrate over the times of abrupt births.

At time t let $g(t)$ be T minus the maximum length covered by a single triangle in the section, taking the maximum as zero for an empty family. Group times by $8R\le g(t)<16R$ with $R=2^{-i}T$, $i\ge3$. This covers almost every time by §3. Each group lies in a bounded number of intervals of length $O(R)$ by fact 2 there, using the whole time interval for the first few groups. Depths with $r>R/100$ cost $O((1+i)R)$ integrated over this group. Fix one of the time intervals and restrict to finer depths.

Use the strip $x_0+R<x<x_0+2R$. If at t a triangle meets the strip with full section length at least $10r$ and age $t-b\ge 10r$, its right edge H is interior to Q with margins at least R. Indeed if H reached $x_0+T-R$, that triangle would cover at least $T-3R$ inside Q. The right edge persists for the band and the two widths of time required before it, so §3 supplies a protected child. Consequently at a bad t **no** such triangle exists.

For a bad t consider all triangles of side $s\ge r$ meeting the strip over its band. To prevent a normal child their horizontal projections over the band, enlarged by r at both ends, must cover the strip except possibly margins r. Otherwise a whole interval of width r fits, avoiding all those triangles. We bound the total length of these obstructions within the strip, integrated over t and summed over the fine depths.

* For $|t-b|\le 12r$, charge $O(\min(s,R))$ per triangle including the enlargement. The time cost at this depth is $O(r)$.
* Otherwise the triangle was born before the band. It contributes length $O(r)$ including the enlargement. Indeed its right endpoint is fixed and its left endpoint moves at speed one. If it misses the strip at t, including when it has died inside the band, it can sweep only $O(r)$ into it. If present there it has length below $10r$ by badness. The possible times lie in the lifetime enlarged by r and in the selected interval, at cost $O(\min(s,R))$.

For a given triangle the two integrated charges summed over $r\le\min(s,R/100)$ cost $O(\min(s,R)^2)$. All triangles charged meet a box of size $O(R)$ near the strip and selected time interval. Their total cost is $O(R^2)$ by §3. Each bad time at each such level requires obstruction length at least $R/2$. The integrated number of bad fine depths for the group is therefore $O(R)$. Summing also the coarse depths over i proves (5).

## 7. Counting points on almost all time lines

Fix $0<\alpha<1$ and a desired exceptional probability $\eta>0$. Use the many-choice rule while the current width exceeds a fixed $T_0$ large enough for that rule. On an exceptional band at depth k try a single admissible child starting at depth k and refining that band by halves whenever none exists. By (5) this stops almost surely and the unconditional expected number of extra depths is bounded absolutely. We may choose children for each band once and for all. In every case they stay inside their parent.

Choose the initial time uniformly. Whenever there are multiple children for its band choose uniformly among the assigned disjoint ones. Given the past choices the time is uniform in its current band because all selection probabilities are constant on that band. At a step let j be the used depth and H the number of choices. The nonnegative loss $j-\log_2 H$ has conditional expectation at most
$$
            \delta k + \log_2(1/c'_\delta)+C ,
$$
taking $c'_\delta\le1$. Indeed exceptional bands cost k plus the excess estimated by (5), and ordinary ones cost at most the logarithmic term. Since $k\ge k_0$, choose $\delta$ small and then $k_0$ large to bound this by $\lambda k$, with $\lambda>0$ arbitrarily small. Put $B=\log_2(T/T_0)$ at the root. The sum of the planned depths k is at most $B+k_1$ on every path, as only the last step can cross the threshold. Thus the expected total loss is at most $\lambda(B+k_1)$. Markov bounds the probability of total loss above $(1-\alpha)B$ by less than $\eta/2$ for large T. This uses no bound on the maximum extra depth.

For all but an $\eta$ fraction of times the conditional good-path probability is at least $1/2$. Each good terminal path has conditional probability at most $2^{-\alpha B}$ because $\sum j\ge B$. There are at least $2^{\alpha B}/2$ terminal intervals with disjoint interiors on this time line. Their widths can be very small. To avoid overcounting near one change, group them by their **immediate parents**. For a fixed time, every parent uses one common next width for all its assigned children. Thus these final parents are incomparable, have disjoint interiors and have length greater than $T_0$. Each has at most $2^{k_1}$ children. For almost every time each such parent has a point outside all open triangles, since disjoint open intervals cannot cover a connected interval unless one covers the whole, excluded by §3 fact 2. This null-set argument involves only countably many boxes. In the board $0<u<t$ the point is within bounded distance of a change or the bottom by §1. Since the parent intervals have length above $T_0\ge1$, each such boundary can serve only a bounded number of them, also when x is v. This gives $\gg_{\alpha,\eta}T^\alpha$ different boundaries on these lines.

## 8. Return to the integers

Fix a small $\xi>0$. Cover times $[\xi m,m]$ by finitely many adjacent time intervals of equal length $\beta T$ with $T\asymp_\xi m$, $T<\xi m/2$ and $\gamma T<m/2$. Take every root box in u with $0<u<T$. All are protected since $b-a=l\ge0$. They are inside $0<u<t$. All actual changes counted in §7 lie below bit m for large m. The bottom boundary accounts for at most one distinct boundary. Apply §7 with $\alpha$ strictly between $1-\epsilon$ and 1, taking $\alpha>0$. Since the count depends only on $\lfloor t\rfloor$, the number of exceptional integer rows is at most $(\xi+\eta)m+O(1)$ for large m, uniformly in k. Let $\xi,\eta$ decrease. This proves (1).

The argument gives no effective onset because of (4). The proof needs full disjoint triangles, and the uses of the two orientations in §§4–5 require both versions of (4). In particular a mean lower bound on digits alone cannot replace §6.

[Tr]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/TRIANGLES.md
[Q]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/altitude/QUADRATIC.md
[S]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/SLICES.md
[ST]: https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf
