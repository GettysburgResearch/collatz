# The ordinary integer test at 4

**Open.** For $T(2j)=j$ and $T(2j+1)=3j+2$, does every positive integer reach 1? A second positive cycle or an escaping orbit would both give a negative answer. The results below give tests for either obstruction. The lower bound in the first test remains out of reach.

## What the Lean proof establishes

Define a positive rational number at each date and a fixed real constant by

$$
c_n=\sum_{\substack{1\le x\le 4\cdot 2^n\\T^n x=4}}\frac1x,\qquad
\nu=\log 2-\tfrac12\log3=0.1438410362\ldots
$$

The cutoff includes every positive parent because each step at least halves its input. A positive start other than 1 or 2 that reaches the pair visits 4 exactly once. Indeed the only parent of the pair outside it is 4.

| Claim | Analytic assumptions | Formal source |
| --- | --- | --- |
| The total variation of $c_n$ is finite. In particular $c_n\to c$. | P | [Variation](pressure/Variation.lean) and [LimitFour.exists_limit](pressure/LimitFour.lean) |
| The logarithmic density of integers reaching 1 exists and equals $c/\nu$. | P | [LogDensity.basin](pressure/LogDensity.lean) |
| Universal convergence holds if and only if $c=\nu$. Any one start missing 1 forces $c<\nu$. | P and V | [LimitFour.threshold and reduction](pressure/LimitFour.lean) |
| The same equivalence has a version with only rational sums in the test. | P and V | [AtFour.reduction](pressure/AtFour.lean) |

**P** is [HighSources.Progression](pressure/HighSources.lean). On a partial octave of scale $2^j$, the initial residue 2 modulo 3 has discrepancy $O(2^j/j^2)$ against *every* finite set of terminal values after at least $j/3$ steps. **V** is [Visits.FloorInput](pressure/Visits.lean). For each fixed positive odd y prime to three, a positive fraction of starts through X visit y within X steps, for all sufficiently large X. The fraction and cutoff can depend on y.

The [input guide](pressure/FORMAL.md) derives P and V in writing from earlier work, including [PR225, progression laws (1)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md) and the [unrestricted first-arrival estimate](arrival/FLOOR.md). They remain explicit hypotheses in Lean. No conclusion here uses an announced proof of abc.

### Why the argument detects an individual start

Put $E=\{x>0: T^j x\ne1\text{ for all }j\ge0\}$ and $b(x)=3\mathbf1_{x\equiv2\bmod3}/(2x-1)-1/(2x)$. Summing reciprocal weights over the one-step parents of x gives $1/x+b(x)$. This yields two identities in the [proof at 4](pressure/FOUR.md).

$$
c_{n+1}-c_n=\sum_{T^nx=4} b(x),\qquad
\nu-c=\lim_{X\to\infty}\sum_{\substack{1\le x\le X\\x\in E}} b(x).
$$

The first is a finite identity. To control all the increments simultaneously, mark any finite collection of dates on which a start could visit 4. On each sufficiently large octave, the mark is a single test of an intermediate value. P bounds its contribution, summably in the octave index. This permits arbitrary selections of dates, including just the positive or just the negative increments.

