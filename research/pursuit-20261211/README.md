# Ordinary Collatz proof attempts, 11 December 2026

**OPEN.** For the shortcut map on positive integers, the target is that every orbit reaches 1. The even branch sends x to x/2 and the odd branch sends x to (3x+1)/2.

Start with [the status and review guide](STATUS.md) for the strongest bounds, their dependencies, and the exact estimates still needed.

This branch begins at main `ab7a62cbbb83860ea9436c5d3cf6cf7ce501066a`. It keeps the following questions separate.

* Can an ordinary least counterexample survive all visits to a short interval above a power of two? Entering the interval alone would leave the descent step open.
* Can the boundary of the mixed binary and ternary representation force termination without bounding the length of a carry in advance?
* Can one rule out a nonconstant invariant on the actual positive integers? A zero-density exception still matters.
* Can the complete cycle denominator divide the ordinary numerator when extensive parts of the valuation word repeat? The arithmetic investigation starts with [the exact block equation](arithmetic/BLOCKS.md).

## What period bound survives a small fraction of excursions above fourfold spread?

[Four rounds of pairing](independent/Independent12Axes.md) gives a proposed upper exponent below 0.393, using the Subspace Theorem input of [Directions](descent/DIRECTIONS.md). The [finite certificate](independent/Independent12Axes.lean) checks the moment and exponent inequalities. An exponent below one third would be needed for the stated route to exclusion.

## Does averaging over dates leave a diffuse contribution?

[The rotated average](weights/SCENERY.md) uses the separate conditional trit law of the fair process. Every exception gives a positive Haar contribution in each proposed averaged limit. Under universal arrival the limit is singular. [Overlap](weights/OVERLAP.md) quantifies how much two refined tables can share. [Lean](weights/Weights12Scenery.lean) checks weighted counts and passages through record levels.

## Does a limit of rational trit tables retain information on individual starts?

[Rotated clocks](measure/ROTATED_CLOCKS.md) proposes a dichotomy for the full conjecture. Every positive start hitting 1 gives convergence in total variation of the full measures. Even one missed start x gives a continuum of weak limit points separated by at least \(1/x^2\) in total variation. Equation (7) is an open upper-bound target at each fixed trit depth. [Lean](measure/RotatedClocks.lean) checks the integer correspondence, cutoff and clock alternative.

## Can an irrational ternary map preserve part of a tilted address law?

[All ternary maps](measure/TERNARY_RIGIDITY.md) proposes that every affine overlap at or above the zero-drift bias comes from a rational word replacement. For each fixed positive overlap size there are only finitely many affine isometries above it. A nonlinear polynomial gives mutual singularity. [Lean](measure/AffineReturns.lean) checks the integer and elimination steps for recurrent maps.

## Can one identify the least ten ancestors of an actual high endpoint?

[The ordered list](orbit/LOW_ANCESTORS.md) gives an affirmative written argument for a positive proportion of starts at prescribed high odd count in the stated time range. Every joining date is allowed. These starts subsequently fall below the section. [Lean](orbit/Orbit12Low.lean) verifies the word insertion and comparison steps.

## Could a single fixed real interval detect every kind of exception?

[Fixed positive gaps](weights/PHYSICAL.md) gives a proposed trichotomy for a nonnegative rational sum over words. A gap in the phase support of the basin of 1 separates it from both an escaping component and any second cycle. The upper estimate there remains open. [Lean](weights/Weights12Physical.lean) checks the obstruction to commensurate lap lengths and a finite avoidance result.

## Can one still decode a ternary address at zero drift?

[Critical records](measure/CRITICAL_RECORDS.md) extends the rational affine classification to bias \(\log_3 2\). Comparing both running maxima at matched odd counts recovers the two clocks within \(O(\log N)\) at a record. For the identity map the proposed recovery error for h outer letters from \(2N\) trits is \(O((\sqrt h+\log N)/\sqrt N)\). [Lean](measure/CriticalRecords.lean) checks the slot and interval counts.

## How far away can all other ancestors be?

[Strict comparisons](orbit/ANCHORS.md) constructs sets of words of positive probability at every bias above the zero-drift threshold. They are strictly optimal at the fixed trits 0 and 1. At finite prefixes, actual lifts have an explicit gap to other ancestors for the indicated range of odd counts. [Lean](orbit/Orbit12Anchors.lean) checks the offset and comparison arithmetic.

## Which rational changes preserve part of the trit law?

[Affine comparisons](measure/AFFINE_CUTS.md) proposes an exact criterion for biased addresses with positive logarithmic drift. A rational affine transform can have a nonsingular overlap only by replacing one finite outer word by another and retaining the tail. The argument gives exponential separation for a growing set of maps. [Lean](measure/AffineCuts.lean) checks the affine identities. A nonzero integer translation always gives mutually singular laws.

## How many pairs of disjoint digits would a fourfold cycle need?

[Counting rectangles](independent/Independent12Rectangles.md) gives lower bounds on the number of pairs of integers whose two nearest-integer recursions never use the same letter at a nonzero digit. The required counts apply to almost every starting phase and also to one deterministic choice. [Lean](independent/Independent12Rectangles.lean) checks the propagation through a single common calendar. The upper bound that would exclude the cycles remains open.

## What happens at a fixed ordinary input?

[The inverse maximum](measure/MAX_TAIL.md) proposes an exact quadratic tail with positive constant for the best multiplier at a Haar ternary point. [The cut at a fixed integer](measure/TRIT_CUT.md) applies it with **the actual binary word held fixed**. At a hypothetical escape, the leading coefficient for variation of the trit input above depth N is the sum of squared height ratios of all odd members in a single grade, times a universal constant. These coefficients are summable in N. The proof accounts for overlaps by comparing with one late terminal at a time. [Lean](measure/TritCut.lean) checks the finite arithmetic of the cut.

## What if a competitor can use any odd count?

[All clocks](measure/ALL_CLOCKS.md) compares against **all** paths to the same terminal at **any** future date. On the ordinary diagonal, finiteness of a binary series K is equivalent to escape. For any fixed binary word with finite K, the proposed Hausdorff dimension of ternary inputs allowing arbitrarily many extra odd moves at a gain is \(H_2(1/\log_2 3)\). For independent biased bits and Haar ternary input, positive probability remains of passing every comparison. [Lean](measure/AllClocks.lean) checks finite arithmetic in the proof. The diagonal problem remains open.

[The shortest clock spectrum](orbit/SPECTRUM.md) identifies the proposed critical bias for saving a positive fraction of time at the same odd count and counts the surviving starts on every translated dyadic interval. It uses the two outside inputs linked there.

[The pair count](weights/PAIR_CHECK.md) and [Lean proof](weights/Weights12Pair.lean) check the fixed-count arithmetic in the profile energy argument below.

## What controls the one-sided bias?

[Balance](weights/BALANCE.md) constructs a distribution invariant under multiplication by both two and three. Its two orientations at zero detect the difference between the ordinary convergence question and the unconditional obstruction on negative inputs. [Profile energy](weights/PROFILE_ENERGY.md) proposes \(\sum_{1\le c\le2^n,\,(c,6)=1}|G_c|^2\ll\sqrt{n\log(2n)}\) for the primitive profile constants. This mean square estimate has yet to decide the positive orientation.

## Do unequal rank intervals always compare the same way?

[The sign result](independent/Independent12Sign.md) extends strict convexity to unequal adjacent intervals of ranks. In the proposed theorem, on every sufficiently short packet of a fourfold cycle, the lengths compare according to the ideal geometric sequence, up to a specified set of possible ties. [Lean](independent/Independent12Sign.lean) checks the sign alternative with a finite separation hypothesis on the rank rotation.

