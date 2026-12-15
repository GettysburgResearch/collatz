# From odd endpoint words to a finite scan

**Status.** Lean checks the implications and decoder below. The uniform residue exclusion remains open. The proof includes the small positive inputs and uses no external numerical verification.

## The arithmetic test

Use the notation of [the starting note](../START.md). For reversed gaps $w=(a_1,\ldots,a_g)$ with $a_i\ge1$, let $t=\sum a_i$ and

$$
C(w)=2^t Z_g=\sum_{i=1}^g3^{i-1}2^{t-\sum_{j\le i}a_j}.
$$

Take any power of two $g\ge512$ and $Y=3^k$ with $12Y>g$ and $50k\le19g$. Look for a positive odd $D<3^g$ with $Y\le D<3Y$ and $2^tD\equiv C(w)\pmod{3^g}$. The two open tests further restrict $t$.

| Test to exclude | Additional condition | Number of possible totals |
|---|---|---|
| `EmptyBins` | $Y2^t<g3^g<12Y2^t$ | At most four per $g,k$ |
| `EmptyTight` | $D2^t<g3^g<4D2^t$ | At most two per $g,D$ |

**Either exclusion implies ordinary Collatz.** In both cases $t<3g$. The second exclusion asks less, since each of its hits is also a hit in the first. See [the single-clock crossing](../trits/README.md) for a different restriction with just one possible total per $g,D$.

For any $s>0$ in the starting note, a coarse hit contributes $(g3^g/(Y2^t))^s>1$ on its own. Thus the proposed probability bound implies the first exclusion. This real-valued observation is outside Lean. The proofs in this directory use only arithmetic after clearing denominators. A long but finite excursion could in principle violate one of the exclusions.

The [shifted test](SHIFTS.md) uses a different family of integral lengths. It requires one omitted shift out of a whole interval at each scale.

## Kernel-checked reduction

1. [Witness.lean](Witness.lean) proves by kernel computation that every positive start through 200 hits one. A least failure $m$ is odd and every shortcut iterate is at least $m$. After $g$ odd steps the reversed exact gaps and endpoint satisfy
   $$
   2^tD=C(w)+3^g m,\qquad 2^tD\,m^g\le (3m+1)^g m,
   \qquad 2^g(D+1)\le3^g(m+1).
   $$
2. [Window.lean](Window.lean) chooses a dyadic $2m\le g<4m$ and establishes $50k<19g$ for $k=\lfloor\log_3 D\rfloor$. Its `price` theorem gives $m(3m+1)^g<g(3m)^g$ throughout the full integer interval $[2m,4m]$. It uses a cubic lower approximation to $(d/(d+1))^n$ at $d=3m,\ n=2m$. This proves the strict inequality at $2m$. Squaring proves it at $4m$, and one-step comparisons propagate it inward.
3. [Bins.lean](Bins.lean) combines these facts in `First.collision`. It yields the exact witness for both tests. The theorems `of_bins` and `of_tight` apply the respective open exclusions.

## Why the finite search only needs source runs

[Decode.lean](Decode.lean) proves that a positive odd address decodes to an odd source $x$. The proof peels the head gap by setting $E=(2^{a_1}D-1)/3$. It establishes integrality, positivity and oddness and recovers the tail congruence with endpoint $E$. Iteration gives

$$
2^tD=C(w)+3^g x.
$$

The exact equality makes $x$ unique. Because all the endpoints are odd, each forward gap is the exact valuation and $x,g$ determine $w,D$. The upper bound in the tight test gives $x<g$. In the coarse test it gives $x<3g$.

[Scan.lean](Scan.lean) proves `scan_iff`. For either mode, the open exclusion is **equivalent** to the return value being true on every eligible scale. Evaluating one scale takes at most $g$ or $3g$ source runs with $g$ odd steps per run. This is a finite reference algorithm without any uniform runtime claim for the unbounded problem. For example,

```lean
import Scan
open Collatz.Gaps
#eval scan true 512   -- tight
#eval scan false 512  -- coarse
```

Both evaluations returned true. These are smoke tests. Neither is imported into a proof.

## Digit ranks on growing trajectories

[Normal digits](NORMAL.md) develops a separate obstruction to ranks using empirical digit statistics, full congruence data and phases. A segment of dates containing only larger states with asymptotically normal digit statistics can be long enough to force a visit by any adaptive update of length at most $(\log_2 n)/3$. The argument is a written proof with some finite arithmetic lemmas checked in [Shadow.lean](Shadow.lean).

## Inverse branches and normal digits

[Loss on large drops](LOSS.md) gives trit-only prediction on arbitrary
finite paths. It bounds the total logarithmic loss for the observed
inverse labels by truncated downward variation and a fixed overhead.
For an $m$-step simple path without a drop by more than a fixed
factor the overhead and the entire bill are $O(\log m)$ bits,
even with unrestricted expansion.

[One trit predictor](PREDICT.md) constructs one table at each
precision, independent of the orbit or its law. Its input is only
the low trits of the current state. Its total logarithmic loss for
predicting the previous parity is bounded on **every** finite unit
path by local drawdowns and explicit errors.

