# Count an upward excursion by its contribution to the intercept

**PROPOSED written theorem.** For the positive shortcut map
$T(x)=(3^b x+b)/2$ with $b=x\bmod 2$ write
$\gamma=\log_2 3$, $\Delta_x(t)=\gamma q_t(x)-t$ where $q_t$
counts odd departures before time t. All logarithms are binary.

For an integer L and an arbitrary interval of $2^L$ positive
integers the number of starts satisfying
$$
         \Delta_x(t)\ge-10^{-8}L\quad(0\le t\le100L)
$$
is
$$
                      O(2^{0.910709 L}).                          \tag{1}
$$
Consequently, every simple trajectory visits **any** interval of Y
positive integers at most
$$
                             O(Y^{0.910709})                     \tag{2}
$$
times. The uniform bound holds also for any set on which T is
injective and acts into itself. The constants are ineffective.

There is a mixed version. Use the free trit bands of
[MIXED](MIXED.md), with $L=\sum_i\log M_i$ possibly nonintegral,
$a_i=O(L)$, bounded b, and a horizon $\lceil100L\rceil$. Prescribe
R bits of departure parity on any bounded number of intervals
in the **first** $\lfloor L\rfloor$ dates. For any fixed
$0\le e\le10^{-8}$ and all paths with
$\Delta_x(t)\ge-eL-o(L)$ throughout, let V be the positive part of the sum of the
changes in $\Delta$ over all prescribed intervals. We obtain
$$
 \log\#\{\text{starts}\}
          \le 0.91070885(L-R)+2eL+.018V+o(L).                            \tag{3}
$$
In particular, (3) allows arbitrary upward drift. The trit bands
apply to (1) and (3). We only claim (2) for ordinary intervals.

**Inputs.** We use [MOMENT (4)](MOMENT.md) and precisely the
classical S-adic inequality [MIXED (4)](MIXED.md). See those files
for source pins, the integer certificate and dependencies.
[PR 237, GAPS](https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/tensor/GAPS.md)
bounds the counts with exponent 0.91127. Its use of the actual
binary length of each rising piece in the separation calculation
would leave an adverse coefficient here. We use the larger width
given by its intercept and change the stopping rule. This requires
the following guard. Placing consecutive enlarged pieces in the
same collision could allow their 2-orders to overlap. Alternating
the two groups on a rising interval will prevent that overlap.

## 1. Partitioning a family with similar grade counts

We give the proof along sequences $L\to\infty$. Put $K=L-R$.
An empty family needs no bound. We can assume the linearly
interpolated functions $L^{-1}\Delta_x(Lt)$ on $0\le t\le100$
converge uniformly to the same 1-Lipschitz function f, over all
members of the family. Indeed fix the grades on intervals of length
$\lfloor\sqrt L\rfloor$ and on one last shorter interval, keeping
a largest class. This costs $o(L)$ in the log count and the
functions in one class differ by $O(L^{-1/2})$. Compactness gives
a convergent subsequence, which suffices by starting with a
sequence testing a putative excess in the upper limit. Take a
further subsequence on which the scaled prescribed endpoints
converge. The slope of f lies between $-1$ and $\gamma-1$
where defined, $f(0)=0$, and $f\ge-e$.

Fix a large integer m. For arbitrary $\eta>0$ choose a fixed
partition of $[0,100]$ including the limiting prescribed endpoints
such that the sum, over its intervals, of the maximum deviation of
f from the chord on each interval is at most $\eta$. To see this,
approximate the a.e. derivative in $L^1$ by a step function
constant on intervals, including the required cuts. On each
interval the integrated absolute error relative to the mean
derivative is at most twice the error for any constant there.
Integration bounds the maximum chord error. Refinements retain
the same estimate using the original step function. We can
and do require mesh at most $1/m$.

Use the corresponding partition in dates by scaling and rounding,
including the actual prescribed endpoints. Intervals of vanishing
limiting length can be split off whenever required. On the free
intervals use the slopes of the chords to assign a model grade
change s, meaning length times slope of $\Delta$, in unscaled
units. The model on an interval is linear, including when only a
portion is used. Its change differs from the actual $\Delta$ change
on a subinterval by at most twice the chord error times L plus
$o(L)$. This also bounds errors when endpoints differ by $o(L)$
from their limiting scaled positions. After $O(m)$ subdivisions
per interval the accumulated errors are $O(m\eta L)+o(L)$.
Prescribed intervals contribute fixed changes. In estimates below,
$\mathcal E$ denotes $O(L/m)+O(m\eta L)+o(L)$, allowing both
signs. The constants on these two explicit terms are independent
of m and $\eta$. First take $L\to\infty$ at fixed partition, then
$\eta\downarrow0$, then $m\to\infty$.

