# First continuation checkpoint: mathematical reconstruction and exact replay

**Outcome:** no complete Collatz proof. The coordinator reconstructed the listed deductions, verified their finite components where stated, and identified the ordinary premises still open. “Verified” below is a verdict on the new written deduction relative to its explicit imported inputs; it is not a kernel verification of those inputs or the whole Collatz conjecture.

## Reviewed claims

| Packet and claim | Verdict and boundary |
|---|---|
| A: hereditary uniqueness, native-factor exclusion, finite dimension cover, birth recursion | VERIFIED as elementary written arguments plus the exact 313-state path certificate. Natural-density and predecessor-density uses remain external. Boundary ancestry is required; arbitrary isolated high integer digits do not inherit the whole factor restriction. |
| A: one-sided tripling, corner dichotomy, localized 1101 defects | VERIFIED. The right mark need not survive tripling. The even-corner identity uses the odd normalization of its fixed coefficient. The resulting powers-of-three nonrecurrence is an obstruction, not a contradiction. |
| A: signed native-cover obstruction | VERIFIED relative to the cited positive lower densities of distinct negative visiting sets. The argument applies to covers containing actual negative births; it does not exclude genuinely positive-specific certificates. Earlier dyadic-limit and tripling arguments have been credited at full repository pins. |
| Coordinator: rational bounded-pilot exclusion | VERIFIED as an independent reconstruction, **not a new result**. The postpublication priority audit found the earlier stronger two-phase theorem and period-36 census, already cited in the previous PR226 packet. Independent left/right depth progressions align grade increments without assuming equal native grades; the fixed offset is integral and the nonzero seed gives an open binary distribution. B independently replayed the smaller 106-word census. [Priority correction](PRIORITY_CORRECTIONS.md). |
| B: rational denominator restrictions, normal-grade rows, fixed tripling subgroup | VERIFIED as written deductions from the native cover, scalar counted fusion and the stated classical dynamics inputs. Normality is a hypothesis at an irrational cut. Finiteness at each fixed tripling exponent is not a uniform propagation theorem for actual boundaries. |
| B: fixed observed-minimum test | VERIFIED relative to the previously pinned prime minimum tightness and finite-clock stationary support. The largest vertex on a positive finite support cycle supplies the obstructing descending edge. The integer-height version drops the external residue bound; the ratio version retains it. |
| B: distinct neighbor-prime test | VERIFIED as a source-qualified transfer from the cited physical prime-fibre estimates. The proof fixes tolerance before calendar trimming and the fixed interval prefactor, and pays for neighbor exceptions within each actual tile. The power-length window does not overlap the older near-linear conditional mixing range. |
| C: even continuation and deterministic reset | VERIFIED. Each prescribed remaining duration has its own extension; there need not be one extension serving all durations. Signed complementary representatives are allowed and explicitly required. |
| C: simultaneous-grade entropy bridge | VERIFIED as a written probability argument. Each stage has uniform positive controlled success; the entropy inequality prices it under the original law. A fixed final calendar supplies exact integer grades and bounded intercepts. |
| C: universal terminal carry repair | VERIFIED as a written deduction plus the complete exact finite cover replay. Reverse choices depend only on the target state/intercept before the free prefix is selected; all suffix charts retain the fixed split. Full positive-summand extraction still requires a separate ternary congruence. |
| C: critical ordinary pressure and polynomial window | VERIFIED relative to the specifically cited high-rank ordinary estimates and minimum clock inputs. Candidate grades/offsets are tested prospectively under the original source measure. No fair suffix is assumed after an actual selected minimum. |
| C: diffusive-window mean | VERIFIED relative to the stopped ordinary Brownian law independent of the minimum. The monotone Gaussian kernel is essential: a positive lower bound on every postminimum prefix alone does not imply one on every subinterval. The unconditioned upper estimate at one half is open. |
| C: uniform high-target visiting clocks | VERIFIED relative to the atomless first-hit ray law, ordinary minimum tightness and independent Gaussian clock. The preminimum estimate bounds one specified moving target, not the union of all high targets. The postminimum formula retains the actual deterministic forward orbit of the minimum. |
| A: stationary spine and unrestricted continuation norms | VERIFIED relative to the stationary density/floor and stated trace comparisons. The bound includes all suffix branches at one selected terminal level per prefix and their overlaps. It does not sum infinitely many repeated time levels of one conserved mass. No conclusion about other stationary contributions is asserted. |

The source inventory in the replay record identifies the exact file bytes. Local source commits from the autonomous worktrees were cherry-picked in order, preserving their text; the coordinator's GitHub checkpoint publishes the combined tree. Later edits require their own review.

## Actual local executions

- Official Lean 4.36.0 archive SHA-256 matched 2b7ab1ed8b92d2e6abfaf41344823b510064dbc9c0260cac73eb496ab2dea6eb; compiler commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9.
- HereditaryTripling.lean: five supporting statements compiled; standard axioms only.
- FixedClock.lean: six supporting statements compiled, including kernel evaluation of the 167 example; standard axioms only, with the example axiom-free.
- EvenCarry.lean: three supporting statements compiled, each depending only on propext.
- RationalBoundary.lean: five supporting statements compiled; four use propext and Quot.sound, and the Boolean statement is axiom-free.
- Hereditary Python certificate: normal and optimized outputs matched. The exact maximum number of 240-step paths from a 13-bit state is 913216745954718122916264986247941255, less than \(2^{120}\).
- Independent C++ census: all depths through 34 ran; depth 13 matched 313 and depth 34 gave 217390 finite permitted words. No infinite classification is inferred.
- Rational periodic checker: normal and optimized outputs matched, all phases resolved, 106 noncorner native-surviving words satisfied the ordinary exclusion hypotheses. Native affine representatives were independently checked through depth 32.
- Even continuation: both Python modes matched 24,573 signed and positive lifts through durations 1–13. The disjoint one- and two-tick choices at total two confirm the quantifier distinction.
- Terminal carry checker: both Python modes independently reconstructed the base interval [19456,98304], five complete covers modulo 59049, and all 4,782,969 high residues. No floating-point arithmetic or FFT was used in these certificates.

The replay JSON contains observed outputs, commands and source hashes. A fresh clean complete-checkout integrity gate and its separate execution receipt accompany publication. Neither those software checks nor agreement between agents certifies the unformalized infinite statements.

## External scope and next obligation

The current source-qualified framework includes newer predecessor-density, first-minimum, stationary-law and physical transfer results. Local rebuilding of the small Lean modules does not verify those results. The external canonical-density corpus advertises its own compiler and kernel-checker inventory; this pass read the claim and mathematical interfaces but did not rebuild that corpus.

The completed terminal carry-repair module leaves the actual ordinary grade and intercept as explicit coordinates. The ordinary rational-boundary argument is an independent reconstruction of an earlier stronger theorem. The additional denominator and real-row restrictions retain their stated narrow scope. None supplies the missing positive universal premise. All three explorers have been directed to pursue such a premise or a different complete architecture, rather than treating another equivalent criterion as completion.
