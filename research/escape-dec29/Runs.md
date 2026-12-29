# Counting ordinary visits by oscillation on a bounded number of steps

**Explore · PROPOSED, written proof.** The bands in [Width](Width.md)
can move independently on a sublinear number of consecutive runs.
This leads to an estimate for **every** ordinary orbit, with no
restriction on its height, return times or the sizes of individual
drops. It uses the same finite-place Subspace Theorem as
[Cubes](Cubes.md) and the finite certificate of Width.
Only the final comparison involving the minimum of a primitive
cycle uses the further external input of Cubes §5.

Use binary logs, $\gamma=\log 3$. Work on the odd clock of
ordinary positive integer Collatz:
$$
         2^{g_i}x_{i+1}=3x_i+1,\qquad g_i\ge1,\quad x_i\text{ odd}.
$$
Write $a=.49945$ and $F=11/2$. For a finite or infinite
segment of **distinct** successive odd states put
$$
 \begin{aligned}
 V(X)&=\#\{i:x_i\le X\},\\
 J_B(X)&=\#\left\{i:x_i\le X,\
       \max_{0\le l\le B} x_{i+l}>F\min_{0\le l\le B} x_{i+l}\right\}.
 \end{aligned}
$$
Only complete windows are counted in $J_B$.

**Theorem.** For every $\epsilon>0$ there are constants $B,C$
such that for every such segment and every $X\ge2$,
$$
                  V(X)\le C X^a+C J_B(X^{1+\epsilon}).             \tag{1}
$$
In particular, for some **fixed** $B$ the following hold.

* In a sequence of primitive cycles of odd period $k\to\infty$,
  suppose the fraction of $B$-step windows with ratio above $F$
  tends to zero. For every $\beta<1/a$, a fraction tending to
  one of the odd states must exceed $k^\beta$. With the bound
  $M\le k^{2+o(1)}$ for the odd minimum $M$ from Cubes §5, a
  fraction tending to one must exceed $M^{1.001}$. In particular
  **bounded ratios force positive density of oscillations
  within a bounded number of steps**. No common upper bound
  on those ratios is needed to choose $B$ or the density.
* On an infinite distinct trajectory on which the ratio in
  each $B$-step window is eventually at most $F$, we have
  $\sum_i x_i^{-1/2}<\infty$. Also the maximum of the first
  $k$ odd states is $\gg k^{1/a}$ if only $o(k)$ of the windows
  among them have ratio above $F$.

These statements follow directly from (1), taking for example
$\epsilon=1$. Use one primitive traversal as a distinct segment,
discarding at most $B$ wrapping windows. Take $X=k^\beta$ for
the first claim and use $2\cdot1.001<1/a$. For the series sum
over dyadic ranges. For the maximum take $X$ equal to that
maximum. The estimates still allow fast oscillations in a
wide fixed strip and trajectories with fast growth.

## 1. Freely chosen bands on consecutive runs

Let $N=\lceil\log_3 M\rceil$. There exist a fixed integer $L>0$
and constants $\sigma,\delta>0$ such that at most $M^a$ odd
starts $x_0\in[M,2M]$ have both of the following properties, for
all sufficiently large $M$. Write $H=LN$.

1. All $x_i$ through date $H$ are at least $M^{1-\sigma}$.
2. The positions $0,\ldots,H-1$ can be partitioned into at most
   $\delta H$ consecutive runs, each of ratio at most $F$.

Here "ratio" means the largest state divided by the smallest
on that run. No centers need be specified. Different runs
can be far apart in value and can have length one. We count
starts even if their paths later merge.

As in Width §1 it suffices to prove the bound along any
sequence with lower floor $M^{1-o(1)}$ and $o(N)$ runs, for
sufficiently large fixed $L$. Otherwise take a violating
sequence with $\sigma,\delta\to0$ at that $L$. Every state
is then at most $M^{1+o(1)}$ since each run can increase
the value by a factor at most $F$, and an intervening step
by at most two. In particular with $G_{i:j}=\sum_{i\le t<j}g_t$
we may use a common bound
$$
       |G_{i:j}-\gamma(j-i)|\le E_N=o(N)                            \tag{2}
