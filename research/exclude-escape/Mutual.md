# Exact real overlaps on ordinary integer targets

**Explore · PROPOSED, source-qualified written proof.** Use the
shortcut $T(2x)=x,\ T(2x+1)=3x+2$ on positive integers. Write
$\gamma=\log_2 3$, $\mu=1-\gamma/2$, $G=2^{\mathbb Z}3^{\mathbb Z}$.
For a fixed positive odd target b prime to 3, let $\ell_b(x)$ be
the time of the **first** visit from x and $q_b(x)$ the number of
odd departures before this visit. On hits define
$$
        z_b(x)=\log_2 x+\gamma q_b(x)-\ell_b(x).
$$
Write $\lambda_b$ for the unnormalized limiting distribution
of $z_b$ in ordinary natural density, with misses omitted.
Write $\theta_t$ for translation by t on the real line.
The meet of two positive measures is their largest common
submeasure, given by taking the smaller density relative
to their sum.

**Theorem.** For any such b and c and any real $\tau$,
$$
   \boxed{\displaystyle
      \lambda_b\wedge(\theta_{-\tau})_*\lambda_c
       = \lim_{X\to\infty}\frac1X
         \sum_{\substack{x\le X,\ x\to b,\ x\to c\\
                          z_c(x)-z_b(x)=\tau}}
                                \delta_{z_b(x)}.}                 \tag{1}
$$
Here $x\to b$ means a visit. The right side is a weak limit.
In particular the measures on the left are mutually singular
for **every** translation unless the two targets lie on one
forward trajectory with exactly that difference of the two
clock expressions. This includes irrational dilations of the
positive real coordinates $2^{z_b},2^{z_c}$ after exponentiation.
There can be only two possible translations for a given pair,
according to which target is visited first.

**Consequences for escape.** On an escaping component C let
$$
  U(x)=\prod_{i:\,T^ix\text{ odd}}\frac{3T^ix}{3T^ix+1}.
$$
Use the unnormalized limiting natural law of $U(x)$ on C,
or equivalently for singularity the measure $\alpha_C$ of
[Intervals](Intervals.md), which differs by a bounded
positive weight. For two distinct escaping components,
their measures are **mutually singular after any positive
real dilation of one of them**. On one escaping component
the measure is mutually singular to every nonidentity
positive dilation of itself. The result concerns limiting
measures. Their closed supports can intersect.

This uses [Slopes](Slopes.md), [PR 230, Maxwell §§1–3][max],
[Coalescence §§1–3][coal] and [PR 246, Gauge §1][gauge],
including their dependencies. We use the component law
and the exhaustion by single visits in
[PR 246, Flux §§1–3][flux]. The joint real and ternary
problem of [Boundary][bound] and [Rational][rational]
is related. In (1) only the real coordinate is observed,
on prescribed individual ordinary targets, with arbitrary
real comparison scale. For prior coverage see also
[Order §1][order], which already gives the exact common part
for fixed shifts in the clock group, and [Curvature][curv]
for other dilations at nonperiodic odd unit targets.
Our approach through actual high meetings is also used for
moving real shifts in [Shape](Shape.md).

## 1. Octave densities and common sources

Let v be uniform on $[0,1)$, let m be a positive integer,
$x(v)=\lfloor2^{m+v}\rfloor$, and on hits take
$$
       Z_b(v)=m+v+\gamma q_b(x(v))-\ell_b(x(v)).
$$
The unnormalized image measure has density $D_b$, counting
preimages, since each integer cell maps by translation.
Dependence on m is suppressed. By Maxwell (3), $D_b$ is
$o(1)$ in $L^1$ from a box smoothing of $\lambda_b$ at
a radius tending to zero. Indeed take their real n with
$m=n+n^{1/4}$ and one fixed symmetric box. The result
applies also to $D_c$ at the **same** scale.

Restrict the first image to starts counted on the right
of (1), producing a density $D_*$. Pointwise up to null
sets it is at most both $D_b$ and $D_c(\cdot+\tau)$.
It converges weakly to the measure on the right of (1).
For clarity, the set of these starts is invariant under
one forward step above $\max(b,c)$, since both hitting
clocks advance together. Gauge §1 applies with
$\Gamma(x)=\ell_b(x)\log 2-q_b(x)\log3$ on this set,
taken modulo any sufficiently large period. The simple-path
bound to a first visit confines $-z_b\log2$ to a fixed
bounded interval, so this gives a natural limiting law
without reduction and the same harmonic octave law.
Moving from $\log_2 x$ to $m+v$ costs $O(2^{-m})$,
and the log cell weights differ in sum by $o(1)$ from
the corresponding harmonic weights.