## Can one force descent by finding a shorter walk?

[Shortest walks](orbit/CLOCKS.md) relates escape to all-time survival of two tests. Every prefix must have multiplier at least one and admit no shorter path to the same terminal with the same odd count. A positive integer passing the two tests forever would escape. The proposed converse selects a start minimizing a corrected height. The note shows why a count of formal survivors faces a limit. Adding the shortest-path test still allows the full Hausdorff dimension permitted by the multiplier test. [Lean](orbit/Orbit12Clocks.lean) verifies finite rival, repair and counting steps. The infinite and probabilistic arguments are written mathematics.

## Which decay rate would give a worst-case time bound?

[The finite gap test](measure/GATE.md) gives [Lean equivalences](measure/Gate.lean) for arrival of every integer and for a uniform logarithmic time bound. For the corresponding right-hand residue count the proposed written argument identifies **all positive moments** of the odd stopping time with weights \(x^{-2}\). Any exponential saving in the normalized count would force logarithmic stopping time, and even a vanishing factor would prove universal arrival. No such saving is assumed.

## How many exceptional translates could remain?

[Odd counts on translated intervals](weights/WINDOWS.md) proposes a concentration inequality in the center at the critical input size and beyond. It also shows how any one exceptional interval forces many more by approximate periods. The negative integers already realize the exceptional scale. Controlling the specified interval on the positive side is the open step.

## Can three ranks give a stronger bound?

[Encoding the second difference](measure/TRIPLE_CODES.md) improves the convexity argument below to **0.43355** without the Subspace Theorem. The earlier [repeated differences argument](descent/DIRECTIONS.md) gives the stronger exponent below 0.397 with that theorem. At the end of a short time interval, the three final labels need only supply a small integer because the linear part cancels. Their tags can then be recovered up to a common offset by decoding backwards. [Lean](measure/TripleCodes.lean) checks the ambiguity tables, paired congruence and cubic bound. The sampling, entropy argument and application to cycles are written mathematics.

## What period is possible at exactly fourfold spread?

[A short interval with unique differences](measure/LOCAL_SIDON.md) combines strict convexity from this pass with the earlier prefix entropy bound. The proposed consequence for any primitive cycle with minimum s and all odd members below \(4s\) is \(p\le s^{0.48451}\) eventually, where p is its odd period. [Lean](measure/LocalSidon.lean) verifies the short interval, its Sidon property and the implication for tags under the finite lifted hypotheses. This still permits periods above the known lower range.

## How fast could the trit density increments decay?

[Separated inverse paths](independent/Independent12Separated.md) retains the exponential competition bound on all long subwords of a large family. [Eigenfunctions and increments](independent/Independent12Disk.md) uses those families to propose Hölder eigenfunctions of the trit averaging operator throughout the open disk of radius \(0.94650457\ldots\), and a matching obstruction to fast convergence in mean absolute value. Both notes depend on the exponential comparison below. They concern the random trit operator.

## How large can a competing predecessor be?

[Competing inverse branches](independent/Independent12Exponential.md) starts with independent geometric gaps of positive logarithmic drift. With exponentially high probability, **every** alternative inverse word of at most the same depth, reaching the same ternary cylinder with a different final gap, has an exponentially smaller multiplier. The proposed proof uses the late-merger estimate in PR231. It applies to every ordinary lift of a successful finite word and leaves the issue of a single infinite trajectory unresolved.

## What would a cycle confined below four times its minimum look like?

[Strict convexity at fourfold spread](orbit/ORDER.md) folds each odd member into the interval from twice to four times the minimum. For a sufficiently large minimum, the proposed theorem forces the gaps between the sorted folded values to grow strictly, even across the wrap where the scale doubles. The [finite theorem in Lean](orbit/Orbit12Order.lean) takes the order, the exact tagged recurrence and a condition on the visits to the cut as hypotheses. The reduction from cycles and the logarithmic estimate are on paper.

## What happens if a grid denominator changes by one?

[An isolated denominator](weights/MESH.md) constructs a finite parity count whose mean tends to zero or one on a dyadic grid according to the fate of an individual odd start. It proposes superpolynomial decay for **every** nonzero integer perturbation in an exponentially long range on either side, using the proportional source comparison in PR231. A real displacement of order \(2^{-28d^2}\) can already change the answer. The missing upper bound at the exact denominator remains open.

## Can one compare the middle two weights?

[Adjacent central weights](measure/SPLIT_CLOCK.md) cuts the word problem down to the two middle layers of the binary cube of dimension \(2v^2+1\). In a short residue interval the heavier layer would have to win by a relative margin of order \(1/v\) for **every** sufficiently large v if even one start failed to converge. Equivalently a one-sided estimate at the constant \(1/2\) on just one layer would suffice. The [Lean file](measure/SplitClock.lean) checks the interpretation on actual signed trajectories and the finite formula for the difference between the middle layers. The asymptotic analysis is written mathematics and the required inequality remains open.

## How far beyond the first fair bits does a bias appear?

[The mesh clock](measure/MESH_CLOCK.md) studies the mean excess of odd over even inputs in the first \(N+m\) steps from positive numerators through \(2^N\) with denominator \(3^{N/2}\), N even. The first N parities are [exactly fair in Lean](measure/MeshClock.lean). The proposed estimate for \(m\to\infty,\ m=o(\sqrt N)\) is \(O(m^2/\sqrt N)\). A single positive counterexample would attain this order, while universal convergence would give little-o. The proof retains the count at time N in the approximation by the one-sided Fourier profile.

## How soon must an ordinary orbit enter the interval?

[The short window argument](arithmetic/SHORT_BAND.md) and [Lean proof](arithmetic/ShortBand.lean) sharpen the earlier bounds here to 167 odd departures from every positive start and 52 anywhere on an orbit avoiding 1. The change in height across visits remains open.

[Individual weight estimates](arithmetic/SLICE.md) refine the counting approach below and locate the central peaks that would have to persist for a counterexample.

## Is counting the occupied residues enough?

[Consecutive weights at an identical offset](arithmetic/RUNS.md) uses two mergers of ordinary neighbors to lower the number of ones by one while keeping the entire affine offset unchanged. It gives a proposed \(O(j^{-1/2})\) bound on the fraction of occupied residues in the short interval of [Residual](symbolic/Symbolic63Residual.md). A little-oh improvement even on a subsequence would be equivalent to Collatz. One can restrict to the maximum over individual weights in \([64.1j,64.6j]\) for words of length \(128j\). [Lean](arithmetic/Runs.lean) checks the word replacement, including the arbitrary common suffix.

## What is the reciprocal moment before the cutoff?

[Least positive odd lift](symbolic/Symbolic63Baseline.md) proposes a linear asymptotic including the constant term for the unregularized reciprocal. A positive cutoff at different exponential rates separates the contributions from cycles. An upper estimate at one rate remains open. [Lean](symbolic/Symbolic63Baseline.lean) checks the least representative and the tail inequality.

## Can one exceptional date be ignored in the cycle argument?

[One date with three tags](descent/SEAM.md) constructs four genuine finite segments for which agreement of pair sums on both sides of a short interval fails to imply agreement inside it. [Lean](descent/Direct63Seam.lean) verifies the finite table. A common cycle for the four segments is not asserted.

## Are many paths with the same endpoint enough to detect escape?

[Reflected trajectories](pointwise/Pointwise63Reflected.md) proposes that an escape forces large concentrations on finer ternary grids at almost all dates. The corresponding number of coincidences for the map taking the odd part of \(3x-1\) already occurs for the ordinary cycle of 1. The real weight in the test is essential. [Lean](pointwise/Pointwise63Reflected.lean) checks the signed path comparison and integer part.