$$
by telescoping logs, using $\sum_{i<H}\log(1+1/(3x_i))=o(1)$.

Divide the $H$ departures into consecutive blocks of length
$K=\lceil\sqrt{N(E_N+\log N)}\rceil$ and a possible last
shorter block. Split runs also at these cuts. There are still
$o(N)$ runs. Fix their positions by pigeonholing, losing only
$2^{o(N)}$ by a binomial count.

### Encoding the local calendars

For each run of $l$ positions choose its own minimum $R$
and write
$$
              \log(x_i/R)=h_i+\theta_i,\qquad 0\le\theta_i<1.
$$
The $h_i$ on that run are in $\{0,1,2\}$. At each internal
departure put
$$
         a_i=\lfloor\theta_i+\gamma+\log(1+1/(3x_i))\rfloor .
$$
Thus $g_i=a_i+h_i-h_{i+1}$, with $a_i\in\{1,2\}$.
Apply the reference rotation and three types of Width §1
**separately to each run**, using the $l-1$ internal departures.
Record the initial phase in one of $l$ equal arcs and take
the reference rotation from that arc's left endpoint.
The reference phases have errors at most $1/l+M^{-1+o(1)}$
in circle distance. As in Width, freeze all types near the
three cuts and all end fragments, recording the true exponents
where ambiguous. Keep the last departure of each run frozen as
well. Its raw exponent $g_i$ can be large.

All these data and the following boundary data cost $o(N)$
bits. Indeed $\sum_l\log(l+1)=o(N)$, where each run contributes
one term, by concavity. The total length in runs of any fixed
bounded size is $o(N)$. On longer runs the proportion of
ambiguous dates tends uniformly to zero as the minimum length
tends to infinity, by uniform rotation discrepancy. The same
argument gives the three type frequencies of Width §1 up to
$o(N)$ total error in the counts on the full interval.
In particular only $o(N)$ departures are frozen. Record their
actual $g_i$. They have total at most $O_L(N)$ by (2), so the
number of possibilities is $2^{o(N)}$ by counting nonnegative
compositions.

A **stretch** is a maximal consecutive list of unfrozen whole
types within a run. Record the heights at its two endpoints.
For a stretch $[s,t)$, the date $t$ still belongs to the run
and its departure is frozen. There are $o(N)$ stretches.
With $A_{i:j}=\sum_{i\le v<j}a_v$ inside the stretch,
$$
              G_{s:t}=A_{s:t}+h_s-h_t
$$
is now common. In particular every block has a common total
raw exponent. Nothing in these records requires specifying
the minimum $R$ of a run.

### Why different local scales do not affect the box estimate

For a raw interval define its integer offset by
$$
       D_{i:j}=\sum_{v=i}^{j-1}3^{j-1-v}2^{G_{i:v}},
       \qquad
       2^{G_{i:j}} x_j=3^{j-i} x_i+D_{i:j}.
$$
On a stretch the type offsets $Z_T$ from Width §2 give
$$
       D_{s:t}=2^{h_s-1}
         \sum_{T=[p,q)\subset[s,t)}
                   3^{t-q} 2^{A_{s:p}}(Z_T/2).                   \tag{3}
$$
Indeed $G_{s:v}=A_{s:v}+h_s-h_v$ and the digits in $Z_T$
are $2^{2-h_v}$. The sum is over the constituent types.
The multiplier can be $1/2$.

