# The full real series at a moving scale

**PROPOSED written result.** Use the three random variables
$R_k,R,Z$ of [the trace theorem](README.md) from a common
sequence of geometric gaps. In this note the interval tests
use **the infinite real series R**. We may still choose
the endpoint scale after inspecting the ternary depth.
We give a one-sided bound at all depths and agreement away
from a sparse set. The test uses one fixed 3-adic address.
[BOUNDED](BOUNDED.md) strengthens (2) to every depth in
(1) with the extra real density input of PR 229.

Write $v=3/4$ and $\nu=\tfrac12\log(4/3)$.
Let $d_1$ denote the logarithmic density reaching one.
For $0<r<1$ put
$$
    A_k(r)=3^k\mathbb E\left[
         \frac{\mathbf1_{\{vr<1-R\le r\}}}{1-R}
                     \mathbf1_{\{Z\equiv1\bmod3^k\}}\right] ,
$$
extending the expression by zero off the indicated event.
For every $j=j(k)\to\infty$ with $k-j\to\infty$,
$$
          \liminf_{k\to\infty}
                 \inf_{v^{j+1}\le r\le v^j} A_k(r)
                                       \ \ge\ \nu d_1 .           \tag{1}
$$
Moreover for every $0<\theta<2/3$ and any $J(k)\to\infty$,
there is a set E of upper natural density zero such that
$$
 \lim_{\substack{k\to\infty\\k\notin E}}
     \sup_{J(k)\le j\le k^\theta}
       \ \sup_{v^{j+1}\le r\le v^j}|A_k(r)-\nu d_1|=0.             \tag{2}
$$
Use integer j and take an empty supremum as zero. Under the
additional translated counting input of [FOLD](../slopes/FOLD.md)
the range in (2) extends to
$\theta<2/(3-.06538)$, in particular $\theta=.681$.
Using just the parity bijection for that counting step allows
$\theta<2/(3-\kappa)$ with $\kappa=1-H_2(\log_3 2)$.
Thus for instance a lower bound $\nu-o(1)$ on a set of **positive
upper density** of k at $r=v^{\lfloor\sqrt k\rfloor}$ suffices
for convergence. This lower bound is open. With a finite
partial sum the corresponding sufficiency holds even for a
single subsequence with much smaller radii by the trace theorem.

Except where indicated, the input for these conclusions is
[FIRST](FIRST.md), using [TAO](../harmonic/TAO.md). The
following real estimate uses neither trits nor that theorem.

## 1. A short interval estimate for the real series

For $x\ge1$ and $0<h\le1/2$,
$$
         \boxed{\displaystyle
         \Pr(|R-x|\le hx)\ll \frac{h\log(2/h)}{x}.}              \tag{3}
