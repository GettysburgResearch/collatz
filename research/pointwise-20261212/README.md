# Pointwise Collatz research, December 12

**OPEN.** We study positive integers under the shortcut map $T(2n)=n$, $T(2n+1)=3n+2$. The objective is to show that every such orbit hits 1 or to verify a counterexample. A limit theorem for independent bits alone cannot determine a prescribed ordinary orbit.

[Read the short report](REPORT.md) for the fixed-input test, the evidence behind each main result and the two missing steps. The sections below give the full index.

## A numerical bound shared by disjoint paths

[The ternary potential](charge/TERNARY_CHARGE.md) gives a proposed joint upper bound on the total natural logarithmic correction over disjoint simple rays, cycles and at most one finite simple path. For a floor of $2^{71}$ the bound is **0.015126**. It applies to all extra cycles together with one ray per escaping component if one imports the cited finite verification. The [integer recurrence](charge/TernaryCharge.cpp) and [rational upper sums](charge/TernaryCharge.py) are reproducible outside Lean. [BinaryChargeCover.lean](charge/BinaryChargeCover.lean) checks the finite covering argument. Arbitrarily small positive cycle gaps remain possible.

[Using ancestor floors and a terminal delay](charge/DELAY_CHARGES.md) improves the joint bound at $2^{71}$ to **0.012724** under the verification hypothesis. Under the separate cited finite delay calculation, on *any* positive orbit the sum of reciprocals of distinct odd values greater than 1 is below **0.741** and the product of $1+1/(3x)$ over those values is below **1.275**. The numerical checks are outside Lean. [DelayCut.lean](charge/DelayCut.lean) checks the decomposition at the last part of a terminating trajectory.

## Timing errors at near-floor states

[The clock estimate](rotation/CLOCK.md) proposes a power bound on how often the accumulated logarithmic correction can track an affine function when the current state lies between S and $S^{1+\epsilon}$. It works on any sufficiently long high segment. The more general estimate compares all interval sums against arbitrary separate lists associated with starting points and lengths. Its key step uses 32 near-aligned observations to exploit sparse **low** residues. [Floor.lean](rotation/Floor.lean) checks the short continuation and counting argument. The simultaneous Fourier step and the asymptotic estimates are written. A bound in the other direction for actual fluctuations is missing.

[Additive cubes](rotation/CUBES.md) extend this bound to separate bracket polynomials at every starting date, with arbitrary real coefficients and a fixed bound on the number of operations. This allows nested floor functions and includes the fractional angle itself. [Cube.lean](rotation/Cube.lean) verifies the cancellation identity for a weighted Boolean monomial.

## Digit fluctuations in a long high orbit

[Cancellation down to almost unit precision](rotation/ROTATION.md) gives a proposed Fourier estimate on every segment of at least $S^\eta$ odd states above S, for fixed $\eta>0$. This localizes the near-return argument from [PR 230](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/altitude/CASCADE.md). [The digit theorem](rotation/DIGITS.md) gives a Brownian limit for the first $\lfloor\log_2 S\rfloor$ binary digits after the leading one of a uniformly chosen row. The hypotheses hold on a full lap of any family of distinct positive cycles with S their actual minima. The last bits controlling the next departure remain out of range.

[The no-floor version](rotation/SIMPLE.md) gives a proposed Brownian limit for every segment of N distinct odd states, on the leading $\lfloor(\log_2 N)/H_2(\log_3 2)\rfloor$ fractional bits after binary normalization. [Clipping.lean](rotation/Clipping.lean) checks the finite costs of rare visits below the reference height.

[Rotation.lean](rotation/Rotation.lean) checks the finite shift bound and the cost of iterating it. The Fourier and probability proofs are written. Replay with `lean Rotation.lean` using the same environment as [the marked minima theorem](marked/README.md).

## Recovery

