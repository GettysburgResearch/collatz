# From signed tests to ordinary powers

**Explore · 30 December 2026 · PROPOSED.** The positive
Collatz problem is open in these notes. We use the shortcut
$T(x)=(3^e x+e)/2$ with parity e. A grade $Q_t$ counts
odd departures in t steps. Let $d_1$ be the natural density
of starts reaching 1, $\lambda=1-\frac12\log_2 3$ and
$\nu=\lambda\ln 2$. On the inputs specified in
[Components](Components.md), $d_1>0$ and every nonempty
component has positive density. Thus **one** counterexample
would imply $0<d_1<1$. This implication is essential whenever
we pass from an asymptotic test to all integers.

These are written arguments. The cited estimates from the
other PRs carry their own dependencies. Formula numbers in
different files can coincide. [Attempts](Attempts.md)
records failed steps, obstructions and qualifications.
[Parent index](../README.md) gives the replays, external
background and three parallel lines of work.

## 1. One bit and two redraw experiments

[One bit (E1)](OneBit.md) sharpens the late test below.
Use the same uniform base V. Flip **one** uniformly selected
bit among its lowest $b=\lceil n^{.999}\rceil$ bits.
Square before and after, and compare visits to 1 by $10n$
shortcuts. A vanishing fraction of changed answers on even
one subsequence would prove Collatz. Under any failure the
fraction has strictly positive lower limit. This uses the
Walsh degrees **within** the low bits conditional on the
entire prefix. The asymptotic vanishing remains unproved.

