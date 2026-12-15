# A single total at each positive endpoint

**Status.** Proposed sufficient criterion for ordinary Collatz. The reduction is kernel checked in [Crossing.lean](Crossing.lean). The uniform exclusion it requests is **open**. Everything here uses the shortcut map in [the starting note](../START.md). The tilted input law from that note can be replaced by any distribution with positive probability on each positive gap.

## Exact event

For a word of positive gaps $w=(a_1,\ldots,a_g)$ in reverse time, put $L_i=\sum_{j\le i}a_j$, $t=L_g$ and

$$
C(w)=\sum_{i=1}^g 3^{i-1}2^{t-L_i}.
$$

The trit condition at an integer $y$ is $2^t y\equiv C(w)\pmod{3^g}$. In the notation of the starting note this is $y=[Z_g]$ provided $0\le y<3^g$.

**Open input.** For every dyadic $g\ge64$ and odd $g/4<y<3^g$, exclude every such word satisfying

$$
\frac{g3^g}{2}<2^t y<g3^g.
\tag{1}
$$

It suffices to check $g\le t$ and $2^t<4\cdot3^g$. The first follows from the gap lengths, the second from (1) and the lower bound on $y$. For a fixed $g,y$ the interval (1) admits **at most one integer total** $t$. For fixed $g$, the real intervals in $y$ for consecutive totals have disjoint interiors. The test discards the entire contribution from every other total at that endpoint. There is no free parameter $k$ to optimize.

## Why it suffices

Take a least positive integer $m$ avoiding one. It is odd and $m>32$ by the finite base case in the Lean file. Its odd iterates $x_i$ all satisfy $x_i\ge m$. Write $b_i=v_2(3x_i+1)$ and $A_i=\sum_{j<i}b_j$. The normalized height

$$
V_i=\frac{2^{A_i}x_i}{3^i}
$$

starts at $m$ and satisfies

$$
V_{i+1}=V_i+\frac{2^{A_i}}{3^{i+1}}
       =V_i\left(1+\frac{1}{3x_i}\right).
$$

Let $h$ be the first power of two at least $2m$. Then $2\le h/m<4$ and $V_h\le m\exp(h/(3m))<h$. Indeed $\log r-r/3$ is concave and positive at $r=2,4$.

Choose the **first dyadic** $g$ with $V_g<g$. Then $m<g\le h<4m$, hence $g\ge64$. Minimality of the crossing and strict increase give

$$
g/2\le V_{g/2}<V_g<g.
$$

Taking $y=x_g$ and $t=A_g$ yields (1). Also $y\ge m>g/4$ and $y<g3^g/2^g<3^g$. Expanding the affine recurrence with $w=(b_{g-1},\ldots,b_0)$ gives $2^t y=3^g m+C(w)$, exactly the required trit congruence. This includes nontrivial cycles as well as escape.

In Lean, the estimate at $h$ uses natural numbers only. Put $n=h/32$, $r=16n$. The short block estimate

$$
(3m+1)^n(3m-n)\le(3m)^n 3m
$$

follows by induction. Since $m\le r\le 2m$, the minimum of $r(48m-r)^{32}$ is at an endpoint, as checked by one-sided power differences. The two strict numerical checks are $2\cdot47^{32}>48^{32}$ and $4\cdot46^{32}>48^{32}$. Combining the estimates gives $m(3m+1)^h<h(3m)^h$.

## What an exact search has to distinguish

Every admitted word yields a unique odd source $x$ in $[1,g)$. Starting at $y$, invert the gaps in order by $z\mapsto(2^a z-1)/3$. Reducing the congruence modulo three gives integrality. Positivity and oddness follow since $2^a z$ is positive even and congruent to one modulo three. Cancelling the first term in the congruence and dividing by three yields the same condition for the residual word. Iterating gives $2^t y=3^g x+C(w)$, so $1\le x<g$. Every intermediate value, including $y$, is odd. Hence the forward valuations are exact, and $x$ determines the full word uniquely. In particular the exclusion is an arithmetic assertion about actual small sources. Treating trit targets as independently uniform would lose the condition under investigation.

