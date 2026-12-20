# How many different answers can iteration give?

**PROPOSED.** We count distinct outputs of a fixed iterate, both
with and without the exact odd-departure count attached. The same
quantity measures how many starts have no smaller merger at that
date with the corresponding clocks. There are different regimes at
the binary horizon, beyond it, and after all possible synchronous
mergers on a finite set. We give a necessary growth rate in the last
regime for even one escaping orbit.

Write $T(2a)=a$, $T(2a+1)=3a+2$, and $Q_t(x)$ for the number
of odd departures through t shortcut steps. Define
$$
 R(n,t)=\#\{T^t x:1\le x\le2^n\},\qquad
 P(n,t)=\#\{(T^tx,Q_t(x)):1\le x\le2^n\}.
$$
Both decrease weakly in t since equal outputs remain equal.
We allow $t=\infty$ for their eventual values at fixed n.
Each count equals the number of least launches for the respective
answers. Testing at all synchronous dates through t gives the
same minima as testing just at t, also when matching odd counts
is required.

Use base-two logs, $\gamma=\log 3$, $\kappa=\gamma-1$,
and $\beta_*=a_*-\gamma$ as in [Witnesses](WITNESSES.md). Put
$$
 \theta=1/a_*,\quad g=\gamma\theta=h_2(\theta)=0.96538444\ldots,
 \quad \lambda=1-g,\quad b=\log(\theta/(1-\theta)),
 \quad c=\frac{b\lambda}{\gamma+b}=0.00995498\ldots .
$$
Here $h_2$ denotes binary entropy in bits.
All **finite upper bounds** in §§1–2 are elementary except (4),
which uses the [XOR estimate](../growth/XOR.md) with its
arithmetic input. For the sharp lower bounds we assume the
uniform inverse statement in [Witnesses](WITNESSES.md), with
its stated dependencies on [PR 230, Supplied][supply].
We include weaker versions for escape without this assumption.
For a different route to (1), and the full distribution of
merger class sizes, see [Multiplicity](MULTIPLICITY.md).

## 1. Exact exponential loss to the binary horizon

For $0\le t\le n$ we have
$$
 \boxed{\quad n-\lambda t-o(t)\ \le\ \log R(n,t)
 \ \le\ \log P(n,t)\ \le\ n-\lambda t-
           \frac{\gamma}{2(\gamma+b)}\log(1+t)+O(1) .\quad}       \tag{1}
$$
The lower bound is for $t\to\infty$, uniformly in n.
More generally, for every fixed $\epsilon>0$ and all sufficiently
large t, **every odd unit modulo three** at most
$2^{n-(\lambda+\epsilon)t}$ appears as $T^t x$ with
$x\le2^n$, even when $t>n$. These inputs may be taken odd
with a common odd count.

Indeed fix $0<\eta<\theta$ sufficiently small that
$\gamma\eta<\epsilon$, and take $q=\lfloor(\theta-\eta)t\rfloor$.
Every such target y has a q-gap inverse path using t steps
by [Supplied (1)][supply] at the interior ratio
$t/q\to 1/(\theta-\eta)$. The resulting odd launch is at most
$2^t3^{-q}y\le 2^n$. Here the exact total conclusion at a varying
ratio can also be deduced from the fixed-ratio inverse assumption
in Witnesses. Spend q minus two gaps at a slightly smaller fixed
ratio above $a_*$. If this gives a nonunit, replace it by
four times itself plus one, adding two steps. The surplus still
tends to infinity, so spend it by [two-gap padding](COUNTS.md). Counting y and
sending $\epsilon$ down to zero proves the lower bound.

For the upper bound, the number of answers at fixed q is at most
$$
 \min\left(2^{n-t}\binom tq,\quad
                   2^{n-t}3^q+(3/2)^q\right) .                 \tag{2}
$$
The first estimate is the parity bijection. For the second,
the affine additive shift is maximized by omitting even steps
from the propagation of its nonnegative terms. Use the second
bound up through
$$
                q_0=\theta t-\frac{\log(1+t)}{2(\gamma+b)} .
$$
The sum is $O(2^{n-t+\gamma q_0})$. Above this use the first
bound. The binomial tail is within a constant factor of its
first term for large t since $\theta>1/2$. By Stirling and
the concave tangent at $\theta$ it contributes at most
$O(2^{n-t+gt-b(q_0-\theta t)}/\sqrt{1+t})$, proving (1).

## 2. Further loss, including all very late dates

For $0\le s\le gn$,
$$
            \log P(n,n+s)\le gn-cs+O(\log(2+n)).                \tag{3}
$$
The lower bound of §1 is $gn-\lambda s-o(n)$ there. To prove
(3) split at $q=Q_n(x)$ and let $u=\lambda/(\gamma+b)$.
Above $\theta n+us$ the count of starts alone is bounded by
$O(2^{gn-bus})$ using the same tangent. Otherwise $T^n x$
is at most $2^{gn+\gamma us+1}$ by (2). Use the upper bound
of (1) on that entire interval, rounding its log size up, with
time s and at most $n+1$ choices for the earlier odd count.
This gives (3). In particular a positive fraction of n extra
steps costs a positive amount in the exponent.