$$
First the probability of any interval of length $\delta\le1$
is $O(\delta\log(2/\delta))$. Write the gaps as successive
waiting times for a one on a fair binary tape. Thus
$R=(3^bR'+b)/2$ in law with $R'$ an independent copy and
b a fair bit. Iterate n times, reading the last chosen
branch first in chronological order, to get
$$
                    2^nR=D_W+3^{q(W)}R'
$$
with W uniform of length n and the integer numerator of
[SEPARATED §1](../slopes/SEPARATED.md). At fixed grade q
the numerators are distinct by binary triangularity. Given
$R'$ and taking $n=\lfloor\log_2(1/\delta)\rfloor$, at most
two words of each grade can qualify. This gives the bound.

For the tail use $G(t)=(t+2)^{-2}$. Above $t=5$ we have
$$
 G(t)-G(2t)-\tfrac13 G((2t-1)/3)
      =\frac{4t^3-t^2-44t-48}{4(t+1)^2(t+2)^2(2t+5)^2}>0.
$$
If I is above 5, replace it by either $2I$ or $(2I-1)/3$
with probability $1/2$ each. The expected integral of G over
the new interval is at most its integral over I. The expected
R-mass is exactly conserved by stationarity.

Start with $I=[(1-h)x,(1+h)x]$ and stop when the left end
is at most 5. At a stop the left end is between $1/2$ and 5,
and the ratio of length to left end is at least $2h$ since
that ratio cannot decrease. The short interval bound, or
the trivial bound for length above one, gives R-mass at
most $C\log(2/h)\int G$ on the stopped interval. On paths
never stopping, the left end tends to infinity almost surely.
While above 5 it multiplies by at least 2 or $3/5$
according to the fair bit, with positive mean log gain.
Apply the two expectation bounds at the stop capped at n
and send n to infinity, using bounded convergence for
the unstopped R-mass. Finally $\int_I G\ll h/x$, proving (3).

## 2. Terms from shorter returns

For first arrivals at 1 use $k(x),V(x)$ of FIRST, and set
$$
         B_q=\sum_{\substack{x\text{ odd reaching }1\\k(x)=q}}
                                                 x^{-2}.
$$
By [the exact expansion](README.md#2-positive-addresses-and-the-limiting-measure),
after weighting by $3^k$ a term with i subsequent laps,
$q=k-i$ and first precursor x has mass $v^i V(x)/x$.
Conditional on this term we have exactly
$$
                 1-R=v^i V(x)(1-R'/x),                           \tag{4}
$$
with $R'$ independent and distributed as R.

Take $v^{j+1}\le r\le v^j$. No $i>j+2$ can contribute.
Choose an absolute integer H with $v^H/c_0<1/2$ using the
lower bound for V in FIRST. The indices $j-H\le i\le j+2$
contribute $\nu d_1+o(1)$ uniformly as $j,k-j\to\infty$.
Indeed after dividing (4) by $v^i$, the test lies in a
fixed compact subinterval of $(0,\infty)$. For each relevant
q tending to infinity the least possible x tends to infinity
by uniqueness of its first hit. Hence $R'/x$ tends to zero
in probability uniformly, and the finite measures of
$V(x)$ with masses $V(x)/x$ converge in interval norm to
the atomless measure $t\,C_1$. This proves the replacement
of $R'$ by zero even with the moving interval and reciprocal
weight, by uniform continuity away from the two interval
endpoints and uniform small mass near those endpoints.
All terms after replacement are exactly those of the
partial-sum test in [the trace theorem (1)](README.md).
This proves (1) by positivity.

For $i<j-H$ put $l=j-i$. The test in (4) requires
$|R'-x|\le x v^l/c_0$. By (3) the contribution at this i
to $A_k(r)$ is therefore
$$
          \ll v^{-l}\sum_{k(x)=k-i,\ x\ {\rm odd}}
                      x^{-1}\Pr(|R'-x|\le x v^l/c_0)
          \ll (l+1)B_{k-i}.                                     \tag{5}
$$
This controls **all** the earlier laps, including the
case of no completed lap.

## 3. Averaging in the trit depth

For any $1/2<s<1$ we have
$\sum_{q\ge0} B_q^s\le\sum_x x^{-2s}<\infty$ by concavity.
Suppose more generally this series converges for some
$0<s<1$. For $K\le k<2K$ put $P=\lceil(2K)^\theta\rceil$.
The supremum of the error in (5) summed over i for any
$j\le P$ is bounded by a constant times
$D_k=(P+1)\sum_{0\le i\le P} B_{k-i}$ for large K.
Again by concavity,
$$
      \sum_{K\le k<2K}D_k^s
              \le (P+1)^{1+s}\sum_{q\ge K-P}B_q^s .               \tag{6}
$$
When $\theta(1+s)<1$ this is $o(K)$. Delete the k for
which $D_k$ exceeds a sufficiently slowly vanishing threshold
on each dyadic block. This costs $o(K)$ elements per block
and leaves uniform convergence to zero. Their union has
upper natural density zero, proving (2) for $\theta<2/3$.

## 4. Fewer possible late first hits

We improve the summability in (6) to
$$
                 \sum B_q^s<\infty \qquad
                           ((1-g)/2<s<1)                         \tag{7}
$$
with $g=.06538$ using [FOLD](../slopes/FOLD.md) or with
any $0<g<\kappa$ using the elementary option in
[FLOOR §1](../slopes/FLOOR.md). Fix $\beta$ between
$1/2$ and $\log_3 2$ sufficiently close to the latter
as in FLOOR §1. Cut a first arrival from x to 1 at the
first maximum of $\beta t-q_t(x)$ up to the arrival time.
Let z be the state there. The prefix belongs to a strict
cell of [FLOOR §2](../slopes/FLOOR.md), and the suffix
from z satisfies $q_i(z)\ge\beta i$ through its first hit
of 1. Write $k(z)$ for its grade, including for even z.

For each possible z, starts of grade q with this cut
are absent if $k(z)>q$. Otherwise they satisfy
$$
           x\ge c_0 z\exp(a(q-k(z))),\qquad
                   a=\log2-\beta\log3>0 .
$$
Indeed the prefix is simple with product at least $c_0$,
with odd fraction at most $\beta$ and length at least
$q-k(z)$. By FLOOR (4) and partial summation their total
inverse squares are
$$
                         \ll z^{-2}e^{-a(q-k(z))}.
$$
For $Y=2^l\le z<2Y$ call a suffix long if it has at
least $2l$ steps. For large l, (1) of FOLD or the indicated
alternative gives $O(Y^{1-g})$ possible z with long suffix.
Thus the s-powers of the last display summed over q and
over these z converge under (7), by summing the geometric
series first. Short suffixes have $k(z)<2l$. For each q
their total contribution to $B_q$ is exponentially small
in q, since $l<q/4$ gives $q-k(z)>q/2$ and $l\ge q/4$
gives $\sum_{z\ge2^{q/4}} z^{-2}\ll2^{-q/4}$. Concavity
now proves (7). Substituting in (6) yields the additional
ranges claimed for (2).

The error of (5) is nonnegative. An isolated very late
first arrival of a small x could spoil the upper bound at
a particular k. The averaging argument does not rule out
that possibility.