## What changes if the same binary residues are counted on opposite sides?

[Two sides of one interval](arithmetic/SIDES.md) proposes that the difference of two word counts, averaged over one factor of \(4/3\) in the interval length, recovers the density of all starts reaching 1. Varying the exponential rate instead yields a decreasing step function with a jump at every distinct cycle rate. [Lean](arithmetic/Sides.lean) checks the finite lifts and exponential separation. The distributional argument uses the finite gap law below and the proposed stationary density theorem.

## How close to four can the threshold be taken?

[Entropy of the ordered differences](descent/PREFIX_SPREAD.md) strengthens the cycle estimate below. The proposed number of odd visits above \((4-s^{-0.01})s\) exceeds \(s^{0.0036}\) for sufficiently large cycle minimum s. At a fixed ratio below four the exponent improves to \(0.0136\). There is also an estimate on finite distinct segments independent of a cycle. [Lean](descent/Direct63PrefixSpread.lean) checks the letter frequencies, the signed digit step and the numerical margins.

## Can rare high multiplicities account for the entire obstruction?

[Multiplicity of a binary residue](symbolic/Symbolic63Residual.md) counts words at a uniformly chosen residue in a short interval. The proposed count tends to zero in probability. Its expectation tends to the sum of f over odd starts avoiding 1. Any counterexample would force multiplicity at least \(c\sqrt j\) on a fraction at least \(c/\sqrt j\) at **every** sufficiently large depth j. [Lean](symbolic/Symbolic63Residual.lean) checks the congruence, distinctness at fixed count and the finite concentration inequality. Ruling out that much concentration remains open.

## Can one detect a single orbit escaping to infinity?

[One bit and one divisibility test](pointwise/Pointwise63Plateau.md) looks at the affine offset B of \(m=128d\) fair bits. Require bit m of B to equal one and its lower m bits, taken as an integer, to be divisible by \(3^d\). The proposed limit of \(3^d\) times this probability weighs exactly the escaping starts. A fixed real window suffices. The same limit persists over a growing range of translations outside an exceptional set of dates. [Lean](pointwise/Pointwise63Plateau.lean) checks the tests and a counting inequality. Proving that this limit is zero would still leave the question of additional cycles.

## What does the finite sum look like just below 1?

[One logarithmic interval](arithmetic/ANNULUS.md) computes a proposed limit from j independent geometric gaps, with a congruence at 1. In a factor-\(4/3\) interval of distances below 1, weighting by reciprocal distance gives a limit of \(\frac12\ln(4/3)\) times the density of starts reaching 1. Removing that weight and counting the entire interval up to a cutoff gives a nonconstant logarithmically periodic profile with mean half the density. [Lean](arithmetic/Annulus.lean) checks the finite identities. This argument avoids the real density theorem, using cancellation in fixed residue classes, ternary smoothing and first-visit geometry. The sharp lower bound remains open.

## How often must a cycle rise to nearly four times its minimum?

[Signs and short recurrences](descent/PARITY_RANK.md) proposes that for every fixed \(R<4\), a cycle with sufficiently large minimum s must have more than \(s^{0.002}\) odd states above \(Rs\). A collision between two sums of words gives a recurrence, whose specialization at minus one has very small Mahler measure. Lifting from signs to the original words constrains the possible periods. [Lean](descent/Direct63ParityRank.lean) checks the sign lift, the transfer and the numerical margins. The proof uses two external number-theoretic results and does not exclude cycles with many larger visits.

## Could a single light residue class certify universal convergence?

[Conditioning at an integer](symbolic/Symbolic63Singular.md) gives a proposed recovery of the integer, a power of two and the whole reverse path almost surely from one ternary observation. At resolution r each law loses \(\frac12\ln r+O(1)\) of entropy relative to the uniform distribution. [Lean](symbolic/Symbolic63Singular.lean) checks the finite path and clock comparisons.

Mix the observations \(x-Z\) at odd x with weights \(2f(x)\). Condition on j leading ternary zeros and multiply by \((4/3)^j\) to obtain \(V_j\). [The average through time N](arithmetic/SHELLS.md) proposes that a single counterexample forces the average to dominate a fixed positive fraction of the uniform law on every grid with \(3^r=o(N)\). A single cell of mass \(o(3^{-r})\) along a subsequence would suffice for the conjecture. [Lean](arithmetic/Shell.lean) verifies the sweep through unit residues. [Successive observations](pointwise/Pointwise63Tangent.md) proposes that even zero lower mean variation at each fixed depth would suffice. [Lean](pointwise/Pointwise63Tangent.lean) checks the finite variation argument. Both estimates needed to conclude universal arrival are open.

## Can the missing integer be recovered from a finite observation?

[Decoding a common integer translation](arithmetic/DECODER.md) proposes that the fractional part of R and the residue of \(Z-\lfloor R\rfloor\), both to precision n in the respective bases, determine the integer part with average error \(O((\log n)^2/n)\). Pairing possible lifts within a single cell controls the total ambiguity over all translations. [Lean](arithmetic/Decoder.lean) checks slice uniqueness and the affine comparison. The entropy and collision estimates require written inputs.

## Can a clock shift on a rational grid be ignored?

[Multiplication by a power of two](pointwise/Pointwise63MeshJumps.md) proves a proposed obstruction to that shortcut. For every nonconstant binary label on odd outputs, the mean disagreement through \(\sqrt m\) doublings on a mesh with denominator \(3^m\) cannot decay at any polynomial rate. The result includes labels that need not be invariant. [Lean](pointwise/Pointwise63MeshJumps.lean) checks the path splitting and the mass contributed by units. The limiting estimate uses the joint approximation below.

## Does the elapsed time reveal the intermediate rational label?

[Endpoint and elapsed time](symbolic/Symbolic63Conditioning.md) proposes a joint approximation by a product law after k odd steps when the assigned denominator is \(3^r\) with \(r\ge3k/2\). It allows a different exceptional set of endpoints at each time. The elapsed time and endpoint together still give the source modulo \(3^{r-k}\). This is a written extension of the real mixing estimate.

## What happens when all the denominator factors have been removed?

[Real mixing and rational meshes](symbolic/Symbolic63Meshes.md) proposes convergence in total variation for smooth densities under independent geometric gaps and for the integer reached from an odd numerator over \(3^r\) after r odd steps. Its law in the stated range approaches \(2f(y)\) on odd y, where f is the real density. This gives both contributions to the one-sided parity profile. [The transition at numerator size \(4^r\)](arithmetic/TRANSITION.md) proposes the full distribution across the critical window and the leading change from doubling the numerator scale. The two odd residue classes modulo four remain distinguishable to order \(r^{-1/2}\). [Lean](arithmetic/Transition.lean) checks the correspondence between gap words and input labels. These are rational starts, and the limiting distribution of the first integer does not determine its long-run fate.

## Could a cycle have a nearly constant correction to its rotation?

[Discrepancy of a cycle](descent/DISCREPANCY.md) examines cumulative deviations of the normalized reciprocal states from their mean. The proposed bounds prevent these sums from concentrating in a short interval when most states are near the minimum. [Lean](descent/Direct63Discrepancy.lean) checks the residue rule and numerical inequalities. The Diophantine hypothesis and estimates on exponential sums are outside Lean. Excluding the large fluctuations allowed by this argument remains open.

## Can the full problem be tested at one point?

[The cell at 1](arithmetic/DIAGONAL.md) counts binary words with an offset close to a power of two in both the real and ternary metrics. The proposed normalized count has a limit in \((0,1/2]\). Its deficit from one half is exactly the sum of the real density over all odd starts that never hit 1. [Lean](arithmetic/Diagonal.lean) checks that the ternary congruence gives a positive odd source following the prescribed gaps and verifies the necessary scale bound. The analytic input is the density theorem below. We do not know how to show that the limit is at least one half.