A sufficiently delayed finite trajectory could violate the open input. For instance, allowing $g=32$ would admit $x=27$, $y=3077$, $t=44$, although 27 reaches one. The cutoff is material.

## Replay and scope

From this directory, run

```sh
lean Crossing.lean
python -B replay.py
```

Tested with Lean 4.36.0 and its bundled Std. The file prints the axioms of `singleClockCriterion` and `Window.unique`. The former is conditional on the displayed open input and uses only `propext`, `Classical.choice`, and `Quot.sound`. The latter uses only `propext` and `Quot.sound`. Neither uses native compilation as an axiom. The positive inverse argument and the Python enumeration are separate from Lean. The replay covers $g=32$ with the relaxed cutoff and all seven powers of two from $64$ through $4096$, with no hits in those seven cases. It makes no claim above that range.

## A separate line on the inverse real boundary

The subsequent notes study the actual harmonic inverse law, with its imported estimates specified in each proof. They do not infer the law of forward bits at any fixed integer.

* [BLOCKLAW](BLOCKLAW.md) couples counts and terminal binary and trit addresses on many scales, uniformly at every positive unit root under the strict law.
* [DECODE](DECODE.md) treats finite-precision observations, all roots and growing clock offsets simultaneously. It credits the earlier qualitative joining theorem.
* [ENTROPY](ENTROPY.md) and [COVER](COVER.md) give $N-\frac12\log_2 N+O_s(1)$ for the order-$s$ entropy of the absolute real intercept on the strict law, uniformly in the target for $0\le s<\infty$. The proofs distinguish absolute from target-normalized observations and cite the preceding fixed-target results.
* [LOGARITHMIC](LOGARITHMIC.md) gives the uniform absolute cover even for a prefix slope bound $B(1+t)^{-P}$ with $P>19.983$. [CRITICAL](CRITICAL.md) rules this out for $P=1$ by explicit steering in any prescribed unit class, even with first hits, bounded runs and terminating targets.

* [STOP](STOP.md) couples the whole forward count path on an arbitrary translated interval through its own contraction passage. The final date and count are exact on the coupling event.
* [MAXWELL](MAXWELL.md) and [CONTENT](CONTENT.md) give the local amplitude distribution and exact entropy constants at every finite nonnegative order on every strict trit fibre. CONTENT also counts the neighborhoods of marks from exceptional strict words.
* [PROGRESSION](PROGRESSION.md) and [INTERSECTION](INTERSECTION.md) treat simultaneous affine observations with pairwise ratios outside $2^{\mathbb Z}3^{\mathbb Z}$. For any fixed list of $d$ such rational slopes the absolute strict neighborhoods at precision $2^{-M}$ overlap in length at most $O_\epsilon(M^{-d/2+\epsilon})$, uniformly over the targets and translations.

* [RATIONAL](RATIONAL.md) and [DYADIC](DYADIC.md) classify nonzero common mass when a rational affine change matches the trit targets as well. The first uses the denominator at an extra prime to bound equal-grade waits. The second gives an exact formula after a finite prefix test.

* [TRANSLATION](TRANSLATION.md) gives a sharp total variation window for simultaneous ternary and real shifts, and a construction of nonrational changes with common mass.

Additional exact finite replays from this directory use standard Python.

~~~sh
python -B check_observations.py
python -B steering.py
python -B check_strip.py
python -B check_matched.py
python -B check_translation.py
~~~

The first checks the last-minimum convention, signed Chinese remainder tests, calibration, a looser cut and octave accounting. The second constructs a first-hit word of length 43,070, checking 129 grid points in the shorter test interval $[1/8,5/32]$ and 1,852 weak minima there. It uses an arbitrary positive unit lift for the full word and checks the terminating lift separately on seven trits. The third tests the landing and first-passage calendars on 14,844 cuts, the fair last-exit identity and 6,000 simultaneous signed lifts. The fourth tests 32,041 prefix pairs, 7,609 adjusted states and 934 waits at a tie. The fifth checks 10,248 paired prefix tests including 246 matches via nonintegral companions. None of the replays verifies the asymptotic estimates or the imported results.

## Rational grids and ordinary boundaries

