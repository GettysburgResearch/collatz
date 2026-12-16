# One orbit, two directions of time

**Draft research. Collatz remains OPEN.** The proposed arguments below are grouped by the inference they would need for closure. A hypothesis about an escaping positive integer means one fixed trajectory. An estimate on a full residue system is a separate kind of statement. All documents use the shortcut map $T(x)=(3^{x\bmod 2}x+(x\bmod 2))/2$ unless odd departure dates are specified. See the [parent packet](../README.md) for the comparison papers and the initial joint tensor.

**[Read the review first](REVIEW.md)** for the final 27 commits of the original pass, four recovered drafts and the added arguments. The [experiment record](dual/SAMPLES.md) separates completed batches from the partial shift sample. The [exact launch minimum](dual/MIN_HEIGHT.md) gives a finite test without a chosen launch cutoff.

## What one label costs at every modulus

Assume the stated joint trit, pair, clock and density inputs. If
the indicator f of reaching 1 is nonconstant, use one tensor of
ordinary integers, with indices modulo X and representatives
chosen in $[0,X)$,
$$
             T(i,j,k)=f(X+[i+j+k]_X).
$$
The argument of [Entropy](dual/ENTROPY.md), sharpened by
[Mask phase](renewal/MASKPHASE.md) and [Exact](dual/EXACT.md),
gives two proposed lower bounds for
approximating T at a small fixed error. Put $R=\log_2 X$.
Real slice rank costs at least $c_f R^{3/2}$. For a fit by r
slices modulo any $m\ge2$, the cost $r\log m$ is at least
$c_f R$ with a positive label-dependent constant. The modular statement allows a separate fit and
separate error set at each modulus. It would take an **upper**
construction using invariance at the bottom of the orbit to
derive a contradiction. For error tending to zero, with the hypotheses
in [Superlinear](renewal/SUPERLINEAR.md), the cost divided by R
must itself diverge. [Separation](bridge/SEPARATION.md) quantifies
the error threshold for each fixed budget.

* [Dissociated](dual/DISSOCIATED.md) transports one frequency
  through a stopped walk. The new frequencies have distinct
  orders at three. A Riesz product detects a shared sparse error
  and bounds their combined amplitude. [Middle](dual/MIDDLE.md)
  uses two draws of the clock and [Cross](dual/CROSS.md) to
  control the total energy in each middle frequency band.
  [Exact packets](renewal/EXACTPACKETS.md) removes the power
  loss in the one-pair argument at all widths.
* [Label rank](dual/LABELRANK.md) supplies the real projection
  inequality and finite modular tests. [XOR](dual/XOR.md)
  explains why a product of signs helps even at density one
  half. The entropy argument bounds the energy seen by an
  arbitrary partition using one character from each band.
* [Tuples](renewal/TUPLES.md) gives a positive lower bound for
  **all** of a fixed number of prescribed displacements to meet
  before the lower cutoff. [Dyadic shift](renewal/DYADICSHIFT.md)
  detects extra common steps at large powers of two.
  [Offsets](dual/OFFSETS.md) gives the typical law, also along
  polynomial sequences. [Haar offset](renewal/HAAROFFSET.md)
  and [Sharp](renewal/SHARP.md) treat the distinct binary
  probability space.
* [Parity](bridge/PARITY.md) and [Finite arcsine](bridge/FINITE_ARC.md)
  locate a transition in the mass of long runs of equal digits
  in the finite parity spectrum. [Gauge](circle/GAUGE.md) studies
  a separate natural phase law under additional hypotheses.

## Which translations are exceptional?

Take the same starting point and add one prescribed integer D.
An initial agreement of m parities is automatic if $2^m$ divides D.
The following are proposed results. The laws for ordinary starts
use the external inputs in the linked proofs.

* [Multiplier](dual/MULTIPLIER.md) gives the **exact limiting
  law** for typical shifts of prescribed binary valuation m with
  a positive fraction of the bits free. With log displacement
  $bR$, $0<b<1$, $m/(bR)\to q$ and $\kappa=1-\tfrac12\log_2 3$,
  the probability of meeting above a growing cutoff tends to
  $(2/\pi)\arcsin\sqrt{(1-b)/(1-\kappa qb)}$.
  [Deterministic](renewal/DETERMINISTIC.md) uses a digit test
  for individual shifts and [Strip](dual/STRIP.md) bounds the
  count of exceptions to that test. [Far shift](renewal/FARSHIFT.md)
  controls the comparison far from equality of counts.