There is a separate bound below $h_2(1/\gamma)=0.949955\ldots$
which holds for arbitrarily late dates and does **not** require
any initial growth test. With $\zeta=0.93647$, for every
$t\ge500000n$, $n\ge1$,
$$
                     P(n,t)\ll 2^{\zeta n}.                     \tag{4}
$$
Use monotonicity and set $t=500000n$. Keep one representative
per answer. At every earlier date r, fixing $q=Q_r(x)$ and
$z=T^r x$ identifies **at most one** representative.

Let $p=1/\gamma-10^{-7}$ and $\delta=1-\gamma p$.
Choose r minimizing $Q_i(x)-pi$ over $0\le i\le t$. Then
$$
              z\le2^{n-\delta r}+r/3.                           \tag{5}
$$
Indeed $\gamma Q_r-r\le-\delta r$, and for each earlier i
the difference $(\gamma Q_r-r)-(\gamma Q_i-i)$ is at most
$-\delta(r-i)$, so each affine summand is at most $1/3$.
For $r\ge490000n$ we have $1-490000\delta<.923$.
The polynomially many choices of r,q and (5) give a total
$o(2^{\zeta n})$ here.

For earlier r set
$L=\lceil(n-\delta r+1)/2\rceil$. For large n the interval
in (5) fits in the first $2^{2L}$ integers since
$1-490000\delta>0$. There are at least $3L$ steps left.
Minimality gives $Q_L(z)\ge pL$ and $Q_{3L}(z)\ge3pL$.
By [XOR (1)](../growth/XOR.md), there are
$O(2^{2\zeta L})$ such z. Sum the estimate using
$\sum_{r\ge0}(r+1)2^{-\zeta\delta r}<\infty$ for the r,q
choices. This proves (4), with ineffective constants. The time
coefficient was chosen for an easy split.

Both opposed witnesses of [Clocks][clocks] pass the test of
being the least launch for the marked answer at **every** t.
A smaller partner with both clocks identical would have zero
odd differential, violating the strict signs. Thus (4)
bounds the number of candidates even when dropping all
inequalities on growth and allowing only this much weaker
test for smaller partners.

**Information interpretation.** With the two parties knowing
n,t, suppose one sees x and sends bits to another who must give
the exact output. Unbounded computation is allowed. For a
fixed-length message, log base two of the image size, rounded
up, is necessary and sufficient. Even at worst-case success
$2/3$ with shared randomness the loss from that lower bound
is $O(1)$ bits. Fix one launch per output, average uniformly
and then fix the coins. Each message can be right for only
one of those launches. This counts distinct answers. It does
not lower-bound the work to produce one answer.

## 3. Exact relation after stabilization in an escape

Fix any escaping component C and odd reference w. Write i for
the phase and l for the **total** meeting clock of a launch y
relative to w. If $T^a y=T^d w$ then
$$
           i=Q_d(w)-Q_a(y),\qquad l=a-d.
$$
The two numbers are independent of the meeting. Use corrected
heights and minima from [Staircase §1](../orbit/STAIRCASE.md),
including even launches, so
$$
 H(y)=H(w)3^i2^l,\qquad y\le H(y)\ll y,\qquad
 h_i=H(w)3^i2^{l_i},\quad l_i-l_{i+1}\in\{1,2,3,4\}.
$$
For a finite set of launches in C, the eventual number of
unmarked answers is exactly the number of different l, and
the eventual number of marked answers is the number of different
pairs $(l,i)$. Indeed synchronize each trajectory with w after
its meeting. At a sufficiently late common date t its state is
$T^{t-l}w$, so nonrepetition makes different l distinguishable.
Its cumulative odd count is $Q_{t-l}(w)-i$.

For $Y>0$ let $D(Y),A(Y)$ be the eventual unmarked and marked
counts on the finite set $\{x\in C:H(x)\le Y\}$. Then
$$
                 \boxed{\quad A(Y)=\sum_{k\ge0}D(Y/3^k).\quad} \tag{6}
$$
In fact the levels l occupied at phase i are exactly all integers
$l\ge l_i$. This follows by doubling a minimizer. At any fixed l,
the phases present are therefore **all** integers from
$i(l)=\min\{i:l_i\le l\}$ onwards. Their corrected heights are
$$
                       H(w)2^l3^{i(l)+k},\qquad k\ge0 .
$$
Thus an extra marked level at this same total clock is present
for each factor of three allowed by Y. Summing proves (6). It
holds for the corrected cutoff, without any smoothing or error.
For ordinary cutoffs, sandwich each count between its corrected
versions at Y and at a constant multiple of Y.

## 4. A necessary linear and quadratic growth test

Assume the uniform inverse input from Witnesses and put
$$
      K=\frac1\kappa+1+\frac{\gamma}{\beta_*}
        =\gamma(1/\kappa+1/\beta_*)=30.598255\ldots .
