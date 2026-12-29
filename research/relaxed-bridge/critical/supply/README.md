# Inverse counts, critical trit laws and ordinary trajectories

**Explore · PROPOSED.** These notes distinguish three tests.
Only the first concerns even a single exceptional positive start.
The other two concern a maximum count over trit sources and a
random infinite address, respectively. None of the three open
tests is decided here.

## 1. Reading order

| Question | Start here | What is obtained |
| --- | --- | --- |
| Does every positive start reach one? | [Leakage](Leakage.md) | An equivalent small-interval probability, using independent fair gaps and one real random variable |
| How do minimum costs affect moments? | [Rigidity](Rigidity.md) | A two-sided estimate with error bounded by one inverse multiplicity exponent |
| Is the maximum inverse count sharp? | [BridgeEnvelope](BridgeEnvelope.md), [Ladder §3](Ladder.md) | A reduction to a single exact total and an equivalent first-crossing estimate |
| What is typical at the critical bias? | [CriticalTree](CriticalTree.md), [CriticalTail](CriticalTail.md), [CriticalInformation](CriticalInformation.md) | A logarithmic lower correction, a derivative limit and conditional sharp asymptotics |
| Which fair or biased codes can coincide? | [AffineCoding](AffineCoding.md), [SharpTranslations](SharpTranslations.md), [RealCollision](RealCollision.md) | Coding on a quotient, exact translation distances and the cost of matching real intercepts |

### Individual positive starts

For the odd return $Sx=(3x+1)/2^{v_2(3x+1)}$ put
$$
 W_n(x)=x\prod_{i=0}^{n-1}\left(1+\frac{1}{3S^i x}\right),
 \qquad g(a)=a\log2-\log3,\qquad
 g(A)=\liminf_n\frac{\log\min_{x>0\ {\rm odd}}W_n(x)}n.
$$
Let $\gamma=\log_2 3$ and let $a_*=1.641794\ldots$ solve
$a\log a-(a-1)\log(a-1)=\log3$.
The bounds in [Rigidity](Rigidity.md) use
$\gamma\le A\le a_*$ and give
$$
    2g(A)-C(A)\le
       \liminf_n-\frac1n\log\sum_{x>0\ {\rm odd}}W_n(x)^{-2}
                                       \le2g(A) .
$$
Here $0\le C(A)\le g(A)$ is defined below. Even the strict
inequality $A>\gamma$ remains open. It would imply every
trajectory reaches one of finitely many cycles. The stronger
$A=a_*$ would imply ordinary convergence by a small cycle
minimum check. The equivalent test in [Leakage (2)](Leakage.md)
requires no positive exponential rate for the displayed moment.

[AboveFair](AboveFair.md) extends the uniform restricted inverse
bound to an interval above the fair tilt. At a fixed target its
application distinguishes the cases with and without a logarithmic
bound for first visits. [MovingFloor](MovingFloor.md) gives an
exact exponent without such an orbit assumption for persistence
above $X^\alpha$ from $[X,2X)$, $0<\alpha<1$, for durations
$(1-\alpha)c\log X$ with $c$ just above $2/\log(4/3)$.

### Largest trit cylinders

For positive gaps with partial totals $S_j$, the depth-$n$
trit address is $\sum_{j\le n}3^{j-1}2^{-S_j}\bmod3^n$.
Let $C(a)$ be the upper exponential growth rate of the largest
number of words at any one address satisfying
$S_j\ge aj$ throughout and $S_n=\lceil an\rceil$.
[BridgeEnvelope](BridgeEnvelope.md) determines the entire
restricted pressure at slope $a$ in terms of $C(a)$.
If $C(a_*)=0$, [Rigidity](Rigidity.md) gives the exact moment
exponents in terms of $A$, still allowing $A=\gamma$.

[Ladder](Ladder.md) takes independent geometric gaps of mean
$a_*$ up to first passage strictly above the line $a_*j$.
Reverse this stopped block. Its length has infinite mean.
The largest depth-$n$ address mass contributed by blocks of
length exactly $n$, multiplied by $3^n$, has upper exponential
rate $C(a_*)$. The same rate holds for the largest normalized
cylinder mass of the address law $\nu$ of an infinite
concatenation of independent such blocks. The local dimension
under $\nu$ is one almost surely regardless of this rate.

