# Joint digit frequencies in arbitrary integer bases

**PROPOSED written theorem.** Use the ordinary shortcut map
$T(x)=(3^e x+e)/2$, $e=x\bmod2$. The inputs are
[positive entropy rigidity](CIRCLE.md) proved in this directory,
and the proposed Fourier restriction theorem of
[PR 232, RESTRICTION (2), floor case](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/rotation/RESTRICTION.md).
We use only its consequence for integer sums in §2. These
arguments have not been independently certified.

We also draw on the binary arguments in
[PR 234, ABSOLUTE §§2–4](https://github.com/GettysburgResearch/collatz/blob/3e549c6d5afff1f9a1e862e364be08f701cc3497/research/integer-fibres-20261212/bands/ABSOLUTE.md)
and the truncated variation in
[PR 236, DRAWDOWN](https://github.com/GettysburgResearch/collatz/blob/d1c4f0c90b6afaf8a60ac5ab49dc7ed3c1eda974/research/dec12_integral_orbits/excursions/DRAWDOWN.md).
All logs here are binary. Write $\gamma=\log 3$.

## 1. The test and two special cases

Let $x_0,\ldots,x_{N-1}$ be successive positive shortcut states,
with repetitions allowed. Fix $\eta>0$, let $S\to\infty$ and
assume
$$
                    x_i\ge S,\qquad N\ge S^\eta .
$$
Fix **any integer base** $b\ge2$, dimension $d\ge1$ and
$0<\epsilon<1$. Put $L=\log S$. Take $W=W(S)\to\infty$
integral and $\lambda\in\mathbb R^d$ allowed to vary with S.
Use $A=-\log\|\lambda\|_\infty$. Require
$$
   (-A)_+=o(W),\qquad
   \frac{b^W}{|v\cdot\lambda|}\le S^{1-\epsilon}
       \quad\text{eventually for each fixed }
                        0\ne v\in\mathbb Z^d.                     \tag{1}
$$
At an odd state x, consider the empirical measure on the torus
$\mathbb T^d$
$$
                 \mu_x=\frac1W\sum_{r=1}^W
                        \delta_{b^{-r}\lambda x\bmod1}.           \tag{2}
$$
A poor row means that $\mu_x$ has distance at least $\tau$
from Haar, in any fixed metric inducing weak convergence.
Take any fixed $\tau>0$. In all the statements one can test
instead the frequencies of a fixed finite list of digit words
with any fixed positive tolerance, by using boxes with Haar-null
boundary. The fractional digits in (2) start at position $r-1$
of $\lambda_j x$ and read rightwards, counting the units
position as zero. Ignore $O(1)$ boundary positions for fixed words.

**Bounded ratio.** Suppose $x_i\le C S$ as well, with C fixed.
The number of poor odd rows is $o(N)$, even for an arbitrarily
slowly growing W. Equivalently (2) tends to Haar in probability
on uniform odd dates, since the odd fraction tends to $1/\gamma$
by the product formula.
The result includes the following examples.

* Take integer offsets $B_j\ge0$ with pairwise gaps tending
  to infinity and $\max_j B_j+W\le (1-2\epsilon)\log_b S$.
  Then $\lambda_j=b^{-B_j}$ gives joint fair frequencies
  in the aligned bands $[B_j,B_j+W)$. In (1) each fixed
  combination is dominated by its first nonzero coefficient
  in increasing order of offsets. The lowest band may begin
  with the units digit. This works even for overlapping bands
  with arbitrarily slowly diverging offsets and W.
* Take $\lambda$ fixed with coordinates linearly independent
  over the rationals, for instance $(1,\sqrt 2,\sqrt 3)$,
  and $W\le (1-2\epsilon)\log_b S$. This tests simultaneous
  frequencies in the low digits of the corresponding real
  multiples, using all integer positions in the band together.

These examples require $\epsilon<1/2$. The bounded ratio
case applies to any fixed-ratio family of primitive cycles
by the classical period lower bound $p\gg S^c$ for some
$c>0$ from the [odd rotation](../grid/SHORT_PERIODS.md#1-reduction-to-short-intervals-and-rotation-estimates),
with $S$ the minimum odd state. The shortcut states have the
same minimum since a run of halvings ends at its least value.
A fixed upper ratio for odd states gives a fixed upper ratio
for the full shortcut lap by the one-step bound.

**Logarithmic windows.** Take $n=\lfloor\epsilon L/4\rfloor$.
For a launch i with $i+n<N$, let $H_j=\log x_{i+j}$ for
$0\le j\le n$. For $a\ge0$ define $U_a([s,t])$ to be the
maximum of
$$
                \sum_{k}(H_{v_k}-H_{u_k}-a)_+
$$
over disjoint step intervals $[u_k,v_k)$ in $[s,t)$, and
$D_a$ by using $-H$ in place of H. Define
$$
       V_a=\min_{0\le c\le n}
              \big(H_c-L+D_a([0,c])+U_a([c,n])\big).
$$
Fix any nonnegative function $r_0=o(W)$ such that $A+r_0\ge0$.
For some $\sigma>0$ there are at most $O(NS^{-\sigma})$
launches satisfying both inequalities below.
$$
 \begin{split}
     V_{A+r_0}&\le \sigma L,\\
     \#\{0\le j<n:\ x_{i+j}\text{ odd and poor}\}&\ge\tau n .
 \end{split}                                                     \tag{3}
$$
The selected center must be near the floor. Looking forward
from it, charge only upward movements beyond the band depth.
Looking backward, charge only downward movements in chronological
order beyond that depth. For bounded ratio choose $c=0$ and
take $r_0=o(W)$ large enough to absorb the fixed spread.
In this case a positive proportion of poor odd rows would
force a positive proportion of poor windows at a possibly smaller
tolerance by double counting, since only $O(n)$ boundary dates
can be in fewer than n windows. This proves the bounded ratio
assertion from (3). Only the window estimate has a power saving
at arbitrarily slowly growing W.

If one requires also $x_i\le S^{1+\sigma}$ the same conclusion
holds with a fixed positive tolerance
on the **fraction of odd rows** in place of $\tau n$.
Indeed the grade in the n steps is at least
$(n-\sigma L-o(1))/\gamma$ by the exact product and the
bounds on the first and last state. One may decrease $\sigma$.

There is no rate claim uniform in all scales of band width or
near rational relations in (1). The window statement only uses
a fixed positive tolerance in (2). It does not assert anything
about the distribution at the units position alone.

## 2. Producing compressed circle arcs on many windows

For contradiction choose a sequence of violations of (3)
with $\sigma\downarrow0$, having at least $N S^{-o(1)}$
distinct launch indices. This suffices for the existence of
some fixed exponent by diagonal selection. Work with their
uniform law. All these windows have $V_{A+r_0}=o(L)$. The only consequence we need from
the cited restriction theorem is that for any set E of
states observed at $N S^{-o(1)}$ different dates and any
fixed $\kappa>0$, there is a **fixed** integer k such that
$$
                          |k E|\ge S^{1-\kappa}                   \tag{4}
$$
eventually. Use uniform sampling on the selected indices
with multiplicities and the convolution atom bound in that
source, taking its loss smaller than $\kappa$.
Here $kE$ consists of ordinary sums allowing repetitions.

Draw a uniform date in the chosen window, and independently
a uniform $r\in[1,W]$. Pass to limiting finite-dimensional laws
on the two-sided tape of parities and vectors
$b^{-r}\lambda x_{i+j}\bmod1$, viewed from that date. Arbitrary
padding at the ends of the window is harmless. The limit
is stationary under the time shift and the simultaneous
multiplication by b fixing the tape. The first invariance
uses $n\to\infty$ and the second shifts r by one. Each vector
coordinate satisfies [CIRCLE (1)](CIRCLE.md) since the scaled
additive correction tends to zero in probability by (1).
The odd mass is positive.

The vector law at the origin conditioned on an odd date cannot
be Haar. Indeed one may take the limit jointly with the random
empirical measure (2). This limiting random measure is almost
surely invariant for multiplication by b, by telescoping in r.
If its conditional barycenter on odd dates were Haar, ergodicity
of Haar would make it Haar almost surely there, contradicting
the positive mass in the closed set of poor rows.

By Fourier uniqueness there is a fixed nonzero integer vector v
for which the projected scalar circle law on odd dates is
not Haar. Apply the commuting-map ergodic decomposition to
this scalar process and use [CIRCLE](CIRCLE.md) on components
with positive odd mass. So a positive part of the odd-date
law has **zero** entropy for multiplication by b.
Here the mixture of zero entropy components has zero entropy
as well by affinity. Equivalently, condition on the invariant
component label and use the first-digit argument of CIRCLE §5,
first with finite partitions of the labels.

Set $\Lambda=|v\cdot\lambda|$, reversing the sign of the
projection if needed. For a sufficiently slowly growing integer
$u=o(L)$ we can cover a fixed positive mass of the sampled
odd rows and positions in this projection by $2^{o(u)}$ arcs
of length at most $3\cdot 2^{-3u}$. In fact the zero entropy
part needs only $2^{o(u)}$ cells at this resolution except for
vanishing mass, by the entropy bound and Markov's inequality.
Use cells from the b-adic partition of depth $\lceil3u/\log b\rceil$
and enlarge them to open arcs. Apply weak convergence at
each fixed u and then diagonalize.

Keep one r with these arcs covering a positive fraction of
the window-date pairs at odd dates. We can require
$$
 M=b^r/\Lambda,\qquad
  A+r_0+6u\le\log M\le(1-\epsilon)L,                               \tag{5}
$$
by slowing u to $o(W)$ and discarding $o(W)$ positions. Indeed
$\Lambda\le \|v\|_1 2^{-A}$, and the upper bound is (1).
In a positive fraction of our windows there are thus at least
$\zeta L$ covered odd dates, for a fixed $\zeta>0$.

## 3. A common record of exact carries

In each such window choose c attaining the variation minimum.
Use local indices and
$$
                x_{i+t}=M V_t+r_t,\quad V_t\in\mathbb Z,\quad
                         0\le r_t<M .
$$
M need not be integral. Cut at c and into pieces of at most
u steps on both sides. In each such piece with at least two
covered odd dates mark the subinterval from the first up to
but excluding the last, splitting at those two dates. Call
these subintervals selected. The resulting partition has
$O(1+L/u)$ pieces. The selected pieces contain at least
$\zeta L-o(L)$ odd departures, losing at most one covered
date per original piece.

On a piece from t to $t+s$ with q odd steps put
$P=2^s$, $Q=3^q$ and
$$
 \begin{split}
       P x_{i+t+s}&=Q x_{i+t}+C,\qquad 0\le C\le P Q,\\
                K&=P V_{t+s}-Q V_t,\\
       P r_{t+s}+M K&=Q r_t+C .                                   \tag{6}
 \end{split}
$$
The bound on C follows from the affine formula. Freeze c,
all cuts, selection flags, grades q and the K's on selected
pieces. These data cost only $o(L)$ bits, as in ABSOLUTE.
For clarity each original piece uses $O(\log(2+u))$ bits for
its cuts and counts. On each selected piece the arc indices
at the endpoints cost $o(u)$ bits. After splitting wrapping
arcs these determine K to boundedly many possibilities, since
$(P+Q)2^{-3u}=o(1)$ and $C/M=o(1)$ by (5).
Take a most frequent record. The surviving $N S^{-o(1)}$
launches also give $N S^{-o(1)}$ distinct observation dates
at time c, since c is fixed. Let E be the states at these
dates.

## 4. Moving away from c in both directions

For each cut t let $q(t)$ count the preceding odd departures
from the launch and put $h_t=3^{q(t)}2^{-t}$. At every cut
$$
                  \log h_t=H_t-H_0+O(n/S)
$$
by summing the logarithmic corrections. Along any forward
step in the list of cuts, the multiplier of h is $Q/P$.
Traverse from c to n and separately from c to zero. A piece
in the traversal will have incoming and outgoing quantities
related by
$$
           P' r_{\rm out} \ \pm M K= Q' r_{\rm in}\ \pm C
$$
using (6), with $(P',Q')=(P,Q)$ on the right and $(Q,P)$ on
the left. Write $\Delta=\log(Q'/P')$ on that step.

For either traversal use widths $w_t$ at its successive cuts,
between $2^{3u}$ and M. Construct them **backwards** along
the traversal, starting at the final cut with $w=M$, by
$$
       w_{\rm in}=\max(2^{3u},\min(M,P'w_{\rm out}/Q')) .
$$
Then the nonnegative costs
$$
           a_{\rm piece}=\left(\log
              \frac{Q'w_{\rm in}}{P'w_{\rm out}}\right)_+
$$
sum to $o(L)$ over both traversals. Here are the details.
Put $B=\log M-3u$ and $d_t=\log(M/w_t)$.
In that backwards scan add $\Delta$ to the current d,
record any excess above B as cost, and clip to $[0,B]$.
Between consecutive returns to zero, whenever any cost is
incurred, the cumulative cost through the last positive cost
equals the cumulative increment through it minus B. The same
holds for a final segment with no return. Thus the total
is bounded by the maximum over disjoint intervals of the
sum of positive parts of net increments minus B. Reversing
the scan order preserves this maximum. On the right the
increments telescope to differences of $\log h_t$ and on
the left to reversed differences. By (5) we have $B\ge A+r_0$,
so the bound follows from $V_{A+r_0}=o(L)$ and total error
$O(n^2/S)$.

## 5. Too few sums at the center

Take any fixed positive integer k and a tuple of k windows
in the common class. Record their sum of center remainders
to unit precision, at cost $\log M+O_k(1)$ bits. This fixes it
to boundedly many intervals of each initial width. On each
traversal keep the interval of the remainder sum at the
current width. Given an incoming interval, compare two tuples
there by taking differences of sums in (6). Write a star for
these differences. Since $C\le P'Q'$ and $Q'\le2^{2u}$,
$$
           |M K_*|\le Q'w_{\rm in}+k P'M+k P'Q' .
$$
Thus if the piece is unselected the sum of its K's takes
$O_k(P'2^{a_{\rm piece}})$ possibilities. Otherwise it is
already known. Given this sum,
$$
           |P' r_{{\rm out},*}|\le Q'w_{\rm in}+k P' Q'
$$
so the next interval has $O_k(2^{a_{\rm piece}})$ possibilities.
The total overhead from the intervals and the costs is $o(L)$.

All K sums on the right determine $\sum V_c\bmod 2^{n-c}$
by concatenating and using odd coefficients. Those on the left
determine $\sum V_c\bmod 3^{q(c)}$ using powers of two as units
at three. The two moduli are coprime. Their product is
$$
                     2^n h_c=\prod P'.
$$
On selected pieces the saved $\log P'$ is at least q in both
directions. The information used so far is therefore at most
$$
              \log M+\log(2^n h_c)-\zeta L+o(L)
$$
bits. Each center state is at most $S^{1+o(1)}$ by the choice of c.
So the number of lifts of $\sum V_c$ costs at most
$L-\log M-\log(2^n h_c)+o(L)$ bits, using
$\log M+\log(2^n h_c)\le(1-\epsilon)L+2n$.
Given the lift and the initial unit cell, $\sum x_{i+c}$ has
at most two possibilities by integrality. Consequently
$$
                     \log |k E|\le L-\zeta L+o(L).
$$
This contradicts (4) with $\kappa<\zeta$ and proves (3).
