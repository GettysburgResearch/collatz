# Least ancestors of Collatz trajectories at the bit horizon

**22 December 2026 · PROPOSED research for review.** The conjecture
remains open. This packet studies a rare finite population of positive
integers. It also gives an independent finite result about the first
tied incoming scores.

Use $T(2v)=v$, $T(2v+1)=3v+2$. Let $A_n$ consist of $0<x<2^n$
satisfying
$$
 T^i x>x\quad(1\le i\le n),\qquad
 T^j m\ne T^n x\quad(0<m<x,\ j\ge0).
$$
The second clock is unlimited. A meeting earlier on the target path
would give a meeting at the endpoint by following the common tail.

## What changes when smaller competitors count?

Write $G_n$ for starts satisfying just the first condition.
At $n=29$ every one of the 6,385,637 strict growth survivors stays
above its launch for one more step. Yet **116,603 of the 1,782,420
least ancestors lose that status** at this step. Two implementations
agree on all five [census counts](CENSUS.md) through $n=31$.

![Two ways to leave the least-ancestor population at the next date](retention.svg)

* [Loss](LOSS.md) proposes a uniform positive loss at the next step
  among least ancestors, even on dates when the growth population
  alone loses an asymptotically negligible fraction.
* [Fractions](FRACTIONS.md) deduces that $|A_n|/|G_n|$ does not
  converge. Its subsequential limits lie in a nontrivial compact
  set of upper box dimension at most $1/2$. The key is cancellation
  of the leading jumps, which requires computing their constant
  exactly for both populations.

For a finite contribution independent of those proofs, start with
[the first equal-score collisions](TIES.md).

## Results to check

Write $p=\log_3 2$, $H=h_2(p)$ in bits, $x_n=\{pn\}$,
$\rho=(1-p)/p$ and $\kappa=1/\sqrt{2\pi p(1-p)}$.

**Count and jumps.** [PR 248, Profile][profile] proposes an
oscillating leading factor with a vanishing error for $A_n$, and
gives a proposed dense-jump formula in the simpler model without the incoming
test. With the unlimited clock we propose
$$
 \begin{aligned}
 |A_n|&=2^{Hn} n^{-3/2}\left(F_A(x_n)+O(n^{-1/2})\right),\\
 \frac{F_A(x_n-)-F_A(x_n)}{F_A(x_n)}
       &=\kappa n^{-3/2}+O(n^{-2}).
 \end{aligned}
$$
Here $F_A$ is right-continuous and bounded above and away from zero.
Every sufficiently large index gives a downward jump, so these
discontinuities are dense. All variation of $\rho^x F_A(x)$ on
$[0,1)$ is a countable sum of jumps. The second line is about
one-sided limits of the function. Differencing the finite counts
would not resolve jumps this small.

**Orbit shape.** For uniform $X\in A_n$, interpolate the points
$$
       \left(\frac in,\frac{\log_3(T^i X/X)}{\sqrt{np(1-p)}}\right)
           \quad (0\le i\le n).
$$
The proposed limit in law is a standard Brownian excursion. The final
odd count retains a phase-dependent distribution. [Excursion](EXCURSION.md)
also treats conditioning on a prescribed logarithmic number of leading
input bits and future parity bits. [Peaks](PEAKS.md) gives the
moderate-deviation prediction. For example the fraction with a peak
at least $X\,3^{\sqrt{np(1-p)\log n}}$ is $n^{-2+o(1)}$ with natural
log in this threshold.

**First ties.** [Ties](TIES.md) gives an exhaustive proof with replay.
Two different parity words with every nonempty prefix multiplier above one
first have the same multiplier and a common endpoint at length 34.
There are exactly five unordered pairs there. Two pairs attain the
best score through that deadline. This is why the integer ancestor
test needs the intercept even after comparing the multipliers.

## Reading routes

The two main arguments meet at the same terminal measure. For an
infinite parity past, its suffixes specify a ternary endpoint.
Let $M$ be the maximum score $q-pm$ of any eligible incoming word of
length $m$ and count $q$, with the empty word allowed. Under the
measure $\nu$ constructed below, write $\Phi(s)=\nu\{M<s\}$. Then
$$
       F_A(x)=c_\infty F(x),\qquad
       F(x)=\kappa\sum_{r\ge1}\rho^{r-x}\Phi(r-x).