Consider additive box equations on the raw offsets for an
entire block. The contributions of frozen dates are common
translations, since the exponent totals through earlier
stretches are common. The coefficient of each stretch offset
is a power of three times the power of two accumulated at
its start. Subtract the translations. Before treating (3)
multiply the equations by two to clear possible halves.
Process types from earliest to latest, as in Width §2.
Inside a stretch, successive powers of two in (3) increase
in exponent by exactly the type sum $b=A_{p:q}$. At the end
of the stretch, the frozen date $t$ supplies the additional
precision needed at the junction. Indeed
$$
            G_{s:t}+g_t
              = A_{s:t}+h_s-h_t+g_t\ \ge\ A_{s:t}+h_s-1            \tag{4}
$$
since $h_t\le2$ and $g_t\ge1$. Contributions of later
stretches can themselves have a half in (3), so we spell out
the reduction. Work with **whole offsets of later stretches**
until their turn. They are integers by the raw formula.
After multiplication by two their contributions are divisible
by the accumulated power at $s$ times $2^{A_{s:t}+h_s}$ by
(4). Thus after subtraction of the earlier types and division
by the current power, later terms vanish modulo $2^b$.
For the current type we have just the residue set (3) of
Width, with a common odd multiplier.

Consequently each raw block's integer offset set has all
seven counts of Width (2) bounded by the products of the
type bounds there. This uses the box inequality in
[Boxes §3](Boxes.md), exactly as in Width. One may fix any
one representation per block offset for this upper bound.
It is essential here that whole later offsets are integral
even when their individual decompositions have halves.

### Arithmetic count on the raw odd clock

Keep a largest class with all the records fixed. Keep also
one representative per terminal state. This costs only
$2^{o(N)}$ since the raw terminal offset is at most
$3^{H}2^{O(E_N+\log N)}$ by (2), the total raw exponent
is common and initial states are distinct. The retained
states are distinct at all dates by determinism.

For clarity, the arithmetic counting step is Cubes (5)
with the block-boundary modifications of Boxes §2.
The following checks give the needed version when only
exponent **totals** are common and those totals are on
the odd clock.

* Use the six costs of Width §2. Only cut at block
  boundaries, rounding trial dates and expanding windows
  as in Boxes §2. A raw block of $l$ departures has
  log cost $O(l)$ by the product bound just proved.
  On any union of consecutive whole blocks of length $T$
  we have $2^{G}=3^T2^{O(E_N)}$ and
  $|D|\le 3^T2^{O(E_N+\log N)}$. Diameters at all
  boundaries are at most $3^N2^{O(E_N+\log N)}$ by the
  initial range and common totals. The base count of
  lifts in a window of length at least $N$ is $2^{o(N)}$
  since the modulus is $3^T$.
* In the induction of Cubes §2, agreement of future block
  offsets gives $H_*=Qh$ for the state difference at the
  anchor with $Q=3^{k_0}2^{o(N)}$ a power of two and
  $|h|\le3^{N-k_0}2^{o(N)}$. Here $k_0,n$ have their
  meanings in that induction. Equal signed offsets on a
  past window of length $n'\ge n$ followed by a gap of
  $T$ dates give
  $V=2^{G_{\rm gap}}Q(h-h')$ and $W=3^{T+n'}w$ satisfying
  $|V-W|\le3^T 2^{o(N)}$. Thus the same finite-place
  product is at most $3^{N-k_0-n}2^{o(N)}$, with
  $W/V\to1$ and $V\ne W$ if $h\ne h'$. This gives the
  identical recovery step.
* At each earlier block boundary the state difference is
  confined to an interval of length $2^{O(E_N+\log N)}$
  given $H_*$, by the gap bound. The loss on fixing all
  of them is $2^{o(N)}$ because $E_N+\log N=o(K)$.
  The rest of the induction needs only Hölder in Boxes (2)
  and the window averages, with rounding errors $O(K)=o(N)$.

This proves the same arbitrarily small tolerance bound on
the normalized log count as in Width §4, using the type
frequencies there. The finite constant is below $.499418$.
Taking $L$ sufficiently large gives the claimed $M^a$
bound for starts. This proof allows $o(N)$ exceptional
singletons, with no cost proportional to their heights.