* [Levels](dual/LEVELS.md) determines exponents for the number
  of unusually early counted mergers and small count separations
  **in binary Haar law**. For any nonzero integer D the limit
  $K(D)$ of the expected absolute count difference equals the
  expected number of departures from a count tie. [Uniform](dual/UNIFORM.md)
  reads two words backward from the first counted merger.
  [Branching](orbit/BRANCHING.md) proves an even stronger
  lower bound by forward binomial conditioning. In particular
  $K(D)$ grows faster than every fixed power of $\log\log |D|$.
  [Holds](orbit/HOLDS.md) limits the time lost to any fixed
  number of intervals of shared parities.
* [Paired trials](dual/PAIRS.md) measures how two survival
  events depend on the same source. The table includes the
  conditional sampling argument and its raw integer counts.

## Entropy of inverse histories

[Rényi](audit/RENYI.md) proposes a formula at **every** order
$v\in[1,\infty]$ for arbitrary independent positive gaps of
common law p with an exponential moment. The entropy per trit
of the resulting Syracuse law tends to the smaller of
$\log_2 3$ and the order-v entropy of p in bits.
[Sharp excess](audit/SHARP_EXCESS.md) extracts the largest
number of inverse histories at a prescribed excess of halving
steps. [Tower](audit/TOWER.md) changes to least representatives,
[Modes](audit/MODES.md) computes the resulting temporal
cancellations and [Rectangle](audit/RECTANGLE.md) gives the
local Smith orders. Limiting rates over trit classes still
allow a moving positive endpoint to be exceptional.

The later [uniform endpoint count](audit/EVERY_ROW.md) matches the record upper exponent at every unit in its range. [First entrance](audit/FIRST_ENTRY.md) applies the construction to first arrivals from prescribed ordinary intervals. [Envelope](audit/ENVELOPE.md) handles moving endpoints and accounts for a high-gain suffix after the minimum. [Radii](audit/RADII.md) identifies the associated growth exponents on a hypothetical escaping component.

## Sharper integer and inverse restrictions

* [Prime layers](rigid/LAYERS.md) estimates the total exponent
  weight at a prime after its largest occurrence is removed.
  [Product bands](rigid/BANDS.md) gives a multiplicative moment
  inequality without an upper bound on the number of halvings.
  [Transpose](audit/TRANSPOSE.md) makes an integer polynomial
  by fixing even departures and counting odd ones.
* [Gauss](orbit/GAUSS.md) uses complete sums to bound temporal
  rank uniformly over unit endpoints. [Drift](orbit/DRIFT.md)
  and [Counts](orbit/COUNTS.md) study a different inverse rule
  with exponents at most six. They give unaveraged mixing in
  Haar mean and local counts on most residue classes. A specific
  positive integer can still be exceptional.

## How to read the new reductions

The two possible failures need different conclusions. For escape, [Mass](dual/MASS.md) reduces the issue to control of **one moving positive integer**. For cycles, [Third](circle/THIRD.md) and [Deadline](circle/DEADLINE.md) give necessary spectral and digit conditions. To treat both at once, [Boundary](renewal/BOUNDARY.md) asks how often adjacent launches can belong to different orbit components.

* **One integer counting table.** [Reciprocity](dual/RECIPROCITY.md) puts the forward and reverse histories in one periodic row. [Time](dual/TIME.md) proves nonvanishing of all new temporal frequencies, computes a square determinant at three, and charges a missing auxiliary prime such as 163 to that determinant. [Mixed](audit/MIXED.md) computes the denominator of every minor up to divisibility and all local Smith orders in a separate basis. [Orthogonal](audit/ORTHOGONAL.md) tracks which columns disappear at positive representatives.
* **What a frequency peak means.** [Source](bridge/SOURCE.md), [Charge](bridge/CHARGE.md) and [Trace](bridge/TRACE.md) give signed estimates assuming joint trit and clock mixing. In [Frequency](bridge/FREQUENCY.md) the harmonic signal is compared at two late depths. The [stopped example](dual/STOPPED.md) shows that a peak measured only up to first arrival at 5 is compatible with convergence. [Target](bridge/TARGET.md) separates the actual outgoing orbit.
* **Real angles on ordinary starts.** [Harmonic](dual/HARMONIC.md) gives a conditional interval lower bound even at selected relative widths of order one over the square root of log height. [Pair window](renewal/PAIRWINDOW.md) and [Pair rotation](renewal/PAIRROTATION.md) give a two-label comparison on the same line. [Refinement](dual/REFINE.md) extends the mean-square range to $\delta\ge2^{-N^\theta}$ for any $\theta<3/4$ in bit length N. [Two groups](dual/TWOGROUP.md) studies simultaneous failure to merge for two adjacent pairs with a growing ratio of grades. These results have explicit outside inputs.
* **Arithmetic restrictions on an individual escape.** [Minima](rigid/MINIMA.md) bounds the product of heights between large prime-power contacts. [Overlap](rigid/OVERLAP.md) treats common factors across selected dates on a symmetric tensor with stated exceptions. [Calendar](orbit/CALENDAR.md) restricts low-height affine comparisons on dyadic scales. [Pinch](audit/PINCH.md) describes complex zeros forced near an interval of real cost parameters.
* **Numerical limits.** [Blocks](dual/BLOCKS.md) records the sensitivity of concentration to truncation. The computations are finite diagnostics.