$$
If even one positive trajectory escapes then for **every**
$t=t_n$, including infinity,
$$
 \boxed{\quad R(n,t)\ge (K-o(1))n,\qquad
    P(n,t)\ge(K/(2\gamma)-o(1))n^2.\quad}                       \tag{7}
$$
The second coefficient is $9.652674\ldots$. For any fixed
number of different escaping components, multiply both lower
bounds by that number. A weaker unconditional version takes
$\beta_*=4-\gamma$ in K by the adjacent phase inequality alone.

To see this, each phase with $h_i\le2^{n-3}$ supplies all
unmarked levels $l_i,\ldots,l_{i-1}-1$ under the cutoff
$2^n$ since $l_{i-1}-l_i\le4$. Forward and inverse propagation
give
$$
   \log h_i\le \kappa i+O_C(1)\quad(i\ge0),\qquad
   \log h_{-j}\le\beta j+O_{C,\beta}(1)\quad(j\ge0)
$$
for every $\beta>\beta_*$. Thus one uninterrupted block of
such phases extends from $-n/\beta+O(1)$ to $n/\kappa+O(1)$.
Their levels fill an interval reaching at least as low as
$-n/\kappa+O(1)$ since $l_i\le l_0-i$ for $i>0$.

For the upper end of the interval, use doubling once more at
the leftmost chosen phase $i=-n/\beta+O(1)$. The largest
level it supplies under $H\le2^n$ equals
$\lfloor n-\log H(w)-\gamma i\rfloor$, whether or not the
phase minimum is close to the cutoff. Hence the interval
extends at least to $n+\gamma n/\beta+O(1)$.
This gives the first inequality for $D(2^n)$ after sending
$\beta$ down to $\beta_*$. Now sum (6) to get the second,
using the elementary triangular sum
$\sum_{0\le k\le n/\gamma}(n-\gamma k)=n^2/(2\gamma)+O(n)$.
The argument with real n is identical. Different components
can never share endpoints. Monotonicity completes (7).

### Rigidity in the equality case

For one component the following are equivalent as $n\to\infty$.
$$
\begin{aligned}
 D(2^n)&=(K+o(1))n,\\
 A(2^n)&=(K/(2\gamma)+o(1))n^2,\\
 \log h_i/i&\to\kappa\text{ and }(\log h_{-i})/i\to\beta_*
                                         \quad(i\to+\infty).
\end{aligned}                                                      \tag{8}
$$
The equivalence holds also for the component counts with
ordinary cutoff, by the constant-factor sandwich.

Indeed the first implies the second by (6). If D exceeds
$(K+\epsilon)n$ infinitely often, monotonicity keeps it above
$(K+\epsilon/2)v$ for $n\le v\le(1+c_0)n$ with a fixed
$c_0>0$. In (6) at the upper endpoint this gives an extra
positive multiple of $n^2$ over the baseline lower bound,
contradicting the second.

The speeds in the third statement imply all phases below the
cutoff are between $-(1/\beta_*+o(1))n$ and
$(1/\kappa+o(1))n$. The occupied levels at phase i are at most
$n-\log H(w)-\gamma i$ and at least $l_i$. Since $l_i$ is
decreasing and $l_i=-i+o(i)$ as $i\to+\infty$, this gives
the first statement.

Conversely a failure at either end, by the upper propagation
bounds, gives $j\to\infty$ and a fixed small $\eta>0$ with
$\log h_j\le(\kappa-2\eta)j$ or
$\log h_{-j}\le(\beta_*-2\eta)j$. In the first case take
$n=(\kappa-\eta)j$. There are $\eta j-O(1)$ occupied levels
starting at $l_j\le-(1+2\eta)j+O(1)$, below the baseline
interval starting at $-n/\kappa+O(1)$. In the second case
take $n=(\beta_*-\eta)j$. There are $\eta j-O(1)$ levels
ending at $n+\gamma j+O(1)$, above the baseline upper endpoint
$n+\gamma n/\beta_*+o(n)$. Here $\gamma/\beta_*>1$.
In either case take the baseline interval proved in (7),
trimming to its guaranteed endpoints and taking $\beta$ as
close to $\beta_*$ as necessary. The extra levels contradict
the first statement. This proves (8) for the stated sharp
constant.

## 5. Limits of the test

For $n\ge1$ the eventual unmarked answer count is two exactly
when every launch through $2^n$ reaches 1. Indeed 1 and 2
alone give two distinct answers at every date. Thus (7)
separates a whole range of growth rates from escape. It does
not provide the needed upper bound at any late sequence of dates.
Even (4) leaves an exponential gap to (7). Multiple cycles
would need separate control. The [finite replay](check_witnesses.py)
checks clock accounting, finite images and the level identity
on finite model staircases, without assuming an escaping example.

[supply]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/SUPPLIED.md
[clocks]: https://github.com/GettysburgResearch/collatz/blob/c47976b92804bc5cba8504d6ce9405892adf6564/research/circuit-memory-20261220/CLOCKS.md