In fact the known dates need a small extra observation when
selecting nearly level pieces. We can treat **every prescribed
interval as deleted from time**, retaining its known intercept
in the congruence. The total positive change that these intervals
can contribute is at most $(\gamma-1)R$. We will account for that
contribution explicitly below.

## 2. Selecting the free pieces

Put
$$
      \theta=9/20,\quad a=9/11,\quad \rho=20/11.
$$
A positive free interval (nonnegative slope) of length l and
model change s has selection weight $l-a s$. A negative interval
has weight l. Every weight is at least $l/2$ because
$\gamma-1<.585$. Use the following rule.

* If positive free intervals reach weight $\rho K$, stop at the
  first attainment. Retain just the positive intervals through
  this date, allowing a final partial interval.
* Otherwise use the full horizon, retaining all positive intervals.
  Complete the weight to $\rho K$ from negative intervals in
  increasing order of drop per unit length. Allow a partial interval.

If $K=0$, the prescribed prefix covers all L dates, and we
use the direct argument in §4 below. Otherwise the stopping date
cannot precede a prescribed bit, since the first $\lfloor L\rfloor$
dates have just K free dates up to rounding. Let N be the stopping
date or the full horizon. Call the omitted free intervals through
N gaps G. Each gap has nonpositive slope. Let n be the retained
length, U the sum of retained positive changes, D the sum of
absolute changes on retained negative intervals. Up to $o(L)$
from rounding,
$$
          n=\rho K+aU,\qquad n\le 4K,\qquad N=R+n+l(G).           \tag{4}
$$
Here $l(G)$ is the combined gap length. In the first case $D=0$.
In the second the retained negative fraction is at most
$n/(100L-R)\le .04$, since all positive intervals are retained
and $n\le 4(L-R)$. The sum of negative drops in the free
intervals is at most $U+eL+V+\mathcal E$ by the barrier and the
prescribed changes. Thus
$$
                         D\le .04(U+eL+V)+\mathcal E .             \tag{5}
$$

## 3. Widths and the two groups

Subdivide each retained interval into $2m$ equal pieces up to
rounding, placing them alternately in J and H. A free piece j,
including a gap, has model width
$$
                          w_j=l_j+(s_j)_+.
$$
Its integer intercept $D_j$ satisfies
$0\le D_j<2^{w_j+\epsilon_j}$ with
$\epsilon_j\ge0$, $\sum\epsilon_j\le O(m\eta L)+o(L)$. In fact
each odd contribution is $1/2$ multiplied by the remaining
suffix multiplier. The largest logarithmic suffix multiplier
is at most $(s_j)_+$ plus twice the chord error times L and
$o(L)$, and the factor from summing costs $O(\log L)$ bits.
Freeze all piece grades, positions and designations. Since the
partition and m are fixed in this limit, this costs $o(L)$.
The two groups have combined width $n+U$, equally split up to
$o(L)$. Form ten parts in each group in chronological order of
their pieces, of widths $(n+U)/20+O(L/m)+o(L)$ by nearest cuts.

Fix one group J and any one part F of J. In the collision
calculation of [MIXED §3](MIXED.md), the unknowns after fixing
the differences on F have total model log-width
$$
             L+l(G)+\theta(n+U)+O(L/m)+o(L)
                   =N+O(L/m)+o(L).                               \tag{6}
$$
The equality follows from $(1-\theta)n=K+\theta U+o(L)$.
The same holds with H in place of J.

Here are the details needed to use separation. Consider the
unknown time pieces in $(J\setminus F)\cup G$. Reduce each nominal
width $w_j$ to $l_j$ on the last small piece of each retained
positive interval, at a total cost $O(L/m)+o(L)$. Each other
enlarged piece is followed inside the same interval by an
opposite-group piece. Its width $w_j\le\gamma l_j$ fits before
the next possible unknown date because the following piece has
length $l_j+O(1)$ and $\gamma<2$. We may trim $O(1)$ more at
rounding boundaries. Thus for the new widths $b_j$ the ranges
$[s'_j,s'_j+b_j)$ are disjoint, where $s'_j$ denotes the
**starting date**. Each range ends by N. This is precisely the
2-order separation needed in comparing two difference tuples
in one bin. Extra widths outside the bins are paid only once
in the bin count.

For a prefix of the unknown time pieces ending at j, all
widths before j sum to at most $s'_j$. If $s_j\ge0$, the barrier
at the start of j and its grade give
$$
   \gamma r_j \ge s'_j-eL+l_j+s_j-O(m\eta L)-o(L),
