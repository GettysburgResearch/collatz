# Multiple forced rises on one tail

**PROPOSED elementary consequence of [CROSSINGS](CROSSINGS.md) §§1,3.**
Use its positive escaping odd orbit and $m=m_n=\min_{i\ge n} x_i$.
Let $Q$ be any sufficiently large convergent denominator of
$\gamma=\log_2 3$, and set
$$
     H=Q^2/m.
$$
Call a pair of dates $i<j$ a rise if $i\ge n$, $j-i\le 2Q+3$
and $x_j\ge 9x_i+2$. Disjoint means no shared endpoint.
The following assertions apply on the **actual infinite tail**.
No polynomial envelope or upper bound on growth is needed.

* There are at least $c\log H$ disjoint rises whenever $H$ is
  sufficiently large, for absolute constants.
* More precisely, for any real $R\ge16$, either some pair at
  those dates has $x_j\ge R x_i$, or there are at least
  $$(H/(8R)-4)/(4R)$$
  disjoint rises. In the latter case each start has
  $x_i\le 2R^2m$. All the pairs obtained have exact affine
  relations as described below.
* For $R=16$ in the second case we get at least $H/128-4$
  disjoint rises, each from $X=x_t\equiv11\bmod12$ through
  $$x_{t+p}=8X+1,\qquad x_{t+p+2}=9X+2,$$
  at distinct distances $Q\le p<2Q$. Here take $n\ge1$ to
  ensure ternary units.

## Proof

Suppose no pair reaches the factor $R$. At a date $j$ attaining $m$,
the next $Q$ states starting at $j$ are distinct positive integers
below $Rm$. Thus $Q<Rm$ and $D=Q/(8Rm)<1/8$. The rotation grid of
CROSSINGS §3 gives at least $QD-4=H/(8R)-4$ distances $p$ in
$[Q,2Q)$ with $D<\delta_p<2D$. The next $p$ states starting at $j$
lie below $Rm$. Thus
$E_j(p)>p/(4Rm)\ge 2D$ by the elementary correction bounds.
At the last crossing $t\ge j$, CROSSINGS gives
$$
         Y=x_{t+p}=2^kX+u,\quad X=x_t,\quad k\ge3,\quad
         u>0,\quad 3u<2^k-1,\quad 2^k<R .
$$
For $k=3$ use the rise from $t$ to $t+p+2$ with endpoint
$9X+2$. Otherwise use $t$ to $t+p$. The resulting edges are
distinct. An endpoint pair determines which rule applied since
$9X+2<16X+1$, and hence determines $p$.

For $t\le i<t+p$ we have $x_i>Y/R>8X/R$ by the absence of the
larger rise. Hence $D<E_t(p)<pR/(8X)$ and $X<QR/(4D)$.
This gives $X<2R^2m$.

There are fewer than $R$ possible affine rules for rise endpoints,
since $\sum_{2^k<R,\, k\ge3} 2^k/3<2R/3$. For each rule every date
is used at most once as start and once as end, by simplicity.
Greedily keep one edge and remove all incident edges, losing at
most $4R$ per kept edge. For $R=16$ only $k=3$ is possible.
The ternary argument in CROSSINGS gives $X\equiv2\bmod3$.
If $X\equiv1\bmod4$ then
$x_{t+1}\le(3X+1)/4$ while $x_{t+p+3}=(27X+7)/2$, contradicting
the assumed bound of 16. Thus $X\equiv3\bmod4$, whereas
$9X+2\equiv1\bmod4$. No start can also be an end and all
edges are already disjoint.

Finally take $R=H^{1/4}$ for large $H$. The second case gives
$\gg\sqrt H$ disjoint rises. In the first case start at the low
endpoint and mark the first dates reaching $4^\ell$ times its
height, for $\ell=0,\ldots,\lfloor\log_4 R\rfloor$. The overshoot
factor is at most two by the odd equation. Every three levels
therefore give a rise by at least a factor 32. Pair levels
$4a$ and $4a+3$ for all possible $a$ to obtain $\gg\log H$
rises even with disjoint time intervals.

For example, when $m_n=o(n^2)$ take $n=\lceil KQ\rceil$ for any
fixed $K>0$. Then $H\to\infty$. Letting $K$ increase sufficiently
slowly along a subsequence gives unbounded numbers of disjoint
rises with duration $o(n)$ in each tail. Their dates need not be
of order $n$. Dense irregular rises remain possible.