Pick V uniformly from $[2^n,2^{n+1})$ in integers. Redraw
$\lceil\log\log(n+3)\rceil$ uniformly chosen distinct free bit
positions with independent fair bits to form $V'$. At deadline t
compare the two Boolean answers for whether $V^2$ and $(V')^2$
have visited 1 by t. [Probes (P11)](Probes.md) gives the limits

| Shortcut deadline | Limiting probability of disagreement | Value equivalent to all starts converging |
|---|---|---|
| $10n$ | $2d_1(1-d_1)$ | 0 |
| $\lfloor2n/\lambda\rfloor$ | $d_1(1-d_1/2)$ | $1/2$ |

Neither value in the last column has been proved for the
actual system. At the central date both individual answers
have positive limiting probability. To predict the answer
better than the majority by any fixed amount requires
$\Omega(n)$ expected classical or quantum **bit queries**
even with unlimited other computation. No claim about time
completeness follows. [Oracles](Oracles.md) gives a version
with access to entire late trajectories of a growing family
of translates of V.

The steps are [Reading](Reading.md) for a retained observer,
[Deadlines](Deadlines.md) for a central clock, then (P9)
against observables of small additive Fourier cost and (P8)
for low Walsh degrees. See [Audit](../algebra/Audit.md).
[Prefixes](Prefixes.md) studies a different experiment.
Given the first $n-\lceil n^{.999}\rceil$ free bits,
the mean residual variance for success on squares at the
late deadline tends to **half** of $d_1(1-d_1)$.
[Hidden](Hidden.md) shows that for a growing power in the
range below, that same prefix carries asymptotically no
predictive advantage.

## 2. True integer powers

For X integral, V uniform in $[X,2X)$ and $n=\log_2 X$ put
$D=\lfloor n^{.0003}\rfloor$. Take **any predetermined**
$I_X\subseteq[1,D]$ with $|I_X|\to\infty$. Then the fraction
of $a\in I_X$ for which $V^a$ fails to hit 1 by
$\lfloor5a\log_2(4X)\rfloor$ tends in probability to $1-d_1$.
The same holds for never hitting 1. No exponent need remain
fixed. The bound on D grows extremely slowly.

* [Moving powers](MovingPowers.md) combines small shifts of
  each power with a merger estimate and smooths the real
  reference. [Moments](Moments.md) keeps the dependence on
  the degree in the needed exponential sums.
* [Five groups](FiveGroups.md) controls products by second
  moments within groups. [Long powers](LongPowers.md) gives
  the pair comparison and the fraction statement.
* [Vector powers (V7)](VectorPowers.md) compares the joint
  states, grades, later trajectories and small-target visits
  for **all** powers to a shared real base with independent
  small perturbations. The sum norm error is $O(n^{-.0001})$.
  For the separate comparison to independent labels the
  conclusion is $o(1)$ mismatch per coordinate, hence $o(D)$
  expected edits. It does not give total variation convergence
  of the growing list to independent labels.

See [Power checks](../analytic/PowerChecks.md) and
[Growth checks](../analytic/GrowthChecks.md) for the scope
of the independent checks.

## 3. Small additive bias on ordinary integers

[Binary projection](../analytic/Sparse.md) gives a Fourier
approximation with both support and supremum bounds.
[Ordinary (O2)](Ordinary.md) transfers the joint law of exact
state and grade after a deterministic time and therefore
the whole later trajectory, uniformly over the location
of an interval of length N. This is valid for every law
whose nonconstant additive character expectations on the
interval are at most $N^{-\kappa}$ in modulus, for fixed
$0<\kappa<1/10$. The proof retains exact integer offsets.
It also retains early visits to small targets.

[Samples](Samples.md), [Separation](Separation.md) and
[Sandwich](Sandwich.md) give deterministic samples,
separating polynomials and pointwise upper and lower tests.
The strongest parameters are in [Five groups §5](FiveGroups.md).
For $d=\log_2 N$, take the least power Q of three at least N.
Use the residues $[2^s+j]_Q$ for $j=0,1,2$ and
$0\le s<\lceil\exp(d^{.9993})\rceil$, retaining residues
below N with multiplicity and adding the left endpoint.
These $N^{o(1)}$ points approximate every late event
to $O(\exp(-c d^{.002}))$. The estimate compares **finite**
experiments. There is no such rate to the limiting $d_1$.

[Joint](Joint.md) and [Curves](Curves.md) handle growing
lists including polynomials reduced modulo primes.
[Meetings](Meetings.md) retains every equality of two arms
including both dates. The finite test (M10) separates extra
cycles from pure escape on a single modular curve using
the independent-start trichotomy in PR 237.

## 4. Direct routes to all starts

* [Halving](Halving.md), [Discrepancy](Discrepancy.md) and
  [Annulus (F1)](Annulus.md) give a signed statistic on
  words of length at most $8n$, keeping frequencies between
  $3^n/R$ and $2R3^n$, $R=\log(n+7)$. Its limit is exactly
  $-\nu(1-d_1)$. A **nonnegative upper limit** would suffice.
  [Records](Records.md) and [Crossings (X1)](Crossings.md)
  distinguish escaping components from extra cycles.
* [Mass](Mass.md) tracks the odd-step correction at a straight
  cutoff. [Quarters](Quarters.md) uses a signed difference of
  fractional translates. [Torsion](Torsion.md), [Shape](Shape.md)
  and [Moving](Moving.md) give finer observations down to
  one sine in a shrinking real window. [Signed](Signed.md)
  proves uniqueness for invariant finite signed binary measures
  from the full arrays by a six-step merger.
* [Components](Components.md) recovers all component masses
  with multiplicity from adjacent first-hit densities. The
  threshold functional $J(2)$ must attain its upper bound 1.
* [Barrier (B5)](Barrier.md) gives an exponent .9363 in
  translated intervals for survival above a linearly falling
  barrier. It reduces the multiplicity loss for nearly
  balanced inverse words. It does not give positivity of
  the minimum growth in (B9).

## 5. Ternary addresses

[Band](Band.md), [Angular](Angular.md) and
[Rotation](Rotation.md) bound the effect of slowly varying
characters. For the rational landing problem start with
[Lifts](Lifts.md) and [Uniform](Uniform.md), then
[Power grid](PowerGrid.md), [Power clock](PowerClock.md)
and [Powers](Powers.md). These powers of two act on trit
addresses, distinct from the ordinary integer powers in §2.

[Code](Code.md) and [Alternating](Alternating.md) lower the
Fourier precision required. [Subpower](Subpower.md) obtains
uniform landing from segments of at least $\exp(d^{.94})$
exponents at modulus $3^d$. For the PR 239 criterion on
$B_{a_J}(J)/J$, the denominator $2^b3^d$ can have
$b=o(J)$ and $d=O((\log J)^{1.06})$. The required lower
estimate along even one such sequence is still missing.