## 2. Removing both conditions on the visits

We prove (1) for a finite segment, then take increasing
finite initial segments in the infinite case. We use the
following elementary maximal estimate on integer positions.
If a set of positions is covered by intervals on each of
which a nonnegative sequence has average at least $c>0$,
its size is at most $3/c$ times the total sum. Select
disjoint intervals greedily from longest to shortest.
Every discarded interval is covered by the threefold
enlargement of an intersecting selected interval.

Fix $L,\sigma,\delta$ from §1. For a launch $x_i\le X$
take the dyadic $M$ with $M\le x_i<2M$ and use $H$ of §1.
We may discard a bounded initial range of values and
$O_{L,B}(\log X)$ positions at the ends of the segment,
at total cost $O_{L,B}(X^a)$. In particular we have all
positions from $i-B$ through $i+H+B$. We choose the fixed
$B$ sufficiently large below, before choosing the fixed
initial range.

### Too many short oscillations

Choose a small constant $c_1>0$ and take $B$ sufficiently
large, both allowed to depend on $\epsilon$. If fewer than
$c_1 H$ indices $j$ in $[i,i+H)$ contribute to
$J_B(X^{1+\epsilon})$, the segment through $i+H$ stays
below $X^{1+\epsilon}$ and the first $H$ positions can
be partitioned as in §1.

Proceed greedily from the left until a first upward crossing
of $X^{1+\epsilon}$ or the horizon. Use $B$ departure
positions as one run if their $B$-step window has ratio at
most $F$. Use **one** singleton departure otherwise,
shortening the final run if needed to end at the stop. Each failed
test then costs one counted index, with log rise at most
one. The total number of runs up to either stop is at
most $H/B+c_1 H+1$ and the log rise is at most
$(H/B+1)\log F+c_1 H$. Take $c_1$ small and $B$ large so
that the former is below $\delta H$ and the latter below
$\epsilon\log X$, using $H=O_L(\log M)$. This precludes
a crossing and proves the assertion.

The launches with at least $c_1H$ counted indices are
bounded in total by $(3/c_1) J_B(X^{1+\epsilon})$ by
the maximal estimate. Those satisfying both conditions of
§1 cost $O(X^a)$ in total by summing a geometric series
over the dyadic $M$.

### Large drops, charged only once over all scales

It remains to count launches with some $1\le r\le H$
such that $x_{i+r}<M^{1-\sigma}$. Put
$$
             z_j=\log\min(x_j,X),\qquad
             U_j=(z_j-z_{j+B})_+/B
$$
on all complete windows, zero otherwise. Since each upward
log increment is at most one, the $B$ terms ending at $i$
have mean at least $\log M-B$, while the $B$ starting at
$i+r$ have mean at most $(1-\sigma)\log M+B$.
Therefore
$$
        \sum_{j=i-B+1}^{i+r-1} U_j
         \ge \frac1B \sum_{j=i-B+1}^{i+r-1}(z_j-z_{j+B})
         \ge \sigma\log M-2B .
$$
These intervals contain the launches and have length at
most $H+B$. For large enough $M$ their averages exceed
a fixed $c_2>0$ depending on $\sigma,L$ **independently
of $B$**. Apply the maximal estimate again.

Finally, telescoping the signed differences and bounding
their negative parts gives
$$
       \sum_j U_j
       \le \log X+\frac{\log F}{B}V(X)+J_B(X).
$$
Indeed a positive rise in $z$ requires $x_j<X$, and its
size is at most $\log F$ on a good window and at most $B$
on any window. Choose $B$ large enough that
$3\log F/(B c_2)<1/2$ and absorb the resulting multiple
of $V(X)$ on the left. This proves (1). The use of the
maximal estimate avoids any logarithmic loss from large
drops that cross many dyadic ranges in one step.