### The derivative limit

Three source laws appear here. Haar probability $H$ chooses
trits uniformly. Independent geometric gaps at mean $a_*$
produce a singular address law with finite trit densities $F_n$.
The reversed blocks instead produce $\nu$.
[CriticalTree](CriticalTree.md) proves a lower correction
of order $\log n$ to the cheapest cost at a Haar source, and
constructs the nonnegative almost sure derivative limit $D$.
[CriticalTail](CriticalTail.md) and [Ladder](Ladder.md) give
the following alternatives.

* If $D$ is zero almost everywhere, $\nu$ is singular and
  $\sqrt n F_n$ tends to zero in Haar probability.
* Otherwise $D$ is positive almost everywhere on the ternary
  units, $uH\{D>u\}\to1$, and $\nu$ is absolutely continuous.
  [CriticalInformation](CriticalInformation.md) then identifies
  the information deficit on a sampled independent gap word
  with the running minimum of the centered cost walk, up to
  $o(\sqrt n)$ in mean absolute error.

In **both** cases [CriticalAverage](CriticalAverage.md)
proves the almost sure identity under Haar
$$
  \frac1{\log N}\sum_{n=1}^N\frac{F_n}{\sqrt n}
       \longrightarrow \frac{\sqrt{2/\pi}}{\sigma}D ,
$$
where $\sigma$ is the standard deviation of $-\log(3p_g)$
under the critical gap probabilities $p_g$.
[CriticalProfile](CriticalProfile.md) gives the corresponding
terminal cost profiles after division by $\sigma\sqrt n$,
Rayleigh for the additive masses and Maxwell for the derivative
masses, multiplied by their respective limiting total masses.
In the positive case recurrence also gives uniqueness up to
scale among all nonnegative, finite almost everywhere solutions
of the critical equation on the units.

The finite conditioning test of [CriticalInformation §5](CriticalInformation.md)
is equivalent to deciding between these two cases. Absolute
continuity alone would still leave the size of the largest
cylinder unanswered.

## 2. Fair and biased intercepts

* [UniversalOffsets](UniversalOffsets.md) constructs a parity
  cylinder yielding a prescribed synchronous affine meeting.
  [Singular](Singular.md) and [AffineCoding](AffineCoding.md)
  study the joint real and ternary intercept and the quotient
  by diagonal integers. The earlier joint decoding results of
  PR 252 are credited there. The sum over powers of three gives
  an infinite invariant measure, singular and infinite on every
  open set. [Fibres](Fibres.md) checks the finite preimage tree
  and the loss of the integer distinction on the quotient.
* [Translations](Translations.md) and
  [SharpTranslations](SharpTranslations.md) give quantitative
  overlap for specified dyadic shifts of the fair law and a
  sharp central average. [BiasedShifts](BiasedShifts.md) gives
  polynomially vanishing overlap uniformly over odd numerators
  at any fixed nonfair bias where the real series converges.
* [RealCollision](RealCollision.md) compares independent finite
  words, one fair and one biased, at equal numbers of odd
  departures. Matching real intercepts to within one changes
  the exponential rate for bias above $0.7450559\ldots$ through
  $3/4$. This counts pairs without fixing a trit address.

## 3. Inputs and checks

The pressure and dimension arguments draw on
[Cone](../../exceptions/Cone.md) and
[Returns](../../exceptions/Returns.md). Where the matching
inverse supply is used, the estimates inherit the analytic
dependencies of [OptimalSupply](../../exceptions/OptimalSupply.md).
The fair overlap bound uses the earlier common-tape estimate
cited in [Translations](Translations.md). Each note gives
its own dependencies and scope.

The Python files named `check_*.py` in this directory test finite
identities, small cases or displayed constants. Run them with
Python 3. The tests provide no inference about the three open
questions above.
