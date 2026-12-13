# Simultaneous first arrivals, cycle spread and escape

**PROPOSED research. Collatz remains open.** The proofs here are
written arguments. The scripts exercise selected finite identities,
and none of these claims has been formalized in Lean.

Use $T(x)=x/2$ for even $x$ and $T(x)=(3x+1)/2$ for odd $x$.
The odd clock uses $2^{a_i}x_{i+1}=3x_i+1$ on positive odd integers
with $a_i\ge1$. An escape tends to infinity. A simple segment has
distinct states. A primitive cycle is taken once around.

## Merging all starts in an interval

[BLOCK](mergers/BLOCK.md) gives another proof of the sharp order of the fraction of
classes where a whole block of D consecutive starts fails to merge
in t shortcut steps with equal odd counts,
$$
              \asymp\min(1,(\log D)/\sqrt{t+1}).
$$
[Jivatmanx](https://github.com/Jivatmanx/open-math-agents/blob/a76eaf13a310a8f18033623894d298d770d085d6/block-fusion/CollatzBlockFusion.typ)
already obtained the sharp upper bound for consecutive starts.
The argument here uses [Leen's bound for a pair](mergers/PAIR.md)
and the ordering method of
[248](https://rstation.ai/problems/collatz/papers/248).
The extra ingredient is a contraction over distinct affine
formulas. In particular an arbitrary prescription of H
low bits still allows simultaneous merger of **all**
$3^h x+c$ for $0\le h\le H, |c|\le2^H$ in $O(H^2)$ steps on
at least half the extensions. A merger does not decide the
common future.

[LINEAR](mergers/LINEAR.md) proves that **some** extension always
works in $O(H)$ steps. For $K H\le n\le H^2$ the fraction of
extensions that work is $\exp(-\Theta(H^2/n))$. The proof pauses
a biased choice of parity bits at the first equality of counts,
allowing time to merge the actual values. This gives
$\log D_{\max}(k)\asymp k$ for the largest length of a consecutive
block merging with exactly k odd steps, in the setting of
[287](https://rstation.ai/problems/collatz/papers/287).

[EXPONENTIAL](mergers/EXPONENTIAL.md) applies LINEAR to blocks of
consecutive exponents. At $X^{1-o(1)}$ indices $X\le k<2X$,
the powers $3^k,\ldots,3^{k+L}$ merge by $\lfloor\log_2 X\rfloor$
shortcuts for any $L=o(\log X)$. So do the Mersenne starts of
exponents $2k-1$ through $2k+2L$, after their initial rises
and three further shortcuts. There are two separate mergers.
A smaller-source estimate of [248](https://rstation.ai/problems/collatz/papers/248)
persists on the larger blocks.

[TARGET](mergers/TARGET.md) turns the linear deadline into
**simultaneous first arrivals**. At every sufficiently late
ordinary time h and for every target y prime to three,
a block of at least $2^{c h}$ consecutive positive integers
first reaches y from above at exactly h. One can prescribe
the common number m of odd departures in a fixed proportional
interval about $h/3$. The proof also controls multiples of
the center by powers of three. This application uses the
external inverse-route count in [48](https://rstation.ai/problems/collatz/papers/48).
In each sufficiently large $[X,2X)$ there are such intervals
of radius at least $(X/y)^\kappa$ when $X/y$ is sufficiently
large, for some absolute $\kappa>0$. There is no claim here
that the blocks cover a particular start.

[ADVERSARY](mergers/ADVERSARY.md) permits another player to
prescribe further bits after seeing all previous choices. A
linear deadline for agreement is still possible provided these
prescriptions are sufficiently far apart, by an absolute constant.
Spacing six can prevent agreement forever, even on just two starts.

[SHORT](mergers/SHORT.md) places first arrivals inside a
**given** interval. Put $M=\lfloor\sqrt{\log X}\rfloor$ and
$L=\log M$. For fixed y prime to three, every
$$
          [X,X+X\exp(-L^{1.005})]
$$
for sufficiently large X contains an interval of radius
$X^\kappa$ for some absolute $\kappa>0$ whose members first
reach y together. The ambient relative width is smaller than
any fixed inverse power of $\log X$ eventually. The first proof uses the
clock input below, the inputs to TARGET, [a rotation
estimate](mergers/ROTATION.md), [a classical mean-value
argument](mergers/MEAN.md), and a restart method of
[298](https://rstation.ai/problems/collatz/papers/298).
The conclusion leaves room for an individual exceptional start.

[DENSE](mergers/DENSE.md) gives **positive proportions** in
every $[X,X+X/(\log X)^A]$, for any fixed $A\ge1$ and fixed y
prime to three. For example, a positive fraction of centers in
each such interval have a whole block of radius
$\lfloor\exp(\sqrt{\log X})\rfloor$ all first reaching y from
above at the same ordinary time. The common time can differ
between centers. At the shorter scale in SHORT the lower
proportion can tend to zero.

[ELEMENTARY](mergers/ELEMENTARY.md) removes the external
curve-period theorem from both placement results for every
fixed admissible target. It uses the elementary estimate from
PR 241. The inverse-route input to TARGET is still required.

**Concrete witness.** [This 775-digit center](mergers/center.txt)
has $x\equiv27\pmod{32768}$. [Replay](mergers/check_arrival.py)
checks 1,048,592 different starts. Every member of
$[3^j x-32768,3^j x+32768]$, $0\le j\le 15$, first reaches
one at ordinary step $18364-j$, with $6109-j$ odd departures.
This finite example is independent of the asymptotic estimates.

## How often a counterexample must cause a disagreement

[DIAGONAL](mergers/DIAGONAL.md) concerns any nonconstant binary
label preserved by T, including eventual arrival at one if the
conjecture fails. Let $U_j$ be the fraction of integers in
$[2^j,2^{j+1})$ whose labels differ from those at $2x+1$.
Then $U_j\ll1/\sqrt j$, yet
$$
                       \sum_{j\ge1}U_j/\sqrt j=\infty.
$$
This uses the selected block estimates of paper 48. The proof compares
a label with its value after following the actual trajectory through
many different amounts of descent.

[WINDOW](mergers/WINDOW.md) uses this estimate to connect any
two given integers by a finite path. Ordinary edges may be traversed
in either direction. At most $O((\log\log Z)^{.95})$ extra steps
$q\to3q$ are needed for each sufficiently large Z, with
$(\log Z)^A\le q\le Z$ for each fixed $A>0$. Both sides of
each extra step must visit numbers at most $O((\log\log q)^{21})$.
[SPARSE_ARMS](mergers/SPARSE_ARMS.md) makes the sources one
decidable set of size $o((\log\log X)^{.95})$ through X and
allows congruences, including longer and longer initial rises.
These use the written estimates of papers 55 and 225.
**The extra steps still need a proof.** No result here propagates
convergence across even one unverified directed edge. The paths
do not bound the heights of the intermediate ordinary steps.

## Main advance on the cycle question

[The period bound](cycle/CLOCK.md) uses a specific
[theorem from OpenAI](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/Transcendence/CurvePeriods/ApproximationAndSubspace.lean#L60-L64)
as external input. Its field contains $\log_2 3$ and the theorem
gives irrationality exponent two. For a cycle with minimum $s$,
harmonic mean $X$ and total valuation $A$, this implies
$$
         p\ge p/\gcd(A,p)\ge X^{1/2-o(1)} .
$$
[BANDS](cycle/BANDS.md) goes in the opposite direction. The number of
odd starts whose next $4\lceil(\log_2 S+14)/(3\log_2 3)\rceil$ steps
stay almost entirely in $[S,81S/16]$ with both endpoints there is
at most $S^{.499}$ for sufficiently large $S$. It uses the classical
Subspace Theorem and [an integer certificate](cycle/check_transfer.py).

Together these imply that, for all sufficiently large cycles,
**more than one in 131072 odd states exceeds $81s/16$**.
The moving interval result applies at every $S\le X^{1.001}$,
counting both sides as exceptions. We cannot locate the finite
exceptions and have not rebuilt the external Lean proof.
The launch estimate alone also excludes an escape eventually
confined to $c n^2\le x_n\le 5c n^2$ for any fixed $c>0$.

[SIX](cycle/SIX.md) uses a six-word count to go farther in height.
For all sufficiently large cycles the fraction above $(4096/729)s$
is greater than $1/262144$. This ratio is about $5.619$.
It also rules out an escape eventually in $[c n^2,5.61 c n^2]$
for fixed $c>0$, independently of the external clock input.

The same external source restricts [fixed prime factors of both clocks](cycle/CLOCK_SMOOTH.md).
[PERIOD_COUNT](cycle/PERIOD_COUNT.md) bounds the number of distinct
periods in every moving interval of length $H$ by $H^{.487}$ for
large $H$, using [110](https://rstation.ai/problems/collatz/papers/110).
A single period could still support multiple cycles.

[MOVING](cycle/MOVING.md) uses the cited curve-period Subspace
Theorem to separate $3^p/2^A$ from **varying** rationals of
polynomial height by an inverse power of $p$, whenever
$|A\ln2-p\ln3|\le p^{-a}$ for fixed $a>0$.
[POLY](cycle/POLY.md) extends this to polynomial targets of bounded degree.
[NEAR](cycle/NEAR.md) gives a sharper approximation theorem when
the harmonic mean is $p^{2+o(1)}$. In this last regime
[RECIPROCALS](cycle/RECIPROCALS.md) shows that deleting any
bounded number of runs of valuation one starting at Mersenne
numbers leaves reciprocal sum $p^{-1+o(1)}$. It also gives a
version with fixed primes and other increasing words.

[TROUGHS](cycle/TROUGHS.md) removes the smoothness restriction
with a smaller lower bound. Put $\delta=A\ln 2-p\ln 3$. In
particular if $p=s^{1+o(1)}$ then
$$
             s-1/\delta\ge s^{1/\log_2 3-o(1)}.
$$
This uses two consecutive homogeneous degrees in the external
Subspace Theorem. The estimate applies with no bound on the
highest excursion. When $1/\delta=p^{1+o(1)}$, deleting any one
run of divisions by two leaves reciprocal mass at least
$p^{-2+1/\log_2 3-o(1)}$. A version for any fixed number of
increasing periodic stretches is given there too.

[DRIFT](mergers/DRIFT.md) applies the rotation argument to an
actual orbit. On any $N=\lfloor s^a\rfloor$ odd steps staying
above or at s, $0<a<1$, and for any fixed degree, there is
$\eta>0$ such that at most $N^{1-\eta}$ dates simultaneously
have $x_t\le s^{1+\eta}$ and $\sum_{i<t}s/x_i$ within $N^\eta$
of any one polynomial of that degree. This rules out uniformly
small errors in simple predictions of the cumulative correction.
It assumes no bound on the other states.

## Late states when the odd steps divide by 2 or 4

[BINARY](cycle/BINARY.md) bounds the union of these cycles up to any
sufficiently large height $H$ by $H^{.499}$ distinct odd states.
The same bound holds for endpoints with a sufficiently long past
and a small allowance for divisions by higher powers of two.
There is no upper bound on the starting or intervening heights.
On any such cycle of $p$ odd steps, all but $o(p)$ odd values
exceed $p^{2.003}$. On a simple infinite path with those valuations
all but $o(M)$ of its first $M$ values exceed $M^{2.003}$.

The visit bound alone implies that on these cycles the clock error
$A-p\log_2 3$ is $O(s^{-.501})$ by summing reciprocals dyadically.
With the external clock input, $s\le p^{1/.501+o(1)}$ while
the maximum exceeds $p^{2.003}$. Thus even relative to the minimum
the spread must grow at least as a positive power of the period.

[TWOS](cycle/TWOS.md) improves the binary estimate to $O(H^{.489})$
by reading the valuations backwards. All but $o(p)$ odd states then
exceed $p^{2.04}$. [RARE](cycle/RARE.md) handles sparse **dates**
of larger valuations with no bound on their individual sizes. On a
sufficiently large cycle with at most $2^{-20}p$ such dates, maximum
over minimum must exceed $X^{.001}$ with the external clock input.

Independently of that input, on any escape eventually satisfying
$c j^\alpha\le x_j\le C j^\alpha$ for positive fixed constants and
$0<\alpha<1/.499$, the odd steps dividing by eight or more have
positive lower density. Here $C/c$ can be arbitrarily large.

[MODERATE](cycle/MODERATE.md) uses just the upper bound
$x_j=O(j^\alpha)$ for $\alpha<2.01$. On every late dyadic interval
of p odd departures, the sum of $a_i-2$ over dates with
$3\le a_i\le\kappa\log_2 p$ exceeds $p/(5\cdot 10^9)$,
for every fixed $\kappa>0$. This is a weighted count.

[DENSITY](cycle/DENSITY.md) uses a finer exact computation
and a choice of how to group six pieces. Every sufficiently
long segment of p distinct odd departures satisfies
$$
 \max(\#\{x_i>p^{2.001}\},\#\{a_i\ge3\})>10^{-11}p .
$$
Thus the upper bound $x_i=O(i^2)$ alone forces a positive
lower density of dates with division by eight or more.
No external clock theorem enters this result.
[THREE](cycle/THREE.md) shows that on each late interval $[p,2p)$
of such an escape, at least three different valuation sizes
each occur at least $10^{-24}p$ times. The sizes can vary
between intervals. [EVEN](cycle/EVEN.md) shows that the
three can be chosen to include 1 and an even valuation. It tests
the forward shortcut words by a separate integer calculation.

[DRAWDOWN](cycle/DRAWDOWN.md) shows that long repeated valuation
blocks on a cycle require a large decline at high levels.
[SHARED](cycle/SHARED.md) gives a tradeoff independent of the
maximum height on every large primitive odd cycle. If the largest
valuation is $a_*$ and two distinct states have h matching
preceding valuations and f matching future shortcut parities,
$$
         a_*+h\log_2 3+f\le (\log_2 3-1)p+o(p).
$$
More generally one may replace the two matching terms by
the binary log of the part of their difference supported
on any fixed finite set of primes. The proof uses the
classical rational Subspace Theorem.

[DIVISORS](cycle/DIVISORS.md) applies without a height condition.
Any fixed number r of distinct odd labels on a primitive cycle
have common divisor at most $2^{(\log_2 3-1)p/r+o(p)}$.
It also bounds the total size of large prime-power factors
from a fixed list, accounting for the largest division.
On an escape, the part of the odd label at date i supported
on a fixed finite set of primes can exceed $2^{\epsilon i}$
on only $O_\epsilon(\log N)$ dates through N, for fixed
$\epsilon>0$ and fixed path and primes.

[GIANT](cycle/GIANT.md) concerns a return to a small endpoint.
For example, assume a final division of exponential size on
a cycle from its minimum. At the last crossings from below of
any fixed distinct exponential levels below that drop, the
odd labels satisfy no nonzero polynomial relation of bounded
degree and subexponential coefficient height. Coprime polynomial
values have only a subexponential common divisor. The hypotheses
involve the actual heights on the way back and allow arbitrary
valuation words.

## 1. How few even steps could an escape have?

[TRAJECTORIES](escape/TRAJECTORIES.md) gives, on every fixed escape,
$$
 \#\{0\le j<N:T^j(x)\text{ even}\}\gg(\log N)^2 .
$$
The same lower bound, with a constant depending on $\delta>0$, holds
for edit distance from **every** binary word of period $\le N^{1-\delta}$.
Blocks can also change their periodic template, keeping the same
length and weight per period. The argument uses nonzero ordinary
integers and the actual prefix from the initial state.

The key step is [GRID](escape/GRID.md). A list of too few exceptional
dates would leave regularly spaced long exact runs. Divisibility on
those runs turns samples into integers extremely close to a geometric
progression. Leading Hankel determinants vanish. The resulting
recurrence is forced to have a particular rational root. Dividing it
out gives a nonzero integer progression with impossible divisibility.
[POWERS](escape/POWERS.md) applies the same argument to
$\|\xi(3/2)^j\|$ uniformly over $1\le\xi\le2$ and gives a Fourier
bound for the Bernoulli convolution of ratio $2/3$.

[REAL_GRID](escape/REAL_GRID.md) permits a real spacing and restricts
the additive structure of **late** exceptional dates. See
[DOUBLING](escape/DOUBLING.md) for the simpler whole-prefix
restriction and [FREIMAN](escape/FREIMAN.md) for a stronger version
conditional on the cited result of Raghavan. [DISCREPANCY](escape/DISCREPANCY.md)
extends the range for well-distributed dates. [MASK](escape/MASK.md)
shows a limitation. A set with only $O(\log^2 N)$ dates can already
block this approach to finding large clean determinants.

[QUADRATIC](escape/QUADRATIC.md) uses a separate binary Padé
argument. Even-step dates cannot follow a quadratic law on a stretch
much longer than the preceding history. This excludes certain sequences
with $\asymp\sqrt N$ even steps, which would pass the count test.

[SHADOWS](escape/SHADOWS.md) bounds the combined lengths of
intervals compared with other trajectories or periodic words.
On any escape or a growing sequence of primitive cycles, take
all runs of odd divisions by two whose lengths are at least
a fixed positive multiple of the binary log of the entry.
Together they account for at most $1-1/\log_2 3+o(1)$ of
these divisions. There is no bound on the number of runs
or on the intermediate heights. The last section treats
logarithmic windows on paths of polynomial growth.

[MATCH](escape/MATCH.md) compares two paths. It gives the same
total length inequality for matches aligned by shortcut time and
matches aligned by odd time, allowing arbitrary discrepancies
in the other clock.

## 2. What must happen at a prescribed time difference?

[LOCAL_RISE](escape/LOCAL_RISE.md) is an elementary result about a
single simple odd trajectory. Write $\gamma=\log_2 3$, take $z\ge512$
integral with $x_0\le2^z$, and fix **any** positive $r$ with
$0<\{r\gamma\}\le1/(32z^2)$. If the path continues through odd date
$8z^3r+2z$, then at some $j=hr+t$, $0\le h<8z^3$, $0\le t\le2z$,
$$
                  x_{j+r}>2x_j,\qquad x_j<2^{3z}.
$$
The starting value need not be a future minimum. One can choose
$r\le2^{636}z^{104}$. The proof orders *all* the early parity
prefix counts along a chain of dates, then uses ordinary integer
size to prevent repetition. With a lag $r\le32z^2$ chosen in advance
one gets a factor $>2^{1-1/(32z^2)}$ rise within $256z^5+2z$ steps.
If $x_{8z^3r}\le2^z$ too, one gets either a more-than-twofold
rise or a more-than-twofold drop at that same lag.

[LAG](cycle/LAG.md) gives a related restriction for every length
$r$ below the primitive odd period $p$. Both extremes of the sums
of $r$ consecutive valuations must differ from their mean by at
least $(2\gamma/(\gamma-1)-o(1))/(\log_2 s)^2$ as the minimum $s$
grows. This also gives a bound of order $1/\log s$ at bounded spread.

[RETURNS](escape/RETURNS.md) uses only the initial height.
Take $N$ distinct consecutive odd states starting at $x_0\le N^{2.042}$.
For every integer $1\le v\le N^{.0021}$, more than $N^{.0021}$
lags give endpoint ratios within $N^{-.0021}$ in binary log
of a nonidentity power of four. Each pair bounds an arithmetic
progression of $v+1$ dates with all binary logs close modulo one.
This uses a classical unit equation estimate and a weak
two-logarithm bound. With CLOCK it applies to every sufficiently
large primitive cycle, regardless of the maximum.

## 3. What is uniform in the location of an interval?

[APPLICATIONS](visits/APPLICATIONS.md) gives an elementary effective
bound in **any** interval of $2^K$ consecutive positive integers,
for $K\ge10^{15}$. Write $h=H_2(\log_3 2)$ for binary entropy.
At time $44K$ the number of distinct pairs (image, odd count)
is at most $2^{(h-5\cdot10^{-13})K}$. In particular this bounds
the total visits by one escaping orbit and the distinct states of
one cycle in that interval. We also bound original starts failing
to halve by time $2K$ and finite trajectories staying above a fixed
barrier. The explicit threshold is enormous.

[OVERLAP](visits/OVERLAP.md) splits parity words at two dates and
counts pairs using an exact identity on the binary tree. Read
[AFFINE](visits/AFFINE.md) in place of the separation argument in
Section 3 for the elementary constants. Two possible coincidences
of middle words lead to an integer line. Simultaneous swaps in
the two parity tapes can then be distinguished by valuations at
two and three. For context, the asymptotically stronger
[110 Theorem 1](https://rstation.ai/problems/collatz/papers/110)
has an ineffective constant. [266](https://rstation.ai/problems/collatz/papers/266)
addresses exceptional scales. No claim of priority for an entropy
saving is intended.

[INDIVIDUAL](visits/INDIVIDUAL.md) gives a separate result on
individual digit positions of folded odd states on long segments.
It leaves a range near the units digit unresolved.

## 4. The six-branch construction

[SIX_BRANCH](charts/SIX_BRANCH.md) proves an explicit bound on
the ordinary starting integer of the repository's stationary
six-branch chart. Any start surviving 1,900,000 chart steps
exceeds $2^{176}$. The proof propagates small additive relations
and counts signed sums. The statement covers every choice of
letters in that construction. It is not a verification of general
Collatz convergence to this height.

## 5. Which proof strategies hit an obstruction?

[CLIQUE](orders/CLIQUE.md) and [AUTOMATIC](orders/AUTOMATIC.md)
concern finite-state comparisons of positional strings.
[WEIGHTS](orders/WEIGHTS.md) treats additive weighted automata.
[CONTINUOUS](dual/CONTINUOUS.md) and [SPIKES](dual/SPIKES.md)
constrain signed predecessor inequalities. These results concern
specific proof methods. They do not imply that a counterexample exists.

## Replays and remaining gap

From this directory use Python 3.11 or later with NumPy and a C++17 compiler with assertions enabled

    python -B mergers/check_adversary.py
    python -B mergers/check_block.py
    python -B mergers/check_arrival.py
    python -B charts/check_six_branch.py
    python -B escape/check_hankel.py
    python -B visits/check_affine.py
    python -B cycle/check_lag.py
    python -B cycle/check_transfer.py
    python -B cycle/check_binary.py
    python -B cycle/check_triples.py
    python -B cycle/check_three.py
    c++ -O3 -std=c++17 cycle/check_even.cpp -o /tmp/check_even && /tmp/check_even
    c++ -O3 -std=c++17 cycle/check_density.cpp -o /tmp/check_density && /tmp/check_density
    c++ -O3 -std=c++17 cycle/check_six.cpp -o /tmp/check_six && /tmp/check_six

The estimates still permit an escape with an irregular positive
density of even steps or a much sparser sequence such as a small
power of the observation length. The cyclic window inequalities
still allow irregular cycles. A uniform count below the entropy
exponent allows a single exceptional input at arbitrarily large
heights. None of these implications supplies descent for every start.
