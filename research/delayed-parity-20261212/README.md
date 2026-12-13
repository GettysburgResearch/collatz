# Delayed parity and ordinary Collatz trajectories

**Research proposals, 12–13 December 2026. Collatz is open.**
Use the shortcut $T(2u)=u$, $T(2u+1)=3u+2$. Let $Q_n(x)$
count odd departures from x through the first n steps and
$R_n(x)=2Q_n(x)-n$. In arguments about successive odd states
we use $2^{a_i}x_{i+1}=3x_i+1$, with $x_i$ odd, and
$\gamma=\log_2 3$.

**[The polynomial twin-prime follow-up](TWINS.md)** covers the
odd-state and leading-digit tests, the proposed 0.08947
saving, the derivative example and the bounded-gap sieve.

A failure would either reach an extra cycle or escape to infinity.
The first section gives tests for both failures and a separate
test for escape. The next two sections give restrictions on what
a counterexample could look like. The last section separates the
recent arithmetic assumptions from the classical inputs.

## 1. The short route to the open question

**One uniform sample.** [UNWEIGHTED](local/UNWEIGHTED.md) gives
the simplest test here. Let $n$ be the largest integer with
$4^n\le3^n X^2$. For $x$ uniform on $1,\ldots,X$, set
$P(X)=\Pr(T^nx\text{ odd})$. The proposed dichotomy is
$$
 P(X)\to1/2 \text{ if every start reaches 1},\qquad
 \liminf P(X)>1/2\text{ if even one fails}.
