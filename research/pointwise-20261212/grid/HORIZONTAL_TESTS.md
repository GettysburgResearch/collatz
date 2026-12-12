# Conditional bridge estimates outside dyadic sets of small content

**Proposed written argument.** This supplies the geometric and compactness
steps between [SILENT_INTERVALS](SILENT_INTERVALS.md) and
[DYADIC_DENSITY](DYADIC_DENSITY.md). All positions, clocks and
parameter ranges are those of SILENT_INTERVALS §§1–2. Work in one
half-open cell $[x_0,x_0+n)$ of the x line. Dyadic intervals always
refer to descendants of this cell unless another parent is specified.

## 1. Statement

Fix $0<\rho<1/2$, positive $\delta,\omega$, and an integer $L\ge1$.
Fix $D_0\ge4$ integral and $c_*=2^{-D_0}$. We use n a sufficiently
large power of two. For $P=2^{-q}n$, $0\le q<L$, put
$$
 R_P(x)=\int_{P/2}^P
      1_{\{(x-p/\gamma,\mu p/\gamma)\text{ lies in a tile
                                    of side }\ge c_* P\}}
                      \,\frac{dp}{p}.                              \tag{1}
$$
Use the original sides. Write
$W_m(x)=\exp(\frac12\sum_{q<m}R_{2^{-q}n}(x))$.

Two lists of flags are sufficient. The first list consists of
descendants J at depths j of the parent n-cell, satisfying
$$
                    \sum_J 2^{-(1-\rho)j}\le\omega.               \tag{2}
$$
For the second list, at every P and in each P-cell use descendants
at depths $j\ge D_0$ **within that cell** of total relative length
at most
$$
                   C\delta^{-1}(j-D_0+1)^2 2^{-j}
                       \quad\text{at depth }j,                    \tag{3}
$$
with an absolute C. All flagged intervals in either list have
length at least $n^{1/3}$. The choices may depend on the board
and the cell, and are uniform over the experiments satisfying
SILENT_INTERVALS (4) with this board and x.

For every $1\le m\le L$ we have
$$
           \mathbb E_n F_{2^{-m}n}
              \le C e^{\delta m/2} W_m(x) F_n                     \tag{4}
$$
with an absolute C, whenever the starting intercepts are at most
$K^{10}$, x misses the first list and it misses the second
list on the first m octaves $q=0,\ldots,m-1$.
The onset may depend on all fixed parameters. We allow fixed
constants in the bounds of SILENT_INTERVALS (4) throughout.

## 2. The second list and the limiting line

In a P-cell, for $j\ge D_0$ consider the tiles of side in
$(2^{-j-1}P,2^{-j}P]$ meeting the lines in (1) for x there.
For every fixed finite range of j the sum of their sides is $O(P)$
by [TILE_BUDGET (1)](../capacity/TILE_BUDGET.md). The constant is independent
of j since the h coordinates are in the cell enlarged by P and
the a coordinates are $O(P)$. Thus the same is true up to a
slowly increasing cutoff $J(n)\to\infty$, chosen so that the last
dyadic cells still have length $\ge n^{1/3}$. Each tile contributes
to (1), if included, by at most $C 2^{-j}$ on a set of x of length
at most $C 2^{-j}P$. Indeed its x projection along these rays has
length at most its side divided by $\mu$, and the time length in
p is at most $\gamma$ times the side. Bound its contribution by
that constant on all depth-j cells meeting its projection.
The sum of the majorants has average $\ll 2^{-j}$. Flag the cells
where the sum exceeds $\delta/(2(j-D_0+1)^2)$, giving (3).

Suppose x avoids these flags in the first m octaves and pass to
limits as in SILENT_INTERVALS §2, with $b=2^{-m}$. Then
$$
                \int_O\frac{dt}{1-t}
                  \le \delta m+\liminf\sum_{q<m}R_{2^{-q}n}(x).   \tag{5}
$$
Indeed in each octave, the actual ray integral for all sides down
to $2^{-J(n)-1}P$ is bounded by $R_P+\delta$. Every point of the
line in a positive limiting open tile is eventually in a tile
above this floor, so Fatou's lemma applies.