$$
The initial factor $c_\infty>0$ comes from a different experiment
with an independent uniform ternary launch.

| Order | What to check |
|---|---|
| 1. [Walk](WALK.md) and [Matching](MATCH.md) | Construct $\nu$ for all ceilings, prove attainment of $M$, and sum over translations up to the first agreement of two affine maps. |
| 2. [Entry](ENTRY.md) and [Bridge](BRIDGE.md) | Prove positivity of $c_\infty$ and use the first failed tests at both ends to control the error. |
| 3a. [Count](COUNT.md) | Reduce all incoming times to two tests. For a short reading one can take the arithmetic inputs from PR 248 as hypotheses. |
| 3b. [Early](EARLY.md) and [Transfer](TRANSFER.md) | Supply the arithmetic actually needed at the native horizon locally, using Yu and Matveev. [Labels](LABELS.md) gives polynomially many cells. [Excursion](EXCURSION.md) passes the path law through the tests. |
| 4. [Marks](MARKS.md), [Root](ROOT.md), [Sizes](SIZES.md) | Count histories whose best incoming length is $n$. On a two-sided tape the lowest date and the eventual winning start each select one date. Changing between them gives the exact normalization. This route uses no integer mixing assumption. |
| 5. [Loss](LOSS.md) and [Fractions](FRACTIONS.md) | Use two consecutive even branches at a ternary endpoint to force a strict deficit. Compare the relative jumps and cover the limiting range. |

The formula agrees with [Profile §5][profile] because its finite
terminal factor is the mass under $\nu_s$ passing the terminal test
in Bridge §2, and its initial factor is Entry's $c_L$. The
limits follow from those notes. The stronger small **linear**
digit extension mentioned in Count still requires the separate
source-qualified input there.

### Dependencies and limits

The baseline is [ab7a62cbbb83860ea9436c5d3cf6cf7ce501066a][main].
The source family is [PR 248 at b352f7e78bb61331ebe6f831968a3d899f47403c][profile],
including its Profile, Survival, Phase, Ancestors, Critical and Sharp
arguments. We use their ideas with local proofs and identify imported
statements where used. No verification of that entire draft is claimed.
See also [PR 252 at d391e10ff369ff9de9fcc2c48b39e9e8284f5221][mixing]
for the earlier survival-mixing question. Classical inputs are cited
at use. No claim of priority, formal verification or practical
asymptotic threshold is intended.

**Open.** The infinite past supplies a ternary endpoint. The
population limit supplies no single positive integer surviving for
all time. A sparse set of least ancestors need not have a sparse
predecessor basin. These results leave fixed-floor survival and
universal descent unresolved.

## Finite replay

Run in this directory with standard-library Python 3.11+.

~~~sh
python -B check_jumps.py
python -B check_ties.py
python -B check_transfer.py
python -B check_cycles.py
~~~

* The first script checks positive ballot coefficients through length
  10, 4,218 compatible equal-length matches, and 1,679,616 grouped
  word/lift pairs at depth eight against reverse division.
* The second exhausts the first ties and replays the five orbit pairs.
* The third checks 16,384 phase cells, 24,576 switches, and the
  two-sided tests with a three-letter past and a five-letter future.
  It also computes the smaller-launch orbit union through $2^{20}-1$.
  At $n=20$ it finds 27,328 strict growth survivors and 7,656 least
  ancestors, agreeing with the [earlier table][table]. The oracle
  for that finite range stops upon reaching an already covered state,
  with a guard that fails the test rather than certifying an unknown.
* The fourth checks the cycle-to-path bijection and marked-cycle
  formula on 409,112 labeled permutations across all counts through
  length eight.

The two optional full C++17 runs, exact commands and resource requirements
are in [Census](CENSUS.md).

These checks test finite identities and examples. The asymptotic
arguments remain written proposals.

[profile]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/survive/PROFILE.md
[table]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/survive/README.md
[mixing]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/Collatz-Mixing-After-Survival.md
[main]: https://github.com/GettysburgResearch/collatz/tree/ab7a62cbbb83860ea9436c5d3cf6cf7ce501066a
