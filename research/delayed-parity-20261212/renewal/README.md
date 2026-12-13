# Harmonic counts at one late date

**PROPOSED research. The conjecture remains open.** These investigations
extend the [short suffix argument](../harmonic/SHORT_SUFFIX.md)
at [PR 237, d9b487bf](https://github.com/GettysburgResearch/collatz/tree/d9b487bf25dd975afe0392a36cfac3581cc0cad1/research/delayed-parity-20261212/harmonic).
The map is the shortcut $T(2x)=x,\ T(2x+1)=3x+2$ and $q_n$ counts
odd departures on n steps. Use natural logarithms.

* **[Uniform lower tail](LOWER_TAIL.md)** takes
  $k=\lfloor n/2-n^{3/4}\rfloor$ and
  $X=2^{n-\lfloor n^{1/3}\rfloor}3^{-k}$. Choose x uniformly
  in $1,\ldots,\lfloor X\rfloor$. The ratio of
  $\Pr(q_n(x)\le k)$ to the corresponding fair binomial tail
  tends to the density reaching one. The tail has log probability
  $-(2+o(1))\sqrt n$. This uses [JETS](JETS.md) and applies
  also to any diverging number of adjacent grades ending at k.
* **[Fixed ratio three](FIXED.md)** gives a sufficient and necessary
  test using $X=(4/3)^{n/2-65}$, $2X/3<x\le2X$ and $q_n=n/2$.
  The score uses the next parity bit and two input cutoffs.
  The upper limit of the normalized reciprocal sum is bounded
  by the density reaching one less the combined density reaching
  extra cycles. Reaching one in this test would settle Collatz.
* [Net crossings](CROSSING.md) use just the next parity and
  one cutoff on the same ratio-three sample. At
  $X=(4/3)^{n/2}\exp(-s\sqrt n)$ for fixed $s>0$ we get a
  Gaussian factor at each periodic odd fraction. The exact upper
  constant is attained if and only if all positive starts reach one.
  At $X=H(4/3)^{n/2}$ for any fixed $H>0$,
  [level independence](LEVEL.md) gives the combined density
  of all eventual cycles. [Rising levels](RISING.md) extend this
  through $H=n^{.526}$ and show that a strict loss at
  $H=\exp(b\sqrt n)$ for any fixed $b>0$ detects an escape
  of positive upper exponential growth rate.
* [Earlier tests](EARLY.md) allow uniform or reciprocal sampling
  with $\log X=\nu n+\tfrac12(\log3)s\sqrt n$,
  $\nu=\tfrac12\log(4/3)$, through $s=c\log n$ for some
  $c>0$. The excess over $1/2$ in terminal parity has a
  relative law on the scale of the normal tail $\Phi(-s)$,
  including prescribed input classes. The proof uses
  [PROGRESSIONS](../local/PROGRESSIONS.md), with an additional
  PR 233 input permitting arbitrary fixed c.
* [One odd count](ONE_GRADE.md) proposes an exact local Gaussian
  law on $X<x\le4X/3$. Take any even $n\ge12\log X$. It would
  suffice to establish, along a sequence $X\to\infty$,
  $$
   \sum_{\substack{X<x\le4X/3\\q_n(x)=n/2}}\frac1x
         \ \ge\ (1-o(1))
                    \sqrt{\frac{(\log(4/3))^3}{\pi\log X}} .
  $$
  The count test uses no subsequent steps. Its proof goes through
  a joint limit at four. The upper bound with the displayed
  constant follows from the limit. The lower bound is open.
* [One fixed window](WINDOW.md) moves both sample endpoints
  by constants from the natural central scale
  $R=(4/3)^{n/2}$. In $(R(3/4)^{320},R(3/4)^{64}]$ keep
  $q_n=n/2$. Give the next parity bit score 11 if even and
  $-9$ if odd. Full convergence is equivalent to the limsup of
  the reciprocal score sum times $\sqrt{\pi n/2}/(256\log(4/3))$
  reaching one. The fixed offsets exclude even arbitrarily
  long finite delays without repetitions.
* [Small intervals](INTERVALS.md) bounds the concentration of
  the real coordinate at any first-arrival target y and fixed
  pair of clocks below a subcritical slope. The exponent can
  exceed 0.05 using Tao's Proposition 7.3 through [TAO](../harmonic/TAO.md).
  The alternative 0.06538 uses the additional inputs in
  [FLOOR](../slopes/FLOOR.md).
* [Interval moments](MOMENTS.md) gives a uniform bound on the
  sum of largest interval masses over **all** escape components,
  and on moments of the masses of disjoint intervals, including
  at a single pair of first-hit clocks. For each fixed positive
  limiting law the Rényi dimensions are one for
  $0\le p<1/(1-\eta)$, with $\eta$ from the preceding result.
  The sharp logarithmic entropy term also follows with the
  neighborhood estimate of PR 229.
* **[Relative local expansion](JETS.md)** uses a renewal equation
  and finite Taylor polynomials to get binomial asymptotics
  at all grades $|k-t/2|\le t^{1-\epsilon}$, for any fixed
  $\epsilon>0$, in strict inverse counts. The estimates hold
  uniformly over all targets and displacement intervals. The
  trit input here is [TAO (1)](../harmonic/TAO.md).
* [Single input classes](BURN.md) give the same relative
  estimate on prescribed progressions, and the lower-tail
  test can fix arbitrary initial bits of length
  $o(\sqrt n\log n)$ with the stated grade correction.
  [Interior windows](INTERIOR.md) allow prescribed parity
  letters in $o(\log n)$ windows of length $n^{2/3-\tau}$
  outside the last $n^{2/3-\tau/2}$ dates, at a strict
  central grade and any target prime to three. Each event
  has probability within a factor $1+o(1)$ of that on a
  uniform word of the same grade. These statements use
  [PROGRESSIONS](../local/PROGRESSIONS.md).
* [Gaussian tails](TAILS.md), [mergers](MERGERS.md) and
  [sharp moments](SHARP.md) give matching upper and lower bounds
  at each strict record target coprime to three. The limiting
  displacement measure $\Lambda_z$ has maximum interval mass
  comparable to $\delta\log(2/\delta)$, and the $L^p(\Lambda_z)$
  norm of the mass near the sampled point is comparable to
  $\delta\sqrt{L\min(p,L)}$, $L=\log(2/\delta)$, uniformly in p.
  The proof gives estimates for the probability of many merged
  grade levels up to a linear fraction of the binary length.
  The lower bounds use the extra inputs in SHARP and MERGERS.
* **[Two digit lists](TWO_LISTS.md)** give an absolutely
  convergent ternary Fourier series for the Bernoulli law of
  bias $0<p<1/5$, with continuous density bounded above and
  below on the units. At prescribed grade $k/n$ in this range
  the corresponding unrestricted counts have relative error
  $O(1/n)$ uniformly at every unit address. This uses the
  analytical inputs in [CLOCKS](../trits/CLOCKS.md).
  [Overlapping digit groups](FRACTIONAL.md) give rapid weighted
  Fourier $\ell^q$ bounds throughout $1\le q\le2$ at
  $0<p<2/(1+3^{2/q})$. This includes strong moments above
  two, source progressions and a logarithmic-order expansion
  with error $e^{-c\log^2 n}$, using [LINEAR](../trits/LINEAR.md).
* **[Sharp threshold near the fair bias](NEAR.md)** gives
  the exact strong $L^s$ threshold for the ternary density
  when $|p-1/2|$ is small. This includes critical moments
  above two on the lower-bias side, the endpoint power
  tail and its constant, and subcritical expansions and
  source progression bounds. The [grade barrier proof](BARRIER.md)
  uses the analytical inputs in [trits/BARRIER](../trits/BARRIER.md)
  and [LINEAR](../trits/LINEAR.md). The neighborhood size is
  not effective.
* **[Fourier list sizes](LISTS.md)** prove that retaining
  $1-\epsilon$ of the Fourier energy of terminal parity takes
  $2^{\Theta(\sqrt n)}$ frequencies at sufficiently small fixed
  error, uniformly even with arbitrary grade phases. We bound
  all moments of the conditional information of frequency
  lifts using [ENTROPY](../trace/ENTROPY.md) and
  [FUSION](../probe/FUSION.md). **[Every fixed fraction](OVERLAP.md)**
  gives the same sharp order for every fixed error strictly
  between zero and one. The proof adds the classical S-adic
  Subspace Theorem to separate the two translated spectra.
* **[Arbitrary input intervals](MULTISCALE.md)** give the sharp
  entropy upper bound $O(\sqrt L)$ on any $2^L$ consecutive
  positive starts for terminal parity with any grade phase and
  any number of steps. The same bound holds for arbitrary unit
  phases of the grade and terminal integer if
  $n\ge L/(1-\tfrac12\log_2 3)-C\sqrt L$ with C fixed.
  The proof uses [EXITS](../trace/EXITS.md) and nested
  couplings across trit depths.
  [Multiple observations](CHECKPOINTS.md) gives
  $O(\sqrt{rL})$ for joint phases of r prescribed odd counts and
  the terminal quantity, with boundedly many observation dates
  per $L^\eta$ consecutive dates for any fixed $\eta>0$.
  **[Full periods with observations](SPACED.md)** give the
  sharp order for every schedule of grades ending at $n=L-1$.
  For each fixed fraction, with probability tending to one
  for a joint array of independent signs, the log list size
  is of order $\sum_i\sqrt{m_i}$ where $m_i$ are the gaps.
  Equal spacing gives $\sqrt{rn}$ at r marks. This holds both
  with and without a terminal parity factor. §9 also gives
  matching bounds in probability for the normalized indicator
  of one randomly sampled grade profile.
* [Strict inverse pressure](PRESSURE.md) gives an exponential-scale
  count at a fixed odd proportion p up through $.50349$ at
  record slope $.565$, uniformly in every target prime to three.
  [Two entropy bounds](TWO_ENTROPIES.md) extend the range
  to $.50616$ at slope $.54$ and $.506$ at slope $.55$.
  The estimates give exponentially small errors for empirical pattern
  tests on macroscopic pieces of the path. Both bounds are
  conditional on research inputs from PR 230 detailed there.
* [Fourier decay](FOURIER.md) gives $O((\log T)^{-1/2})$ at
  high frequency T for smooth phases with nonzero derivative.
  It uses counted synchronization and the PR 225 comparison on
  arithmetic progressions to keep two cancellation factors.
* [Convolution](CONVOLUTION.md) gives a uniform density bound for
  sums of j independent correction variables. Already for two
  summands the density is in $L^p$ for $1\le p<1/(1-2\eta)$.
  These Fourier arguments use the additional inputs listed there.

[Finite controls](check_grade.py) use exact rational arithmetic
for the real edges in the first-visit formula, verify the two
translates including endpoints and check the word cuts. Run
from this directory with `python3 -B check_grade.py`.
[Tail checks](check_tail.py) compare the folded counts on two
intervals with direct simulation and check the binomial ratios.
Run with `python3 -B check_tail.py`.
[Cone checks](check_cone.py) compare the exact threshold balances
and grouped trit labels. Run with `python3 -B check_cone.py`.
[Renewal checks](check_jets.py) verify the primitive splits and
finite Taylor residual with rational weights.
Run with `python3 -B check_jets.py`.
[Window splits](check_interior.py) keep the marked letters and
displacement at the exact cuts and check individual input classes.
Run with `python3 -B check_interior.py`.
[Digit-list checks](check_lists.py) verify a clock inequality
on a compact interval and test conditional products, cyclic
digit groups and reversed lifts. Run with `python3 -B check_lists.py`.
[Blocked checks](check_near.py) test the root cut and signed
source comparison at all grades of small blocks. Run with
`python3 -B check_near.py`.
[List-size checks](check_lists_entropy.py) test the difference
projection numerically and the frequency codes with exact
weights. Run with `python3 -B check_lists_entropy.py`.
[Overlap checks](check_overlap.py) test conditional mixtures
and cross-term bounds numerically on small spectra. Run with
`python3 -B check_overlap.py`.
[Multiscale checks](check_multiscale.py) test grouped branch
orthogonality numerically and the changing-scale frequency
code exactly. Run with `python3 -B check_multiscale.py`.
[Observation checks](check_checkpoints.py) verify marked branch
sums and exact gap cuts. Run with `python3 -B check_checkpoints.py`.
[Regular-spacing checks](check_spaced.py) test Fourier
projections, translated energies and random sign arrays.
Run with `python3 -B check_spaced.py`.
[Pressure checks](check_pressure.py) enclose the numerical
tangents with rationals and test the record splits and stopped
multipliers. Run with `python3 -B check_pressure.py`.
[Window checks](check_window.py) verify the finite reciprocal
packing sum and cycle margins. Run with `python3 -B check_window.py`.
[Crossing checks](check_crossing.py) include the previous
strict record cut and the three subintervals of the fixed test.
Run with `python3 -B check_crossing.py`.
No computation here verifies an analytic limit.