$$
where $r_j$ is the cumulative grade through its end. If
$s_j<0$, the barrier at its end gives
$\gamma r_j\ge s'_j+l_j-eL-o(L)$. Hence any such prefix has
width at most $\gamma r_j+eL+O(m\eta L)+o(L)$. Trim the first
$eL+O(m\eta L)+o(L)$ units of width across the unknown time
pieces, using enough nonnegative error, so every prefix ending
at a still positive width now has sum at most $\gamma r_j$.
Trim any residual excess in (6) over N wherever needed.

Use these shortened widths for the time bins in [MIXED §1](MIXED.md),
with the additional arbitrarily small loss $\zeta L$ per
positive-width coordinate taken to zero at fixed partition.
That proof uses only disjoint 2-order ranges and the prefix
inequality just verified. The terms for the trit bands are
unchanged. It follows that the number of remaining difference
tuples, with F fixed, is bounded by
$$
                              2^{eL+\mathcal E}.                   \tag{7}
$$
The constant multiplying $L/m$ comes from the last pieces,
a bounded number of width cuts and (6). The number of all
pieces affects the auxiliary $\zeta$ loss only before that loss
is taken to zero. This proves (7) for either group.

## 4. Completing the estimate

Use exactly the launch and gap intervals in [MIXED §2](MIXED.md),
enlarging the gap bounds to $2^{l_j+\epsilon_j+O(1)}$.
The extra factors from this enlargement cost at most
$O(m\eta L)+o(L)$ in the log. The prescribed intercepts have
already moved to the right-hand side. Applying (7), Hölder
over ten parts in each group, and [MOMENT (4)](MOMENT.md)
now gives
$$
 \log\#\{\text{starts}\}\le
                     (B-\theta)n-d(U-D)+eL+\mathcal E ,            \tag{8}
$$
where $B<.95088985$ and $.441<d=\log(13/8)/\gamma<.443$.
Indeed the cost of the extra pairs cancels against their
multiplicity in the convolution. Each retained piece contributes
$(-9/10+2B)l_j-2d s_j$ to the log squared norm for its group,
up to the model errors. Taking the geometric mean produces
(8). For $K=0$ the prescribed first L bits alone determine
the residues of the starts modulo $2^L$, and the trit-only
case of [MIXED §1](MIXED.md) gives $2^{o(L)}$ possible starts.

Substitution of (4)–(5) in (8) gives a coefficient on U bounded by
$$
                   (.95088985-.45)\frac9{11}-.96\cdot .441<0.
$$
The coefficient on K is at most
$(.95088985-.45)20/11<.91070885$. Discard U and take the limits
specified in §1. We have proved
$$
 \log\#\{\text{starts}\}
    \le .91070885(L-R)+2eL+.018V+o(L),                             \tag{9}
$$
where $V$ is the positive part of the sum of all prescribed
$\Delta$ changes. In particular (1) follows by $V=0,e=10^{-8}$.

## 5. A single ordinary trajectory

For completeness the last step is the translated compression in
[PR 237, FLOOR §3](https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/slopes/FLOOR.md).
Let F(Y) be the supremum over the indicated paths or invariant
sets and all intervals of Y positive integers. Put
$L=\lceil\log Y\rceil$, $n=100L$, $\epsilon=10^{-8}$.
Discard at most n final states on a finite path. Apart from the
$O(Y^{.910709})$ starts of (1), take the first $r\le n$ with
$R_r=2^r3^{-q_r}>2^{\epsilon L}$. Then
$R_r\le2^{1+\epsilon L}$, so $q_r$ is fixed by r. For each such
date the images under $T^r$ are distinct and lie in an interval
of at most $\lceil Y^{1-\epsilon}+n+2\rceil$ integers because
$$
 T^r x=x/R_r+\sum_{i<r,\ T^i x\ {\rm odd}} R_{i+1}/(2R_r).
$$
Every ratio in the sum is at most one. Thus
$$
 F(Y)\le n+O(Y^{.910709})
           +nF(\lceil Y^{1-\epsilon}+n+2\rceil).
$$
Strong induction proves (2), since the final term divided by
the proposed power bound has factor tending to zero.

A dyadic sum now gives $\sum_{x\ge Y}1/x\ll Y^{-.089291}$ over
any such set of distinct states. The estimate leaves open
whether any orbit avoids 1. The transfer to a minimum over all
starts requires a separate record-cone estimate, as in FLOOR.

## 6. Finite arithmetic in Lean

[Rise.lean](Rise.lean) checks the width equality (6), the
selected length bound, the opposite-group buffer inequality,
both prefix inequalities, and the final cost comparison over any
linearly ordered field. The last inequality retains a saving of
at least $0.013 U$ and allows explicit perturbations. Compile with
Lean and Mathlib 4.36.0 using
`lean -DwarningAsError=true Rise.lean`. The selection, Diophantine
bound, Hölder calculation, numerical transform and asymptotic
steps remain separate.