For finite measures convolved with a common approximate
identity their meets converge weakly to their meet.
Indeed the $L^1$ norm of the smoothed difference tends to
its total variation by weak lower semicontinuity and
contraction. The absolute values, dominated by the smoothed
total variation, therefore converge weakly to that total
variation as well. Apply the formula for the minimum.
An $o(1)$ error in the two $L^1$ approximations is harmless.
Consequently it suffices to show on **some** subsequence
of m that
$$
          \int \min\{D_b-D_*,D_c(\cdot+\tau)\}=o(1).               \tag{2}
$$

## 2. Reduction to exact matches of two clocks

Let $\mathcal A$ be the hit domain for b minus the common
sources counted in $D_*$. For any fixed $A<\infty$ consider
integer $k$ with $|k|\le2A\sqrt m$, and put
$$
       v'=\{v+\tau+\gamma k\},\qquad j=\lfloor v+\tau+\gamma k\rfloor,
        \quad x=x(v),\quad y=x(v').
$$
We will show that on the chosen subsequence, uniformly for
these k, the event below has probability $o(1)$.
$$
  v\in\mathcal A,\quad y\to c,\qquad
  q_b(x)-q_c(y)=k,\quad \ell_b(x)-\ell_c(y)=j.                    \tag{3}
$$

To see sufficiency, every partner of a given v at
$Z_c(v')=Z_b(v)+\tau$ must have the displayed form for
a unique k. Discard from either image branches where
$q$ lies outside $m/(2\mu)\pm A\sqrt m$. Their $L^1$ mass
is small as A grows by Coalescence (7). Also, for small
$\delta>0$,
$$
            \int_{D_c<2\delta\sqrt m} D_c
                      \quad\text{has small upper limit}.          \tag{4}
$$
Indeed under the input measure on hits the count
$D_c(Z_c(v))/\sqrt m$ tends in law to a positive random
variable by Maxwell (6), with hit mass retained.
Equivalently one can use the reciprocal bound in
[Octave (1)][octave]. Thus except for small mass of $D_c$
there are at least $\delta\sqrt m$ central partners at an
image point. In fact where the full count exceeds twice
that threshold but the central count does not meet it,
the discarded mass is at least half the full count.

On the remaining region bound (2) by the central part of
$D_b-D_*$. Every preimage in that part supplies at least
$\delta\sqrt m$ events (3) upon summing over k, so its
mass is bounded by the sum of these probabilities divided
by $\delta\sqrt m$. This is $o(1)$ at fixed A and $\delta$
if (3) has the claimed bound. Sending A to infinity and
$\delta$ to zero proves (2).

## 3. No arithmetic alignment

Suppose $\lambda=2^\tau\notin G$. Use the subsequence of
$N=2^m$ in Slopes §6 when needed, and all m otherwise.
For each k above the one or two possible j give slopes
$\lambda R_N$ with $R_N=3^k2^{-j}$ of log height $O_A(\sqrt m)$
bounded above and away from zero. Moreover
$y=\lambda R_N x+O(1)$. Thus the two precritical centered
grades have the independent Gaussian law (2) of Slopes.
Precisely, we may use it as an upper bound for probabilities
of exceptional events defined by these grades. Sum over
the two choices of j and the boundedly many integer offsets
from $\lfloor\lambda R_N x\rfloor$, each on the entire
octave with uniform x. The actual x law is dominated by
a constant times that measure. The assertion for rational
$\lambda\notin G$ uses the last paragraph of Slopes.

Write $h=\lfloor\kappa m\rfloor$. For each launch individually
let g denote the grade at the first drop of its linear part
below $2^h$ as in Coalescence §2. Equations (5), (8) there,
used marginally, give
$$
 \frac{q_b(x)-m/(2\mu)}{\sqrt m}
   =\frac{g-(m-h)/(2\mu)}{\sqrt m}+o_{\Pr}(1)
   =\frac{Q_{\lfloor(1-\kappa)m/\mu\rfloor}(x)
           -\lfloor(1-\kappa)m/\mu\rfloor/2}
          {\mu\sqrt m}+o_{\Pr}(1)                                \tag{5}
$$
on hits, meaning the probability of a hit and a large
error tends to zero as first m grows and then $\kappa$
decreases to zero. The same holds for y and c since
$v'$ is uniform. No independence conditional on hitting
either target is required. The use of the actual initial
integer versus the unrounded launch for the linear part
follows the convention of Coalescence in both comparisons.

At fixed $\kappa$, the last expressions without the errors
have a difference with limiting normal density bounded
uniformly as $\kappa\downarrow0$, under each of the finitely
many uniform comparisons above. Indeed
$L=m\log2$, $\nu=\mu\log2$ in Slopes. To realize (3) this
difference must approximate $k/\sqrt m$. The probability
is negligible by taking a small fixed tolerance in (5)
and then sending it to zero. The estimate is uniform by
applying the argument to every sequence of k. This proves
the assertion in the nonaligned case.

## 4. An aligned pair must have a common source

Now write $\tau=a+\gamma d$ for integers a,d.
In the experiment of Coalescence the arm y starts at
absolute date $j-a$ with initial grade $k+d$, because
$$
                 v'-v=\gamma(k+d)-(j-a).
$$
The arm x starts at date and grade zero. On (3) their
effective first-visit grades differ by the fixed integer d.
We claim that except on probability $o(1)$ these two arms
would have to **meet with equal effective grades at a
common absolute date before either target is hit**.

Here are details of the claim, since approximate equality
of scaled grades need not give a literal meeting without
more information. Pass to any subsequence with
$(k+d)/\sqrt m$ convergent. For fixed $\kappa$ take the
absolute landing grades of Coalescence §2 and normalize
as there in (5). By (8) of that note these two normalized
grades must be within any fixed positive tolerance of
each other on (3), with small exceptional probability as
first m grows and then $\kappa$ decreases. They converge
jointly, at each fixed $\kappa$, to the coalescing pair
at time $1-\kappa$. As $\kappa\downarrow0$ the probability
of equality of the limiting pair tends to the time-one
probability of equality by continuity of the hitting
distribution (also for initially equal particles).
The probability of distance at most a small tolerance
can exceed this by arbitrarily little, using first
the time-one law and then small $\kappa$.

For this fixed small $\kappa$, count actual meetings by
binning as in Coalescence §2. On a large fixed box, the
limiting probability to land in a common normalized bin
is at least the limit pair's equality probability less
the box tails. Choose a finite partition into continuity
bins of mesh at most $\zeta$. The same-bin joining estimate
there, including the conditional bin comparison after
(6), loses $O(\zeta/\sqrt\kappa)+o(1)$. It gives genuine
meeting with equal effective grades. Indeed the landing
candidates at times $t(g,v)$ are first advanced to the
latest common date, then joined together with the
effective grades equal by the mixed-family estimate.
The entire comparison stays above both fixed targets by
the high floor and the halving bound, as in that proof.
Choose $\zeta$ below the distance tolerance and small
enough for this fixed $\kappa$. The same-bin meetings
count toward the small-distance event. Thus the probability
of small distance without an early meeting is arbitrarily
small. The common-clock comparison allows either sign of
the initial grade by rotating the base phase and exchanging
the two arms, as in Coalescence §1.

After that meeting the two arms have the same continuation.
Since y hits c, x also hits c, and
$$
            q_c(x)=k+d+q_c(y),\qquad
           \ell_c(x)=j-a+\ell_c(y).
$$
On (3) this gives $z_c(x)-z_b(x)=\tau$, contrary to
$v\in\mathcal A$. This proves the uniform $o(1)$ estimate
in the remaining case and hence (1).

## 5. Passing to a whole component

If an escaping start x visits b, then
$$
       \log_2 U(x)=z_b(x)-\log_2 P(b),\qquad P(b)=b/U(b).
$$
Take a forward sequence of odd unit targets on one
escaping path. The measure of $\log_2 U$ from starts
visiting each such target is thus a translate of
$\lambda_b$. These measures increase to the full
component measure by [Flux §§1–3][flux]. Indeed their
masses converge to the component density, as the visit
masses on its path exhaust the component. One can also
use the $U$-weighted version directly by Flux (3)–(4),
since multiplying by $U$ preserves null sets.

For two escaping components take any pair of these targets.
By (1) the translated measures in the common log-correction
coordinate can have common mass after an additional translation
only if some start visits both. Such a start would put the
two components together, and its two log corrections are then
identical, so the additional translation must be zero.
The same singularity follows on the full components by
countability. This proves the claimed consequences, including
for $\alpha_C$. We have not shown that escaping component
measures are absent.

## Finite checks

Run `python -B check_slopes.py` here with assertions enabled.
It checks 320 bin avoidance identities on finite product
data for the projection step of Spectral. It also checks
the grade, time and real shift formulas on 4,798 aligned
ordinary pairs with common meetings before the targets,
including both signs of the relative grade. The limiting
probability arguments and arithmetic separation are written
proofs only.

[max]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/fiber/MAXWELL.md
[octave]: https://github.com/GettysburgResearch/collatz/blob/0599976860d7e1038086a4d59bd1afc5650f3806/research/integer-fibres-20261212/spectrum/OCTAVE.md
[coal]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md
[gauge]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/GAUGE.md
[flux]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/FLUX.md
[bound]: https://github.com/GettysburgResearch/collatz/blob/97f1d683d3b8cbb7b5221f49fa3802cd0525915c/research/ordinary-dec26/Boundary.md
[rational]: https://github.com/GettysburgResearch/collatz/blob/97f1d683d3b8cbb7b5221f49fa3802cd0525915c/research/ordinary-dec26/Rational.md
[order]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/ORDER.md
[curv]: https://github.com/GettysburgResearch/collatz/blob/5da085bc4e16c7541ffc8adb5929cce5f893b2e6/research/ordinary-rigidity-20261212/noether/CURVATURE.md
