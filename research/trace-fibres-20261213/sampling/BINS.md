# Sharp correction bins with a diverging number of lattice spacings

**PROPOSED written theorem.** We retain the notation and inputs of
[LOCAL](LOCAL.md), including Tao's Proposition 7.3 through
[PR 237, TAO (1)](https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/harmonic/TAO.md).
No covering or pair absorption theorem is needed.

For a function on $[c_*,1]$ let
$$
   V_r(g)=\sup_{J:\ |J|\le r}\operatorname{Var}_J(g),
$$
using pointwise total variation, with arbitrary values permitted
at jumps. We allow different tests on every label.

**Theorem.** Formula (2) of LOCAL and its sharp size version hold
with the Lipschitz hypothesis replaced by
$$
            |g|\le1,\qquad \sup_d V_{M/X}(g(d,\cdot))\le1 .      \tag{1}
$$
In particular partition the product axis separately for each
label into intervals of length at least $M/X$ with arbitrary
endpoint conventions. The two end intervals may be truncated.
For the empirical and limiting measures in (2) of LOCAL, the
**sum of the absolute errors over all labels and all bins** is
$O_{B,W,C,\eta}((1+\log M)^{-B})$ for smooth size weight $W$.
For a sharp fixed bounded size interval this sum tends to zero
uniformly as $M\to\infty$. The number of labels is unrestricted.
Indeed, give each bin the phase that extracts the absolute error.
The resulting tests have bounded variation by an absolute constant
on any interval of length $M/X$, which suffices by rescaling.

## 1. A separate interval test for each joint endpoint

Let $I$ be any interval of $N$ consecutive positive integers,
$r=\lfloor(\log_2 N)/4\rfloor$, $e(y)=(q_r(y),T^ry)$. For
some absolute $\delta>0$,
$$
                     \#\{e(y):y\in I\}\ll N^{1-\delta}.           \tag{2}
$$
In fact the starts with $q_r>.60r$ number at most
$O(N2^{-r(1-H_2(.60))})$ by complete parity periods and the
binomial tail. For a fixed $q\le .60r$ the endpoint lies in
$$
             3^q2^{-r}I+[0,(3/2)^r].
$$
The union has at most
$O((r+1)(1+N(3^{.60}/2)^r+(3/2)^r))$ possible joint endpoints.
Both bounds save a fixed power of $N$, uniformly in the location
of $I$. One can use $\delta=1/256$.

For every $e$ choose any function $f_e$ on $I$ of modulus and
variation at most one. With $D(y)=3\mathbf1_{y\equiv2\bmod3}-1$
we have
$$
 \boxed{\displaystyle
      \left|\sum_{y\in I}D(y)f_{e(y)}(y)\right|
                    \ll_B N(1+\log N)^{-B}.}                      \tag{3}
$$
In particular each endpoint may choose its own subinterval of
$I$ and constant phase. To see this split $I$ into consecutive
pieces of length $\lfloor N^{\delta/2}\rfloor$ and one shorter
piece. Freeze $f_e$ at each left endpoint. For a fixed e the
summed replacement error is $O(N^{\delta/2})$ by variation,
counting only positions with that endpoint. Sum over the list
in (2). On each full piece, apply TAO (1) to the frozen test.
Its date requirement is met since r was chosen for the whole
interval. The remainder is harmless. This proves (3).

## 2. The strip estimate with jumps

We prove (4) of LOCAL when $|F|\le1$ and
$$
          \sup_{s,d} V_{e^{h-j}}(F(s,d,\cdot))\le1.               \tag{4}
$$
Keep the same proof through (5) of LOCAL, except that the move
from $(1-1/(2y))U(y)$ to $U(y)$ in the odd contribution needs
a new estimate. Use the same blocks of length
$N=\lfloor e^{\epsilon h}\rfloor$ on $y\asymp e^j$, the same
date $r$, and the same discarded short visits. On the remaining
positions in one block and with a fixed joint endpoint e,
the value $\ell=\ell(y)$ and the label d are fixed. The change
in the third coordinate is from
$$
                  (y-1/2)e^{-\ell}\quad\text{to}\quad ye^{-\ell}.
$$
Its cost in absolute value summed over these positions **before**
the weight $O(e^{-j})$ is bounded by an absolute constant.
Indeed the half-step intervals are disjoint and lie in an
interval of length $O(Ne^{-j})=O(e^{h-j})$ whenever the test
is relevant. Use (4) there. Values outside the product domain
can be clipped to the nearer endpoint. Thus by (2) the summed
cost in all full blocks after weighting is $O(N^{-\delta})$.

In the signed sum (5) of LOCAL, use a fixed reciprocal weight
per block as before. For a given joint endpoint e with included
terminal value, (3) of LOCAL determines common $\ell,d$ away from
the discarded positions. Apply (3) above to the test
$$
             f_e(y)=F(\ell+c,d,ye^{-\ell})
$$
with clipping, and use zero for excluded endpoints. The variation
bound holds up to a constant by the same interval length estimate.
An arbitrary extension by this rule to discarded positions costs
at most the previous short visit bound. This proves the required
strip estimate.

## 3. Identifying the limiting functional at jumps

The proof in §5 of LOCAL now applies with (1). Indeed on each
of the late strips the variation window in (4) of this note
has length exactly $M/X$ when $h=j-\log X+\log M$. Multiplying
by the smooth bounded renewal kernel preserves the variation
bound up to a constant since its derivative is bounded. This
first gives (2) of LOCAL with the series (7) there in place of
the integral of $g$.

For fixed $M/X>0$, on each label a test in (1) has finite total
variation and at most countably many discontinuities. Interpolate
its actual values linearly on finite partitions of mesh at most
$\min(M/X,1/n)$ containing both endpoints and the first n of
those discontinuities, in any enumeration. The resulting tests
converge pointwise on every label. They obey a common Lipschitz
bound across labels for each n if we first keep only the first n
labels and put zero elsewhere. Their local variations are bounded
by an absolute constant, by enlarging each test interval through
the neighboring partition points. For each n the series agrees
with the integral against $\sigma$ by LOCAL. Pass to the limit
in the integrals by dominated convergence. In the series use
the new strip estimate on the tail uniformly in n, with
$h=j+\log(M/X)$ on all sufficiently late strips, and use
pointwise convergence on the finitely supported initial strips.
This identifies the value even for arbitrary endpoint choices.
The sharp size version follows by the same approximation in size
as in LOCAL.

One further consequence is that the marginal of $\sigma$ on U
has no atoms. For fixed $u_0$ take the indicator of $U=u_0$,
divided by two to satisfy (1), with $M=X$. In an ordinary octave
partitioned as in §2 with $j=\log X+O(1)$, take $N$ a small
fixed power of X. Away from discarded short visits each joint
endpoint gives at most one possible integer $y=u_0e^\ell$.
By (2) and the discarded count, the indicator has zero ordinary
density. The sharp size result proves the assertion.

All conclusions concern ordinary samples of the product and
its labels. In particular zero mass of singleton product values
does not exclude any fixed positive starting integer, or any
hypothetical escaping label.
