# A real density at zero drift on the infinite passing law

**PROPOSED written theorem.** Use the infinite law of
[BALLOT](BALLOT.md), with the barrier imposed at every date.
We give a proof using [MASK](MASK.md) and [LEVELS](LEVELS.md).
An earlier [positive-drift Fourier method][R] for varying
clocks motivated the question. We do not assume a positive
mean log contraction here, or use its pressure theorem.

## 1. Statement

Let $p=\log_3 2$, $\gamma=\log_2 3$, $e_i\in\{0,1\}$,
$Q_j=\sum_{i<j}e_i$ and $s_j=\gamma Q_j-j$. Under the
weak limit $P_\infty$ of **uniform** n-bit words with
$s_j\ge0$ through n, set
$$
                 R=\sum_{i\ge0} e_i 2^i/3^{Q_{i+1}}.
$$
This is the inverse correction. The same series in
$\mathbb Z_2$ equals the negative of the input X.
In the real place the unconditioned iid walk at p would
oscillate, and the positive terms would not tend to zero
along odd dates. Under $P_\infty$ the series converges
with an exponential tail by the uniform moment estimate of
BALLOT, applied at fixed prefix lengths and then by monotone
convergence. Its law has a density f on $[1,\infty)$ and
for some $c>0$
$$
       \boxed{\displaystyle
          \|f-f*\psi_m\|_{L^1(\mathbb R)}
                    \ll_\psi \exp(-c m^{1/10}),\qquad
                \psi_m(u)=2^m\psi(2^m u) .}                       \tag{1}