$$
An upper bound $1/2+o(1)$ along any unbounded sequence of X
would suffice. The proof allows the odd dates of an escaping
path to correlate arbitrarily with an irrational rotation.
An [atomless correction measure](bit/CORRECTION.md) makes the
rearrangement inequality strict. The external analytic input is
[Tao's Proposition 7.3](harmonic/TAO.md). The upper bound
remains open.

**A single bit at a specified grade.**
[The sharp window test](bit/README.md) uses the sampling below. It
would suffice to prove that the conditional probability of an
odd input at step $n+1$ has lower limit at most $1/2$. Even
one counterexample would force a strict bias. The proof uses a
pairing of crossings and [a law for sharp cutoffs](bit/SHARP.md).
[The narrow test](bit/NARROW.md) lets us replace the log radius
$\sqrt n\log 2$ in the sufficient direction by **any** diverging
$B\le\sqrt n$, for example $\log\log n$. A positive bias only
at these smaller widths could also come from long finite delays.

**Two counts, with a short second block.** See
[the probability test (2)](harmonic/SHORT_SUFFIX.md).
Take even n, $Y=(4/3)^{n/2}$, and sample integers with weights
$1/x$ in $Y2^{-\sqrt n}<x\le Y2^{\sqrt n}$, conditioned on
$R_n(x)=0$ alone by §4. Take $l=\lceil\log\log n\rceil$.
It would suffice to show on **any unbounded subsequence** that
$$
             \Pr\{ R_{n+l}(x)>l^{2/3}\}\longrightarrow0.
$$
This uses the transport argument below. Every possible failure
would give a strictly positive lower limit. There is no test of
the intermediate dates. The part above $2Y$ alone detects escape.

**One central odd count.** For even n put $Y=(4/3)^{n/2}$ and
$l=\lceil n^{2/3}\rceil$. The proposed limit in
[Two parity blocks, (Z)](harmonic/BALLOT.md) is
$$
 \sum_{\substack{Y2^{-l}<x\le Y2^l\\ R_n(x)=0\\
            R_{n+h}(x)>0\ (1\le h\le n)}}\frac1x
       \longrightarrow \tfrac12\log(4/3)\,d_E .
$$
Here $d_E$ is the logarithmic density of starts missing 1.
The [inverse-family argument](harmonic/TAO.md) makes it positive
if even one such start exists. The part above $2Y$ detects
escape, and the rest detects extra cycles. The external analytic
input for this route is Tao's Proposition 7.3.

**One ordinary octave.** On $[2^m,2^{m+1})$ count starts with
$R_j>0$ at every date from 1 through $10m$ and $R_{10m}\ge m$.
[OCTAVE (1)](cones/OCTAVE.md) gives the proposed limit of their
fraction times $\sqrt m$, about $0.181735\,d_E$, using the stronger
ordinary-density inputs listed there.

**Escape alone.** [SQUARE (1)](harmonic/SQUARE.md) uses no orbit
labels in its finite test. For an n-bit word with k ones, start
at zero and apply $r\mapsto(3^b r+b)/2\bmod 3^k$ for each bit b.
Let $N_n(k,y)$ count words ending at the residue of y, and put
$A_n(k,y)=3^k N_n(k,y)/(2^n y)$, extended by zero outside the
grade range. Then
$$
 B_n=\sum_{k=0}^n\sum_{y=1}^{3^k}
            \big|A_n(k+1,y)-A_n(k,y)\big|^2
$$
has a proposed finite limit, positive exactly if some positive
integer escapes. [BRANCHES (2)](harmonic/BRANCHES.md) writes
the limit as an absolutely convergent energy balance.

**The missing estimate.** A subsequence tending to zero would
suffice for each of these normalized tests, for its stated
purpose. In the first two tests the starts
have only about $0.208n$ bits. Treating the parity decisions
after step n as independent fair bits under the conditioning
would assume the main missing estimate. On the ternary side
the obstacle is a large entry whose address moves with the date.

## Reading the new results

* **[First visit to one](trace/TARGET.md).** Sample x uniformly
  up to X and condition on reaching one. For each fixed modulus
  the first arrival time becomes uniform on the residues. This
  can fail for moduli as small as $(\log_2 X)^{1/4}$. Equation (5)
  gives the exact criterion for moving moduli for ordinary steps,
  shortcut steps and odd steps separately. Equation (1) treats
  the joint clocks and every finite quotient. The proof uses
  singularity of the correction law via Weaver's interval
  inclusion. The same criterion applies at the first perfect
  square on the shortcut trajectory. None of these conditional
  conclusions gives the density of inputs reaching one.
* [Moving floors](trace/CLOCK.md) gives a local law in sum norm
  for the first downward crossing, with a continuous density in
  two scaled coordinates. [QUOTIENT](trace/QUOTIENT.md) retains
  the arrival integer even when testing the clocks modulo a
  changing lattice. [Polynomial tests](trace/WEYL.md) extend
  PR 232's component cancellation theorem with a rate and a
  moving threshold.
* [Simultaneous meetings](trace/MEET.md) gives a second short
  test at the date in UNWEIGHTED. Take two independent starts
  from 1 through X. The limiting chance that they agree at that
  date is at most $1/8$, with equality precisely under positive
  Collatz. [Entropy of the final integer](trace/LATE.md)
  detects escape in a lower-order term. Neither unknown limit
  has been evaluated here.

## Further tests and distribution results

* [One random series](trace/README.md) reads the same series of
  dyadic rationals on the real line and modulo powers of three.
  At the single address 1, the scaled mass of a shrinking real
  interval determines the density reaching one. A second test
  uses a pole of a Mellin transform. [Mixed characters](trace/JOINT.md)
  decay uniformly as $O(1/k)$ at ternary conductor $3^k$ even with
  an arbitrary real frequency. [A signed sum](trace/SIGNED.md)
  gives a proposed matching lower bound and a one-sided test
  for convergence. Its required upper bound remains open.
  This uses the parity profiles of Wren and Weaver with the
  one-sided test from PR 229. [Tripling separation](trace/SEPARATION.md)
  and [the mean square](trace/PROFILE_ENERGY.md) propose an
  asymptotic of $\sqrt{N/\pi}$ for the sum of squared profile
  magnitudes on positive indices prime to six up to $2^N$.
  [The inverse theorem](trace/INVERSE.md) describes the large
  primitive profiles, and [terminal parity](trace/TERMINAL.md)
  locates all Fourier coefficients of order $1/\sqrt n$ in the
  finite parity sign. [Energy at moving thresholds](trace/MASS.md)
  controls the smaller coefficients, yielding [asymptotics](trace/MOMENTS.md)
  for every Fourier moment above two. The [Fourier entropy](trace/ENTROPY.md)
  has order $\sqrt n$. [On any translated interval](renewal/MULTISCALE.md)
  of $2^L$ starts the upper bound is $O_C(\sqrt L)$ for the
  terminal sign at every date, and for arbitrary phases on
  terminal state and grade at $n\ge L/(1-\gamma/2)-C\sqrt L$.
  [Repeated counts](renewal/SPACED.md) on the full period
  give order $\sum_i\sqrt{m_i}$ for gaps $m_i$ between
  observations, for the averaged law and typical random phases. Every fixed
  fraction of the [full-period mass](renewal/OVERLAP.md)
  needs at least $2^{c\sqrt n}$ frequencies.
  The [second moment at critical width](local/EDGE.md)
  of the interval-averaged sign has order $n^{-1/4}$. For
  [agreement at a random translation](trace/SHIFTS.md) the
  [varying width](trace/WIDTH.md) gives a Brownian limit.

* [Input recovery](trace/RECOVERY.md) gives the optimal
  probability of reading the leading bits of an interval
  address from the final grade and state. On $1,\ldots,2^L$,
  [hiding the grade](trace/STATE.md) costs a factor $2/3$
  when reading a positive multiple of $\sqrt L$ bits at the
  critical date. [Input-bit tensors](trace/INPUT_BITS.md)
  give an exact leading log rank for the output incidence
  matrix. The extension with divisible errors uses the
  OpenAI tensor preprint conditionally. [MULTISCALE](renewal/MULTISCALE.md)
  gives the ordinary rank upper bound $2^{O(\sqrt L)}$ at fixed
  accuracy even with the bits in separate registers.
* [One late grade](renewal/README.md) tests convergence by
  counting $q_n=n/2$ in an interval of ratio $4/3$ after a
  longer wait. This leaves a lower bound with a specified
  constant. [A lower tail](renewal/LOWER_TAIL.md) recovers
  the density reaching one from the ratio of a rare event to
  its fair-binomial probability. This uses the [relative
  grade expansion](renewal/JETS.md).
* [Tensor costs](tensor/README.md) give the rank exponent
  at each chronological cut of the short suffix test under
  failure. The extension to arbitrary finite
  [placements](tensor/PLACEMENT.md) uses the OpenAI arithmetic
  tensor theorem as a conditional input. The moment counting
  bound below is independent of those preprints.
  [PHASE](tensor/PHASE.md) gives worst-translation exponents
  through odd fraction .5033. [CONFINEMENT](tensor/CONFINEMENT.md)
  treats prescribed profiles, with the alternate dependency
  route in [INPUTS](tensor/INPUTS.md).
* [Ternary oscillations](trits/README.md) study the density
  on shrinking ternary balls at the critical second moment.
* [Local terminal laws](local/README.md) give one estimate
  controlling every bounded test of the final integer, including
  tests varying with n, with a smooth input window. They separate
  a short evolution of ordinary inputs from contributions of
  individual components.
* [The boundary correction](bit/CORRECTION.md) constructs a
  positive atomless measure of total mass $\nu d_C$ in each
  escaping component C, where $\nu=\tfrac12\log(4/3)$.
  It keeps track of the affine correction which can move inputs
  across a sharp cutoff.

## 2. What an ordinary counterexample must do

* On any escape the number $p(n)$ of distinct length-n departure
  parity strings satisfies $p(n)/n\to\infty$. This consequence
  is already in [Weaver, Paper 173](https://rstation.ai/problems/collatz/papers/173).
  [The finite height bound](escape/FULL_LIMIT.md) treats any path
  from at most $2^{Bn}$ with $p(n)\le Dn$. The bound is
  $2^{C(B,D)n}$ throughout. This uses a common list of words
  at many heights and the classical Subspace Theorem.
  See [the stronger height bound](escape/GREEDY.md) for
  an explicit asymptotic coefficient with ineffective onset,
  and [RETURNS](escape/RETURNS.md) for a horizon bound on
  simple paths.
* On every primitive shortcut cycle of period N each
  nonidentity rotation differs on at least
  $(8.72650-o(1))\log_\gamma N$ departures by
  [PAIR_BASIS](escape/PAIR_BASIS.md). The proof uses
  effective Subspace Theorem estimates with impractically
  large cutoffs. [ROTATIONS](escape/ROTATIONS.md) separately
  gives at least 64 mismatches for a nontrivial cycle under
  its cited external computational inputs.
* [Simultaneous digit bands](escape/README.md) proposes
  fair joint frequencies among shifted growing blocks in any
  fixed base on long paths of bounded spread. It uses a
  restriction estimate from PR 232.
* [LAYER](tensor/LAYER.md) uses [FLOOR (1)](slopes/FLOOR.md) to bound the number of starts
  $x\le X$ with $\min_{j\ge0}T^j x\ge m$ by $O(Xm^{-0.08947})$.
  Any simple path visits a translated interval of length L at
  most $O(L^{0.91053})$ times. See [GAPS](tensor/GAPS.md), its
  [integer certificate](tensor/SORTED.md) and the Subspace
  Theorem input. The [single delayed count](tensor/BALANCE.md)
  still gives 0.07570. [Four Fourier factors](tensor/FOURTH.md)
  give 0.06618 with two dates, and [two choices of cuts](slopes/FOLD.md)
  give 0.06538 without the moment calculation.
  This power saving allows a fixed exceptional minimum.
  [CEILING](tensor/CEILING.md) shows why even perfect collision
  counts in this two-norm argument cannot push its exponent
  past about .095319.
* [FULL_DIGITS](grid/FULL_DIGITS.md) applies to **any fixed
  nonrepeating positive odd orbit**, with no growth hypothesis.
  For each fixed $0<\delta<1$, the upper density of dates with
  any run of at least $\delta\log_2 x_i$ identical bits is at
  most $(1-\delta)(1-1/\gamma)$. The proof covers the full
  expansion, including both ends. [RATIONAL_BLOCKS](grid/RATIONAL_BLOCKS.md)
  gives a common positive fraction of dates with no short-period
  blocks of that relative length in either binary or ternary.
  [SUSTAINED](grid/SUSTAINED.md) relates the count to sustained
  increases of the logarithmic height.
* [ENDPOINTS](height/ENDPOINTS.md) tests a prefix with b odd
  departures from a start with $O(b)$ bits. Suppose it is a
  bounded number of powers of words whose total unpowered
  length is $o(b)$. Either some word returns to its own starting
  state after one copy, or the endpoint is at least $3^{b-o(b)}$.
  [CARRIES](height/CARRIES.md) allows unbounded binary shifts
  at the exceptional dates. Both asymptotic arguments use the
  classical Subspace Theorem. Irregular parity words remain open.

## 3. Where the cycle estimates now stand

For a primitive cycle write s for the minimum, p for the odd
period, $H=\log_2 s$, and M for the number of odd states at or
above $4s$. The following results have different scopes.

* [Two Fourier windows](period/README.md) give a specific
  decorrelation target for excluding long paths with few
  high visits. It would be enough to save on a single
  near-return lag in the range there.
* [Nonlinear equations](grid/SHORT_PERIODS.md) apply on **every**
  primitive cycle at every shift h. Fix $0<\tau<1$ and test dates
  with $x_ix_{i+h}\le s^{3-\tau}$. Any given nonzero polynomial in
  $x_i,x_{i+h}$ of bounded degree without a complex linear factor
  vanishes at most $O(p s^{-\xi})$ times for some $\xi>0$. The
  coefficients are unrestricted. The proof uses integer
  determinants along progressions on which the logarithms
  rotate slowly. It also applies to two paths staying above s
  for at least $s^\epsilon$ consecutive dates.
* [LINES](cycles/LINES.md) treats linear factors when both states
  lie in $[s,Cs]$ for fixed C. A frequently hit line needs small
  rational slope and intercept. Its progression estimate also
  bounds the fraction of states up to $s^{1+c}$ with a large part
  supported on **any one** [chosen set of primes](cycles/PRIME_POOLS.md),
  even a set chosen after seeing the path. Here $c>0$ depends
  on the threshold for the size of the part.
* [WEDGE](cycles/WEDGE.md) counts ordinary odd starts in $[s,4s)$
  having **any** partner y with $|y-qx|\le s^\kappa$ for a
  positive rational q of height at most $s^\kappa$ outside
  $\langle2,3\rangle$. Both tracks must stay above the floor
  s and pass the long-window occupancy test there. For every
  $\eta>0$ suitable parameters give an upper bound
  $s^{0.528/\gamma+\eta}$, with $0.528/\gamma<1/3$.
  The [finite transfer](cycles/RATIO_TRANSFER.md) and
  [arithmetic counting argument](cycles/FREQUENCIES.md)
  are the critical steps. No period assumption enters this count.
* [INTERSECTIONS](cycles/INTERSECTIONS.md) combines interpolation
  from PR 235 with this partner bound. [RECTANGLES](cycles/RECTANGLES.md)
  counts all pairs in two windows at once. Applying
  [the nonlinear incidence bound](grid/SHORT_PERIODS.md) to
  [THIN_CURVES](cycles/THIN_CURVES.md) removes the period
  restriction from the estimate. Uniformly in every nonzero
  shift h and fixed $\delta>0$,
  $$
   \#\{i:\gcd(x_i,x_{i+h})\ge s^\delta\}
            \ll_\delta M+s^{1/3-0.0001}+p/H.
  $$
  After a single deletion of $O(M+s^{1/3-0.0001})$ dates,
  $O_\delta(p/H)$ bounds the count **summed over an interval of
  H shifts**. This gcd result needs no Vojta or abc assumption.
* For $M=o(p)$ the proposed upper period exponent is below 0.38344 by
  [PROJECTED](period/PROJECTED.md), sharpening
  [GROUPED](cycles/GROUPED.md). A lower bound $p\ge s^{1/3-o(1)}$
  follows from the separate **unverified** numerical irrationality
  bound in [Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11).
  With this input the last gcd count is $o(p)$. The
  [valuation bounds](cycles/FREQUENCIES.md) exclude too few
  or too many divisions by eight. [CUBE_RISES](period/CUBE_RISES.md)
  narrows that frequency to $(.0105,.17119)$ and
  [OCCUPANCY](period/OCCUPANCY.md) restricts the normalized
  approximation error. **The interval of intermediate
  frequencies remains open**, as do cycles with many large states.

## 4. What the December 12 OpenAI work changes

We used the [pinned release](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/history.md#december-12-2026)
as a collection of external preprint statements. Their proofs
have not been independently verified here.

| Input | Proposed application | Limitation |
|---|---|---|
| Arithmetic tensor geometry and adelic comparison | [TENSOR_GRID](grid/TENSOR_GRID.md) separates the cost of representing high-output coincidences in the bounded and escaping cases. | The needed low-cost representation for every positive input is missing. The tested adelic inequality also holds for arbitrary labels. |
| Effective truncated Vojta inequality, Theorem A | [ONE_FREE](height/ONE_FREE.md) and [PERIODS](height/PERIODS.md) give a computable last possible exception for certain short descriptions. | There is no practical numerical cutoff here. |
| Short logarithmic tangent vectors | [TANGENT](cycles/TANGENT.md) derives an effective Subspace Theorem for rational points with algebraic forms. | The effective exceptional subspaces depend on this separate theorem. |
| Moving binary forms over number fields | [NORMS](cycles/NORMS.md) treats power sums at every shift under the cycle hypotheses. [PAIRS](cycles/PAIRS.md) handles differences averaged over pairs. | The power sum proof pays for common prime factors separately. |
| Theorem A on a fixed total space | [DIFFERENCES](cycles/DIFFERENCES.md) gives sharp limiting exponents for exceptionally small radicals of differences. | The elementary examples include an entire interval of exceptions at a chosen shift. |

The bounded-degree extension in [POLYNOMIALS](cycles/POLYNOMIALS.md)
allows polynomially large coefficients changing with each window.
For a fixed polynomial [ROOTS](cycles/ROOTS.md) gives a different
conclusion using only the rational moving-forms input. The global
bound on the weighted count of small radicals holds exactly when
no root is a periodic rational for the odd map. The obstruction
uses ordinary finite starts and no preprint.

For the gcd result above an earlier argument used the Vojta
preprint. The interpolation proof removes that dependence.
Ordinary rational abc suffices for the additional private-prime
claims in [CATALOG](cycles/CATALOG.md) via INTERSECTIONS §4.

## 5. Other entry points

| Question | Start here |
|---|---|
| Where are the large ternary values? | [Harmonic laws](harmonic/README.md), [tail and moments](harmonic/TAIL.md), [location of peaks](harmonic/POLES.md), [dimension](harmonic/SPECTRUM.md) |
| Can a trit calculation recover a prescribed positive input? | [Ordinary tests](cones/README.md), [two extra halvings](cones/DECODER.md) |
| What can be predicted at a delayed date? | [Shared inputs](probe/README.md), [reflection](probe/REFLECTION.md), [triple exceptions](probe/TRIPLES.md) |
| Which starts merge with equal odd counts? | [Ordinary mergers](gates/README.md), [consecutive starts](gates/CONSECUTIVE.md) |
| How far can an integer grid see? | [Displacements](grid/README.md), [critical time scale](grid/CROSSOVER.md), [large deviations](grid/DEVIATIONS.md) |
| What can be said about many shifts? | [Cycle guide](cycles/README.md), [typical shift tuples](cycles/ALMOST_ALL_SHIFTS.md) |
| Can a component be sampled at primes? | [Moving slopes and prime inputs](slopes/README.md) |
| Can exceptional scales be located? | [Sparse forcing](height/README.md), [polynomial precision](height/PRECISION.md) |

## 6. Reproduction and review

This is exploration from main at
ab7a62cbbb83860ea9436c5d3cf6cf7ce501066a. References to other
research branches are frozen at the linked versions. Each note
retains the proof status and dependencies of its inputs.

From this directory use Python 3.11+, a C++17 compiler supporting
128-bit integers and about 3 GiB of free RAM for
[the largest finite moment calculation](tensor/LAYER.md).
For the second command also use
Lean 4.36.0 with [Mathlib at the pinned revision](https://github.com/leanprover-community/mathlib4/tree/fc4f59e577feb1a4956671bc04ac18aaaf8cd842)
on the import path.

~~~sh
bash replay.sh
bash replay.sh --lean
~~~

The [replay script](replay.sh) runs the Python controls in both modes. The Lean files
cover [shared-input arithmetic](probe/README.md),
[block returns](height/Blocks.lean), [odd-clock congruences](cycles/Clocks.lean),
the [finite crossing bound](bit/Crossing.lean), and
[critical-width decoding](trace/Width.lean).
The other implications, all limits and the transfers from cited
results are written mathematics. A successful replay only tests
the specified finite steps.