## Can a small number of neighbor disagreements be isolated in scale?

[Propagation across octaves](pointwise/Pointwise63Rigidity.md) studies binary labels that are constant along every orbit. Multiply the fraction of disagreements between neighbors at binary length j by \(\sqrt j\). The proposed inequalities imply that if this goes to zero at selected lengths, it must also do so uniformly at all lengths comparable to those. [Lean](pointwise/Pointwise63Rigidity.lean) checks the finite second moment. This does not yet settle the behavior of the basin of 1.

## What does the real density look like at individual points?

[A bounded density with an exact tail](arithmetic/DENSITY.md) develops the square-integrability estimate below. The proposed density is continuous and strictly positive at every positive integer. Its discontinuities are exactly the affine images of zero, including zero, and \(x^2 f(x)\to 1/(3\ln3-4\ln2)\). Too many nearby offsets at many different scales would contradict the sparsity of their binary expansions. [Lean](arithmetic/Digits.lean) checks the binary weight and borrowing inequalities. The pointwise and renewal arguments are written.

## Is there a nonzero Fourier profile?

[Testing both sides of a lattice point](symbolic/Symbolic63Profile.md) proposes that the profile constant of [Paper 95](https://rstation.ai/problems/collatz/papers/95) is nonzero for some fixed c coprime to six. It would follow that the largest normalized Fourier coefficient of terminal parity has order at least \(n^{-1/2}\). Negative integer orbits give the strict sign for one side. For the other, a nonnegative limit superior after division by \(n^2\) would imply that all positive starts reach 1. [Lean](symbolic/Symbolic63Profile.lean) checks the finite transport and product inequalities.

[The density of the real coordinate](arithmetic/OCTAVE.md) proposes that the stationary real law has a square-integrable density with Fourier tail smaller than any inverse power of the log of the frequency cutoff. Applied to rational grids of denominator \(3^r\), this bounds the integer reached at the r-th odd departure in probability, uniformly over r. It gives the converse in the test above. [Lean](arithmetic/Octave.lean) checks offset separation and grid arithmetic. Both notes require the shifted square sum in Profile §4, whose proof and renewal inputs need review. The required lower bound on the positive-side sign remains open.

## Could large Fourier values hide among rare frequencies?

[Short progressions](descent/PROGRESSIONS.md) bounds the mean multiplicity of overlapping frequency intervals used in the cycle argument. It gives a power saving on shorter progressions by packing products of close rational approximations. [Lean](descent/Direct63ClusterBins.lean) checks the rational spacing bound. The stated Diophantine input is external. The estimate does not prevent most of the Fourier mass from lying on a sparse set.

## Can the question be stated using only powers, subsets and residues?

[Initial interval of a permutation](arithmetic/WORD_TEST.md) For \(4^m 3^n\le4^n<4^{m+1}3^n\) the proposed criterion counts subsets of n bit positions satisfying a single residue inequality. This is exactly the count of odd results after n steps from all m-bit inputs. A missing density h would force a gap above one half of at least a constant times \(h^{3000/61}\). [Lean](arithmetic/WordTest.lean) proves the finite congruence and count identity. The power bound uses the written equal-weight argument and the fixed floor estimate. The signed Fourier sum in §4 is open.

## What would the full terminal distribution look like on an escape?

[Arrival in a fixed cell](pointwise/Pointwise63Arrival.md) conditions on the exact signed time and odd count of an escaping component. It gives a proposed approximation of the entire distribution of states at a prescribed time grade and uniformly thereafter. The proof is a written consequence of the estimates below.

[Pair of signed clocks](pointwise/Pointwise63Profile.md) gives a proposed formula for any fixed number of terminal bits in one escaping component near the expected arrival time. The formula averages the bits of one trajectory against a distribution of real corrections. The support contains at least two distinct phases, giving a second proof of the strict gain in the equal-weight test below. [Lean](pointwise/Pointwise63Profile.lean) checks the finite recursions and sign identity. Estimating the full signed sum still requires information about that ordinary trajectory.

## Do negative fluctuations identify the cycles?

[The count of odd departures](arithmetic/LOWER_TAIL.md) Near \(X=(2/\sqrt3)^n\) a sufficiently large deficit \(n-2Q_n(x)\) proves that x has already repeated a state. [Lean](arithmetic/LowerTail.lean) proves the finite certificate. The proposed limiting probabilities on the negative side give a mixture of normal tails with one scale per distinct cycle odd fraction. At deviations \(a_n\sqrt n\) for \(a_n\to\infty\) as large as any fixed multiple of \(\sqrt{\ln n}\), the ratio to the corresponding fair-binomial tail tends to the density of the basin of 1. The distributional assertions use written transfer and density arguments. Proving ratio one remains open.

## Can we just count the odd results?

[Equal weights at a single time](pointwise/Pointwise63Critical.md) Put \(X=(2/\sqrt3)^n\). Count the integers \(X\le x<3X\) for which \(T^nx\) is odd. The proposed theorem says the fraction tends to one half under Collatz and has limit inferior strictly above one half given any counterexample. The two parts of the interval can give exact cancellation at the worst allowed odd frequency of an escape. To rule that out the proof constructs two families on opposite sides of \(2X\) that reach the **same** escaping state at the **same** time. [Lean](pointwise/Pointwise63Critical.lean) checks finite steps including separation, equal signs and the strict gain. The transfer, limiting estimates and simultaneous arrival counts are written. We have no proof of the upper bound on the odd fraction.

## Is one interval near the expected arrival time enough?

[Critical terminal parity](arithmetic/CRITICAL.md) Take \(X=(2/\sqrt3)^n\), sample \(X\le x<3X\) in proportion to \(1/x\) and test if \(T^n x\) is odd. The proposed answer tends to one half if every start reaches 1. A single failure forces a limit inferior strictly above one half. This tests starts all of comparable size. [Lean](arithmetic/Critical.lean) checks the key finite averaging identity and positive half of the variance. The written argument uses the harmonic criterion and a random walk on logarithms. The missing estimate is the upper bound on the chance of an odd result.

## How long can a start avoid all the orbits out of a finite initial interval?

[Whole-orbit avoidance](symbolic/Symbolic63Avoidance.md) proposes a matching lower bound for the question in [Paper 176, §5.5](https://rstation.ai/problems/collatz/papers/176). With odd starts weighted by \(1/x^2\), condition on avoiding every orbit from \([1,M]\) through time \(k=\lfloor\log_2 M\rfloor\). The proposed fraction still avoiding them s steps later is of order \(\rho^s\) with \(\rho=0.96590\ldots\), through a small constant times \((\ln k)^2/\ln\ln k\). It also controls the mass entering at the next exact step. [Lean](symbolic/Symbolic63Avoidance.lean) checks the paired congruence and prescribed prefix. The Fourier extension and counting argument need review.

## How much harmonic mass has reached 1?

[Harmonic mass by time n](arithmetic/DELAY.md) Subtract the sum of \(1/x\) over starts reaching 1 by time n from \(\tfrac12 n\ln(4/3)\). The proposed result is that this difference either converges or tends to positive infinity. In the first case every start reaches 1. In the second, the unnormalized one-bit sum below must also diverge to positive infinity. The proof gives a positive kernel and charges a deduction to each start at most once. [Lean](arithmetic/Delay.lean) verifies the stopping and kernel identities. The limiting estimates are written. Sublinear growth of the difference is open.

## Would one final parity bit settle the entire question?

[One terminal bit](arithmetic/ONEBIT.md) Weight \(1\le x\le2^{n+1}\) in proportion to \(1/x\). If every positive integer reaches 1, the proposed probability that \(T^n x\) is odd tends to one half. If a single positive counterexample exists, **the limit inferior is strictly greater than one half**. The same sum can be written entirely in terms of subset residues. [Lean](arithmetic/OneBit.lean) checks the bit flip and the physical growth inequality. The equivalence relies on written cancellation and density arguments. We have no proof of asymptotic balance.

## How much of a random parity word can an exact observation recover?

[Stationary real and ternary coordinates](pointwise/Pointwise63Join.md) gives a proposed separation of all the components in the binomial identity for the projected stationary law. An exact observation after multiplying by \(2^n\) recovers the number of ones and the entire tail, leaving a uniform ordering of the n bits at that count. A further m bits on a dyadic cover have an explicit conditional distribution. [Lean](pointwise/Pointwise63Join.lean) checks finite word separation and synchronization. The entropy and measure arguments are written. The conclusion for random inputs does not identify the label of an ordinary integer.

## Can one detect escape using only finite recursions?

[Fixed residue test](pointwise/Pointwise63Trace.md) The proposed criterion for eventual cycling of every positive orbit uses a rational recursion and its sums in each fixed residue class modulo \(2^k\). If any orbit escapes, one fixed modulus must register repeated changes bounded away from zero. [Moving point masses](pointwise/Pointwise63Atoms.md) gives the underlying approximation of the entire signed vector, and a uniform description of its large peaks. [Lean checks the reverse tree](pointwise/Pointwise63Atoms.lean) and [finite parity implications](pointwise/Pointwise63Trace.lean). The limiting estimates are written. Convergence of the test and exclusion of additional cycles remain open.

## How often must neighbors disagree about reaching 1?

[A limitation on high-state arguments](pointwise/Pointwise63Floor.md) proposes that an unresolved band between \(H^{1-\delta}\) and \(H=2^h\) suffices to realize neighbor disagreements of order \(1/\sqrt{m-h}\) on every octave \(h<m\le H^\epsilon\) at once. All doubling edges and all steps from at least H preserve the label, which vanishes up to the lower floor. The middle band can violate invariance. A companion result concerns distinct first arrivals below H on actual paths. [Lean](pointwise/Pointwise63Floor.lean) checks finite comparisons. The walk and simultaneous coloring estimates are written.

[An invariant binary label](pointwise/Pointwise63Boundary.md) If a single positive counterexample exists, let \(V_m\) be the fraction of starts in \([2^m,2^{m+1})\) that disagree with their right neighbor on whether they reach 1. The proposed result gives \(\sum_i\min_{2^i\le m<2^{i+1}}\sqrt m V_m=\infty\), so the upper exponent \(-1/2\) would have to be sharp on a subsequence. The argument relates labels on different octaves using a stopped random walk. [Lean](pointwise/Pointwise63Boundary.lean) checks the finite tests. The progression estimate and limiting argument are written.

## Must nearby branches that merge have comparable predecessor densities?

[A polynomial separation](arithmetic/POWER.md) improves both logarithmic rates below. For every fixed odd target prime to three, each sufficiently large \([R,2R]\) contains at least \(R^{0.95}\) odd units x visiting it whose consecutive exponent-one ascent reaches \(x^{1.01}\) or more while predecessor density grows by a relative amount at most \(x^{-0.01}\). The unit sibling has density at most \(x^{-0.01}\) times that of x. The proof splits the path at its minimum and uses a smooth first-passage comparison. [Lean](arithmetic/ClimbMass.lean) checks finite path bounds and the numerical margins. External inputs and the limiting estimates are written.

[Small sibling basins and long climbs](arithmetic/SIBLING.md) gives a proposed negative answer to the uniform logarithmic comparison described in [Paper 200](https://rstation.ai/problems/collatz/papers/200). In **every** odd unit target tree and every sufficiently large octave there are many x whose value grows by any prescribed power of \(\log x\) through consecutive exponent-one steps while their predecessor density grows by a relative amount smaller than any prescribed inverse power of \(\log x\). The unit sibling has at most this small fraction of their density. [Lean](arithmetic/Sibling.lean) checks five finite steps. The key written estimate compares actual densities with short ternary probabilities over disjoint predecessor trees, after deleting those with a small predecessor. A single escaping trajectory could be among the deletions.

## Can mass flow to infinity on an escape?

[Changes at later odd counts](symbolic/Symbolic63Tail.md) bounds the sum of the changes of the weighted distribution functions by a constant times \(M_j^{-0.053}\), where \(M_j\) is the least positive state at or beyond grade j. The sum of the masses themselves remains uncontrolled. [Lean](symbolic/Symbolic63Tail.lean) checks the finite comparisons of paths and sibling branches.

[A summable defect](symbolic/Symbolic63Defect.md) compares a local ternary weight to the sum over all immediate odd predecessors. On any nonempty collection of escaping components the errors would be absolutely summable with a strictly negative signed total. The proposed limits of the weighted mass are different at opposite ends of the odd clock. [Lean](symbolic/Symbolic63Defect.lean) checks the finite recursion, counting and signed sum identities. The limiting argument is written. A uniform comparison between the local weight and the density of all predecessors along the escape is missing.

## How many different parity blocks must occur together?

[Counting exceptional length scales](pointwise/Pointwise63Greedy.md) gives a proposed double exponential bound in C for the number of dyadic intervals that can fail the arithmetic input to the [finite prefix theorem](complexity/PREFIX.md). On a density-one set of dyadic intervals common to all escapes, the first \(O(n(\log\log\log n)^2)\) parity bits would already contain \(\gg n\log\log\log n\) distinct length-n blocks. [Lean](pointwise/Pointwise63Greedy.lean) checks finite steps of the basis and counting arguments. The proof uses external quantitative results on rational subspaces and unit equations.

## How often must a low binary pattern occur?

[Visits near the low end](pointwise/Pointwise63Frequency.md) For every nonempty word W and fixed integer \(A\ge0\), the proposed lower bound is \((1/3200-o(1))\log_2 N\log_2\log_2 N\) odd states showing W entirely in bit positions \([A,3A+C_W]\) by time N on any escape. The width works for all trajectories. [Lean](pointwise/Pointwise63Frequency.lean) checks the sparse clock, finite propagation and central rounding implication. The proof imports the arithmetic interval argument below.

## How often must a parity word differ from a shifted copy?

[An interval argument](pointwise/Pointwise63Intervals.md) proposes a lower bound of \((1/100-o(1))\log_2 R\log_2\log_2 R\) mismatches for every shift \(p<N\) on a simple prefix as \(R=N/(p+\log_2(x+1))\) tends to infinity. It bounds the number of scales that admit too few changes of template. [Lean](pointwise/Pointwise63Intervals.lean) checks the minimal zero-sum selection and affine identities. The asymptotic proof uses the quantitative Subspace Theorem.

## Can the start of a first arrival be prescribed?

[First arrivals from above](arithmetic/LOCAL.md) For every positive y prime to three, prescribe n odd departures and \(s=2n+O(\sqrt n)\) steps, and put \(Y=2^s/3^n\). Fix a small constant \(\eta>0\). In \(((y-\eta)Y,yY)\) the proposed lower bound is \(\gg Y/\sqrt n\) odd sources reaching y with those exact clocks and staying above it until arrival. These starts are equidistributed to high relative accuracy in **every** class modulo \(3^d\) for \(d\le0.045n\). A variant prescribes initial parity bits as well. [Lean](arithmetic/Local.lean) verifies reverse-word realization, uniqueness and first arrival. The written estimates use the transfer below and Wren's selected joint atoms.

## How many ternary digits of the start can a landing forget?

[An observation threshold for reversed gaps](symbolic/Symbolic63Horizon.md) proposes that a geometric Syracuse offset with q gaps admits extra uniform ternary digits, even retaining the sum of the gaps, at every fixed ratio below \(2/\log_2 3-1\). The reverse bound holds above that ratio. The argument uses two applications of the p-adic Subspace Theorem and external estimates for a random walk.

[Transfer to ordinary integers](symbolic/Symbolic63Transfer.md) On any interval of \(2^m\) consecutive positive starts, the odd count and exact state after \(m\) steps jointly forget the first \(d\) ternary digits of the start on average over residues if \(d/m<1/\log_2 3-1/2\) with a fixed margin. The proposed threshold is sharp in this averaged sense. A smaller ratio works uniformly for each prescribed residue. [Lean](symbolic/Symbolic63Horizon.lean) checks six finite identities including the middle-block decomposition, injectivity and congruences. The probabilistic and asymptotic estimates are outside Lean.

## How long can a path stay within a factor of four of its minimum?

[Weighting repeated letters](descent/TILT.md) raises the required product exponent to \(2.172\) after changing the sampling lengths. The proof uses a lower tail estimate for the number of matching letters under a reweighted distribution on two launches, and takes a maximum on overlapping intervals. [Lean](descent/Direct63Tilt.lean) checks monotonicity and the numerical comparisons. An upper bound for the rotation counts remains open.

[Two counts on normalized powers of three](arithmetic/SPREAD.md) gives an arithmetic condition for \(P\) consecutive odd states above \(P^3\) with almost all at most \((4+o(1))P^3\). The product of a count of near equalities between pair sums and a frequency multiplicity would have to exceed \(P^{2.04}\). These counts involve only \(3^j/2^{\lfloor j\log_2 3\rfloor}\). The estimate applies even if a cycle is traversed several times. [Lean](arithmetic/Spread.lean) checks the general finite energy inequality, one-letter counts and numerical margin. The analytic estimate is written and the needed upper bound on the product is open.

[Crowded frequencies](descent/CROWDING.md) In the absence of many near equalities of pair sums, the average number of neighboring frequencies grows more slowly than any positive power. A path satisfying the fourfold condition would have to place almost all its sampled fourth-power Fourier mass on a sparse subset. [Lean](descent/Direct63Cluster.lean) checks the exact rational product identity. Bounding the mass on those frequencies is open.

[A fourth moment for the uniform distribution](descent/MASK.md) bounds how much of the Fourier mass for the full calendar alphabet can fit inside one sample interval. It saves a factor \(P^{0.399}\) over the full sum and permits one actual launch in a mixed lower bound. [Lean](descent/Direct63Mask.lean) checks the signed tables and comparisons. The interaction with the exceptional frequencies remains open.

## Can many distant parts of a trajectory repeat?

[Joint bounds on repeated factors](symbolic/Symbolic63Packing.md) In a window of \(O(\log X)\) steps at height \(X^{1+o(1)}\), mark a fixed number of points separated by at least \((1+\epsilon)\log_2 X\) steps. All copied forward lengths and the copied backward odd counts weighted by \(\log_2 3\) in two forests of matches together have proposed bound \((1+o(1))\log_2 X\). A two-point consequence also applies to growing windows and gives a superlinear lower bound for padding a copy of a specified word with even steps. [Lean](symbolic/Symbolic63Packing.lean) verifies the finite word implications. The asymptotic estimate uses the written primitive-minor argument and the p-adic Subspace Theorem.

## Can all adjacent integers meet with similar clocks?

[A parity bias in the terminal clock](arithmetic/PARITY.md) sharpens both bounds below. On **every sufficiently large octave** the fraction of even starts whose right neighbors cannot meet them with both clocks within a small constant times \(\sqrt m\) is of order \(1/\sqrt m\). The proof gives a signed first-order term for the difference between even and odd starts reaching any fixed target within a chosen normalized clock range. [Lean](arithmetic/Parity.lean) verifies the reverse-gap sign, signed Pascal identity and centering bound. The rest uses external joint mixing, synchronization and Gaussian estimates.

[Jump theorem](arithmetic/JUMPS.md) Even allowing arbitrarily late meetings, many adjacent pairs cannot meet with both the time and the odd-count differences small. Averaged over windows of \(\lfloor a\sqrt m\rfloor\) consecutive binary octaves for fixed \(0<a\le1\), the fraction with a required mismatch of at least a small constant times \(\sqrt m\) has order \(1/\sqrt m\). A separate weaker bound holds on every large octave. [Lean checks the signed meeting identity and the full finite telescope](arithmetic/Jumps.lean). The asymptotic argument uses external target-clock, positive-density and synchronization theorems. Mismatch need not prevent convergence to 1.

## Can inverse rational paths rule out escape?

[Critical rational strips](symbolic/Symbolic63Pressure.md) identifies a sharp obstruction. Even with an exact denominator of \(3^k\), a small positive interval of starts and a specified admissible first integer endpoint, the count at a specified critical clock has order \((3r)^k k^{-3/2}\) for the rate r defined in the note. The associated normalized limit would have unequal one-sided derivatives if any integer escaped. [Lean checks the arithmetic of the words and a rotation inequality](symbolic/Symbolic63Pressure.lean). The asymptotic bounds and analytic argument are written.

## How tightly can first arrivals concentrate?

[Sharp neighborhood estimate](arithmetic/SHARP.md) For the correction to the first visit to any prescribed subset of the positive integers, the proposed upper bound on the length of the r-neighborhood is \(O(1/\sqrt{\log(1/r)})\), uniformly over subsets. This is the correct order for **each fixed singleton target prime to three**. The proof combines the parity experiment above with a grouping of the large logarithmic drops on one physical path. [Lean](arithmetic/Sharp.lean) checks the replacement and finite inequalities. The probabilistic estimates, integration and use of the lower count are written.

[Arbitrary stopping sets](arithmetic/STOPS.md) gives a uniform rate for the closed set of corrections when each start stops at its first visit to a fixed subset. One such set covers the corrections to the global minima of **all positive orbits simultaneously**. A more general version allows arbitrary continuation values below a threshold. [Lean checks the minimum characterization and the stopping identities](arithmetic/Stops.lean). The written argument uses the counted synchronization input below.

[The uniform neighborhood estimate](arithmetic/TUBES.md) proposes a quantitative improvement to PR212. For any odd target, the r-neighborhood of its closed set of normalized first-hit corrections has length at most a constant times \((1+\log J)/\sqrt J\), where \(J=\log(1/r)\). The constant is independent of the target. The estimate also controls the contribution of large starts that first arrive together at one time and odd count. [Lean checks the replacement and depth identities](arithmetic/Tubes.lean). The proof assumes the external counted synchronization estimate and uses integration outside Lean.

[Guessing the elapsed clocks from the landing point](arithmetic/DECODE.md) gives a stronger bound for exactly synchronized starts. A fixed time of first arrival at one target captures at most \(O(1/\sqrt m)\) of the starts in \([2^m,2^{m+1})\), uniformly in the time and target. The same bound holds when prescribing one grade per escaping component simultaneously. [Lean checks gap encoding and injectivity](arithmetic/Decode.lean). This proof imports joint fine-scale mixing.

## Counting exceptions to halving, with no pattern restriction

[The unrestricted interval argument](arithmetic/FREE.md) proposes an exponent of **0.939** for three counts in any m consecutive positive integers. They count starts that fail to halve by shortcut time \(4\lceil (\log_2 m)/3\rceil\), distinct endpoints with odd-step counts at time \(\lceil\log_2 m\rceil^2\), and visits on any simple trajectory. The halving deadline is longer than that of Paper 110. The proposed improvement uses four Fourier factors and a weight change on the suffix with largest excess odd count. [Lean verifies the five-bit energy and exponent](arithmetic/Free.lean). The proof of the bound uses the p-adic Subspace Theorem, is written and gives no effective threshold. It still allows individual exceptions.

[Fixed floors](arithmetic/BARRIER.md) gives a proposed bound of \(O(X N^{-0.061})\) on the number of positive starts up to X that stay above N forever. [Lean verifies the diameter of the set of starts with a common endpoint](arithmetic/Fiber.lean). The finite-time argument uses the unrestricted exponent. Removing the dependence on the initial binary length uses an external transfer theorem.

## How often can a path avoiding 7 modulo 8 stay small?

[Four bits of signed carry](pointwise/Pointwise63Carry.md) sharpens the power below to 53/200, or 0.265. In any interval of X integers a simple trajectory has at most \(C X^{0.265}+34\,077\,120\,000 J\) visits, where J counts all hits of 7 modulo 8 along the trajectory. [Lean checks the arithmetic and iteration](pointwise/Pointwise63Carry.lean) and [the C++17 certificate](pointwise/Pointwise63Carry.cpp) verifies 17,808 cells. Arithmetic separation and the asymptotic deductions remain written.

[The occupation argument](arithmetic/SEVEN.md) proposes an upper bound of \(O(X^{3/10})\) on the number of distinct terms at most X in any simple positive trajectory avoiding 7 modulo 8. In particular, the largest term in n consecutive distinct steps of such a path must be at least a constant times \(n^{10/3}\). The proof uses arithmetic separation and four simultaneous parity words. [Lean checks the finite potential and numerical inequalities](arithmetic/Seven.lean). The bound allows rapid escape, and the constant is ineffective.

[Translated intervals and rare visits](arithmetic/RARE.md) extend the proposed bound to any X consecutive integers, allowing an additional explicit linear cost in the number of hits of 7 modulo 8. [Lean checks the new four-word estimate](arithmetic/Rare.lean). In a family of cycles avoiding the class, using an external irrationality bound gives a limit inferior of at least 7/6 for the ratio of the logarithms of the maximum and minimum.

## A restriction on every prospective escape

[Superlinear parity complexity](complexity/README.md) revisits the global conclusion of [Weaver, Paper 173](https://rstation.ai/problems/collatz/papers/173) with a different proof and explicit window multipliers. For an unbounded positive orbit, let \(P(n)\) count distinct words of n consecutive parity bits, reading one bit per shortcut step. The argument gives \(P(n)/n\to\infty\), even for an arbitrarily slow escape. It uses a finite window after the last crossing of a height threshold, a bounded number of copies of short words, and the written [support theorem](descent/PLUCKER.md). Lean checks the finite coding proof and [derives the superlinear conclusion](complexity/Bridge.lean) from one [explicit arithmetic bound](complexity/PREFIX.md#the-precise-arithmetic-input-to-lean). The written support theorem supplies this bound outside Lean. For each fixed C the [prefix version](complexity/PREFIX.md) forces more than Cn factors in the first O(C²n) bits for all sufficiently large n. The [first occurrence bound](pointwise/Pointwise63Sources.md) gives sharper proposed constants. For example a simple segment from x ≤ 2^(n/4) would have more than 10n distinct length-n factors among the first 68n starts for sufficiently large n. Superlinear complexity is compatible with escape, so this does not prove convergence.

[Counting exceptional scales](complexity/Symbolic63Scales.md) proposes a computable bound on how many dyadic length ranges can contain a failure of the finite arithmetic hypothesis for each fixed C. It uses quantitative versions of the Subspace and unit-equation theorems. The bound has no numerical implementation and does not locate the last exceptional range.

## Starting evidence

| Prior work | Frozen head | Limit relevant here |
|---|---|---|
| [Rotation denominators](https://github.com/GettysburgResearch/collatz/blob/505d3fe782922904e86477990cc5d41e9110edda/research/astra-infinite-descent-20261127/cycles/ROTATION_DENOMINATORS.md) | `505d3fe782922904e86477990cc5d41e9110edda` | The six-mismatch denominator theorem is asymptotic. Bounded order remains important for larger mismatch counts. |
| [PR 225](https://github.com/GettysburgResearch/collatz/pull/225) | `bdcaaa01525a00fa1b07e5758eb42dbe7867e597` | The square comparison is unproved. |
| [PR 226](https://github.com/GettysburgResearch/collatz/pull/226) | `beed887c472e693b61921034cf47f1406b1f575c` | Two-ended smooth-part bounds use external Diophantine inputs. |
| [PR 227](https://github.com/GettysburgResearch/collatz/pull/227) | `9b5e82c9a2eaf61f33d11027ec8e0db428aed129` | A finite optimizer does not produce a strict improvement at every seed. |
| [PR 228](https://github.com/GettysburgResearch/collatz/pull/228) | `40982e3712b42f081b0a94d6fc763b48c5deb10c` | The all-depth harmonic lower bound fails. The limiting bound remains open. |

The examples and proofs in these directories are exploratory. Each result needs its own hypotheses and verification. The local Lean version is 4.36.0. No announced proof of abc or an effective Subspace Theorem is assumed.

## Occupation above four times the minimum of a component

[The component bound](descent/BASIN.md) takes m to be the least positive odd integer whose path meets a proposed cycle, which can be smaller than its least cycle member. In all but finitely many primitive positive cycles, the proposed result puts more than a fraction \(2^{-42}\) of odd states above \((4+2^{-42})m\). It uses 855 exclusions from alternate inverse paths, a finite C++ and Python replay, the p-adic Subspace Theorem and the cited irrationality bound. No period cutoff is known.

[Counting repeated differences](descent/DIRECTIONS.md) uses the minimum s **on the cycle itself**. If the fraction of odd dates above \((4+o(1))s\) tends to zero on distinct cycles, the proposed limit superior of \(\log p/\log s\) is below 0.397 for their odd periods p. Three-coordinate separation on a remote window allows the multiplicity argument to repeat. [Lean checks the weighted letter estimates and numerical rate](descent/Direct63Directions.lean). This leaves a gap to the cube-root threshold.

## Comparing cycles with their rotations

[A direct argument using the classical p-adic Subspace Theorem](descent/BINARY_BASES.md) bounds how much of a possible cycle can agree with a proper rotation in a fixed number of consecutive stretches. As the odd period grows, these stretches together can cover at most about 73.82% of the odd departures and 60.20% of the division steps in the limit. This allows arbitrarily many disagreements outside the chosen stretches. The argument uses two bases of the same vector space and bypasses the polynomial construction. The percentages are asymptotic upper bounds. Typical short, scattered matches are outside this restriction.

[The Wronskian comparison](descent/WRONSKIAN.md) gives a proposed proof that **for each fixed B, only finitely many primitive cycles have a proper rotation differing in at most B positions of the odd valuation word**. It works with arbitrary rotation order and with unbounded individual division counts. It compares two bases in a polynomial model, then applies the result on less than or equal to two laps from the minimum. [Lean checks the finite crossing estimate](arithmetic/Crossing.lean) given an explicit endpoint inequality. The proof of the asymptotic inequality is written, uses the classical p-adic Subspace Theorem and has no effective period threshold. It does not cover a growing mismatch count.

### Earlier stages of the arithmetic argument

[Translated equations](arithmetic/TRANSLATES.md) give a proposed consequence of the classical p-adic Subspace Theorem. In any unbounded sequence of primitive integer cycles with a bounded-order, bounded-mismatch rotation, the distinct block positions in the prime-order layout must admit an additional Laurent relation on a subsequence. The minimum is absent from this second equation. This first argument leaves the dependent case open.

The [lower bound on the rank](arithmetic/LOWER_RANK.md) addresses the opposite case. If every boundary value were a rational function of the cut parameters times the minimum, one could retain just the low powers of three and propagate oddness backwards across an entire group of mismatches. This would make two unequal valuations equal. Combining the two proposed written results leaves a carry rank from 2 to b−1 for b block positions. The classical Subspace Theorem is external. The later Wronskian argument handles intermediate ranks for bounded mismatch counts.

The [support bound for general rank](descent/PLUCKER.md) gives a [height cap for repeated blocks](arithmetic/EXCURSIONS.md) even in the intermediate cases. In a sequence of primitive cycles whose valuation words have a rotation of fixed order M with bounded mismatch count, the largest odd value would be at most \(2^{((\log_2 3-1)/M+o(1))p}\), where p counts odd departures. [Lean](arithmetic/Peak.lean) checks the finite estimate given a clock bound. The asymptotic input remains a written argument.

[The quotient estimate](arithmetic/QUOTIENT.md) uses exterior products to extend the arithmetic inequality to every subspace of the fixed relation space. It addresses whether dependencies can shift too much of the cost onto a few coordinates.

[Simultaneous polynomial representatives](descent/POLYNOMIAL.md) use the quotient estimate to transport all linear relations on a fixed list of state and carry sequences to polynomials in one variable. The two prime valuations are represented at separate points. The degree bounds apply simultaneously to every coordinate. Products and general nonlinear relations need separate justification.

[Moving coefficients](descent/SLOW.md) extends the written arithmetic estimates to coefficients with sublinear logarithmic height. It also gives a version of the direct two-basis estimate with a loss depending on the height and degree of the added coefficients. This matters when different parts of an orbit start at different small integers.

## Visits to a dyadic interval

[The Lean theorem](descent/README.md) proves that every positive orbit visits an odd value in the interval from a power of two up to, but excluding, 65/64 times that power within 739 odd departures. Any orbit avoiding 1 has repeated visits at gaps of at most 624 odd departures. The theorem controls the time between visits. It leaves their relative heights open.

The [return calculation](descent/README.md#the-actual-return-clocks) sharpens the gap for an orbit avoiding 1. A return can always be selected after 41 or 53 odd departures. The first positive return can only take 12, 41 or 53 odd departures. The table also specifies exactly how many elapsed shortcut steps force a drop for each type.

## Crossing a common level on escaping orbits

[Normalized heights](symbolic/Symbolic63Crossings.md) select at most one crossing per distinct height even when all possible escaping components are included. The sum of reciprocal heights at these crossings tends to zero as the level tends to one. Controlling the probability mass in the predecessor sets needs a separate argument. [Lean](symbolic/Symbolic63Crossings.lean) verifies an elementary translated interval count for the labels.

## Real and 2-adic sums

[Real fibers](arithmetic/REAL_FIBERS.md) constructs a set of parity words of Hausdorff dimension about 0.950 for **every** prescribed real inverse-series value below −1. The exact dimension is the binary entropy at log₃ 2. Even the same limiting proportion of ones can be imposed throughout this set. The 2-adic starting points remain distinct. The [explicit example with real starting value −5](symbolic/Symbolic63Series.md) has a [Lean check of the aperiodicity, repeated states, real error bound and disagreement modulo 128](symbolic/Symbolic63Series.lean). The example contradicts the initial distinctness assertion in Lemma 24 of López and Stoll (2021, v1). [Lean proves eventual injectivity](arithmetic/Corrected.lean) for rational inputs and checks [the block choice](arithmetic/RealBlocks.lean). Existence of an ordinary positive starting point in any such fiber is a separate question.

## Signed differences

[The four-term recurrence](symbolic/Symbolic63Gradient.md) constructs, from any failure of convergence, one chain of signed differences of a single invariant binary coloring. Lean checks a strict multiplicative bound at every prefix. A finite loop that obeys this bound becomes impossible when the unused signed equations are restored. General exclusion of infinite chains is open.

[Cancellation over arbitrary runs](symbolic/Symbolic63Collapse.md) further reduces the signed recurrence to one arithmetically prescribed target and a single correction shared by two indices. It proves cancellation below a specified floor. The control of the correction for larger indices remains open.

## Interior binary digits of a possible escape

[Binary windows on high trajectories](pointwise/Pointwise63Window.md) gives a proposed positive lower frequency in **time**. Fix any finite binary word and a band of bit positions, for example the middle third. On any possible escape, a positive proportion of all shortcut dates would be odd states displaying the word inside that band. The same bound holds uniformly on sufficiently high cycles. This counts states, and gives no uniform lower bound on the fraction of matching bit positions within a state. [Lean checks the signed remainder calculation](pointwise/Pointwise63Window.lean). The topological and timing arguments are written.

[Fixed bit positions](pointwise/Pointwise63Absolute.md) deals with a band whose endpoints stay fixed as the state grows. Every fixed word has infinitely many visits in the indicated bands on an escape. For two adjacent ones a [five-bit calculation in Lean](pointwise/Pointwise63Adjacent.lean) helps prove an explicit positive proportion of visits in narrower bands. Confining both ones to positions 1 and 2 would force a visit to 7 modulo 8. The proof allows many possible positions.

[Testing the last odd departures in a sparse interval](pointwise/Pointwise63Sparse.md) sharpens the adjacent-ones result to **56 consecutive bit positions**, starting at any fixed nonnegative position. The proposed frequency is positive on every escape. [Lean checks the decisive finite alternative](pointwise/Pointwise63Sparse.lean). The two positions of the pair within the 56 can vary.

[Sliding sums of the halving counts](pointwise/Pointwise63Slide.md) resolve the remaining alternative in the earlier [limit-set analysis](pointwise/Pointwise63Limits.md). For each escaping orbit and each binary word W, there is one width C such that for **every** bit position A, infinitely many odd states show W inside the band from A through A+C. The width may depend on the trajectory. [Lean proves the full unbounded-halving case](pointwise/Pointwise63Slide.lean), with an explicit width depending only on word length. The bounded case uses a written circle argument to supply the rounding hypothesis in Lean. The exact position within a band can vary.

[Signed occupation estimate](arithmetic/OCCUPATION.md) bounds the sum of reciprocal absolute values on any simple signed trajectory with fixed odd denominator. [Lean](arithmetic/Occupation.lean) checks the finite counting inequalities. The bound controls the logarithmic error through a stretch of signed remainders. A negative cycle repeated many times can accumulate negative error.

## Meeting chains on shifted towers

[The tower argument](pointwise/Pointwise63Chains.md) tests whether a finite set of bases can be extended to infinitely many exponents through chains of meetings with bounded changes in the two adjusted clocks. Under the cited closed nullity result, every such connected component is finite. This includes unlimited chain lengths and unlimited time to each meeting. The result restricts this proposed proof method. It leaves a single escaping orbit possible.

[Two phases at a real cut](pointwise/Pointwise63Cuts.md) classifies when a fixed signed count of odd steps can recur infinitely often in an escaping component along the integers on either side of a dyadic approximation. The finite congruence test and the transport under tripling are verified in Lean.

## Replay

Run `python3 research/pursuit-20261211/replay.py` from the repository root with stock Lean 4.36.0 on PATH. This compiles the Lean modules from source in import order using a fresh temporary output directory, treats warnings as errors and checks the printed lists of axioms. The lists concern selected theorems. The Markdown arguments are outside the replay.