Seven proposed proofs about the real random intercept survived in the local work from [PR 231](https://github.com/GettysburgResearch/collatz/pull/231) outside its checkout. They were absent from the [inspected head](https://github.com/GettysburgResearch/collatz/tree/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212). Only the relative links into that packet have been changed. These are unreviewed written arguments. No part of the full conjecture is being assumed from them.

Start with [the proposed dichotomy](recovered/REAL_TILT.md). The argument partitions the Bernoulli digits into equal-length blocks and conditions on the odd count of each block. It seeks a bound on a small moment of a sum over rounded Fourier paths. The following notes contain the steps to check.

1. [Entropy with known clocks](recovered/REAL_RELATIVE.md) and [rounded paths](recovered/REAL_CONTEXT.md).
2. [Jump gaps](recovered/REAL_COST.md), [prediction of jump dates](recovered/REAL_MARKS.md) and [infinite components](recovered/REAL_INFINITE.md).
3. [The proposed Fourier bound](recovered/REAL_PRESSURE.md). The dependence on the clock laws and the limiting infinite measures needs particular scrutiny.

## Starting points

The three latest source packets at the start of the investigation were [short bands and single-bit tests](https://github.com/GettysburgResearch/collatz/tree/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211), [the fixed target 4](https://github.com/GettysburgResearch/collatz/tree/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212) and [inverse entropy and digit changes](https://github.com/GettysburgResearch/collatz/tree/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212). This branch starts at main `ab7a62cbbb83860ea9436c5d3cf6cf7ce501066a`. The older proposals retain their individual review and evidence boundaries.

Two additional findings from the file comparison are preserved separately.

* [Counting marked minima](marked/README.md) recovers an effective translated-interval theorem from the work on PR 231. The three Lean files passed a fresh local replay.
* [A stationary obstruction](recovered/DOUBLING.md) and [forecast coding](recovered/FORECAST.md) are two further written drafts found alongside the work on [PR 230](https://github.com/GettysburgResearch/collatz/tree/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/noether). They address the distinction between controlling forecast intervals and proving finite mean return time. Both are proposals for review.

## Interpolation at several centers

[The packing bound](interpolation/CENTER_PACKING.md) studies one attempt to force longer odd periods by sharpening an irrationality exponent. It finds a restriction on full jet interpolation at centers built from powers of two and three. The limitation depends on explicit assumptions about the columns, the weights and the analytic comparison. [CenterPacking.lean](interpolation/CenterPacking.lean) checks the finite packing and moment identities.

## A two-sided test on shrinking intervals

[The proposed grid law](grid/DYNAMICS_GRID.md) separates the density of starts reaching 1 from a weighted mass of individual failures, using the real and ternary values of a common random series. It depends on the results pinned in §5. The proposed criterion needs a pointwise bound that remains open. [DynamicsGrid.lean](grid/DynamicsGrid.lean) checks the finite arrival identities and inequalities.

## Checking the Lean portion

With Lean 4.36.0 and the Mathlib environment specified in [the marked-interval replay](marked/README.md), run `python -B replay.py` from this directory. It compiles the Lean sources in temporary directories and examines the printed axiom lists. It requires no generated files in the checkout. The printed lists cover selected theorems. The script does not verify the asymptotic proofs or the recovered Markdown drafts.

## Tracking corrections on entire components

[Composition on odd integers](grid/DYNAMICS_OPERATORS.md) proposes a limit theorem for a finite rational array. At exponent two the normalized sum would diverge in the presence of an extra cycle. In the absence of extra cycles it would converge to the sum of squared relative corrections over escaping components. The proof uses the same trace inputs as the grid law. An upper estimate tending to zero would settle the problem and remains open.

[The operator replay](grid/DynamicsOperators.lean) checks the finite telescoping identity and the quadratic estimate on the tail of the paths. The limit arguments remain written mathematics.

## Three paths on one rotation schedule

[The distance theorem](distances/SECTIONS.md) rules out three distinct folded paths staying within any fixed diameter for a sufficiently long common rotation schedule. It works by showing that any linear identity among the bounded rounded distances has coefficient sum zero. [Seam.lean](distances/Seam.lean) verifies the obstruction for profiles on the circle and the rounding step. The proof leaves open distances growing with the length.

[Separation at the end of a fourfold run](distances/CUT.md) does not assume matching schedules. For sufficiently large S, after 5000 odd steps in the interval from S to 4S, each interval of length $2^{24}$ contains at most two distinct folded terminal labels. With a stated irrationality exponent input we get at most one after $S^{0.10722}$ steps, or $S^{0.064327}$ with further inputs. The numerical check goes through all $2^{32}$ starting distances on one rotation block. [Triangle.lean](distances/Triangle.lean) checks the local exclusions.

## Ordinary samples of the ternary density

[Sampling](grid/DYNAMICS_SAMPLING.md) proposes convergence in distribution and for small positive moments of the trace on ordinary odd integers. The elementary counting part controls the proportion of labels receiving a large contribution from long inverse words of a given kind. [DynamicsSampling.lean](grid/DynamicsSampling.lean) verifies the score inequalities. Exceptional labels could still determine the first moment.

## Binary truncations and boundaries

[Zero entropy](boundary/BOUNDARY_ENTROPY.md) gives a proposed subexponential bound on the number of words passing a finite collision test. Every persistent boundary between two invariant colors passes. The proof uses the positive-entropy normality argument of PR 230, Host's theorem, and the cited counted-fusion estimate. [BoundaryCollision.lean](boundary/BoundaryCollision.lean) checks the finite affine rule and necessity of the test.

[Finite labels](boundary/FINITE_LABELS.md) classifies the expansions whose lower dyadic truncations use finitely many balanced classes. The proposed answer is exactly the expansions ending in zeros or eventually alternating. [PrefixRigidity.lean](boundary/PrefixRigidity.lean) and [PrefixWindow.lean](boundary/PrefixWindow.lean) verify the explicit parity-count cutoff and the implication from bounded counts to the two eventual patterns. Finitely many component colors need not give finitely many balanced classes.

## Additive relations and Fourier estimates

[Fourier restriction](rotation/RESTRICTION.md) proposes quantitative concentration bounds for sums of independently sampled points. For a trajectory of polynomial length above S, moment order $O(\log(2/\epsilon))$ suffices for exponent $1-\epsilon$, without any upper height bound. A separate version works for every simple path. [Sieve.lean](rotation/Sieve.lean) checks the finite separated-frequency inequality.

[Erasure projections](sums/ERASURE_PROJECTIONS.md) proposes that even a disconnected observation of sufficiently many parity dates recovers the segment up to subexponential side information, on segments of comparable heights. The argument uses the Subspace Theorem. [Iterated sums](sums/SATURATION.md) gives an alternative proof of a result already in PR 230 §6 and applies it to these projections. The existence of sufficiently long progressions at the required precision is unresolved.

[Two sparse windows](interpolation/SPARSE_WINDOW.md) gives a proposed fixed fractional rank loss among products of digit indicators under stated sparsity hypotheses. [SparseWindowDet.lean](interpolation/SparseWindowDet.lean) checks the determinant estimate and constants.

## Periods and repeated bits

[Coverage by periodic intervals](periods/PERIODS.md) bounds the total time spent in long stretches following short periods. For any fixed start on a simple path, outside a bounded number of dyadic scales the fraction is at most $1-1/\log_2 3+o(1)$ in the iterated limit specified there. The periods can vary, and the sharper charge in §5 depends on what happens in the gaps. The method gives $\gg (\log T)\log\log T$ separated intervals with mismatches for every shift through $T^{1/3}$. The quantitative Subspace Theorem is external. [PeriodScales.lean](periods/PeriodScales.lean) bounds the number of scales per exceptional equation.

For comparison, [Weaver, Paper 173](https://rstation.ai/problems/collatz/papers/173) establishes superlinear factor complexity for an aperiodic ordinary trajectory. See also the [finite prefix theorem in PR 229](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/complexity/PREFIX.md) and [the sharper bound under growth hypotheses in PR 231](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/path/NOVELTY.md). These are prior arguments.

## Further results

* [First upward passages](grid/DYNAMICS_EXITS.md) propose a decomposition of the odd-label measure in total variation. One moving point mass remains per escaping component, regardless of its growth rate. [DynamicsExits.lean](grid/DynamicsExits.lean) checks finite estimates. Excluding the point masses is open.
* [Scattered digits](rotation/SCATTERED_DIGITS.md) strengthens the digit theorem to a linear number of adaptive queries in the interior, with exponentially small relative error. It also gives both tails throughout the moderate-deviation range.
* [A cubic threshold](boundary/CUBIC.md) reduces the exponential bound for the prefix classification above to $(R+4)R(R+1)$. [PolynomialCut.lean](boundary/PolynomialCut.lean) gives the Lean proof.
* [The intrinsic rank bound](interpolation/INTRINSIC_WINDOW.md) measures the loss against the product of the two actual ranks. [IntrinsicWindow.lean](interpolation/IntrinsicWindow.lean) checks the scalar estimates.

## Sparse integer descriptions along the path

[Removing one summand at a time](sparsity/SPARSE_STATES.md) gives a proposed dichotomy for states expressible as short signed sums of products of powers of fixed primes, including 2 and 3. A small common list of additional coefficients is allowed. Except for a power saving in the number of dates, such states lie on long intervals of periodic parity with a short period. When the odd counts are close to the growth-neutral rate on every interval, only the exceptional dates remain. This has no upper bound on the initial number of digits. [SparseStates.lean](sparsity/SparseStates.lean) proves the simultaneous passage to a signed path with fewer summands from the matched groups. The two S-unit estimates and the covering proof are external to Lean.

[Addition in residue groups](sums/ERASURE_SMOOTHING.md) bounds point probabilities when combining independent launches observed at disconnected dates. [ErasureSmoothing.lean](sums/ErasureSmoothing.lean) gives the finite counting lemmas.

[The tilted ternary potential](grid/DYNAMICS_RIESZ.md) isolates escape in the tail of a single nonnegative random variable. Vanishing of the weak first-moment tail remains open. [DynamicsRiesz.lean](grid/DynamicsRiesz.lean) checks the finite pole separation, clipping and crossing arguments.

[Fast stabilization of rounded distances](distances/FAST_SECTIONS.md) replaces the earlier implicit time by a polynomial bound under a finite-type estimate. For two actual folded paths, the values of the resulting bounded profiles at a fixed phase occupy at most $O(H^{0.906})$ positions in any interval of H integers. [FastSections.lean](distances/FastSections.lean) checks the local comparisons, bounded chain and tag conditions.

[Arbitrary multiplicative templates](sparsity/GROUPS.md) removes the size limitation on the coefficients. On a simple segment of bounded height ratio, few states can be written as sums from a small list of geometric progressions, even with the ratios and templates chosen after seeing the whole path. The proof gives explicit dependence on the number of summands and multiplicative rank. It uses Evertse, Schlickewei and Schmidt, Theorem 2.1. [ForcedWords.lean](sparsity/ForcedWords.lean) checks the rational loop and coordinate elimination used to iterate the argument.

## Products and shared copies

[Separation of normalized products](products/PRODUCTS.md) gives an explicit lower bound on integer linear forms in the logarithms of normalized trajectory values. The proof from the shortcut recurrence to the inequality is checked in [OrbitProducts.lean](products/OrbitProducts.lean) and [LogMoments.lean](products/LogMoments.lean). A written counting argument then gives near-full multiplicative rank on short high segments at dates with distinct positive odd counts.

[Several high segments](sums/SEVERAL_PATHS.md) uses the support estimates of PR 229 to charge a shared set of copied words just once, under a condition on the starting heights modulo the group of net height changes. The unresolved case includes excursions with the same initial height.

[Prime powers shared with neighboring states](products/REUSE.md) account for a vanishing fraction of log height on average within any radius smaller than logarithmic by a factor tending to infinity. [The rank theorem](products/RANK.md) uses this with a theorem of Reis and Rothvoss on preserving distances. It gives a proposed lower bound of order $(\log m)^2/\log\log m$ on the multiplicative rank of any fixed positive proportion of m odd states in a primitive cycle. [SharedLevels.lean](products/SharedLevels.lean) checks the finite collision inequality and the obstruction for two ratios. The estimates also apply to paths with distinct states under the conditions in the notes.

[Differences across low returns](sums/COPY_DIFFERENCES.md) proposes an extension of the repeated-word estimates to arbitrary height profiles when the normalized differences are independent. A sufficient test involves only the offsets of the copies and their first mismatch times.

[Dyadic poles](grid/DYNAMICS_DYADIC.md) gives a test for escape using only noninteger singularities. The predicted tail grows by a logarithmic factor if any path escapes. [DynamicsDyadic.lean](grid/DynamicsDyadic.lean) checks the contact separation.

[Arbitrary tangent forms](interpolation/PROJECTIVE_PACKING.md) extends the interpolation obstruction beyond linear functions of the ratio of logarithms. [ProjectivePacking.lean](interpolation/ProjectivePacking.lean) checks the denominator argument and the count.

## A sharp constant for typical displacements

[The displacement law](capacity/SPECTRUM.md) proposes that for a uniform binary input x the limiting mean absolute difference H between the odd counts from x and x+h has sharp upper envelope $\sqrt{m/(\pi\mu)}$ for $1\le h\le 2^m$, with $\mu=1-\tfrac12\log_2 3$. At most $2^{(a^2+o(1))m}$ displacements are below a fixed fraction $0<a<1$ of the envelope. The argument deletes the dates with equal counts and bounds how many bits those dates save in specifying h. [DelaySpectrum.lean](capacity/DelaySpectrum.lean) verifies the integer grid and box counting steps. The limiting probability and entropy arguments are written and use the cited absorption bound. A specified h can be exceptional.

## Assigning the cost of repeated blocks

[Ordered comparisons](sums/COPY_ROUTES.md) describe which occurrences of a repeated parity word can account for the observed agreements. The proposed forward and reverse bounds require independence over the specified field of relative clocks. [CopyRoutes.lean](sums/CopyRoutes.lean) checks the ordering and distinctness implications for minors.

[The two-sided comparison](capacity/CARRIES.md) proposes a deterministic formula up to constant factors for **each** displacement h. Use the dates where rounding the sequence $h(3/4)^i$ to the nearest integer fails to respect multiplication by $3/4$. The answer is a finite optimization with a kernel depending on time separation and a local width. [CarryCut.lean](capacity/CarryCut.lean) checks the divisibility across a gap and the smaller integer difference used at equal counts. The lower bound extends PR 230 using the analytic inputs stated in the note. The upper bound controls the total cost throughout each gap. The sharp uniform lower order remains open.

## Two orders of dyadic sampling

[The solenoid calculation](grid/DYNAMICS_SOLENOID.md) compares smoothing the ternary coordinate to depth j and sampling on a grid of dyadic torsion points of order $2^k$. The proposed transition separates a scalar mass test for universal convergence from a change of shape due to any positive-entropy component of an ordinary orbit limit. The two limits can differ. [DynamicsSolenoid.lean](grid/DynamicsSolenoid.lean) checks the finite summation, lift and injectivity steps. A bound on the mass in the required range of k remains open.

[Residues of nonzero carries](capacity/CARRY_RESIDUES.md) rules out certain arrangements of rounding errors even in long suffixes of the list. [CarryResidues.lean](capacity/CarryResidues.lean) verifies the block recurrence and the aggregate residue calculation. The argument sums many translated series before charging the supports of their carries.

[The single-depth test in §7](grid/DYNAMICS_SOLENOID.md) isolates an exact grid of size $4^j$ at depth j. Even this scalar limit would decide the question. Compare the independent concurrent ordinary-clock calculation linked in that note.

[Reading interior bands](sums/SHIFTED_BANDS.md) treats ordinary binary and ternary digits at several odd dates while leaving lower digits unread. The estimate accounts for overlap after a shift depending on the dates, and losses from intervening dips. [ShiftedBands.lean](sums/ShiftedBands.lean) checks the rank inequality for a union of intervals and the resulting packing on binary scales.

## Sparse families of shifts

[Independent fluctuations along powers of two and three](capacity/TOWERS.md) gives a proposed sharp limit on sets that the earlier counting theorem could miss completely. For almost every exponent j, take **any** nonnegative split $j=a+2b$. For one Haar binary input x and shift $2^a3^b$, the first a parities match. On the next $n=\lfloor j\log_2(3)/(2-\log_2(3))\rfloor$ steps the two centered counts have independent Brownian limits, and the limiting mean absolute gap is asymptotic to $\sqrt{n/\pi}$. [Restart.lean](capacity/Restart.lean) checks the initial shift, stability of the comparison after ties and the overlap cost. The geometric and probabilistic parts are written, with inputs from PR 230. The result does not fix one positive starting value.

[Ordinary states as shifts](capacity/ORDINARY.md) extends this to lists of actual Collatz values, including cycles of bounded height ratio. On a sufficiently long list, the pair law holds at almost every index for the translations by the ordinary value there. With well-separated simultaneous lists, all the translated processes and the unshifted one have independent Brownian limits. The common input is still random. [OrbitShifts.lean](capacity/OrbitShifts.lean) checks the alignment and arithmetic comparison.

## How many dyadic rationals are reachable?

[Reachable values](grid/DYNAMICS_REACH.md) considers the two affine maps with no parity restriction. Count distinct outputs in $[1,4)$ of exact denominator $2^k$, over arbitrary finite words starting at one positive integer x. The proposed upper bound for a bounded ordinary orbit is $O_x(2^k/\sqrt k)$. An escape forces at least a further factor of order $\sqrt{\log k}$. [DynamicsReach.lean](grid/DynamicsReach.lean) verifies the denominator split and the finite counting arguments. The required general upper bound and exclusion of extra cycles remain open.

## Shorter intervals at high altitude

[Progressions and digits](rotation/SUPERLOG.md) proposes a power saving for the fraction of odd states in any one residue class modulo d on an orbit segment of length at least $S^\eta$ confined between S and a constant times S, for $S^\epsilon\le d\le S$ and fixed positive $\eta,\epsilon$. It also gives estimates for shorter segments by combining bilinear exponential sums with the rotation argument. [SuperlogWords.lean](rotation/SuperlogWords.lean) verifies the exact continuation formula under a fixed low prefix and the weighted parity count used for the saving.

## A larger gap between bounded and escaping paths

[Two simultaneous parity counts](grid/BRIDGES.md) proposes an improvement of the gain for escaping paths in [Reachable values](grid/DYNAMICS_REACH.md) from $\sqrt{\log k}$ to $k^\delta$ for some absolute $\delta>0$. On a shared random input the two individual conditional probabilities are martingales. Their geometric mean loses a fixed proportion in expectation on many scales for most pairs. [BridgeLoss.lean](grid/BridgeLoss.lean) checks the shared residue implication, parity comparison, an affine identity and the single-bit inequality. The multiscale estimates are written proofs using two results from PR 230. An upper bound for every fixed starting integer and the exclusion of extra cycles remain open.

## Words in the leading digits of ordinary states

[Propagation of active trits](sums/TRIT_RUNS.md) and [fixed words in long leading intervals](sums/TOP_WORDS.md) propose an exponent $1-o(1)$ for the number of copies of any fixed word in every macroscopic band of the leading N digits, on almost all dates of a sufficiently long segment. It is enough that every state have N digits and the number of dates divided by N tend to infinity. The binary statement uses odd dates and the ternary statement uses shortcut dates. [TritPropagation.lean](sums/TritPropagation.lean) checks the integer propagation in reverse time. These lower bounds do not establish limiting frequencies.

## The size of a common set of dyadic outputs

[The common support theorem](grid/DYADIC_CORES.md) proposes the same leading constant for an entire range of integer seeds of subexponential size as for the single seed zero. A fixed seed changes only $O_\epsilon(2^k k^{-3/2+\epsilon})$ outputs compared with zero. In particular the unrestricted words starting from each fixed integer with a bounded ordinary orbit have the same asymptotic. [DyadicCores.lean](grid/DyadicCores.lean) checks the finite last-visit construction and conditioning identity.

## When do the dyadic sets fill an interval?

[The threshold theorem](grid/THRESHOLD.md) considers all seeds up to $2^{Dk}$ with exactly k steps. Write $D_*=1-\theta\log_2 3\simeq0.034616$ where binary entropy satisfies $h(\theta)=\theta\log_2 3$. Below this threshold the proposed leading constant from the single-seed result is multiplied by $1/\sqrt{1-D/D_*}$. At equality the density still tends to zero. Above the threshold every odd numerator prime to three in a fixed positive interval after scaling is obtained for all large k. This uses the inverse multiplicity theorem in PR 231. [SeedThreshold.lean](grid/SeedThreshold.lean) checks how a uniform ternary block test implies coverage and the congruence used for the critical estimate. The theorem allows exponentially many starting points independently of their orbits.

### What remains true for sparse seeds

[One prescribed grade](grid/GRID_BRIDGE.md) gives a proposed limiting probability of covering a target by independently sampled seeds via the conditional clock estimate from PR 231. [SeedHitVariance.lean](grid/SeedHitVariance.lean) checks a covariance identity, the finite variance bound and seed extraction. [Sparse seed sets](grid/SPARSE_GRID.md) gives the threshold for sets with a power bound on the number of seeds and locates the contributing ordinary states on any hypothetical escape. Even a set growing more slowly than every positive power can eventually cover every unit target if the allowed seeds are large enough. Controlling only the size of the orbit as a set therefore leaves a major gap.

## Counting words with their derivatives

[Incoming mass from the integer orbit](grid/DYNAMICS_INFLOW.md) counts every word separately at a specified denominator, with a weight from the derivative of the entire composition. Its proposed exponential rate detects the growth exponent of a hypothetical escaping orbit. For a subpower counting function the limiting shape after normalization is the fair real and ternary series with a further integral in the real variable. [DynamicsInflow.lean](grid/DynamicsInflow.lean) checks the finite multiplicative and tilting identities.

## How often can a displacement have low capacity?

[Simultaneous slices](capacity/SIMULTANEOUS.md) gives a proposed bound on every inverse moment below order two for the normalized odd-count displacement on families $g2^a3^b$. It is uniform even for $g$ of exponential size. The main step in the written proof uses three different affine bases in the Subspace Theorem. Two nearby horizontal segments cannot both be filled almost entirely by tiny tiles. [TwoSlices.lean](capacity/TwoSlices.lean) checks the exchange of the two lists, the real separation and the cost away from a tile peak.

## A narrow window below the coverage threshold

[The optimal count](grid/GRID_WINDOW.md) gives a proposed exact leading term for the largest output set under a moment constraint on the starting integers. It also gives a sharp constant for the logarithmic transition for sparse sets, using the conditional trit estimate of PR 231. [Critical trits](grid/CRITICAL_TRITS.md) estimates the entropy lost at a prescribed inverse clock, including the point of zero entropy surplus. [CriticalTrits.lean](grid/CriticalTrits.lean) checks finite steps including a variance identity, reconstruction and iteration. High entropy still allows the inverse words to miss particular integers.

## The best count for a fixed number of seeds

[Cardinality alone](grid/CARDINAL.md) proposes that the largest fraction of the dyadic grid obtainable from M seeds without a height bound has order $\min(1,(M/\sqrt k)^{1/3})$. In particular a single well-chosen moving seed can attain order $k^{-1/6}$. For $M\le k^{1/5}$ even M consecutive true states achieve the order for typical starts in a specified moving interval. A prescribed crossing state could still be exceptional. [GradeSmoothing.lean](grid/GradeSmoothing.lean) checks progression smoothing and the comparison of grade labels.

## What a parity word loses under erasure

[Additive recovery](sums/GROUP_LIFTS.md) encodes groups of observed parity intervals by summands in the residue determining a disjoint test interval. Each summand preserves its own group up to a label with sublinear bit cost, even for separated observations. [Information loss](sums/ERASURE_LOSS.md) applies this at exactly one height’s worth of observations on an ordinary segment confined to a fixed height ratio. If a small random fraction of the blocks is erased, the average conditional entropy per erased bit goes to zero. The result still allows a long trajectory whose words are predictable from separated observations. [ErasureIncrement.lean](sums/ErasureIncrement.lean) checks the finite inequalities in the comparison of different erasure rates.

## Visits to arbitrary intervals

[The two-block estimate](occupation/DYNAMICS_TWOBLOCK.md) gives a proposed upper bound of order $m^{0.9366}$ for the number of states in any interval of m consecutive positive integers along any finite path without repetitions. The bound also applies to the union of all positive cycles. This sharpens the exponent in the original occupation input of [SIMPLE](rotation/SIMPLE.md) and the interval argument in PR 229. [DynamicsTwoblock.lean](occupation/DynamicsTwoblock.lean) checks the local two-point inequality and arithmetic margin. The global counting argument uses the Subspace Theorem and is ineffective.

## True segments and short intervals in the real coordinate

[Coverage through the square-root scale](grid/SEGMENT_GRID.md) extends the typical-start estimate to all M. It also gives a proposed **positive fraction** of the dyadic grid for every prescribed polynomially long segment in a suitable height range. This uses [the strict record estimate on short intervals](grid/STRICT_WINDOWS.md). [StrictWindowCut.lean](grid/StrictWindowCut.lean) checks the last-score cut, the disjoint families, the grade and translation identities, and an overlap inequality.

## Removing a separation restriction on tiles

[The total side length](capacity/TILE_BUDGET.md) of all large tiles in the powers-of-three array has a proposed sharp upper bound, even when many right edges coincide. The proof applies the three-place estimate to dependencies among centers. It also gives an exponential integral along rays. [TileBudget.lean](capacity/TileBudget.lean) checks the finite pivot comparison, weight bound and numerical estimates.

## Digits at a change of parity pattern

[Mixed bases](periods/RADIX.md) proposes an elementary lower bound of order $(\log N)^2$ for the number of periodic pieces needed to describe the first N base-six digits of the state that breaks a repeated parity pattern containing N odd steps. Both kinds of period can grow like $N^\theta$ for fixed $0<\theta<1$. The same argument gives that many nonzero decimal digits for $5^N$. [Radix.lean](periods/Radix.lean) checks the final auxiliary polynomial obstruction. The proof builds on the simultaneous sampling idea in the parallel coordinates branch.

## Reachability at every scale and over a window

[Density on an escape](grid/DYADIC_DENSITY.md) gives a proposed lower bound $N_k(a) / 2^k \gg_\epsilon k^{-1/4-\epsilon}$ at every sufficiently large k, and at least $K^{-\epsilon}$ up to a constant somewhere in every late $[K/2,K]$, for each positive $\epsilon$. Here $N_k$ counts reachable values in $[1,4)$ of exact denominator $2^k$ using unrestricted branches. The bounded-orbit order is $k^{-1/2}$. The proof combines [a pair of count bridges](grid/SILENT_INTERVALS.md), [conditional tests on intervals](grid/HORIZONTAL_TESTS.md) and the side budget above. [DyadicSweep.lean](grid/DyadicSweep.lean) checks finite comparisons in the induction, the record count and a scalar drift inequality. The global estimates rely on written stochastic and arithmetic arguments. A universal upper bound strong enough to exclude an escape remains open.

## How regular can a positive fixed density be?

[The sharp strong threshold](grid/TILT.md) constructs a positive fixed density of the ternary operator with inverse weights $(3/2^g)^s$, for every $1<s<2$. It belongs to all $L^p$ below $2/(2-s)$ simultaneously, and the proposed proof excludes every nonzero fixed function at the endpoint. Averaging over complete inverse trees also produces purely atomic fixed measures through almost every ternary starting point. The unresolved restriction is concentration on positive odd integers. [Tilt.lean](grid/Tilt.lean) checks the finite power, overlap and averaging inequalities used in the construction.

## Entropy of the strict real marks at every ternary unit

[Strict fibre entropy](grid/STRICT_ENTROPY.md) proposes a uniform estimate for the real marks of legal words with positive score at every nonempty prefix. The length of the neighborhood of radius $2^{-J}$ is of order $J^{-1/2}$. For every fixed finite Rényi order the entropy on that mesh is $J-\tfrac12\log_2 J+O(1)$ bits. [StrictEntropy.lean](grid/StrictEntropy.lean) checks finite selection and shortening estimates.

## Entire windows of dyadic denominators

[Denominator windows](grid/DYNAMICS_WINDOWS.md) proposes a stronger conclusion in each doubling interval of exponents on an escape. For any positive $\epsilon$, the normalized count is at least a constant times $K^{-\epsilon}$ throughout a block of order $\sqrt{K\log K}$ consecutive exponents. The first-passage estimate also controls the number of exceptional exponents if the path grows exponentially. [DynamicsWindows.lean](grid/DynamicsWindows.lean) checks finite steps in choosing the blocks.

## Sharp tails and angular coverage

[The weak endpoint](grid/DYNAMICS_WEAK.md) gives two-sided tail bounds for the positive densities of [TILT](grid/TILT.md). In the example with exponent $3/2$, the measure of $\{h>z\}$ is of order $z^{-4}$ for $z\ge1$.

[An angular Fourier estimate](grid/SPECTRAL_GRID.md) proposes a positive fraction of the compact grid from any segment of at least $\exp(k^{2/3}(\log k)^{1/3})$ consecutive true states in the stated logarithmic height window. It uses [strict fibre entropy](grid/STRICT_ENTROPY.md) with [the shorter rotation estimate](rotation/SUPERLOG.md).

[Short pieces of a moving segment](grid/MOVING_GRID.md) reach the upper order of compact coverage on a positive fraction of the dates of a long high orbit. Here the denominator follows the height of each actual starting point. [DynamicsWeak.lean](grid/DynamicsWeak.lean) checks the finite layer estimate, split and coefficient identity in the weak endpoint argument.

## Approaching eigenvalue one on the ordinary integers

[Dyadic eigenmeasures](grid/DYADIC_LIFT.md) proposes positive finite solutions at eigenvalues $e^\epsilon$ just above one, supported on positive dyadics and charging **every** positive integer. After multiplication by $\epsilon$ the mass outside the odd integers tends to zero. An escaping component exists exactly when the scaled mass stays away from zero. Every fixed ray in the construction gives a vanishing contribution separately. [DyadicLift.lean](grid/DyadicLift.lean) checks the contact comparison, numerical separation and the cancellation giving a common time discount.

[The weak endpoint eigenspace](grid/DYNAMICS_BOUNDARY.md) represents all weak endpoint eigenfunctions of the ternary operator by functions on classes of coalescing paths, for each complex phase under its parameter hypotheses. Every nonzero example has two-sided power tails. [DynamicsBoundary.lean](grid/DynamicsBoundary.lean) checks the finite ordered sum estimate.

## Displacement spectrum

[Small-frequency behavior](capacity/DISPLACEMENT_SPECTRUM.md) gives proposed asymptotics for the measure representing the mean absolute odd-count difference between two shifted binary inputs. The argument treats neighborhoods of dyadic and other rational frequencies separately. [DisplacementSpectrum.lean](capacity/DisplacementSpectrum.lean) checks finite steps in this calculation.

## Which eigenvalues admit positive densities?

[The positive spectrum](grid/POSITIVE_SPECTRUM.md) gives the proposed exact range on every strong Haar space for $s>1.43803266$ (see the note for the exact threshold). In particular there is a **smallest** positive eigenvalue admitting a nonzero nonnegative integrable function. It admits a bounded strictly positive one. The proposed upper and lower constructions use different arguments. Only the lower exclusion needs the earlier inverse multiplicity theorem. [CriticalSum.lean](grid/CriticalSum.lean) proves the finite stopped estimate and the weight identity at the lower endpoint.

## Dyadic approximation and real Fourier decay

[The displacement frequencies](capacity/DYADIC_SPECTRUM.md) lie almost surely in a set of Hausdorff dimension zero of irrationals exceptionally well approximated by dyadic rationals. The proposed proof uses [the excursion departure times](capacity/LAUNCHES.md), which also give a relative tail estimate for two moving starts. [DyadicSpectrum.lean](capacity/DyadicSpectrum.lean) checks the finite projection and recovery of inner products from the diagonal.

[Fourier decay on strict fibres](grid/FIBRE_FOURIER.md) gives a proposed upper bound of order $1/\sqrt{\log |\xi|}$, uniform over the ternary root. It also proves decay for the unrestricted conditional laws at every root of finite mass, with the same rate at rational roots and a root-dependent constant.

## Integer preimages and values of the density on integers

[Fourfold differences](grid/FIBRE_SUMS.md) proposes an interval of exact integer differences for each allowed endpoint, time and grade, with a uniform estimate for the number of representations. In particular every integer admits a four-term representation inside any component containing a positive ternary unit of size at least three. [FibreFourier.lean](grid/FibreFourier.lean) checks the finite cancellation across a cut. [SpectralGrid.lean](grid/SpectralGrid.lean) checks estimates used in the earlier coverage arguments.

[The pointwise formula](grid/DYNAMICS_TRACE.md) gives a version of the fixed density defined on positive dyadics for complex exponents of real part greater than one. On the positive integers its upper or lower envelope recovers the largest escape weight. [DynamicsTrace.lean](grid/DynamicsTrace.lean) checks the intercept spacing and tail majorant. The envelopes and additive limits are written arguments.

## How frequently could an iterate have extra fixed points?

[Cycle lengths](periods/CYCLE_LENGTHS.md) proposes that in every initial interval of iterate numbers, fewer than one in twenty million can have any positive fixed point beyond the usual pair. This uses convergence through $2^{71}-1$ and the joint charge calculation. It gives a separate sub-square-root count of distinct primitive periods using an external logarithm theorem. [CycleLengths.lean](periods/CycleLengths.lean) verifies the weighted packing alternative and finite bounds. Run [CheckCycleLengths.py](periods/CheckCycleLengths.py) with Python 3 to check the logarithm enclosures.

## Additive tests for invariant functions

[Polynomial phases and sums](grid/COMPONENT_SUMS.md) proposes uniform cancellation against polynomial phases of every fixed degree after centering any bounded invariant function. In particular, if even one positive integer fails to reach one, every sufficiently large N is a sum of three distinct failures from that same component. This result uses the written strict-cell estimates, including the earlier density theorem from PR 231.

## The last parity bit

[The arcsine law](capacity/TERMINAL_ARCSINE.md) proposes a quantitative limit for the logarithmic Fourier frequencies of the last bit on a random binary input. [Terminal tests](capacity/TERMINAL_PROJECTIONS.md) gives a version for arbitrary square-integrable observables with a common norm bound, summing the errors over all odd counts. [TerminalArcsine.lean](capacity/TerminalArcsine.lean) proves the iteration and no-wrap lemmas. [A polynomial peak](capacity/TERMINAL_PEAK.md) gives the order of the largest coefficient in each central grade. Run [CheckTerminalPeak.py](capacity/CheckTerminalPeak.py) with ordinary Python 3 to check the finite calculation.

## Contraction of a transformed biased input

[The affine change](grid/DYNAMICS_SLOPE.md) bounds the odd frequency of an affine transform of a parity input with bias $3/4$, for slopes congruent to 5 or 7 modulo 8. It yields a descent estimate for typical numerators from untested branches at every specified positive seed. [DynamicsSlope.lean](grid/DynamicsSlope.lean) checks all 256 inequalities for the correction function by kernel reduction. [Simultaneous high counts](grid/DYNAMICS_PAIRS.md) proposes a uniform upper bound for two high odd counts at these slopes.

## A boundary formula for both kinds of failure

[The return series](periods/RETURN_SERIES.md) uses coefficients computed from finite parity words and the zeta function. At frequency one the radial limit after scaling gives the exact Dirichlet series of failures. The other frequencies detect additional cycle periods. Infinitely many such cycles would force a natural boundary. Under PR 231's record-cone law the joint limit at the typical descent scale is at least $1/2$, with equality precisely for universal convergence. The required upper bound is missing.

[Polynomial tests §5](grid/COMPONENT_SUMS.md) extends the phase estimate to bounded functions with a power bound on the defect at an edge. For example, under uniform sampling of triples with sum N, the three infinite correction products have a proposed limit of three independent copies of a single law. The law could be concentrated at zero.

[Terminal coefficients](capacity/LIFTED_PEAKS.md) proposes cancellation at all nonzero binary frequencies through a polynomial multiple of the native period. [Ordinary phases](capacity/ORDINARY_PHASES.md) applies this to the joint odd count and endpoint from any long interval of ordinary inputs, uniformly in its location.
