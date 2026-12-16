# An exact finite test for the moving mass

**PROPOSED corollary of [Mass](MASS.md) and [Edge §2](../rigid/EDGE.md).**
This is an escape test. Nontrivial cycles would pass it.

## One extremum at each odd depth

Use positive odd starts and $S(y)=(3y+1)/2^{v_2(3y+1)}$.
For $q$ odd steps write $T_q$ for the total halving count,
$g_q=3^q2^{-T_q}$ and $H_q(y)=S^q(y)/g_q(y)$. Define
$$
 B_q=\min_{y>0\ {\rm odd}} H_q(y),\qquad
 A_q(u)=\max_{z>0\ {\rm odd}}\sum_{S^q y=z}H_q(y)^{-u},\qquad
 M_q(u)=\sum_{y>0\ {\rm odd}}H_q(y)^{-u}.
$$
Here $A_q(u)$ is a maximum over **endpoints**, which may combine
many launches. The largest individual launch contribution is
$B_q^{-u}$. For every $u>1$,
$$
 B_q^{-u}\le A_q(u)\le M_q(u)
 \le \frac{u}{u-1} B_q^{1-u}
 \le \frac{u}{u-1} A_q(u)^{1-1/u}.                             \tag{1}
$$
In fact $H_q(y)=y+\frac13\sum_{j<q}g_j(y)^{-1}\ge y$.
Sum $\min(B_q^{-u},y^{-u})$ over all positive integers and bound
the decreasing sum by its integral from zero to infinity. This
proves the middle estimate. The end inequalities follow by keeping
one minimizer, and the maxima exist by summability.

The numbers $B_q$ increase weakly. They are bounded exactly if one
fixed launch has bounded corrected heights. Indeed if $B_q\le K$
at arbitrarily late dates, all minimizers there lie in $[1,K]$.
A single launch repeats along a subsequence, and monotonicity in q
fills in all earlier dates. Conversely a bounded launch supplies
the bound directly. [Edge §2](../rigid/EDGE.md) identifies these
launches with escapes. Thus **no escape is equivalent to unbounded
$B_q$**. At order two, one certificate $B_q>K$ bounds the entire
mass at all later depths by $2/K$. There is no argument here for
arbitrarily large certificates.

## Finite replay without guessing a launch cutoff

The initial candidate $y=1$ gives $H_q(1)=(4/3)^q$. Maintain the
smallest numerator $2^{T_q(y)} S^q(y)$ over the odd starts visited
in increasing order. Stop before the first odd $y$ with
$3^q y$ at least the best numerator so far. No later launch can
improve it. [The checker](check_min_height.py) uses only integers
and fractions, and also compares a small grid with the additive
formula above. Run `python -X utf8 -B check_min_height.py` in this directory.

| Odd depth | First minimizer | Floor of $B_q$ | First untested odd start |
| ---: | ---: | ---: | ---: |
| 25 | 27 | 29 | 31 |
| 50 | 327 | 357 | 359 |
| 75 | 2,463 | 2,797 | 2,799 |
| 100 | 13,255 | 14,519 | 14,521 |
| 125 | 52,527 | 60,292 | 60,293 |
| 150 | 230,631 | 247,404 | 247,405 |

The results at 100 and 150 independently identify the global
maximizers of the individual weights in [Blocks](BLOCKS.md).
They do not certify the floating-point sums there. In particular
the moving minimizers in this finite table give no rate of growth.

## A falsifiable next target

For a fixed $K$, keep only paths with $H_q(y)\le K$. On such a
path, among the first q dates at most $3(K-y)U$ have $g_j\le U$
for any $U>0$, since each such date adds at least $1/(3U)$. In particular the path
spends almost all dates at gain at least $\sqrt q$ for fixed K.
An intermediate question is whether each fixed positive odd launch
has arbitrarily late dates with $\log S^q(y)=o(q)$ along a subsequence.
That would exclude persistent exponential growth. To exclude even
slower escapes one sufficient strengthening is to force, in infinitely
many blocks $[q,2q)$, at least $c q$ dates with $g_j\le Cq$, for
some fixed $c,C>0$ depending on the launch. Each such block adds at
least $c/(3C)$, and one can select disjoint blocks.
A count over changing starts, or a drift estimate that restarts
with an independent distribution on every block, cannot supply this.