$$
Here $\psi$ is any Schwartz function whose Fourier transform
equals one on $[-1,1]$ and is zero outside $[-2,2]$.
The support assertion follows because infinitely many ones
are required, and their earliest possible positions give sum
$\sum_{j\ge1}2^{j-1}/3^j=1$. As a consequence
$$
                  |\widehat f(\xi)|\ll
                  \exp(-c'(\log(2+|\xi|))^{1/10}) .
$$

This is a marginal result. In particular it gives no exclusion
of an integer on the binary side of the joint law. The
dependence is real: on any merger in [CLUSTERS](CLUSTERS.md)
one has $R(X+d)=R(X)-d$ exactly.

## 2. Selecting an interval that returns below its starting level

Start with large integer m. We will control the band
$2^m\le|\xi|\le2^{2m}$. Take an even block length
$B\asymp m^{1/10}$ and a multiple K of B with
$K\asymp m^{8/5}$. Put $J=\lceil m^{1/10}\rceil$. Fix J
equally spaced increasing levels $a_i$ between $m/4$ and
$m/3$, with spacings $\gg m^{9/10}$. Let $\tau_i$ be the first
**even** date reaching or exceeding $a_i$. All are finite
by LEVELS §1, and the overshoots are at most two.

Test the next K bits at $\tau_i$, using only the counts in
consecutive blocks of length B. A success requires
* all the block counts between $B/3$ and $5B/6$,
* all block boundaries in $[m/8,m/2]$ in height,
* final height at most $a_i$.

The probability of success given the past is bounded below by
an absolute positive constant for large m. In the iid experiment
the last event has probability tending uniformly to $1/2$ by
the central limit theorem, since the initial height is in
$[a_i,a_i+2]$. The first two fail with probability
$O(K\exp(-cB)+K\exp(-cm^2/K))$ by bounded sums. On success,
the walk is positive throughout, since jumps are bounded and
$B=o(m)$. The ratio of the endpoint h-values in LEVELS §1
is bounded above and below by positive constants, which proves
the assertion for the conditioned walk.

The probability of **any** overlap
$\tau_{i+1}<\tau_i+K$ is $O(\exp(-c m^{1/5}))$. Indeed to
reach the next level requires a rise $\gg m^{9/10}$, and the
h-ratio at that stopped passage is bounded. Apply the iid
bounded sum estimate at each possible date, then sum over
trials. Stop at the first success, declaring failure if an
overlap is detected with a previous trial before this selection.
The chance of no selection is $\ll\exp(-c m^{1/10})$:
on reaching a fresh trial the past test failures are already
known, and each such trial has a fixed chance of success.
Only nonoverlap with **earlier** trials is checked upon selection.
In particular no information about crossing a future level
inside the chosen interval has to be revealed.

## 3. Conditioning and the unused pairs

For a successful selection at $\tau_i$, condition on its
location, the counts in the chosen B-blocks, and **pair
counts** everywhere before and after the chosen interval,
starting at date zero. In the outside parts also reveal both
bits of any pair starting below height two. These data determine
the selection: the earlier first passage tests use only pair
boundaries, and the counts in the earlier nonoverlapping trials
are sums of the already known pair counts. The location itself
is determined at a pair boundary. All chosen blocks remain
above zero in every ordering, and each outside pair starting
at height at least two can likewise be reordered without
affecting survival.

Conditionally the chosen block orders and all the remaining
mixed-pair orientations outside are independent uniform choices.
To see this first use finite permutations inside any finitely
many such blocks and pairs. They preserve the data and, by
BALLOT (7), the probability of every sufficiently long prefix,
since they preserve its endpoint and its count. They thus
preserve the conditional law and act transitively on the finite
choices. This proves the assertion also for the countable set
of pairs. The sums on the separate blocks are additive because
the height at each boundary is fixed. In particular the
frequency estimates will multiply.

Use the outside pairs for the energy estimate of LEVELS §3.
Except with probability $\ll\exp(-c m^{1/10})$, at most
$O(m^{3/10})$ levels in $[2,2m-1]$ have fewer than J mixed
visits available. Indeed for each possible i use LEVELS (2)
* before $\tau_i$ for integer levels from 2 to
  $\lfloor a_i\rfloor-12$,
* after $\tau_i+K$ for levels from $\lceil a_i\rceil$
  to $2m-1$, since on success the ending height is at most
  $a_i$.

A bounded number of levels is omitted at the cut. The first
estimate is unconditional for each possible i, and the second
uses the Markov property at the interval end. Sum the failure
probabilities over i. No estimate conditioned on the full
data of the chosen orderings is asserted here. The number of
poor levels itself is determined by the conditioning data.

## 4. From the conditional band estimates to absolute continuity

Write $\mu$ for the real law. For this m split it into
subprobabilities $\mu_g+\mu_b$ according to the successful
selection and outside occupation bounds. Thus
$\|\mu_b\|\ll\exp(-c m^{1/10})$. The split is allowed to
change with m. In each good conditional law, [MASK (1)](MASK.md)
gives a bound $\exp(-c m^{2/5})$ throughout the band for the
chosen portion, while [LEVELS (3)](LEVELS.md) bounds the
integral of the squared modulus for the outside pairs by
$\exp(O(m^{3/10}))$. Additional independent factors have
modulus at most one. Multiplication and Cauchy–Schwarz on the
mixture give
$$
       \int_{2^m\le|\xi|\le2^{2m}}|\widehat{\mu_g}(\xi)|^2d\xi
                               \ll\exp(-c_1 m^{2/5}).              \tag{2}
$$
We do **not** multiply the small exceptional probability by
the length of this exponential frequency interval.

Set $m'=2m-1$. For $\mu_g*(\psi_{m'}-\psi_m)$ use Plancherel
and (2), since the multiplier is supported on this band.
On $[-m,m]$ Cauchy–Schwarz gives an exponentially small
bound in $m^{2/5}$ for the first norm. Outside this interval
use the exponential tail of $\mu_g\le\mu$ beyond $m/2$,
the fixed first norms of the kernels, and their rapidly small
rescaled tails. For $\mu_b$ use just the first norms of the
kernels. We have proved
$$
      \|\mu*(\psi_{m'}-\psi_m)\|_1\ll\exp(-c_2 m^{1/10}).
$$
Iterating $m\mapsto 2m-1$ is summable with the claimed
rate. The first-norm limit is the measure $\mu$ by weak
convergence of approximate identities, proving (1).
Nonintegral m use the same argument with integer block
parameters. Finally take $2^{m+1}<|\xi|\le2^{m+2}$ in (1)
for the Fourier bound.

[R]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/recovered/REAL_PRESSURE.md
