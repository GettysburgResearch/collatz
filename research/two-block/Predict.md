# Many failures of prediction on long finite paths

**PROPOSED · uses [Pieces](../cycle-count-dec29/Pieces.md) and its
quantitative arithmetic inputs.** Binary logarithms. This applies to
ordinary shortcut trajectories. The last section addresses Plasma AI's
[stopped-column doubling test][p]. No lower bound on the least
infinite survivor is presumed. The result does not exclude one.

## Local and adaptive versions

For sufficiently large $r$, off a single exceptional set of $O(r^9)$
powers of two $M$, take a positive integer $x\le 2^{3M/4}$ with
$x,Tx,\ldots,T^Mx$ distinct. A deterministic binary predictor has a
finite state, outputs a guess for the next parity and updates its
state from the true parity. With at most $M/(10^6 r^2)$ states, it
must make at least $r$ mistakes on the first $M$ departures.

In fact partition into the correctly predicted runs, the last one
possibly empty. A run follows one deterministic function on the
states. It splits into a transient and a periodic part of period at
most the state count. This costs at most two periodic pieces, using
the length of a short piece as a period. Apply (1) of
Pieces with $d=3r$ directly, since with at most $3r$ pieces,
$$
   \sum p_i+3r\log D\le(1+6r)3r\,M/(10^6r^2)<M/10^4.
$$
Here we take the erroneous symbols as singleton pieces. With fewer
than $r$ errors this is at most $2r+r-1$ pieces in total.
The initial state and predictor itself may be chosen after seeing the
word. One can even change predictors and initial states at each error.

Consequently for $0<\delta<1$ fixed, $F$ sufficiently large,
$\log(x+1)\le F^{1-\delta}$ and distinct states through $F$,
every such predictor on at most $F^{1-\delta}$ states incurs
$$
                           \gg(\delta\log F)^{10/9}                \tag{1}
$$
errors, with absolute implied constant. Use the disjoint intervals
$[M,2M)$ with $8F^{1-\delta}\le M\le F/2$ and
$M\ge10^6 r^2 F^{1-\delta}$. At the start of each,
$\log(T^M x+1)\le\log(x+1)+M\log(3/2)\le 3M/4$.
Take $r=\lfloor c(\delta\log F)^{1/9}\rfloor$ with sufficiently
small absolute $c$. The omitted scales cost $O(\log r)$ plus a
constant and $O(r^9)$ exceptions. This allows even a separate
predictor on each retained interval.

## Hankel squares with growing order

A slightly different use of the same pieces gives more than a
fixed-memory predictor argument. For a binary word $v$ of length
$F$ let
$$
 K_b(j)=\det(v_{j+i+l})_{0\le i,l<b}\in\mathbb F_2,\qquad K_0(j)=1 .
$$
For each $1\le b\le 1+(1-\delta)\log F$, under the launch and
distinctness hypotheses above, the parity word satisfies
$$
         \#\{0\le j\le F-2b+1:K_b(j)=1\}
                        \gg(\delta\log F)^{10/9}.                  \tag{2}
$$
This holds for **every** order in the indicated range, with no
factor depending on the order in the implied constant. The same
holds for the $F$ good binary digits of the [two-block problem](Search.md)
starting at $2\le x\le 2^{F^{1-\delta}}$, with the same range of orders.

Here are the details. Put $d=b-1$. A run of $l$ singular squares
starting at $j$ gives a central word $v_{j+d},\ldots,v_{j+d+l-1}$
satisfying a monic linear recurrence of order at most $d$,
as in [Plasma's argument][proof]. For clarity, the determinant
condensation identity in characteristic two gives
$$
 K_{d+1}(i) K_{d-1}(i+2)
     =K_d(i) K_d(i+2)-K_d(i+1)^2 .
$$
If any interior $K_d$ is nonzero, all $l+2$ are nonzero by propagation.
Solve for the recurrence from the first invertible square. The
singular square one order up extends it one equation, and uniqueness
on the overlapping invertible square repeats the argument.
Otherwise strip a letter at each end and induct at order $d$,
with the order-one case just a run of zeros. This also covers
short central words, where an order longer than the word adds no
condition.

A recurrence of order at most $d$ gives at most two pieces of
periods at most $2^d$ by the finite-state argument. Thus $J$
nonsingular squares in a word of length $M\ge 2d+1$ give at most
$3J+4$ pieces of those periods, counting the two ends of length
$d$ separately. On each dyadic interval as above, take $r$ as
in (1), $d'=4r$ in Pieces, and $M\ge10^8 r^2 F^{1-\delta}$.
For $J<r$ the piece bound contradicts Pieces. This proves (2).

For the two-block assertion, expand every digit to its three
departure parities. A period $p$ expands to period $3p$.
The launch in the ordinary problem is $2x-7$, positive for
a long legal word. We need distinct states only on the late
dyadic intervals. A repeated state creates
a period $p$; any subword of the expanded word of length $p$
has at least $2p/3-2$ ones. A cycle requires fewer than
$p/\log 3$ ones. Thus $p<60$ since $2/3-1/\log 3>1/30$,
and its states are bounded by an absolute constant, by the
affine fixed point formula. On a prefix starting at digit $M$
for $M$ large every state already exceeds this bound, since
the aligned heights grow at least as $1+(x-1)(9/8)^M$.
Only such intervals are needed in (2).

On $[M,2M)$ use the first $M$ **parities** of the expansion of
these $M$ digits. Their launch is at most $2x(9/8)^M$, satisfying
the same size condition. Intersect the expanded pieces with the
parity interval, so their periods are at most $3\cdot 2^d$.
The cap above still suffices for Pieces with $4r$. This proves
the digit version with the very same dyadic argument.

## Stopped columns

Use [L16228][p]'s convention $g_m(n)=a_m(n)+2$ for the least last
row giving full column rank over $\mathbb F_2$ on dates
$n,\ldots,n+m-1$. Row $x\ge2$ is the bit one on date $i$ precisely
when $x$ has $i$ good digits and its digit on date $i$ belongs
to $\{1,7\}$, with digits counted from zero. Write $f(x)=x+\lfloor x/8\rfloor$.

If an infinite survivor exists, let $x$ be the least one.
All rows below $x$ eventually vanish, so $g_1(n)\ge x$ after
a fixed date. For each $1\le d\le(1-\delta)\log F$, a
nonsingular square from (2) at a later date $n$ gives
$$
 g_{d+1}(n)\le f^d(x)\le f^d(g_1(n)).
$$
Indeed its rows come from $x,f(x),\ldots,f^d(x)$. Hence for each
of these $d$ this inequality must hold at least
$\gg(\delta\log F)^{10/9}$ times up to $F$, for sufficiently large $F$
depending on $x,\delta$. In particular $a_6(n)<2a_1(n)$ at least
that often for $d=5$, since $x\ge57$ by checking three digits and
$(9/8)^5x<2x-2$. This strengthens the more-than-logarithmic
exception count for fixed order in [L16228][p] if the scale theorem
in this branch holds. The finite-path Hankel bound (2) itself
requires no infinite-survivor hypothesis.

[p]: https://github.com/plasma-ai/collatz/blob/main/wiki/theory/g2_divergence/L16228_doubling_the_stopped_column_order/_index.md
[proof]: https://github.com/plasma-ai/collatz/blob/main/wiki/theory/g2_divergence/L16228_doubling_the_stopped_column_order/_proof.md