We will use a more precise property of limiting lines. For each
limiting tile of positive side $\sigma_i$, take the closure of
its projection to q along the rays in SILENT_INTERVALS (6),
allowing all positive radii. Enlarge this interval by
$1000\sigma_i$ at both ends, obtaining $I_i^+$. We call q
regular if
$$
                     \sum_{i:q\in I_i^+}\sqrt{\sigma_i}<\infty.   \tag{6}
$$
This implies the square-root summability of the tile interval
lengths. The set failing (6) has arbitrarily small dyadic
$(1-\rho)$-content in $[0,1]$, with covers by relative interiors
of unions of dyadic intervals. To see this, the sum of all sides
is bounded, and $|I_i^+|\ll\sigma_i$. For
$2^{-j-1}<\sigma_i\le2^{-j}$, enlarge again to neighboring
depth-j intervals. The average contribution to (6) is
$O(2^{-j/2})$. Cover the places where this contribution exceeds
$j^{-2}$ by the corresponding dyadic intervals and their neighbors.
For all $j\ge j_0$ the cost is
$O(\sum_{j\ge j_0}j^2 2^{-(1/2-\rho)j})$, tending to zero,
and the union covers every point failing (6).

## 3. The horizontal subdivision with a depth penalty

Choose constants
$$
 \rho<\tau'<\tau<1/2,\qquad
       1/2<\alpha<1-\tau,\qquad \alpha+\tau<\alpha'<1 .
$$
For any admissible rectangle Q of width T and height $\beta T$,
$\beta=1/32$, in the $(u_{\rm board},w)$ coordinates with
$w=v_{\rm board}+\mu u_{\rm board}$, use the subdivision
in [Simultaneous §4](../capacity/SIMULTANEOUS.md) with $\lambda=1$.
For every $A\ge1$ there are functions $f_l(w)$, $l\ge1$,
constant on dyadic depth-l bands within its w interval J,
such that
$$
                  |J|^{-1}\int_J f_l\le 2^{-A-\tau l}.             \tag{7}
$$
On almost every w with $\sum_l f_l(w)\le1/2$ there is a law
on binary changes at bit P in row z with
$$
 \begin{split}
   & P/\gamma\text{ in the horizontal interval of Q up to }O(1),
                  \qquad |z-P/2-w|\ll1,\\
   & \Pr_w(P\in I)\ll 2^A\min(1,|I|/T)^\alpha
                                                   \quad (|I|\ge1).
 \end{split}                                                       \tag{8}
$$
In fact stop the supermartingale of Simultaneous (6) at the
first cumulative deficit above A and let $f_l$ be the conditional
probability of first stopping at cumulative depth l. Band
decisions up to that depth only use the selected bands, giving
constancy as in [BRIDGES §6](BRIDGES.md). The stopped product
gives (7), and retaining the surviving horizontal choices gives
(8) by the last part of Simultaneous §4. In that argument the
depths of all rich steps are bounded by a constant independent
of A.

## 4. Flags for horizontal tests

Choose a number $\rho<\nu<1/2$. Use every integer scale
$s_0\le s\le (\log_2 n)/10$ with $s_0$ sufficiently large in
terms of the fixed parameters. Put $t_s=2^{-s}$, $T=t_s n$,
$A=\nu s$. Partition the parent x-cell into subcells of length
$T/256$, with centers $x_c$. Partition the n possible restart
dates, indexed by remaining counts of dates $1\le p\le n$,
into consecutive blocks of T dates. In each take the largest p,
called $p_c$. In this section we reserve the letter P for
a bit position on the board.

For a block with $p_c\ge 2^{-L}n$ and an x-subcell take the
rectangle Q with
$$
 \begin{split}
    x_c-p_c/\gamma+3T < u_{\rm board}<x_c-p_c/\gamma+4T,\\
                      |w-\mu x_c|<\beta T/2 .
 \end{split}                                                       \tag{9}
$$
All such rectangles are on the board with the required margins
for $s_0$ large, by $x\asymp K$, $n=o(K)$ and the lower bound
on $p_c$. Use the functions of §3 when Q is normal, meaning
no meeting tile has side greater than T. Otherwise mark the
block as obstructed at this x-subcell and set all functions
to zero. Do the same, without marking, for unused blocks.
Write $f_{l,j}$ for these functions on restart block j, extended
by zero. The x-subcell is implicit.

Use the quantities
$$
  G_l(x)=\frac{T}{n}\sum_j \frac1{\sqrt n}
       \int_{|w-\mu x|\le 10s\sqrt n} f_{l,j}(w)\,dw .