* [SURVIVORS](SURVIVORS.md) gives the exact limiting disagreement and the conditional sign of the covariance for two rational starts one unit apart, given failure to join by the end of their common binary tape. It yields a finite test equivalent to ordinary convergence and a negative control for a proposed covariance argument. Run `python -B check_survivors.py` for finite arithmetic checks.
* [MOVING](MOVING.md) gives an error relative to the ordinary density at an individual moving strict target, without any comparison of target height and denominator depth. On failing unions this gives a trit coefficient localized at the actual root heights, and the stationary mass is at most a constant times the ordinary density divided by the minimum. Run `python -B check_moving.py` for the exact boundary and clock identities.
* [BOUNDARIES](BOUNDARIES.md) shows that conditioned on neighboring unlike invariant colors in a large ordinary octave, the limiting address law is purely atomic on dyadics and dyadic multiples of thirds. In the limiting coloring of all dyadic subdivisions, one color has countable closure and only polynomially many sites. This distinction is about weak limits. Run `python -B check_boundaries.py` for the arithmetic checks.
* [GROWING](GROWING.md) upgrades the conditional boundary law to total variation on the entire family of affine probes of log size $o(\sqrt n)$, and gives ordinary brackets exponentially close to one fixed rational at the square-root scale.
* [PERIODS](PERIODS.md) proves that the actual brackets almost always leave those short periods. For each fixed A the conditional probability of both preperiod and period at most $A\sqrt n$ tends to zero. The proof includes long finite periodic strings. Section 6 excludes entire neighborhoods of all rational points of polynomial denominator simultaneously, and allows some superpolynomial denominator bounds. Run `python -B check_periods.py` for the signed corrections and ordinary affine lifts.
* [WAVELETS](WAVELETS.md) recovers centered invariant marks at typical odd integers in mean square from the nominal trit profile on **any one open arc**. This complements the earlier global Fourier inversion. Even a uniform little Zygmund estimate on a single subinterval would force universal convergence for the success test. Run `python -B check_wavelets.py` for the exact zero and signed probe identities.
* [ZYGMUND](ZYGMUND.md) regroups all the low dilations into one rational grid sum and proves the uniform second-difference bound $O(h)$ for the nominal profile.
* [ROUGH](ROUGH.md) proves a dichotomy. A nonconstant binary invariant mark forces the dyadic slopes of the profile to oscillate to both infinities almost everywhere. For ordinary success, even differentiability on a set of positive measure would therefore suffice for universal convergence. The fixed-width observations used here need only two ordinary labels to differ on a rare event.
* [ENERGY](ENERGY.md) identifies the full leading squared derivative energy through frequency $2^N$ on each fixed arc as $C(\ln2)^2 p(1-p)\sqrt N$ per unit length, conditionally on nonconstant binary marks. Almost every phase has positive and negative dyadic slope excursions of size at least $c_F N^{1/4}$ and upper growth exponent $1/4$. The constant is specified by a two-arm limit, without a numerical value.
* [BRIDGE](BRIDGE.md) and [FINITE](FINITE.md) turn this growth into a finite trit test using only the unweighted count of odd departures in the final third of a parity table. At $d=n^3$, the input block contains $2^{2d}$ numerators. Even an escaping component with no limiting odd frequency would force normalized positive and negative excursions of order at least $n^{1/4}$ along almost every sequence of dyadic cells. Run `python -B check_bridge.py` for 43,688 exact numerator, trit and count checks and 165 endpoint comparisons.
* [RESPONSE](RESPONSE.md) and [WINDOW](WINDOW.md) reduce this to linear lengths. On numerators between $2^{3n}$ and $2^{3n+1}$, test the conditional mean given the prefix above the last $2n$ bits of the first-trit contrast times the sign of the next binary place times the odd fraction at dates $2n$ through $2n+\lfloor cn\rfloor-1$ from denominator $3^n$. Its RMS is $o(n^{-3/4})$ for every fixed $0<c\le1/(1-\tfrac12\log_2 3)$. For each larger c, including $c=5$, that same cancellation is equivalent to universal convergence. Run `python -B check_response.py` for 65,528 exact block, trit and sign checks.
* [ENTRANCE](ENTRANCE.md) proves the small-gap asymptotic for arbitrary bounded terminal observations from the two surviving grades, including individual future bits. [TWO](TWO.md) replaces the $5n$-bit count by just the product of parity bits at dates $7n$ and $7n+1$ with the same trit and binary sign as WINDOW. The same RMS cancellation on a set of n of density one is equivalent to universal convergence. One can also use the sum of those two bits.
* [ANTIPHASE](ANTIPHASE.md) gives the angular and affine pair laws for the sign of the total shortcut time to 1. [ONE](ONE.md) uses just **one parity bit per ordinary start** at a common date L. Among adjacent starts on $[2^n,2^{n+1})$ whose (count, state) pairs still differ after n steps, the disagreement probability at L tending to $\sqrt{1-\tfrac12\log_2 3}/2$ uniformly for $5n\le L\le6n$ is equivalent to universal convergence. Even vanishing lower mean absolute error on proportional ranges of n and L would suffice. Run `python -B check_one.py` for the finite identities and numerical Gaussian factor checks.
* [UPPER](UPPER.md) gives one direction unconditionally under the research inputs. Average that one-bit disagreement over excess dates $n^{2/3}\le k\le n$ beyond $\lfloor n/\mu\rfloor$ with weights $1/k$ and then over $n\le N$ with arcsine weights. Its upper limit is at most $(\sqrt\mu/2)(1-(9p/35)^2)$ for ordinary failure density p. A matching lower bound of $\sqrt\mu/2$ would prove convergence.
* [CYCLIC](CYCLIC.md) bounds the missing energy in UPPER on both sides. Relative to the reference value, the limiting deficit lies between $(9p/35)^2$ and $p^2$. If every orbit is bounded, one obtains the exact curve at every date beyond the critical window without averaging. The same assertions apply to the local Haar energy of the primitive profile from [SYNTHESIS](../global/SYNTHESIS.md).
* [PRECRITICAL](PRECRITICAL.md) transfers exact counted fusion and joint fair terminal words for adjacent starts past the binary horizon up to every strictly precritical ratio. [MEETING](MEETING.md) proves a universal plateau for the probability of never meeting with equal odd counts. Among pairs with different (count, state) at $5n$, the limiting probability that their **states alone** disagree is $1-\sum_C p_C^2/d_C$ over cyclic components of density $p_C$ and shortcut period $d_C$. This is $1/2$ under convergence, and at least $1/2+p/6$ if the failure density is p. Run `python -B check_meeting.py` for the character and clock identities.
* [LAGS](LAGS.md) separates cycles and escapes on those same surviving adjacent pairs by asking if one endpoint can reach the other within $s\sqrt n$ additional steps. The limiting alignment probability is the sum of squared cyclic densities plus $1-\exp(-\mu^3s^2/(\log_2 3)^2)$ times the sum of squared escaping densities. Comparing two positive radii detects exactly the existence of an unbounded trajectory. Section 5 recovers the cyclic density squares at **each individual period** using fixed integer radii. Run `python -B check_lags.py` for the finite inversions and clock identities.
* [CROSSOVER](CROSSOVER.md) gives the full lag distribution in the critical window at dates $n/\mu+\lambda\sqrt n$. Its input includes atomlessness of ordinary first-arrival paths in a fixed inverse tree. Among counted survivors at $\lfloor n/\mu\rfloor$, the synchronous equality probability tends to $(1-1/\sqrt2)/2$ times the sum of squared cyclic densities divided by their respective periods.
* [MAJORITY](MAJORITY.md) uses just the count $Q_L$ for one ordinary start at $L=\lfloor n/\mu\rfloor$. A strict majority of even steps detects the total density of bounded trajectories. In a narrow band inside that majority, every extra cycle contributes at least a constant times its period after normalization, even for tiny basin density. Even at the one exact count $\lfloor L/2\rfloor-\lceil\log_2(n+1)\rceil$, boundedness of the probability times $\sqrt n$ is equivalent to finiteness of the number of cycles. Run `python -B check_majority.py` for the record, phase, and grade identities.