[Inverse branches](INVERSE.md) supplies the finite list estimate,
partly checked in [Branch.lean](Branch.lean), a direct test using
both low bits and trits, and exact conditional local dimensions.
[Normal digits](TAPES.md) proves a separate almost sure theorem
for every positive-entropy ergodic tape, with no restriction on
odd fraction. The binary and ternary digits of the two states
are jointly normal and pass delayed prediction tests.
[Mixed bases](MIXED.md) proves joint normality on any stationary
profinite extension in every distinct list of bases divisible by
two or three. It also bounds the conditional Fourier spectrum at
all large levels. [Other primes](UNITS.md) proves full pointwise
information dimension at moduli prime to six, extending joint
normality to **all** distinct integer bases. The ordinary version
takes the segment limit before the depth limit.
These limit results give no conclusion at the full growing height of
a prescribed ordinary start.

[Equality cases](EQUALITY.md) separates the mean-gap and entropy
thresholds for recovering the past. At gap entropy $\log_2 3$
even a mixing four-gap source can have $1/3$ bit of residual
choice given the full address. [Equality.lean](Equality.lean)
checks the transition and counting tables.

[One inverse decoder](UNIVERSAL.md) gives a Borel decoder valid
for every ergodic law of entropy below $\log_2 3$ per gap.
It is an almost sure eventual limit of computable finite tables.
The associated finite tests apply even on ordinary paths with
only some qualifying dates. This uses the proposed sharp trit
entropy theorem of PR 231.

[Optimal loss curves](COST.md) shows that a derivative of binary
entropy prices low local odd counts in every path. It gives
the sharp limiting expected loss both with and without uniformity
over ergodic laws of fixed odd fraction. It also reaches the
critical Bernoulli bias in the common decoder theorem.

[Strict packing](PACKING.md) sharpens the single-orbit entropy
test for an ergodic limiting law of positive entropy $h$. Along
the sample sizes giving that limit, almost every date on a simple
trajectory must have state above $N^{1/h+\delta}$ for some
$\delta>0$ depending on the law. This uses the proposed additive
lifts of PR 232 and the Subspace Theorem.

[Independent pieces](RESAMPLING.md) gives an exponentially
small chance that parity words resampled at independent dates
fit any candidate flat segment. Its entropy gap holds also for
nonergodic limits on long flat trajectories. [Auxiliary
residues](AUXSCALES.md) puts near-full conditional entropy at
moduli prime to six on many scales of the actual binary height,
even given a longer parity word. The signed walk and congruences
are checked in [Auxiliary.lean](Auxiliary.lean).

[Separated dates](STENCILS.md) treats a fixed number of
heights jointly and rules out approximate integer polynomial
relations selected by local parities. [Predicting with a
clock](CLOCKS.md) gives a power saving on the advantage in
guessing a long parity word instead of the whole integer,
given a label evolving by a permutation. An application
allows the leading bits together with time modulo n.

[Transporting polynomial constraints](TRANSPORT.md) excludes
positive-frequency congruences at every modulus of positive
power size on a flat path. The test may use powers or polynomials
of the date and running counts, together with unbounded fixed
coefficients. On bounded bands this reaches every diverging
modulus, including powers of two and three.

[Lower tails](LOWER.md) gives all finite moments of the
negative log trit density simultaneously throughout compact
subintervals of the absolutely continuous range. The bound
allows arbitrary prescribed initial trits, with an explicit
cost for the number prescribed. For an individual input the
construction reaches a good finite cylinder.

[Stationary policies](POLICY.md) compares the optimal loss of
a finite inverse policy with one increment of the trit
density. It gives faster than polynomial convergence as the
window grows, including at the critical tilt for atoms.

[Bounded gaps](BOUNDED.md) gives the exact supplied pressure
for arbitrary scores on gap blocks under a fixed cap of six
or more. Every stationary law on the allowed alphabet with
entropy at least log three has generic inverse paths from
every unit using only those gaps.

[Cutting at minima](PIECES.md) gives the corresponding largest
pressure with a growth constraint on every prefix. This
computes the critical decay at every fixed gap cap for the
negative tree. [Exact capped clocks](CAPPED.md) prescribes
the total and terminal trit while retaining the hard cap
and local pattern bounds. Run `python -B check_capped.py`
for the eight-gap steering table.

[Markov clocks](MARKOV.md) extends the trit Fourier lift
estimate to finite Markov clocks and growing nonzero
initial phases. [Finite-memory gaps](MEMORY.md) gives
the exact absolute-continuity threshold and strong
integrability through the second moment for positive
bounded finite-memory sources. [Terminal tests](TERMINAL.md)
controls every terminal trit cell simultaneously through
a small fixed linear depth, in starting Haar norm.

[Supplied terminal trits](FAIRWINDOWS.md) removes that
exceptional set for strict fair central counts, including
a logarithmic gap cap. At other supercritical entropies
one gets the optimal exponential rate at exact totals and
arbitrary terminal unit cells through $o(n)$ trits.

[Critical tree statistics](TREE.md) gives the log moment
generating function near zero for every finite bit potential
on a level of the negative tree. The formula survives
simultaneous logarithmic gap caps and prescribed terminal
trits. It determines local deviation rates and the empirical
trit law on macroscopic subintervals.

## Replay

Use Lean 4.36.0 with its bundled Std, then run `bash replay.sh` from this directory. The script builds into a temporary directory and checks the declarations in [Audit.lean](Audit.lean). The printed dependencies consist only of standard `propext`, `Classical.choice` and `Quot.sound`, or subsets. The mathematical entry point for the scan is `Collatz.Gaps.of_scan`.
