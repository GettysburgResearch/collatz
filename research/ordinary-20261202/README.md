# Ordinary Collatz barriers, 2 December 2026

## Attempts to finish the proof, 3 December

**Universal convergence remains open.** The cycle spread bound below still allows a cycle to cross the stated height and return. No result in this checkpoint turns an increase in that constant into a proof. Two routes with a genuine global payoff were tested: proving that tripling preserves convergence, and ruling out escape along one fixed ordinary trajectory.

| Proposed step | What happened when tested |
| --- | --- |
| Rule out a class of candidate cycles at every height. | We independently recovered [Armstrong’s previously proved two-mismatch exclusion](https://github.com/stgoa/collatz/blob/d99505da4bc51849169cce0a7a46f0fce302afd0/areas/cycles/results/two-defect-rotation-exclusion/README.md). In particular, no nontrivial positive cycle can have the odd-step division counts of a repeated word with one entry changed. The same theorem excludes every cyclically balanced list using two division counts. A proper rotation of the primitive list must disagree in at least three positions. A rational control shows that combining this with the spread bound still leaves other words. [Cycle proof, small-period check and control](sibling/ONE_VALUATION_EDIT_CANNOT_CLOSE_A_REPEATED_WORD.md) |
| Prove a uniform lower bound for the harmonic mass that would rule out every escaping orbit under Weaver’s theorem. | An exact upper bound at depth 13 is below the required threshold, even after including all infinitely many positive targets. The weaker limiting lower bound remains open. [Finite certificate, theorem and replay](escape/HARMONIC_LOWER_BOUND_FAILS.md) |
| Extend a known proof that an odd input reaches 1 to a proof for its triple. | Even the inputs that first reach 1 with just one odd departure already require convergence of all Mersenne numbers. An unbounded number of extra odd steps can be necessary to meet the triple during the original proof. An explicit longer witness handles some of these examples, so unrestricted descent is still viable. [Exact first layer and its longer witness](alternative/ONE_ODD_STEP_TRIPLING.md) |
| Iterate the known smaller-triple comparison after a climb. | The fallback can return the exact starting triple. Waiting for a later exit and restarting can instead increase the triple and its smooth core by an arbitrarily prescribed factor for any fixed number of restarts. The concrete chain starting at 27 still reaches 1. [Ordinary paths and proof](sibling/SINGLETON_SHADOWS_RETRACE_THE_LAUNCH.md) |
| Use the known cycle restrictions and almost-boundedness estimates to rule out an escaping orbit. | A modified map retains every original cycle and every halving, and still has an explicit escaping orbit. Under the cited first-landing and predecessor inputs it retains the stated population estimates as well. The construction pinpoints the need to use the exact odd equation on the exceptional trajectory. [Construction, assumptions and replay](escape/SPARSE_EDITS_AND_ESCAPING_RAYS.md) |
| Show that backward paths must lose a fixed fraction of probability before they grow long. | For **any specified finite list** of odd-step exponents, there are arbitrarily high ordinary paths in the predecessor tree of 1 whose canonical probability of following that exact list backward is arbitrarily close to one. The source-qualified theorem also applies in other prescribed predecessor trees. Escape would keep the same earliest integer as the later roots change. [Proof, external inputs and checks](coordinator/REVERSE_PATH_CONCENTRATION.md) |

Three further tests delimit particular proof strategies. [Bounded odd-step comparisons](global-induction/BOUNDED_ODD_COMPARISONS.md) and [arbitrarily repeated words](global-induction/UNBOUNDED_PERIODIC_COMPARISONS.md) constrain what a fixed collection of comparison patterns can accomplish even on the Mersenne subproblem. [Descent on a sufficient set](sibling/BOUNDED_ODD_DESCENT_ON_SUFFICIENT_SETS.md) and [distance between smooth cores](coordinator/DISTANCE_BETWEEN_SMOOTH_CORES.md) show why small certificates can fail. The [shifted prime-weight result](cycles/SHIFTED_PRIME_HEIGHT_OBSTRUCTION.md) tests a candidate for excluding cycles by assigning a decreasing value to each high odd step.

## Cycle spread and earlier ordinary results

**The Collatz conjecture remains open.** The following results concern ordinary positive integers. The sessions' earlier checkpoints and superseded bounds follow below.

| Question | Current result |
| --- | --- |
| How far must a hypothetical cycle rise? | If its least and greatest odd states are s and M, then M > (256/81)s − 16s^(247/250) at every height. [Proof](coordinator/SHRINKING_FOUR_SUM_ARC.md) |
| How many odd states must be high? | More than one in 8,192 exceed 4.1s in the stated 8,192-to-68,500,000-bit band. The 480 arithmetic receipts join, and a fresh checkout independently regenerated both largest modular lists. [Exact ranges and replay](coordinator/PHYSICAL_OUTLIER_OCCUPATION.md) |
| Can the least bad core at valuation two lead to the bounded alternative? | Its nonsingleton first exit forces a crossing. The full bounded alternative is excluded through s = 2^137,900,000. Above this height the known period exponents still leave a gap. [Launch](sibling/VALUATION_TWO_NONSINGLETON_CROSSES.md) · [Period bound](cycles/CONVEX_GAP_PERIOD.md) |
| Can the four-sum proof be extended just by checking more nearby steps? | Above 256/81, eight true positive paths break its mixed-row bound even with arbitrarily long matching histories on both sides. A solution beyond that barrier needs another constraint. [Construction](coordinator/FOUR_SUM_LEAK_ABOVE_THE_BOUNDARY.md) |
| What applies to a trajectory without assuming it repeats? | A long segment inside a band of ratio 3.15 forces a continued-fraction gap under the stated return condition. [Open trajectory proof](coordinator/OPEN_FOUR_SUM_RETURN.md) |

## Original starting point

The original research interval began at 22:04:49 UTC on 2 December with a requested end at 05:04:49 UTC on 3 December. This opening checkpoint records the starting evidence. It makes no elapsed-time or solution claim.

The shortcut map is T(n)=n/2 for even n and T(n)=(3n+1)/2 for odd n, on positive ordinary integers. The baseline is main at ab7a62cbbb83860ea9436c5d3cf6cf7ce501066a. The latest research inputs inspected are PR225 bdcaaa01525a00fa1b07e5758eb42dbe7867e597, PR226 beed887c472e693b61921034cf47f1406b1f575c and PR227 9b5e82c9a2eaf61f33d11027ec8e0db428aed129. The remaining tasks include constructing a strict sibling for each fixed odd source, controlling the prime-square failure fraction, and excluding exceptional cycle words and escaping ordinary sources.

We are testing explicit constructions and inequalities on those problems. A finite search certifies only its specified domain. Each subsequent manuscript must identify the exact improvement or falsified approach and its first missing step.

## Odd-clock correction bound

The [odd-clock occupation proof](escape/ODD_CLOCK_OCCUPATION.md) bounds the sum of log corrections along any simple segment remaining above the specified floor by 0.088416. An earlier high-floor bound already gives less than 0.06 at a lower floor, and PR224 gives a combined nonstandard-component bound below 0.024 at the verified floor of 2^71. The new proof supplies a separate elementary estimate. It does not improve either prior bound.

## Two constructions on ordinary integers

The [dyadic tower construction](sibling/MERSENNE_SIBLINGS.md) gives strict smaller counted siblings uniformly on an explicit residue class, and simultaneously for a growing number of companions for density one of the exponents under its cited affine fusion theorem. The [boundary computation](creative/PERIODIC_ACCUMULATION.md) sharpens the explicit interior repetition cap for the 0111 example to 79 copies. The general interior repetition theorem and its shift-closure implication were already available from PR182. Both checkers were rerun. The unrestricted exceptional exponents and nonperiodic addresses remain open.

## Deadlines and observed minima

The [signed comparison and finite certificate](sibling/DELAYED_MERSENNE_WITNESSES.md) extend a previously known Mersenne delay to every strictly smaller counted sibling of every dyadic lift, through the specified date. The [first-hit comparison obstruction](escape/FIRST_HIT_GAIN_OBSTRUCTION.md) shows that, even within the basin of one, strategies limited to first-hit meetings face a positive density of sources proportional to the required fractional gain. Its density input is external.

The [square minimum estimate](square/QUANTITATIVE_SQUARE_MINIMA.md) gives a quantitative power tail in the large-octave limit. The [prime minimum estimate](square/PRIME_ROOT_TAIL.md) gives uniform finite-octave moments of orders below one third of the input ordinary tail exponent. These are written deductions from the named sources. Any positive mass at a fixed nonstandard minimum remains unresolved.

## Constructing a witness beyond the obstruction

For every prescribed Mersenne delay depth the [steering construction](sibling/FORCING_AFTER_DELAY.md) produces an infinite exponent progression on which the literal smaller neighbor merges after the forced delay. It gives a matching logarithmic order along an explicit sequence. For example, every exponent congruent to 323 modulo 512 has no counted sibling through native date k+4, and its immediate neighbor merges by k+11. The [two-prime denominator inequality](cycles/clock-defects.md) also rules out individual rational cycle words as ordinary cycles using divisibilities at both 2 and 3. Its replay includes 3,028 comparisons of finite bounds against exact denominators.

## An ordinary cycle alternative excluded over an explicit height interval

The [bounded-minimum interval theorem](coordinator/BOUNDED_MINIMUM_INTERVAL.md) rules out the full PR205 bounded alternative for 2^199 ≤ s ≤ 2^65536, where s is its minimum. The replay counts allowed terminal integers and brackets all relevant rational clocks without assuming coprimality. The first-crossing alternative remains possible at every scale. The [sparse polynomial difference](cycles/rank-boxes.md) separately excludes families of rational cycle profiles that evade every single short description by an ordinary time shift.

## A moment bound on actual finite prime-square samples

The [finite three-arm argument](square/FINITE_THREE_ARM.md) iterates a fixed-scale first-contact theorem and then requires the physical arms to fuse. The [prime-square application](square/UNIFORM_SQUARE_MOMENT.md) deduces a positive-order moment of the actual minimum, uniformly over prime octaves, conditional on the stated ordinary minimum and fusion inputs. An independent reviewer checked the geometric iteration, the intercept bounds, the separation between first contact and fusion, and the localization of each conditional prime-square estimate. The bound leaves positive mass at a small fixed nonstandard minimum possible.

## Joining the bounded-cycle exclusion to the verified floor

The [mixed-radix count](coordinator/MIXED_MINIMUM_WINDOW.md) closes the gap from 2^71 to 2^199. Combining both interval certificates with the published external verification below 2^71, a cycle on the specified bounded least-disagreement branch must have minimum greater than 2^65536. The [first-crossing estimate](escape/FIRST_CROSSING_GAP.md) treats the growing alternative. It excludes the first candidate at every escaping source and a growing band beyond the ceiling on specified height ranges, with larger crossings still possible. Independently, [the initial-repetition theorem](creative/UNIFORM_INITIAL_POWERS.md) gives a parent-independent forbidden word even where a noninteger signed reference can survive every fixed physical lookahead.

## Two proposed finite-word premises are false

The [ordinary counterexamples](coordinator/ELIGIBLE_CENTRES.md) disprove both open premises in Theorem 4C of Vael 277/v1 at their specified floor 2^74. One has 33 eligible forward runs. The other has 17 eligible complete runs in each direction. Both centres have an incoming valuation-two edge and reach 1. The proposed implication concerned cycles, while its hypotheses quantified over these open finite words.

The [signed-cycle descent](sibling/TERNARY_POWER_MERSENNE_DESCENT.md) supplies positive ordinary representatives smaller than the least good threshold for a specified family of candidate least bad triples, including members with arbitrarily deep binary delays. The [sharpened prime-square transfer](square/SHARPENED_MINIMUM_TRANSFER.md) uses an earlier complete-future progression law to remove the weak loss in the preceding proofs. That earlier law already supersedes our standalone progression estimate.

## All-height exclusions and direct ordinary witnesses

The [height-octave bound](coordinator/SPARSE_HEIGHT_OCTAVES.md) applies even above the computed interval. For each integer K ≥ 65536, at most 36 dyadic octaves can contain a candidate minimum between 2^K and 2^(2K). An earlier period theorem reduces this to eight eventually. The result covers all binary-valuation cycles with the specified ratio bound. A single retained minimum could still support a cycle.

The [ternary construction](edits/TERNARY_CYLINDER_DESCENT.md) produces, inside every specified finite ternary prefix of q, a further residue class on which every positive odd q has a representative of 3q below q. Its proof follows ordinary positive paths for every binary choice. The [square meeting bound](square/ASYNCHRONOUS_ODD_COST.md) shows that if an odd root and its square meet at any two dates, one of the two paths must have at least a constant times the cube root of the root's bit length in odd departures, up to an additive constant. The [zero-buffer obstruction](edits/sparse-buffer-limit.md) rules out the proposed sublinear budget on late prefixes of a fixed integer for the specified arbitrary-residue packet scheme.

## Every nontrivial ordinary cycle must visit an odd state above 2.94 times its minimum

The [all-height physical bound](coordinator/EVERY_CYCLE_ODD_SPREAD.md) concerns every hypothetical nontrivial positive integer cycle. It uses the specified external all-height lower bound for a linear form in ln 2 and ln 3. The [finite certificate](creative/NARROW_FINITE.md) gives the stronger factor three for a cycle minimum from 2^71 through 2^65536, without that all-height logarithm bound. The upper-tail proof makes a finite comparison of triple sums in the ranked list of the actual odd states. A cycle with larger spread can satisfy these necessary conditions.

The [strict counted Mersenne witnesses](sibling/COUNTED_MERSENNE_POWER_LIFTS.md) work on two power-exponent families for every even base and give an explicit ordinary merger at the same date and odd count. For the signed ternary tower, applying the earlier global bad floor also lowers the selected-source exclusion in its third row to j ≥ 6. The [corner merger theorem](creative/CORNER_MERGER_COST.md) proves that at a fixed positive base and bounded specified offset, merger of late tripling translates requires unbounded clock or adjusted odd-count error.

## Binary cycles and the external logarithm calculation

The [binary cycle proof](cycles/BINARY_ODD_SPREAD.md) excludes every nontrivial cycle with largest odd state at most 3.034 times its smallest if every odd step divides by two or four. It uses the direction in which an actual tag can change at consecutive dates. A [separate audit](square/WOODS_ALL_HEIGHT_AUDIT.md) reproduces the numerical bridge and mesh calculations of the external two-logarithm theorem used here. The paper's analytic estimates are external inputs and its authors describe it as unreviewed.

The [mixed rank difference estimate](cycles/mixed-rank-support.md) gives lower bounds on how often a fixed sequence of rank differences must be nonzero, even when the period and total valuation have a common divisor. The [fixed-cell construction](square/PRETERMINAL_FIXED_CELL_CONTROL.md) exhibits an artificial density-one-path label that excludes simultaneous marks on specified root and square octaves. Actual basin membership imposes stronger conditions.

## Power bound at the factor-three boundary and actual smaller precursors

The [power bound](coordinator/SUBCRITICAL_CYCLE_GAP.md) gives \(X>3s-16s^{45/46}\) for the greatest and least odd states of every nontrivial ordinary cycle under the specified external inputs. The [four-sum proof and positive control](creative/FOUR_SUM_SEAM.md) identify exactly where its argument needs a strict gap below three. Independently, if \(X\le3.01s\), [more than one cycle departure in 16,384](coordinator/MANY_SMALLER_PRECURSORS.md) must supply its own distinct smaller positive odd precursor feeding the cycle in one step. The low-height certificate in that proof gives \(X>3.01s\) for all minima through \(2^{65536}\).

On the escape branch, one [fixed smaller positive source](edits/SWITCHED_SIGNED_CYCLES.md) follows arbitrarily many growing segments. A [four-word exclusion](edits/FOUR_WORD_ESCAPE_EXCLUSION.md) rules out arbitrary infinite concatenations of the specified words for a selected bad source. The [first-crossing construction](escape/DELAYED_FIRST_CROSSING_VISITOR.md) supplies an explicit smaller visitor one date after all smaller visitors would have needed an arbitrarily large surplus of odd steps. For the root-square strategy, an [artificial label](square/GLOBAL_FIXED_CELL_CONTROL.md) preserves both actual paths down to a subpower scale with probability approaching one while excluding simultaneous square marks at every integer. A positive theorem about actual basin membership needs information surviving to the fixed terminal region.

## A whole bounded branch disappears for a least-core witness

If a positive counterexample exists, remove powers of two and three from each counterexample and choose the smallest remaining part \(u\). It reaches 1. In the case that \(3u\) misses 1, the [ordinary run argument](coordinator/LEAST_CORE_CROSSING.md) rules out the bounded-cycle branch at every height. The physical orbit crosses \(6u\) in at most three runs from its specified launch, and the next run has at least two even inputs. The case in which \(3^h u\) first fails at \(h\ge2\), and the orbit beyond the high crossing, remain open. [The comparison at the crossing](escape/SMOOTH_ARMS_AT_THE_CROSSING.md) uses two known-good powers of three to exclude some crossings even after arbitrarily long delays.

The [sixth-difference estimate](creative/ANCHORED_SIXTH_DIFFERENCE.md) gives the stronger explicit universal odd spread \(X/s>3-2^{-8600}\), under the stated external inputs. PR213 had already given the asymptotic threshold three and a rate with an unspecified constant. The [exact inverse-budget theorem](sibling/OPTIMAL_ANCESTORS_THROUGH_THE_FULL_ASCENT.md) finds the first possible surplus of odd inverse steps for a smaller positive visitor anywhere through an initial ascent, and constructs positive Mersenne classes attaining that threshold. The [prime-square estimate](square/FULL_PINNED_SQUARE_MOMENT.md) reaches the full specified Nashida exponent at finite octaves. The [minimum-atom argument](square/RECIPROCAL_MASS_OF_TRUE_MINIMA.md) quantifies how concentrated nonstandard minima would have to be for the joint standard prime-square cell to disappear.

## The factor-three gap can occupy at most 369 positions

If a cycle has greatest odd value below three times its least odd value, the [folded ternary argument](creative/FOLDED_TERNARY_GAP.md) places that maximum within 369 positions of the least label's next copy in the ordered octave. The bound is independent of the number of odd cycle states. It gives a numerical spread greater than three minus a binary fraction of size two to the power minus 12954, using the stated unreviewed external logarithm bound. Whether even one of the remaining rank displacements can occur is open. The [Lean certificate](coordinator/LEAST_CORE_CROSSING.md#kernel-checked-physical-runs) verifies the physical three-run result from the two specified least-core launch premises.

The [first-passage square argument](square/TRUE_FIRST_PASSAGE_POWER_RANGE.md) obtains Wren's stronger ordinary stage exponent for the minimum on actual prime squares, truncated at a fixed positive power of the prime scale. The [odd-base Mersenne proof](sibling/ODD_BASE_QUARTIC_MERSENNE_SIBLINGS.md) gives a strict counted sibling for every positive quartic parameter in the specified family, with an explicit meeting date and matched count of odd steps.

## Beyond the first crossing

At every surviving paid singleton crossing the [second-minimum argument](escape/SHIFTED_CORE_AND_RESIDUAL_DESCENT.md) strengthens the physical threshold to at least 12 times the least core plus one. In one residual family it produces a bad ordinary cofactor and forces the crest to be at least 432 times the least core plus 27. Another family allows removal of arbitrarily large powers of two on one valuation parity. The argument specifies which of the resulting smaller inputs are known to reach one and which inherit badness. Other residual families survive.

The [two-word exclusion](edits/REPEATED_WORD_INTERPOLATION.md) removes every infinite switching schedule between the sixfold blocks shown there at a least counterexample multiple. All 269,297 source classes have an actual smaller good companion that would grow indefinitely. Separately [ordinary finite path controls](creative/BOUNDED_RANK_LOCAL_CONTROL.md) realize every remaining extremal rank position in arbitrarily long open pieces of true Collatz trajectories. Ruling out a position in a cycle must also use the requirement that the pieces belong to that same closed orbit, or another condition beyond the local test.

## Physical escape at every valuation and a finite cycle bound near four

The [logarithmic escape proof](sibling/LOGARITHMIC_LEAST_CORE_ESCAPE.md) shows that every bad entry congruent to one modulo six below the least-core threshold of six times the core must leave in logarithmically many actual shortcut steps. It applies at every valuation and resolves one part of the valuation-two launch. The [finite cycle proof](creative/FINITE_FOUR.md) rules out an odd spread at most 3.9999 for every cycle whose least odd value is at most two to the power 65536, including cycles whose odd steps divide by eight. [Simultaneous ordinary control paths](cycles/CLASS_SEAM_CONTROL.md) expose why a local four-sum split does not settle the unlimited-height case.

The [square grade theorem](square/SQUARE_GRADE_AFTER_THE_LOW_BITS.md) controls a second stretch of real square steps conditional on the first part of the integer input, and proves two explicit prime-square early descent estimates. The [physical landing-set bound](square/SETS_OF_TRUE_SQUARE_LANDINGS.md) applies to moving sets of terminal values throughout its stated power range. The [mixed-modulus mismatch theorem](escape/DIRECTED_MISMATCH_ON_EVERY_MIXED_CLASS.md) transports the earlier two-color theorem to prescribed powers of both two and three. [Exact ordinary examples](escape/PAIRED_DESCENT_OBSTRUCTION.md) show that a finite collection of affine two-contact reductions cannot settle an entire eligible dyadic class.

## Strict fourfold spread over a specified finite range

Every nontrivial positive cycle with least odd value \(s\le2^{65536}\) must visit an odd value strictly greater than \(4s\). The [finite fourfold proof](creative/EXACT_FINITE_FOUR.md) counts the allowed physical starting integers. Two independent reviews checked the lower height certificates and the upper intervals. The replay covers 441 consecutive octaves and 97 adjoining intervals and uses the published ordinary verification below \(2^{71}\). This endpoint result uses no unreviewed irrationality-exponent estimate.

The [long continued-fraction certificate](cycles/LONG_CLOCK_EXCLUSIONS.md) separately extends the 3.9999 spread bound through \(s\le2^{93,206,697}\), the 3.01 bound through \(s\le2^{159,025,744}\), and the exclusion of the specified bounded binary PR205 branch through \(s\le2^{70,050,979}\). Its verifier compares all 19,599,474 partial quotients on two directed enclosing rationals.

## Smaller physical precursors, growing congruences and joint landing labels

If a hypothetical cycle stays below \(3.01s\), more than one in 256 of its odd sites has a distinct one-step odd precursor below its minimum. At width at most three the [weighted count](cycles/WEIGHTED_SMALLER_PRECURSORS.md) gives more than one in 192, each with its own odd ancestor divisible by three strictly below the cycle minimum. The two families together give more than \(p/96\) distinct smaller positive odd starts reaching the cycle in at most three odd transitions. The all-height conclusion uses the stated logarithm estimate.

Under the cited fixed-target and fusion inputs, the [growing-modulus proof](escape/GROWING_MIXED_DISAGREEMENT_SUPPLY.md) forces both orientations of \(q,3q\) disagreement for each eligible mixed binary and ternary class, simultaneously at a growing number of prescribed digits on the same sequence of physical scales. The [prime-square result](square/DEPENDENCE_OF_TRUE_LANDING_LABELS.md) establishes strong dependence of the first odd landing labels of a prime and its square at growing barriers. At polynomial barriers either actual label restricts the other to a list of order \((\log P)^2\) with probability tending to one. Independent draws from their actual marginal distributions land on those same lists with probability tending to zero. The result concerns the first landings above the fixed terminal region.

In the even valuation case of the [shifted-core argument](escape/SHIFTED_CORE_AND_RESIDUAL_DESCENT.md), the supplied ordinary good arm now gives a good \(P\) with \(3P\) bad at a scale shrinking relative to the original crest. This completes the physical transfer in both depth-five phases under the hypotheses stated there.

## The fourfold bound through 77 million bits and an all-height cycle exclusion

The [extended finite proof](creative/LONG_EXACT_FOUR.md) now gives \(M>4s\) whenever \(s\le 2^{77,000,000}\). The production calculation and separate clean implementation replay both completed all 75 additional intervals. Above the finite range, if \(M<3s\), the [corrected polynomial argument](creative/SIXTEEN_RESIDUAL_RANKS.md) reduces the 369 possible rank positions to sixteen. The rank is counted back from the physical label \(3s+1\).

In the bounded binary branch of PR205 at least two consecutive odd transitions must each divide by exactly two. Equivalently an actual run has at least three odd inputs. The [isolated-ones proof](cycles/ISOLATED_ONES_EXCLUSION.md) excludes the entire complementary pattern at every height using the stated logarithm estimate. Two implementations independently checked the finite phase calendars.

For sibling starts \(2n,2n+1\), the [single-substitution theorem](escape/ONE_TRIPLING_ON_EACH_NATIVE_ARM.md) gives a finite-mean procedure that couples the two paths using at most one optional tripling per original trajectory. It yields a genuine tripling disagreement on an original trajectory on all except a summably small fraction of octave ranks when the siblings have different component colors and the stated class is eligible. The oriented predecessor version has a different location guarantee. The proof imports the cited mixed-clock and scalar fusion estimates.

For the canonical Mersenne obstruction near the ternary parameter 590, the [positive smooth-source proof](sibling/SMOOTH_DESCENT_AT_THE_590_OBSTRUCTION.md) exhibits an earlier known-good cofactor meeting the putatively bad trajectory on stated residue classes. It uses explicit positive trajectories including the 1,888-step path from \(3^{266}\) to 589. The other residues still require a descent.

## Fifteen remaining positions and a smaller boundary on an original trajectory

If a nontrivial ordinary cycle dips below the factor-three spread, its largest odd state can occupy only [fifteen positions](coordinator/EXTREME_RANK_MASKS.md) before the copy of the minimum's successor. At the two outermost remaining positions both sets of extreme parities are prescribed. Every nontrivial cycle has largest-to-smallest odd-state ratio greater than three minus two to the power minus 33,554,426. A [symmetric cubic integral](coordinator/ELEMENTARY_CYCLE_CLOCK.md) supplies an elementary effective logarithm bound strong enough for this all-height argument. The [consecutive valuation-one result](cycles/ISOLATED_ONES_EXCLUSION.md) now also has a proof using the cubic and the published prime-counting bound. These two cycle conclusions no longer depend on the Woods preprint.

For any invariant binary mark, outside an exceptional set with finite sum of reciprocals, every change of mark between adjacent positive starts forces a [smaller change at consecutive integers](escape/DESCENDING_NATIVE_BOUNDARIES.md) on the stated native trajectory comparison. Its location falls by a growing multiplicative factor. This uses the earlier stochastic fusion and mixed-clock inputs. The exceptional set may contain the smallest change of mark.

## A second clock restriction, finite bounded-core alternatives and true square mergers

For a cycle below threefold spread the [inverse clock inequality](creative/INVERSE_CLOCK_GAPS.md) forces its previous continued-fraction denominator and the complementary denominator to exceed \(2^{-23}p^{5/6}\), where \(p\) is its odd period. It also rules out unusually close small-denominator approximations to the inverse rank rotation. The proof follows one actual chronological interval between exceptional dates.

If \(3q\) is the least bad multiple of three and its bounded PR205 cycle attracts no positive ancestor with smooth core below \(q/3\), the [four-segment count](cycles/CORE_FOUR_SOURCE.md) gives \(p\ll_\epsilon s^{0.30+\epsilon}\). The previously kernel-rebuilt exponent-three theorem then permits only finitely many such cycles. Its largest possible minimum is unknown. A [separate count](sibling/MANY_THREE_STEP_CRESTS.md) shows that a long binary cycle in the specified strip, with runs of at most three odd steps, needs polynomially many distinct three-step crests. At global least-core valuation two each such crest gives an actual \(a\) for which \(a,3a,9a\) reach one while \(27a-1,27a\) miss it.

At a moving barrier the [square landing proof](square/COALESCENCE_AT_THE_TWO_TRUE_LANDINGS.md) bounds the marginal entropy deficits by a constant. With probability tending to one, each raw landing of a prime and its square has a counted merger with the integer predicted from the other landing and their two true clock differences. The pair's two components may still differ. This uses the stated ordinary first-landing, prime comparison, and growing-block merger theorems.

## Beyond fourfold spread and positive fifth variation

Every nontrivial ordinary cycle has an odd member greater than \(4.0001s\) if its least odd member \(s\le2^{77,000,000}\). In the band \(2^{8192}\le s\le2^{70,000,000}\) an odd member exceeds \(4.1s\). The [three-grade source count](coordinator/BEYOND_FOUR.md) includes arbitrary native division exponents. It counts the extra physical grade in the angular arc where that grade can occur. The finite lower-height proof uses the published convergence verification below \(2^{71}\).

For the last eight of the fifteen candidate positions for a cycle below threefold spread, [positive fifth variation](creative/POSITIVE_FIFTH_VARIATION.md) requires \(s>2^{-120}p^5\) and constrains the inverse rotation at the same time. The [binary three-sum path argument](edits/BINARY_THREE_SUM_PATH_BOUND.md) improves the specific counting rate used in the unrestricted tag problem to less than .55512. These estimates still allow cycles.

Under the cited first-entry, distribution and fusion estimates, [squares along an actual prime trajectory](square/SQUARES_ALONG_THE_ACTUAL_ROOT.md) reach the same selected target at precisely related times and odd grades. The [subpower descendant result](square/SQUARES_TO_SUBPOWER_ROOT_HEIGHTS.md) gives arbitrarily large primes \(p\) whose squares reach one, with an unbounded actual descendant \(x=p^{o(1)}\) whose square also reaches one. The underlying root trajectory can still have an unknown minimum.

## Seven positions using the external effective clock and an explicit core deadline

Under the cited Woods two-logarithm bound, a cycle whose greatest odd state is below three times its least odd state can have that maximum only [one through seven positions](creative/FOURTH_DIFFERENCE_CODE.md) below the copy of the minimum's successor. The [finite spectral bound](coordinator/DILATED_FOURTH_DIFFERENCE.md) and [integer entropy estimate](edits/INTEGER_ROW_ENTROPY.md) show that positions eight through fifteen would require more different ordinary integer labels than the physical clock permits. The earlier fifteen-position result uses the elementary clock. All seven surviving positions and wider cycles remain open.

In the valuation-two PR205 least-core branch, a [direct integer ancestor count](cycles/TERNARY_CORE_CLOCK.md) excludes the bounded alternative through \(s\le2^{108,237,616}\). An actual first crossing of \(6q\), or the first repetition if the path remains bounded, takes \(O(q^{377/(768\log_23)})\) shortcut steps under the stated ancestor floor. The finite path count and crossing deadline use no Subspace Theorem. The upper height for all remaining bounded cycles is still ineffective.

## Strict threefold spread at all heights

Every hypothetical nontrivial ordinary positive cycle has an odd member greater than **three times** its least odd member, under the effective two-logarithm estimate cited in the [strict threefold theorem](creative/STRICT_PHYSICAL_THREE.md). The proof follows five successive true odd transitions next to the physical minimum and maximum. Ten fifth differences give incompatible requirements on the same integer tags. A 1.3 MB compressed proof and a standalone C++ unit-propagation checker certify the finite contradiction. Equality is impossible because a cycle cannot contain an odd multiple of three. The [general fifth-difference proof](edits/JOINT_FIFTH_MASKS.md) supplies the required integer entropy and variation estimates.

For the specified depth-six least-core crossing, the [positive translated starts](sibling/DEPTH_SIX_POSITIVE_TRANSLATE.md) give \(R\ge64u-5\). At the indicated three valuations the smaller cofactor \(D<u\) has \(54D+1\) bad despite the bare and negative-translate towers being good. Its high \(v_2(D+1)\) cases are excluded by an actual positive trajectory.

## Direct arithmetic proof of strict threefold spread

The [single-profile logarithm estimate](coordinator/SINGLE_PROFILE_CYCLE_CLOCK.md) supplies the period bound needed in the [strict threefold proof](creative/STRICT_PHYSICAL_THREE.md). It uses the Woods integral construction and published prime-counting bounds. The integer sieve joined 401,606 cells, and the final information inequality has more than 33,621 bits of margin. Woods' stronger all-height estimate is now an alternative input.

The [occupation count](coordinator/PHYSICAL_OUTLIER_OCCUPATION.md) and [open-trajectory displacement](coordinator/OPEN_RETURN_DISPLACEMENT.md) include finite replay status. Two proposed prime-square extensions have their review status recorded with the [paired prime merger](square/TWO_PRIMES_AND_BOTH_TRUE_SQUARES.md) and the [infinite-ray construction](square/PHYSICALLY_MATCHED_PRIME_SQUARE_RAYS.md).

## A fixed improvement above three and a smaller bad ancestor

The [four-sum proof](edits/FOUR_SUM_CORRECTION.md) gives **M > 3.159s at every height** for the greatest and least odd members of a hypothetical nontrivial cycle. An actual label modulo 36 determines a bounded correction to the sum of four labels. The corrected integer sums, the sparse recurrence estimate, and the single-profile clock exclude the entire interval of ratios. The [occupation calculation](coordinator/PHYSICAL_OUTLIER_OCCUPATION.md) also completed its wide finite lattice cover. On the band from 2^8192 through 2^68,500,000, more than one in 8,192 odd cycle states would have to exceed 4.1 times the least odd state.

In the bounded PR205 alternative the [corrected ancestor calculation](creative/CORRECTED_CREST.md) forces an actual ancestor with smooth core below 5q/14, where 3q is the least bad multiple of three. If 9u is bad for the globally least bad core u, this leaves 14/5 < q/u ≤ 3. At a first shifted crossing of depth five the [physical thirteen-step merger](coordinator/FIRST_DEPTH_FIVE.md) excludes all exponents below five and the secondary valuation eight at exponent five.

The [shrinking-arc proof](coordinator/SHRINKING_FOUR_SUM_ARC.md) strengthens this to \(M>(256/81)s-16s^{247/250}\). A root of unity of multiplicity \(t\) forces at least \(t\) other exponents into the class of any chosen support exponent. This cuts the sparse-recurrence amplification to seven factors and makes the physical residue argument work on a shrinking interval of ranks. The [finite four-sum code estimate](creative/BINARY_FOUR_SUM_PATH_BOUND.md) pays for that smaller interval.

On an ordinary segment in a strip of ratio 3.15, the [open four-sum argument](coordinator/OPEN_FOUR_SUM_RETURN.md) controls genuine returns along a continued-fraction denominator. Above 256/81, the [eight-path construction](coordinator/FOUR_SUM_LEAK_ABOVE_THE_BOUNDARY.md) breaks the mixed-row inequality even with any prescribed number of later matching four-sums. It shows where the cycle proof needs a condition connecting the eight columns over a full orbit.

The [valuation-two crossing](sibling/VALUATION_TWO_NONSINGLETON_CROSSES.md) excludes the entire nonsingleton first-exit case for a bounded least-tripling orbit. The [trimmed spread estimate](edits/TRIMMED_PHYSICAL_SPREAD.md) gives an actual site-count result even when one chooses the interval after seeing the cycle.

For the full bounded valuation-two case the [convex lattice argument](cycles/CONVEX_GAP_PERIOD.md) improves the odd-period exponent to less than .243 and excludes every least odd state through \(2^{137,900,000}\). The open gap is between the resulting upper period exponent and the roughly .198 lower clock exponent. The [synchronized-pair result](creative/SYNCHRONIZED_ORDINARY_GAPS.md) supplies many disjoint pairs of actual odd sites with one common large difference on any remaining candidate.