In the second identity the order of summation matters. The [discrete record argument](pressure/FOUR.md#4-a-discrete-proof-of-the-density-formula) shows that for any invariant class with limiting signed sum w, its reciprocal sum divided by the full harmonic sum tends to $w/\nu$. The proof uses a strict inequality at the three integers $n,2n,3n$. It would force each successive record to gain more within a factor of two, contradicting the bounded change of harmonic sums. If E is nonempty it contains an odd integer prime to three. V gives E positive lower density, so the deficit is strictly positive.

**The missing step is $c\ge\nu$.** Finite variation does not supply it. Even an accurate computation of many $c_n$ gives no effective control of late visits by small starts. The estimates in P bound large starting integers, while a fixed small integer may be important at an arbitrarily late date.

## A second positive test that uses no target value

Let $q_n(x)$ count odd departures during the first n steps. Form

$$
R_m=\sum_{\substack{1\le x\le 2^{112m^2}\\ q_{112m^2}(x)=63m^2}}\frac1x.
$$

Under the explicit central first-arrival estimate [OrdinaryRay.Arrival](noether/Ray.lean), one start missing 1 forces a positive lower bound on **every sufficiently late** $R_m$. The Lean implication therefore needs only $\liminf R_m=0$. The [converse](noether/RAY.md#5-square-sampling-and-the-formalized-implication) uses additional written estimates. The [signed version](pressure/CertifiedReduction.lean) under P and V tests the upper limit of $n^{-1}\sum_{1\le x\le 2^n}(-1)^{T^nx}/x$ against zero.

### A smaller sum still suffices

[RestrictedRay.convergence_of_thin](pressure/RestrictedRay.lean) proves the following implication under the same Arrival hypothesis. Fix **any** function F from natural numbers to natural numbers. In the sum for $R_m$, keep only x satisfying all three conditions.

1. $2^{\lfloor m^2/2\rfloor}\le x\le 2^{99m^2}$.
2. For some $7m^2\le s\le112m^2$, the orbit reaches a value at most m at s and $|2q_s(x)-s|\le m+1$.
3. $T^{F(m)}x>2$.

A zero lower limit for this smaller sum still suffices. For example take $F(m)=112m^2$. In the proof, every first-arrival batch to a fixed avoiding unit y also avoids 1. Its central grade and the height bound force the exponential lower cutoff. The upper cutoff follows from the time available after the hit. The claimed thinning remains open.

The [series argument §4](noether/SERIES.md) supplies a written bound for the complementary part of the original slice that *has* reached the pair. The sum of those contributions divided by m is finite. The open estimate for the remaining part would follow from growth strictly smaller than logarithmic for its corresponding partial sums through M. A single avoiding orbit would force at least logarithmic growth.

## Written results needing independent review

* [One delayed start](pressure/LATE.md) forces a weighted deficit over dates N through $2N$ of order at least $1/x$ up to a rapidly decaying error. [Exponent bounds](pressure/EXPONENTS.md) relate a power rate to polynomial worst-case stopping times. Both arguments can also be restricted to starts eventually visiting 1.
* [A positive series](noether/SERIES.md) and [clock moments](pressure/CLOCK_MOMENTS.md) propose the same critical exponent as the decay of the deficit. For the all-positive population the series is $\sum_m m^{2a-1}R_m$. No convergence at any positive a has been proved. [Spikes](noether/SPIKES.md) explains why even bounded $R_m$ would have consequences for the worst terminating start.
* [Meeting a smaller integer](ramanujan/PRESSURE.md) restricts the moment problem to starts without such an early meeting. [Distance](ramanujan/DISTANCE.md) gives a moment condition for sublinear worst-case time. [Minima](ramanujan/Minima.lean) checks the finite chain compression and width bound.
* [Recovery from one support](iris/SOLENOID.md) asks how much ordinary parity information survives removal of all multiplicities. [Anchor](iris/Anchor.lean) checks the finite decoder under its row conditions. The asymptotic supply of those rows is a separate argument.
* The inverse problem includes [sharp density moments](pressure/SHARP.md), [critical collision asymptotics](pressure/CLOCK.md) and [uniform inverse counts](ramanujan/SUPPLIED.md). An abundance of finite inverse trajectories does not imply that a specified forward trajectory terminates.
* [Deformation of a cycle equation](jets/README.md) explores the arithmetic inspiration. Integrality at one parameter does not entail integrality of higher Taylor coefficients.

## Reproduction

From the repository root with Lean 4.36.0 and [this Mathlib checkout](https://github.com/leanprover-community/mathlib4/tree/fc4f59e577feb1a4956671bc04ac18aaaf8cd842) built, run

~~~sh
python -B research/ordinary-rigidity-20261212/replay.py --mathlib /absolute/path/to/mathlib4
python -X utf8 -B tools/validate.py --regressions
~~~

[Replay](replay.py) builds the local modules in a fresh directory with warnings treated as errors. The listed axiom checks allow only propext, Classical.choice and Quot.sound. They cover the named formal declarations. The repository regressions check checkout integrity and bounded fixtures. The [full index](README.md) records further results and their dependencies.