$$
We construct flags satisfying half of the budget (2) so that
every unflagged x satisfies, at every scale tested,
$$
                     \sum_l G_l(x)\le s^{-4}.                     \tag{10}
$$
In the following construction the w-neighborhood is inside
the interval in (9) for large n, uniformly over all s tested,
since $T\ge n^{9/10}$.

Take $l_* =\lfloor\log_2(T/\sqrt n)\rfloor$. For $l<l_*$
bound $G_l$ by its supremum on each depth-l dyadic descendant
of the x-subcell. These bounds have average
$O(s^2 2^{-\nu s-\tau l})$ on that subcell. Indeed the integral
divided by $\sqrt n$ is bounded by $20s$ times the largest
band value in the neighborhood. A w-band at this depth affects
x over length $O(sT2^{-l})$ even after enlarging to the
descendants it meets. Sum the band values using (7).
For $l\ge l_*$ group the entire tail and take its supremum
on each descendant at depth $l_*$. Now use the integral over
the enlarged neighborhood of that descendant instead of the
pointwise maximum. The same average bound holds with $l=l_*$
because $T2^{-l_*}\asymp\sqrt n$ and the integrals of the
tail sum geometrically in (7).

Flag the descendants where these bounds exceed
$c_1 s^{-4}2^{-(\tau-\tau')l}$, including the tail convention.
Choose $c_1>0$ small so that (10) holds elsewhere. At each
depth l the relative cost in length is $O(s^6 2^{-\nu s-\tau' l})$.
The depth relative to the parent n-cell is $s+8+l$. Therefore
the contribution to (2) is bounded by
$$
   C\sum_{s\ge s_0}\sum_{l\ge1}
       s^6 2^{-(\nu-\rho)s-(\tau'-\rho)l}<\omega/2
$$
by choosing $s_0$ large. All flagged intervals have length
at least a constant times $\sqrt n$.

## 5. Restarts and the support of ties

Consider a convergent sequence as in SILENT_INTERVALS §§2–3.
Assume the positions x pass the horizontal tests (10), and
the limiting q satisfies (6). We verify
SILENT_INTERVALS (7), with any $b=2^{-m}$ for $1\le m\le L$.

Fix s large, and take a date with $bn\le p\le n$ in a
nonobstructed block at this scale. At a tie, write u for
the common remaining grade. We seek (8) on a band of length
$\sqrt T$ about
$$
              w_0=B_0-P_0/2-(u-p/2).
$$
If $|u-p/2|\le s\sqrt n$, this band lies in the window of
(10) for all sufficiently large n, by SILENT_INTERVALS (4).
Call the band good if at least half of it satisfies the test
$\sum_l f_{l,j}\le1/2$.

We bound the expected fraction of dates whose band fails.
For this estimate define u even off ties, from the first
arm alone. Discard $n-p<n/s$ dates at cost $O(1/s)$.
In the conditional experiment started with bounded normalized
counts, the probability of $|u-p/2|>s\sqrt n$ is $O(e^{-c s^2})$
for all sufficiently large s by the marginal binomial law.
The largest atom of u on the retained dates is $O(\sqrt{s/n})$.
The number of integer u in range with failing band is at most
a constant times
$$
             \int_{|w-\mu x|\le10s\sqrt n}\sum_l f_{l,j}(w)\,dw .
$$
Indeed every failing band accounts for at least $\sqrt T/4$
of that integral before overlap, and the bands have multiplicity
$O(\sqrt T)$ since their centers are spaced by one.
Averaging over dates and using (10) gives
$O(1/s+e^{-c s^2}+s^{-7/2})$. Intercepts exceeding $K^{40}$
may also be discarded at vanishing cost as in SILENT_INTERVALS §4.
These are estimates before imposing any tie condition.

On a retained tie sample w uniformly on the good portion of
the band, then a change by (8). Write
$$
                l=P-P_0+p,\qquad q'=z-B_0+u.
$$
By (9), $2T<l<8T$ for large T and
$|q'-l/2|\le C\sqrt T$, since $q'-l/2=z-P/2-w_0$.
If d is the integer in SILENT_INTERVALS (1), then
$$
          \operatorname{dist}(3^{q'}d/2^l,2\mathbb Z)\ge1/4.
$$
Indeed up to sign the main term is $2^{-P}3^z X$, at distance
at least $1/2$ by the changed bit. The contribution of the
intercepts is $O(K^{40}2^{-\mu l+O(\sqrt T)})=o(1)$ and
the error in SILENT_INTERVALS (4) remains exponentially small.
The distribution just constructed satisfies
$$
 \Pr(l\in I,\ q'-l/2\in J)\ll
    2^{\nu s}\min(1,|I|/T)^\alpha\min(1,|J|/\sqrt T)
                      \quad (|I|,|J|\ge1)
$$
by (8) and uniform sampling in the band. The second event
requires w to lie in a bounded enlargement of $J+w_0$.

Apply [TOWERS §1](../capacity/TOWERS.md) to the integer translate at
this prefix, exchanging arms if necessary. Its proof works
with exponent $\alpha>1/2$ in the first factor and gives
an expected increase in the absolute unscaled count difference
of at least
$$
                           c\,2^{-\nu s}\sqrt T
$$
over the next $10T$ dates. In fact the cost in integrating
the joint excursion kernel is
$O(2^{\nu s}/T)$ per coefficient by the dyadic sum with
exponent $\alpha-1/2>0$. The constants are independent of s.
The choice $10T$ leaves room after every tested date l,
and $s_0$ was taken large enough that $10T<2^{-L} n$.
All other prefixes have nonnegative expected drift. Summing
over restart dates, the expected drift is at most $O(T\sqrt n)$.
Each one-step increment of the expected absolute difference
occurs at most $10T$ times, and the total increase is $O(\sqrt n)$
by bounded martingale increments. Therefore the expected fraction
of retained ties is $O(2^{\nu s}\sqrt{t_s})$, tending to zero
as $s\to\infty$.

It remains to localize the obstructed blocks. For each fixed s,
every limit point of a date in such a block lies in the closed
time set $E_s$ where the line in SILENT_INTERVALS (6) is within
$20t_s$ in both coordinates of a closed limiting tile of side
at least $t_s$. Indeed (9) differs from the corresponding ray
by at most $10T$ in each original coordinate. Only boundedly
many tiles meet this test at fixed s, including after the clipping
of SILENT_INTERVALS §2. In particular $E_s$ is closed. Every
tile involved has $q\in I_i^+$, since $w/\mu$ is the x projection.
The length of times contributed by such a tile is $O(\sigma_i)$
by transversality. By (6) the contribution of the tail of
this list tends uniformly to zero, and for each fixed tile
the limiting closed intersection differs from the open one
by at most two endpoints. Consequently
$$
                         |E_s\setminus O|\longrightarrow0 .
$$
The limiting clock has density at most one. On every open set
with closure disjoint from $E_s$ all discrete restart dates are
eventually unobstructed. By weak convergence of the expected
clock measures, followed by exhaustion of the open complement,
$$
 \mathbb E\int_{[0,1-b]\setminus E_s}dA
   \ll 1/s+e^{-c s^2}+s^{-7/2}+2^{(\nu-1/2)s}.
$$
Letting s increase proves the required support assertion.

## 6. Uniformity and completion of the first list

Take all positions x passing (10) for which some experiment
fails (4) for at least one m with the first m octaves
unflagged in (3). Use a constant in (4) strictly greater than the
one in SILENT_INTERVALS (8). We show these positions can be covered
using the remaining $\omega/2$ in (2).

Otherwise take a contradicting sequence of cells and boards with
$K\to\infty$, extracting their common limiting tile array as in
SILENT_INTERVALS §2. Every limit point q of the normalized failing
positions must fail (6). Indeed take a sequence tending to q and
stabilize m. If the starting normalized counts are unbounded,
pass to a subsequence with their norm tending to infinity and
apply SILENT_INTERVALS (2), which excludes failure at the fixed
ratio. Otherwise take a convergent subsequence of the counts
and then of the joint paths. At a regular q the preceding section
gives the clock condition, and (6) gives square-root summability.
SILENT_INTERVALS (8) and (5) then contradict failure.

The set of these limit points is compact in $[0,1]$. By §2 it
has a finite cover by relative interiors of unions of dyadic
intervals of total cost less than $\omega/2$. The same cover
works for all sufficiently late members of the sequence, and
its fixed finite depths ensure the length restriction. This
contradiction gives (2) and completes the proof of (4).

The subdivision and limit arguments are written mathematics.
No rates in K for the compactness step are asserted.