## What the joint clocks now predict

For starts of order X, put $R=\log_2(X/B)$ and $d=2-\log_2 3$.
Pick one ordinary integer x uniformly on $[X,2X)$. Compare x with
$\lfloor 3^M2^{-\nu}x\rfloor$, where the ratio stays between two
fixed positive constants and $|M|=O(\sqrt R)$. [Meeting](dual/MEETING.md)
proposes that the probability of a common state **before either
path first reaches B** is
$$
      \operatorname{erfc}(|2M-\nu|\sqrt{d/(8R)})+o(1)
        \qquad (R\to\infty,\ B\to\infty).
$$
Both times are free to differ. A moving absorbing set lets us test
actual intersections by random signs on the first landing points.
The argument treats the remaining time until the cutoff as the
available number of bits. It does not address one fixed integer.

* [Weighted](dual/WEIGHTED.md) retains the early binary observations
  when comparing two pairs. [High pass](dual/HIGHPASS.md) subtracts
  the smooth part of each test before taking absolute errors. This
  keeps the total error small through order $\sqrt R$ comparisons.
  [Cross](dual/CROSS.md) treats the complementary scale where
  close pairs can change partners.
* [Diffusion](dual/DIFFUSION.md) tracks the two centered clocks to
  first contact or a low intermediate rank. It gives a quantitative
  covariance for two arbitrary bounded real labels invariant above
  a small growing threshold. [Arcsine](renewal/ARCSINE.md) converts
  this to a local variance on windows of length $X^{1-a}$, with
  normalized limit $(2/\pi)\arcsin\sqrt a$. [Square-root rotation](renewal/SQRTROTATION.md)
  supplies the low-rank averaging estimate. The outside assumptions
  and the overlap with [paper 355](https://rstation.ai/problems/collatz/papers/355)
  on fixed Boolean labels are detailed in these notes.
* [Gradient](bridge/GRADIENT.md) studies the different limit seen
  by adjacent starts. It proposes a singular continuous measure
  supported on angles with arbitrarily good dyadic approximations.
  Both fixed stopping marks and genuine orbit labels enter this
  analysis. To resolve Collatz an argument must still use what
  happens after reaching a small integer.

## Individual arithmetic constraints

* [Mellin](orbit/MELLIN.md) gives a near-linear excess range of
  uniform counts and two sparse temporal modes.
  [Inherit](orbit/INHERIT.md) forces at least eight ninths of the
  temporal rank for every unit endpoint from depth four.
  [Energy](bridge/ENERGY.md) identifies three finite quadratic
  tests for the mass carried by escapes, with the stated inputs.
* [Record](audit/RECORD.md) improves the multiplicity bound on
  words reaching their largest deficit on the last date.
  [Classes](audit/CLASSES.md) bounds synchronized minima on a
  hypothetical escaping component. [Moments](rigid/MOMENTS.md)
  bounds the prime valuation rank at a record Q from below by a
  constant times $\log Q/\sqrt{\log\log Q}$, including for a
  cycle of maximum Q. [Walsh](circle/WALSH.md) strengthens the
  three-prime frequency condition for a cycle by an exact block
  argument.

## The shared arithmetic object

The most direct synthesis now uses the **tilted ternary density** $h_q(z)=3^q\sigma(z+3^q\mathbb Z_3)$. The gap probabilities of $\sigma$ are $3/4^a$ for $a=1,2,\ldots$. Read [prior work](dual/PRIOR.md) first. In particular, [Weaver 176](https://rstation.ai/problems/collatz/papers/176) already has the reciprocal-square escape criterion, and [Weaver 9](https://rstation.ai/problems/collatz/papers/9) has the tilted dimension and a related transition.

| Reading | What follows from the proposed arguments |
| --- | --- |
| Ordinary positive integers | [Mass](dual/MASS.md) integrates $h_q$ against the reciprocal squares of all positive odd integers. The result decreases to the total reciprocal-square mass of corrected heights of escaping odd launches. At each fixed integer the density tends to zero. A single escaping orbit forces a nonvanishing atom at a moving integer. |
| Binary and ternary | [Two places](dual/TWO_PLACES.md) shows the rational table gains two ternary orders per depth in its increments. It vanishes at two on positive orbit endpoints. [Dyadic](orbit/DYADIC.md), [Scale](orbit/SCALE.md) and [Tree](orbit/TREE.md) strengthen the order at two, with separate elementary and [local analytic](orbit/ADIC_GRAPH.md) estimates. |
| Real and auxiliary ranks | [Poles](dual/POLES.md) uses $h_q(2^{i+j+k})$. The cyclic matrix has full rational rank, a rank-one residue at each genuinely new denominator prime, and a precise rank jump at the next trit. At depth five a possible prime actually cancels. |
| Simultaneous observation | [Masks](dual/MASKS.md) gives exponential multiplicative-character cancellation with coupled constraints on real growth, angular phase, binary observations and auxiliary residues. The absolute error dominates the weight of a single fixed launch. |
| Frequency reduction | [Lowpass](circle/LOWPASS.md), [Sieve](dual/SIEVE.md) and [Depth](circle/DEPTH.md) remove negative periodic contamination in alternative ways. The missing estimate is signed cancellation on the positive representatives. |
| Moving endpoints | [Powers](dual/POWERS.md) identifies the reweighted bulk and simultaneous mergers. [Motion](bridge/MOTION.md) describes the moving atomic profile. [Trit](renewal/TRIT.md), [Front](bridge/FRONT.md), [Clock](bridge/CLOCK.md) and [Track](bridge/TRACK.md) separate the critical order-one results, with explicit outside inputs. |

The strongest missing implication on this route is uniform integrability in [Mass §3](dual/MASS.md). [Bands](circle/BANDS.md) treats growing observation moduli on the same simple orbit. A global comparison would also need to control the growth of the common denominator in [Poles §4](dual/POLES.md). Neither the local congruences nor a sharp typical law gives that implication.

## Can one ordinary integer lie in exceptional cylinders at every scale?

[Inverse](dual/INVERSE.md) assigns an endpoint $z$ the largest possible incoming multiplicative gain $D(z)$. On positive integers, $D(z)\le z$. For each escaping component its positive cluster value of $D(z)/z$ is the reciprocal of the smallest corrected height in the component. There are no other positive cluster values. In particular **excluding escape is equivalent to proving $D(z)=o(z)$**.

For a Haar-random ternary endpoint, [Law](dual/LAW.md) gives $\Pr(D>s)\sim c/s^2$ with $0<c\le1$. The conditional ternary distribution has dimension $\frac83\log_3 2-1$. [Tail](audit/TAIL.md) and [Cutoff](audit/CUTOFF.md) extend this to growing thresholds and joint observation of past trits and future parity bits in a finite integer sample. [Overlap](audit/OVERLAP.md), [Rematch](audit/REMATCH.md) and [Rates](audit/RATES.md) treat the branch errors. The proposed proof first controls all overlaps on a stopped family of words by combining the real correction, binary launch class and ternary endpoint class. A telescoping integral then identifies the limiting constant. The zeroth Fourier term at scale $s$ is small even when summed over $O(s)$ integer endpoints. A single positive integer in a very deep cylinder can still survive. [Inverse §5](dual/INVERSE.md) states the precise outstanding nonzero-frequency estimate.

[Edge](rigid/EDGE.md) reads the same ordinary trajectory from a signed Fourier test on an interval adjacent to zero. It also proves that the corrected real height is finite on every escape. [Tile](rigid/TILE.md) recovers the odd states by dividing an interval endpoint by its width in a volume-one fundamental domain in $\mathbb R\times\mathbb Z_2$. The central binary fiber must land on a **fixed** negative ordinary integer for a positive escape.

## How much rank is forced by the integer trajectory?

Form the cube $A(i,j,k)=T^{i+j+k}(X)$ of side $n$ with $N=3n-3$. Different primes may use unrelated fits and erase different cells. The statements have different regimes.

| Regime | Proposed consequence |
| --- | --- |
| Fixed escape, all prime-power layers | [Grid](audit/GRID.md) changes the erasure cost of the [profile comparison](../PROFILE.md) to cubic in the comparison width. The characteristic-zero slice-rank lower bound becomes $\gg\min(\sqrt n,\epsilon^{-1/3})$. |
| Fixed positive integer launch | [Fixed](audit/FIXED.md) identifies the least bounded rank allowing vanishing mean error and linear total log precision, along any unbounded subsequence admitting such fits. It equals the eventual primitive cycle's Fourier support size and is infinite on escape. Rank two is equivalent to reaching 1. |
| Varying $X$, $N/\log_2 X\to c>1$ finite | [Local](dual/LOCAL.md), [Seam](dual/SEAM.md) and [No floor](audit/NO_FLOOR.md) force rank $\gg\min(N^{1/4},\epsilon^{-1/16})$ at linear total log precision, even for descending paths. The final varying-launch argument uses the classical $p$-adic Subspace Theorem via [Compression](bridge/COMPRESSION.md). |
| Exact fits at primes dividing a single state | [Unshifted](bridge/UNSHIFTED.md) proposes a square-root log-precision bound at fixed rank on sufficiently long segments staying above launch, using a second determinant on the discrepancy dates. See its exact hypotheses. |

[Universal](bridge/UNIVERSAL.md) extends the square-root bound for fixed exact rank to arbitrary primes under its stated floor and length hypotheses.

The central direction still missing is **an upper bound** on the cost of describing an orbit when it avoids descent. [Fixed §2](audit/FIXED.md) gives a changing family of long finite non-descents where the desired existence of bounded-rank fits fails. This rules out an inference from short finite floors alone.

## Complementary ways to test an escape or a cycle

* [Root](orbit/ROOT.md) stores the odd clock in one polynomial and bounds the degree of the factor carrying the contact at three in the binary completion. [Forest](orbit/FOREST.md) and [Exceptions](orbit/EXCEPTIONS.md) treat a separate conditional approach.
* [Critical](renewal/CRITICAL.md), [Collision](renewal/COLLISION.md) and [Window](renewal/WINDOW.md) bound translated interval counts and finite labelled images. Window distinguishes its effective constants from previously reported larger asymptotic gains.
* [Translates](circle/TRANSLATES.md) strengthens the [pair constraint](../CYCLE.md) for squarefree periods with three prime factors and gives rational controls. [Spectrum](circle/SPECTRUM.md) obtains a polynomial rank constraint by exploiting the real rotation. [Joint](circle/JOINT.md) treats any fixed number of reduced prime powers together. [Matches](circle/MATCHES.md) and [Moving](circle/MOVING.md) use the Subspace Theorem to limit long matching runs on distinct trajectories.

No positive cycle of unknown period is excluded by the escape criterion. No formal proof or all-depth computation is claimed. Scripts with names beginning with check_ are finite tests of the accompanying statements.

## Other arguments by question

* **Which conclusions depend on the choice of rank?** [Arithmetic checks](audit/CHAIN.md) record the original comparison. [Two errors](../MODULAR.md), [periodic law](../PERIODIC.md), [ordinary products](../rank/ORDINARY.md), [shift columns](../rotation/FULL_COLUMNS.md) and [short descriptions](audit/INTERVALS.md) use different hypotheses.
* **Which primes and dates can be used together?** [Two flags](../powers/AXES.md), [private witnesses](../powers/PRIVATE.md), [square factors](orbit/VALUES.md), [moment curve](rigid/LATTICE.md), [moving modulus](rigid/MODULI.md) and [nearby comparisons](circle/COMPARISONS.md) treat partial tests.
* **Which time and displacement estimates survive conditioning?** See [cumulative gaps](orbit/CLOCKS.md), [rare offsets](dual/RARE.md), [excursions](renewal/LEVELS.md), [moving octaves](renewal/OCTAVES.md), [variable delays](renewal/SHORTCLOCK.md) and [a single dyadic character](rigid/BALANCE.md).
* **How much binary precision remains?** [Ramps](circle/RAMPS.md) bounds near-zero phases for the [parity-clock Fourier estimate](circle/DYADIC.md). [Smooth shells](circle/SHELLS.md) gives a separate conditional result.
