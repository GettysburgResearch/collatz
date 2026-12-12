# Ordinary Collatz trajectories and their arithmetic

[Start with the current results and exact open step](STATUS.md). The review guide includes the logarithmic threshold, density proof, parity test and replay instructions.

**Open.** The target is convergence to 1 from every positive integer for the shortcut map that halves even inputs and sends odd x to (3x+1)/2. A nontrivial positive cycle and an escaping trajectory both have to be excluded.

[Deforming a cycle equation](jets/README.md) gives a proposed exact formula for all Taylor denominators of a fixed word with coprime clocks, and a Lean check of the coefficient arithmetic. A word giving an integer cycle only needs to pass the order-zero test. The higher orders measure additional restrictions that need their own justification.

The starting branch is main at `ab7a62cbbb83860ea9436c5d3cf6cf7ce501066a`. [PR229](https://github.com/GettysburgResearch/collatz/tree/0ef38ad5a2843bd892590e89bf2aca6f3032a391/research/pursuit-20261211) is a separate exploratory source. Each argument states its own dependencies.

## A single finite sum for universal convergence

[CollatzSign.reduction](pressure/CertifiedReduction.lean) proves a conditional equivalence in Lean. Assuming the two counting estimates detailed in [the proof guide](pressure/FORMAL.md), all positive orbits hit 1 if and only if
\[
  \limsup_{n\to\infty}\frac1n\sum_{x=1}^{2^n}\frac{(-1)^{T^n x}}{x}\ge0.
\]
Every term uses exactly n shortcut steps. The Lean statement writes the upper-limit condition with explicit quantifiers. The analytic inputs are a [trit comparison](pressure/HighSources.lean) and a [visiting bound](pressure/Visits.lean). Both have written sources outside the formal proof. The sign bound itself is open.

## Suggested starting points for review

* [The sharp moment criterion through order two](pressure/SHARP.md) proposes the exact upper range of strong powers above one for biases at least one half. [Lean](pressure/Moment.lean) verifies the finite count and mixing inequalities.
* [The full entropy threshold](pressure/THRESHOLD.md) proposes absolute continuity of the geometric Syracuse law exactly for \(0<\theta<0.6090897679\ldots\), with the endpoint defined by the entropy equation. The [new count argument](pressure/OUTPUT.md) and its [Lean arithmetic](pressure/OutputCount.lean) address varying clocks.
* [Sharp uniform inverse slopes](ramanujan/SUPPLIED.md) gives a separate proposed worst-case counting theorem, using prescribed totals.
* [A restriction on critical forward paths](ramanujan/CRITICAL_CRT.md) uses an entropy loss on three consecutive blocks. [The polynomial obstruction](sparse/DEFECT.md) concerns a single fast-growing forward path.

The major theorems here are written arguments. Only the specific declarations in the Lean files are formally checked.

## Fourier estimates and individual orbits

[Uniform distribution of the cycle numerator and its derivatives](jets/MIXING.md) proposes a relative error bound smaller than any fixed inverse power of N for moduli up to exp(c N/log N). It uses a frequency change to bound both incoming and outgoing sums, then counts the block with the fewest visits. This is a written argument. It still leaves the residue zero at the full cycle determinant open.

[Seven consecutive bits](iris/SevenBand.lean) supplies a Lean-checked one-step inequality for actual odd steps whose endpoints avoid adjacent ones in a specified binary window. It includes unrestricted halving counts. The effect of visits on the total change in height is an additional question.

The strengthened theorem `SevenBand.seven_positions` in that file now counts visits. If n successive odd steps have all n+1 states at least 30·2^A, and K of the states have an adjacent pair of ones somewhere among bit positions A through A+6, then

    floor(n / (30·2^A)) ≤ floor(log₂ x₀) + 2(A+5) K.

Thus every fixed such band sees the pair with positive lower frequency on an escape. The bound still allows the pair to move within the seven bits.

[Information in the final digits](ramanujan/CONDUCTORS.md) compares an orbit label on progressions modulo q with the same label after deleting its last H binary or ternary digits of precision. For the stated range of H, the conditional mean-square change vanishes as the number of integers per class increases, however slowly. The asymptotic result uses a counted-merger estimate. [Lean](ramanujan/Conductor.lean) checks the discrete orthogonality step.

## Individual moduli up to an exponential in word length

[The scalar theorem](jets/EXPONENTIAL.md) proposes relative equidistribution of the cycle numerator to any fixed polynomial accuracy for every modulus d coprime to six with d ≤ exp(c N). The constant depends on the desired accuracy and the density interval. The proof encodes a frequency using long stretches without a wrap and estimates the costs of these stretches in both directions. It concerns uniform words of prescribed weight. It does not settle the zero residue at the full determinant.

[The disagreement criterion](noether/ROTATION.md) gives a proposed necessary divergence with weights 1/(n √log(2n)) for three kinds of disagreement under a nonconstant orbit coloring. The argument compares entire logarithmic profiles at selected scales and uses the stated analytic inputs. Finiteness for the actual convergence indicator remains open.

[The seven-bit argument and replay](iris/SEVEN_BAND.md) explain the one-step potential, the exact bound in Lean, and its consequences for possible escaping orbits.

[Lean checks the arithmetic](jets/FORMAL.md) of the compressed frequency code and the clock congruences at both ends of a cold run. A [written reconstruction](noether/EXPONENTIAL_REVIEW.md) checks the scalar argument at the specified file hash.

[Simultaneous coefficients at exponential moduli](noether/JET_EXTENSION.md) extends the scalar estimate to each fixed order of the two-variable numerator using integer lattices for the two divisibility tests. It supersedes the smaller modulus range above for fixed order. The exponents of the modulus and the polynomial precision are not uniform in that order.

[Endpoint codes and path mass](jets/AMPLIFICATION.md) give a shorter final argument for the exponential range, including [a Mathlib proof of the finite combination](jets/Amplitude.lean). [Local laws](jets/LOCAL.md) apply the coefficient estimates to the rational periodic point itself. Congruences at every rotation through arbitrarily many prescribed orders can coexist with a nonintegral cycle.

[Triangle packing](iris/TRIANGLES.md) proposes a bound of at least m^(log₂ 3)/16 on the total count of binary digit changes in the first m powers of three. The argument extends to arbitrary real starting mantissas and implies a superlinear total count of any fixed binary word in the leading digits of high odd trajectories. No claim about halving frequency follows from this alone.

## Exact cancellation and observations inside a long trajectory

[Counting divisibility by every divisor](jets/DIVISOR.md) proves a finite bound with the binary entropy of the row as exponent. [Lean](jets/Divisor.lean) verifies the cut and recovery argument. Repeated words attain the exponent up to polynomial factors. Combining this with the scalar estimate gives a proposed law for the exact gcd of the numerator and determinant, with a relative error for small gcd and control of fractional moments. Extending the uniform comparison beyond the entropy threshold on primitive words is open.

[Sampling the parity path](ramanujan/WINDOW.md) gives a proposed joint approximation on any translated interval of length U. A positive fraction of actual bits, the odd counts at those dates, a final odd count and a delayed continuation can be retained in total variation. The comparison uses the linked progression law. Its scale is controlled by U, so it does not decide an individual initial condition.

## Replay the formal results

From the repository root with Lean 4.36.0 on PATH, run

```sh
python -B research/ordinary-rigidity-20261212/replay.py --mathlib /absolute/path/to/mathlib4
```

Use the [Mathlib v4.36.0 checkout](https://github.com/leanprover-community/mathlib4/tree/fc4f59e577feb1a4956671bc04ac18aaaf8cd842) with compiled dependencies. The script builds the local files into a fresh temporary directory with warnings as errors and checks the printed axiom lists. Omitting the Mathlib argument runs the stock Lean subset and reports skips. The checks apply only to the stated formal theorems. They do not check analytic estimates in the Markdown files.

[The discrete packing proof](iris/ChangeBoard.lean) checks in Lean that the sum of the padded binary change counts in the first 2^k powers of three is at least 3^k/13 for every natural k. This has its own constant and uses a discrete board. The arbitrary-length continuous estimates above are separate.

[The formal high-state result](iris/CHANGE_BOARD.md) now includes rational seeds and a statement directly on ordinary inputs. For m = 2^k odd states all at least 4^m, Lean checks at least 3^k/2^52 total digit changes in the specified leading prefixes, and the same lower bound over the whole states.

[The inverse parity law](jets/DYADIC.md) proposes a summable Fourier power estimate on the entire dyadic character group, uniformly on any compact interval of biases inside (0,1). It implies that sufficiently many independent additive copies have a continuous density. The argument follows a lifted frequency past a return to ordinary size and uses a classical two-logarithm bound.

## At the full determinant

[Full determinant Fourier bound](jets/FULL.md) proposes uniform decay for every nontrivial character of the cycle numerator, including on the primitive law, in the range of a possible integer cycle. A sufficiently high fixed convolution power is relatively equidistributed modulo the entire determinant. The high power uses independent copies. Determining whether the residue zero occurs even once for a **single primitive word** is open.

[Progressions with large spacing](ramanujan/PROGRESSIONS.md) compares the mean of an orbit invariant in each residue class with the global mean, averaged in square over the classes. The odd modulus can be a fixed power of the cofactor length under the specified factor restriction. [Simultaneous displacement estimates](noether/SMOOTH_SHADOWS.md) control the frequency with which changing the source by a multiple of a divisor of a common smooth number preserves the endpoint and exact count. Both arguments rely on the cited merger estimates, and neither gives uniform control at a designated integer.

## Digit statistics of individual high trajectories

[Moving cuts in the binary expansion](altitude/CASCADE.md) proposes uniformity of any fixed binary word at each eligible cut in the leading n+1 bits. It applies to every block of at least 2^(an) odd states all above 2^n, for any fixed a > 0. The distance from the top must tend to infinity and the distance from the bottom of the prefix must grow faster than log n. In particular almost every row of such a block has the predicted word frequencies in the leading n+1 bits. The proof iterates near-returns of the rotation and uses a classical logarithm bound. The last few bits remain inaccessible.

[All spacings](ramanujan/ALL_SPACINGS.md) removes the arithmetic restriction for the mean-square progression result when the mark is fixed, has a mean and is invariant except at bounded heights. This includes even spacings. The conclusion remains averaged over the initial displacement.

[Independent increments on prescribed progression rows](ramanujan/FLOW.md) proposes Brownian limits of the odd-step counts on each translated odd progression in the stated smooth range. An orthogonal projection onto functions depending on few time intervals is used to obtain full independence in a limiting flow. For fixed invariant marks with a mean, the consequence is equality with that mean on **each** residue class, including even spacings after deleting a prescribed binary prefix. The number of inputs in the row must grow at least as a fixed power of the spacing. The Subspace Theorem and the stated synchronization inputs are used here.

[Lean support for moving cuts](altitude/Cascade.lean) checks the phase correlation inequality on a common finite array and the barrier for a growing number of iterations. The quantitative rotation input remains outside Lean.

[Concentration on every simple segment](altitude/SIMPLE.md) removes the initial height requirement. For P distinct successive odd states, any fixed word has the expected frequency within any fixed tolerance in the first (1/σ − δ) log₂ P bits, except at most O(P^(1−c)) rows. Here σ is an occupation exponent and c > 0 depends on the fixed parameters. An elementary argument gives σ ≈ 0.950. The proof allows any fixed δ between 0 and 1/σ. It gives relative Benford probabilities for single windows of length up to a small positive constant times log P, without a claim of independence between all windows.

[Paths avoiding 5 modulo 8](noether/FIVE.md) proposes an upper bound of O(X^0.55) visits to **any interval** of X consecutive integers on a simple path omitting this residue. A version for arbitrary paths with distinct states charges adjacent pairs of even states. The Subspace Theorem is used in the written argument. [Lean](noether/Five.lean) verifies the finite numerical certificates, including two exact fourth moments.

[Exact grade and final state on each smooth progression](ramanujan/PAIR.md) gives proposed total variation limits zero and one on either side of the information threshold, outside a fixed logarithmic margin. The start may lie arbitrarily far from the origin. Both labels are exact.

[Prescribed first arrivals](arrival/FLOOR.md) applies that comparison to events of positive probability inside selected cells. For **every** target y prime to three and exact central clocks s, n, put Y = 2^s/3^n. In the interval ((y−η)Y, yY), every prescribed class of suitable odd modulus a ≤ Y^(1−ε) supplies at least a constant times Y/(a√n) starts that reach y at step s with exactly n odd departures and stay strictly above y earlier. Initial parity words can also be prescribed within the stated budget. This reaches the open counting range for powers of three. It uses several written results including the new comparison, Wren's selected atoms and earlier synchronization estimates.

[Arbitrary odd spacings below the square root](ramanujan/ROUGH_FLOOR.md) gives a second route to the prescribed-arrival result using a positive probability of coalescence for a wider family of states. In particular a ≤ Y^(1/2−δ) needs no restrictions on the prime factors. This relies on the earlier arithmetic and synchronization results linked there.

[A sharp obstruction for general odd spacings](ramanujan/SHARP.md) constructs bad rows arbitrarily close above the square-root exponent. A transformed trajectory follows a negative integer for part of its history. The [Lean proof](ramanujan/Sharp.lean) checks the finite restart inequality. The subsequent grade estimates are written arguments.

## Size of the closed set of real corrections

[Infinite upper density](fiber/DENSITY.md) and [the entire closed set](fiber/COVER.md) propose zero Hausdorff measure for the gauge r√log(1/r) at the exact critical power. The first argument repeatedly locates large families of genuine synchronized predecessors. The second uses a bound on the number of surviving labels in sliding intervals and a localized version of PR229's sharp neighborhood estimate. The endpoint conclusion includes the closure of all simple-segment corrections. [Lean checks](fiber/Rectangle.lean) the arithmetic and reciprocal weight of a family of distinct synchronized ancestors. It does not exclude escaped paths. Both arguments depend on the indicated earlier analytic and probabilistic results.

## Conditioning on trajectory data

[Low-bit windows](iris/ADAPTIVE_WINDOW.md) gives a bound of four times the initial bit length on the time to see any fixed word on an odd state within positions A through 2A + C, assuming the trajectory stays above the indicated floor. The total count controls a harmonic sum along the path. [Lean](iris/AdaptiveWindow.lean) checks the moving precision argument and summation given the window estimates and cover.

[Reuse after a signed orbit observation](ramanujan/ADAPTIVE.md) allows the spacing and offset of the second progression to depend on the state and count of the cofactor itself, or its negative, after a sufficiently long run. It gives a conditional Gaussian approximation and a comparison in total variation under the stated spacing restrictions.

## The exact gauge for a fixed ordinary target

[Exact gauge](fiber/EXACT.md) strengthens the zero-measure conclusion above. For a fixed nonperiodic odd target a coprime to three, let K be the closure of all normalized corrections of first arrivals at a. The proposed gauge for **positive finite** Hausdorff measure is

    h(r) = r √(log(1/r) · log log log(1/r)).

On every Borel subset of K this measure is comparable to the limiting frequency of its corrections, with that probability multiplied by the density of sources hitting a. [The lower estimate](fiber/LANDING.md) averages the threshold at which a path first passes below a given height. [The merger estimate](fiber/MEETING.md) controls synchronized predecessors across more grade levels than the typical square-root fluctuation. [Lean](fiber/Score.lean) checks ordering of the grades and reciprocal mass of the partially synchronized family. The upper estimate needs both a probability calculation and a cover of the remaining exceptional points. Those and the external analytic inputs are outside Lean.

## Nearly quadratic counts for binary digits

[The simultaneous arithmetic bound](altitude/QUADRATIC.md) proposes that for **every ε > 0** there are at least c(ε) m^(2−ε) total padded changes in the first m powers of three, uniformly even if the initial mantissa is any real number from 1 up to 2. It uses the p-adic Subspace Theorem on differences between the centers of runs. The same exponent applies to every fixed word on the indicated high odd Collatz trajectories. A uniform positive fraction of all bit positions or a count for an individual power does not follow.

[An elementary alternative](iris/STRICT_TRIANGLES.md) gives a strict gain past log₂ 3 by excluding two configurations of adjacent runs at comparable scales. [Lean](iris/ContactGap.lean) checks the resulting pair of integer congruences.

[Effective version](iris/EFFECTIVE.md) uses an explicit bound on the number of exceptional subspaces. A fixed relation can affect only a bounded number of dyadic scales, and a new square can be selected across these scales. This gives an effective bound of m² exp(−C log m / log log log m) for sufficiently large m. The constants from this proof are very large. [Section.lean](altitude/Section.lean) checks the vertical gaps, the lengths of ordered sections and the 100-bin induction used in the qualitative proof.

## Ternary offsets

[Fourier powers on the ternary group](jets/TERNARY.md) gives the counterpart to the dyadic result for the Syracuse offset of geometric gaps at any fixed interior bias. The estimate retains the exact gap total. The code now ends at a random unbounded date. As with the dyadic theorem, continuous density is asserted only after a sufficient number of independent sums.

[Uniform bound for stopping sets](fiber/STOPPING.md) deduces an absolute upper bound for the exact-gauge Hausdorff measure of the closed set for any one stopping rule. The argument pays for each inverse prefix by its actual density and includes infinite simple paths when there is no hit. It does not require that an escaping path exists.

## Sparse components and rational matches between inverse paths

[Relative estimates](ramanujan/RELATIVE.md) propose uniform local counts and reciprocal bounds for any union of full components of upper density d. The reciprocal sum on any simple segment in that union is O(d), independent of the initial height. Conditioning the source on membership still allows a comparison of low-bit permutations and small odd moduli with error proportional to d on paths crossing a specified product threshold in time. The time condition is essential to the argument.

[Rational dilations](noether/NONRESONANCE.md) proposes mutual singularity of the two real inverse residual laws for each rational scaling outside the group generated by 2 and 3, resolving the remaining rational case posed in PR226 if the estimates hold. The [probability estimate](noether/BRACKET.md) compares a rare meeting between two paths to a large deviation for another multiplier. With the exact gauge theorem this gives infinite Hausdorff h-measure in every neighborhood of zero when the closed correction set includes **all terminal choices**, even among terminals known to reach one. The proof uses the cited ordinary inverse laws, progression comparisons and synchronization estimates.

[All real dilations](noether/IRRATIONAL.md) extends the proposed singularity theorem to every positive irrational ratio by choosing heights from the denominators of rational approximations. In particular the log residual at a fixed ordinary nonperiodic odd unit would be singular to every nonzero translate of itself. The null set may depend on the translation.

## How label disagreements depend on height

[Angular spectrum](marks/SPECTRUM.md) proposes an upper bound O(1/A) on the limiting energy in nonconstant frequencies ℓ with distance from ℓ log₂ 3 to the nearest integer at most 1/(A√n), across **all** bands on the octave beginning at 2^n. It compares two averages of each band at a common reference height. The [angular correlations](marks/ANGLES.md) and [two-pair estimate](marks/PAIRS.md) supply the estimate after separating nearby and distant grades.

In particular if a binary label is invariant above a fixed height and has mean strictly between zero and one, the fraction of adjacent pairs with unequal labels is bounded above and below by constants times 1/√n on **every sufficiently large octave**. This applies to the convergence indicator if there is any positive counterexample. It also applies to the known nonconstant label of visiting five, which has one exceptional edge.

[Joint precritical paths](ramanujan/JOINT.md) extends the progression result to the full continuous-time path of normalized grade fluctuations at several fixed rational slopes with pairwise ratios outside the group generated by two and three. It gives independent Brownian limits, including a conditional comparison on intervals down to the contraction scale in mean over the intervals. It relies on the written monotone limit and short-tape arguments.

## Independent actual destinations

[Ordinary label independence](marks/INDEPENDENCE.md) combines the preceding two estimates. For any fixed positive rational slopes with pairwise ratios outside the group generated by two and three, sampling x uniformly on [X,2X) gives **independent limiting orbit labels** at the rounded multiples of x. For example if p is the density of starts reaching 1, then the proposed density for both x and 5x reaching 1 is p². Distinct fixed targets can be prescribed simultaneously. A version allows a common large smooth spacing and translations. The proof freezes a menu of marks on short intervals, retains both clocks at an absolute landing height, and bounds the chance that the unknown selected grade changes a mark inside its bin. A single certain outcome is consistent with this independence.

[Curved images of residuals](noether/CURVATURE.md) proposes singularity also for nonaffine analytic images and for affine shifts at any slope outside the positive exceptional group, using a local visit estimate on exact clocks. These claims, like the independence argument, require the indicated analytic inputs and are outside the formal replay.

[Clock alignment in Lean](marks/Clocks.lean) verifies the shared affine family at different stopping times, the all-lifts join test and the resulting equality of ordinary marks when all departures are above the finite cutoff.

[Arcsine law for the angular energy](marks/ARCSINE.md) proposes a joint limit for log frequency divided by n and the centered phase of ℓ log₂ 3 multiplied by √n. The log frequency variable has the arcsine distribution on (0,1). The phase given this variable is normal with an explicit variance. This yields an exact complementary error function for the limiting correlation under a rotation through order √n grades, and a formula for the surviving variance after averaging over exponentially many nearby integers. The proof recovers a positive distribution of band weights by Abel inversion.

[Exact constants for adjacent labels](iris/INTERFACE.md) proposes an asymptotic with the Haar grade capacity H(1). If the proportion of positive starts reaching 1 is p, the number of changes at neighbors between X and 2X is asymptotic to 4√((1−(log₂ 3)/2)/π) H(1) p(1−p) X/√(log₂ X) when 0<p<1. This includes both directions of change. The general result predicts which configurations of any fixed finite family of affine arms have positive weight on this scale, jointly with an increasing number of the lowest binary digits.

## Polynomial inputs and joint arrival clocks

[Polynomial inputs](ramanujan/POLYNOMIAL.md) proposes that the density of starts reaching a prescribed target among the squares equals its density among all integers. More generally the limiting labels at v, v², v³, 5v³ are independent with the ordinary probabilities. Fixed rational polynomials of all positive degrees are allowed, with the slope restriction applied only to ratios of leading coefficients at the same degree. The proof uses a conditional estimate on small parameter intervals.

[Coalescing grades and their labels](marks/COALESCENCE.md) gives the complementary proposed law at multiples by powers of three, rescaled by powers of two to stay on one octave. When the exponents are of order the square root of log height, limiting Brownian motions join when they meet. The surviving particles have independent marks. For a fixed hit target the result includes exact equality events for **both** adjusted integer clocks, which require more than convergence of the scaled paths.

[Matched polynomials](ramanujan/MATCHED.md) proposes a rule for general joint polynomial inputs, allowing equal leading terms. Contributions from the lower monomials determine when the limiting motions can first meet. For example the limiting covariance of a binary label evaluated at two consecutive squares is p(1−p)/2.

[Maxwell law for local masses](fiber/MAXWELL.md) uses equality of both adjusted arrival clocks. At a typical point of the unnormalized log₂ residual measure of a fixed odd target, a box of length r has mass on scale r√(log₂(1/r)). The proposed limiting amplitude has an explicit Maxwell distribution, independent of location and the same for all neighboring boxes at a given scale. This gives exact constants in the previously bounded range of low moments, and an identity for the ratio of densities on any common part under a smooth coordinate change.

[Exceptional translations](noether/SHIFTS.md) restricts any affine match between two ordinary residual laws to a slope generated by 2 and 3 and a translation in a single set of packing dimension zero. The [mass comparison](noether/SHARP_MASS.md), [tracking estimate](noether/TRACK.md) and [simultaneous clock tests](noether/STRIPS.md) give the proposed quantitative constraints on nonzero shifts. It remains to exclude them.

[Contraction on a binary progression](ramanujan/VISIBILITY.md) proposes a test for one fixed positive n. Take v uniformly between 2^k and 2^(k+1) with the right endpoint omitted. The probability that 2^k v+n falls to at most 2^(k/512) in the first 10k steps approaches one exponentially fast if n reaches one, and zero exponentially fast otherwise. [Lean](ramanujan/Visibility.lean) checks the necessary deficit in the number of odd steps on a successful lift when n itself has avoided one. The probability estimates use additional written arguments.

[Separating one input from one](ramanujan/SEPARATION.md) proposes a second test using actual visits to five. For the common random cofactor v above, compare the marks of 2^k v+n and 2^k v+1. If n reaches one they agree with probability tending to one. Otherwise they become independent with nondegenerate limiting probabilities. A more general version treats the transition when the bit length of v is of order k².

[Displacement estimates](iris/DISPLACEMENT.md) use changes of digits in powers of three to show H(h) grows at least as fast as any power below one quarter of log |h|. Thus the limiting constants in the label disagreement formula grow without bound as the displacement grows. The limit in height comes first.

[Long agreement restrictions](noether/BREAKS.md) bound the fraction of dates that can be covered by any fixed number of long agreements in the translation tests for a nonzero shift. The estimate uses the p-adic Subspace Theorem. The tests could still fragment into many short agreements.

[Finite displacement proof in Lean](iris/Displacement.lean) formalizes the bit obstruction, the second and fourth moment bounds, the cubic capacity inequality and the local time count for grade differences under uniform dyadic sampling. The asymptotic lower bound still needs the written digit count and probabilistic estimates.

[Counting small displacements](ramanujan/CAPACITY.md) proves the square-root order of H(h) outside an explicitly bounded exceptional set. It also gives a sufficient condition at an individual h in terms of the geometry of binary runs on powers of three.

## Information in a ternary prefix

[Scattered binary intervals](surplus/PROJECTION.md) recover a whole typical parity word from a ternary residue, an arbitrarily small margin above the missing fraction of binary dates, and a bounded list of counts. The dates may be spread throughout the word. [The conditional entropy estimate](surplus/ENTROPY.md) compares two words given the same residue. At a biased density of ones, the entropy left when the missing fraction is small is at most a constant times the square of that fraction times its logarithmic cost. These are proposed written arguments using the p-adic Subspace Theorem.

[Absolute continuity of the tilted ternary laws](surplus/DENSITY.md) proposes that the geometric Syracuse series has a Haar density of finite relative entropy for every parameter from **1/8 through 14/25**, including both endpoints. The [two-word argument](surplus/PAIRS.md) determines the integer difference from a common mask without learning the ternary residue. This saves entropy at a shorter observation length. The proof builds on Leen's prefix method, with the entropy inequality included in full. The [exact interval check](surplus/check_interval.py) verifies the scalar constants only. Neither the information inequalities nor the absolute continuity statement have been checked in Lean.

[Masked word arithmetic in Lean](surplus/Masked.lean) checks the actual shortcut numerator recurrence, the four-input congruence used to recover the quotient difference, and that on the other dates the first arm's prefix and the quotient difference determine whether the next parities agree. It leaves the rank inequality, asymptotic estimates and entropy arguments in the written part.

[Binary autocorrelations](ramanujan/HOLDER.md) reduces the hidden entropy bound to an asymptotic norm inequality for the correlations of two sets of parity words. It includes a finite test at any fixed block size. The desired sharp estimate remains open.

[Rényi dimensions of p-adic series](noether/PADIC.md) proposes a direct proof using finite cyclic groups for a class of separated systems with a subexponential number of slopes. For geometric Syracuse gaps with parameter θ, the largest residue probability modulo 3^m has exponential rate **max(θ, 1/3)**. This is a dimension statement and allows unbounded densities.

[Stationary gap processes](surplus/ERGODIC.md) extend the information formula to correlated, even nonergodic, positive gaps of finite mean. Given n trits, the residual entropy per gap tends to the mean of the positive part of the component entropy rate minus log 3. A uniform target bound follows by applying this result to the statistics of subwords.

[Exact exponent at any escaping grade](noether/LADDER.md) combines the stationary formula with a decomposition at successive maxima of the adjusted halving count. For a hypothetical escaping component, it matches the earlier lower bound from PR215 for the counting exponent at any fixed grade, expressed solely in terms of the lower growth rate of the later grade minima. The proof permits a range of such rates and does not imply that an escape exists.

[Moving digit windows](surplus/ACTIVITY.md) proposes a concentration theorem for the realized information in a short digit window of an additive independent sum. It holds uniformly in the number of summands. The application to Syracuse gaps currently fixes the total of each block.

[Horizontal sections of the digit board](iris/SLICES.md) and [the capacity estimate](iris/LOGCAPACITY.md) propose a lower bound of order at least m^(1/4) log m log log m for the displacement constant H(h), where m is the bit length of h. [Sparse digits and valuations](iris/BASES.md) gives an independent application of the arithmetic argument to powers and factorials in suitable bases. This latter bound does not apply to powers of three in binary.

[Long small phases](iris/CARRIES.md) force many nonzero integer carries after a departure, with a bound on the sum of logarithmic costs even for overlapping time intervals. This is a possible way to control rare frequencies.

[Rotation of a ternary window](ramanujan/ROTATE.md) proves a conditional smoothing inequality with a cost proportional to the remaining entropy deficit. It includes a direct proof of a power bound on refinement information for homogeneous blocks with surplus entropy. The additional random rotation and high-probability spreading hypotheses in the last section are separate conditions.

[Fourier reduction](pressure/TRANSFER.md) studies a different family with independent blocks of prescribed total. Failure of square integrability would yield an invariant measure of infinite mass with positive uncertainty in its next choice, even given the entire state history. Nonzero carries would be recurrent but of zero frequency. This isolates an entropy problem on a bounded real recurrence.

## A proposed sharp answer for the supplied inverse slope

[Square integrability of prescribed-total blocks](pressure/RIGIDITY.md) uses [delayed disclosure](pressure/DELAY.md) to rule out the infinite-measure obstruction above. The main estimate compares the information in two adjacent physical intervals. It uses [sparse real convolution](noether/SPARSE.md) and [the dependent-input version](iris/DEPENDENT.md). This is a proposed written proof, with an explicit dependency list. It concerns specially chosen blocks and does not require absolute continuity at the critical parameter.

[Supplied targets](ramanujan/SUPPLIED.md) applies this estimate to the earlier inverse pressure question, using the cited finite-policy theorem. The proposed sharp uniform odd fraction in the inverse direction is the positive entropy root **0.6090897679…**. For every strictly smaller positive fraction the infimum of the count at prescribed total over ordinary odd targets coprime to three attains the average exponential rate. One consequence would be genuine terminating trajectories in every sufficiently large octave with shortcut stopping time divided by natural log of the start approaching **41.67764765…**. This gives no upper bound on the stopping time of an individual forward orbit. A complete Collatz proof still needs both cycle exclusion and escape exclusion.

[Bounded real paths in Lean](pressure/BoundedLift.lean) proves the multiplicity step of RIGIDITY §3. If a reference path has h nonzero carries, at the same affine offset there are at most **2h+1** distinct carry words of the same length. The proof assigns an integral index and works with any coprime numerator and denominator and expansion factor greater than four.

[Two inverse gaps in Lean](ramanujan/Supplied.lean) checks the exact fixed-total steering used in SUPPLIED §3. It includes prescribing a unit residue modulo a power of three, returning to a given ordinary target in the specified shortcut time with grade two, and keeping all previous values above that target. These are finite supporting results. The main entropy, Fourier and stationary-measure arguments are written proofs.

## A polynomial obstruction on forward corrections

[The finite polynomial test](sparse/DEFECT.md) uses the same corrected height at the real place and at two. For an escape with positive lower exponential growth, an algebraic corrected height of degree d requires at least a constant times \(n^{1/(d+2)}\) even shortcuts before the nth odd successor. The finite inequality also applies to a different integer polynomial at each n. [Lean checks the integer support inequality and the supply of positive terms](sparse/Defect.lean). The argument leaves open the arithmetic nature of the limiting height.

## A rate on the slow side and the geometric-law question

[Individual inverse counts under a clock constraint](iris/GUARD.md) give matching exponential rates for ordinary first arrivals with total time per odd step in \([1.987,2]\) under the stated lower bound on reverse partial sums. [The long-excursion code](iris/Guard.lean) and [numerical margin](iris/GuardLog.lean) are in Lean.

[The independent geometric-gap law](noether/GEOMETRIC.md) concerns a different question from the prescribed-total blocks above. A [rare interval estimate](noether/VISIT.md), [variable clock bounds](noether/VARIABLE.md) and [conditional collision entropy](noether/QUENCHED.md) reduce absolute continuity throughout the open supercritical range to excluding a specific infinite-measure process. These four pieces do not yet exclude that process.

[Conditional count entropy](noether/CAUSAL.md) strengthens that reduction. [The occupation estimate](noether/OCCUPATION.md) and [integrability after a nonzero carry](pressure/OUTPUT.md) give a new way to [encode a whole batch from its end](noether/REVERSE.md), even if its first input is exceptionally small. [The monotone clock](noether/ASSEMBLY.md) sets out the information estimates for the last stage.

[The critical three-block estimate](ramanujan/CRITICAL_CRT.md) concerns ordinary forward paths. For a family in an arbitrary interval of length \(2^{2m+o(m)}\), suppose the local distribution of the first \(3m\) parity bits tends to an ergodic process with critical mean \(\log_3 2\) and positive entropy rate h. The proposed strict counting exponent is less than h, even for h small. A single escaping orbit need not saturate that counting bound.

## Completing the argument for geometric gaps

[The proof guide](pressure/THRESHOLD.md) distinguishes the open interval from the known singular endpoint. [Disclosure with variable clocks](iris/REVEAL.md) and [the local information estimates](noether/LOCAL.md) give the last two estimates used by [Assembly](noether/ASSEMBLY.md). [Averaging over the paired counts](pressure/MOMENTS.md) proposes that all positive moments of the logarithm of the density under the law are finite throughout the open interval, including finite relative entropy.

At commit [ea2d7af](https://github.com/GettysburgResearch/collatz/commit/ea2d7af04161862a210cdeca0fb0765b9f7f5649) the fresh replay built 31 of 31 Lean modules with warnings treated as errors and 107 printed axiom checks. The repository checkout regression suite passed separately. Those tests do not certify the written analytic results.

[Power integrability](noether/POWER.md) strengthens the unconditional conclusion to \(f\in L^{1+\delta(\theta)}\) for some \(\delta(\theta)>0\) everywhere below the entropy threshold. It replaces the length of an exceptional terminal interval with the [total length of disjoint witnesses](noether/DEFECT.md). Neither this argument nor log moments gives an explicit value of the power or a bound on an individual prescribed integer.

## Sharper density powers and the pointwise pressure question

[The moment criterion](pressure/SHARP.md) proposes the sharp strong \(L^q\) condition for \(1<q\le2\), namely \((1-\theta)^q+3^{q-1}\theta^q<1\). It includes all finite powers above one when \(1/2\le\theta<\theta_*\), since the condition is necessary even for \(q>2\). The proof keeps the divergence of the altered environment. [Chronological predictions](pressure/INNOVATIONS.md) give the needed input bound and [forward control](pressure/FORWARD.md) handles terminal disclosures when only the drift to the right is known. This is a written result for review.

[Pointwise pressure at each ordinary root](noether/ROOTS.md) gives a proposed dichotomy between two right derivatives at 1. At the root 1 the distinction depends on a logarithmic upper bound for the stopping times of starts that do terminate. No such upper bound is assumed or obtained here.

[Simultaneous congruences](ramanujan/FLAGS.md) records what would be required for a critical forward family to saturate its entropy bound when the local law is a mixture. It gives an example showing why the congruences in isolation do not suffice.

[Two simultaneous congruence tests](iris/HEX.md) supplies a nonresonant pair of parameters when an entire strip of slopes is available. The argument uses the grid crossing lemma. A single prescribed trajectory may have too little freedom to select such parameters.

## Single forward orbits and analytic increments

[Additive growth](iris/SUMPRODUCT.md) applies to a single trajectory with \(2^{aL+o(L)}\) distinct states of size \(2^{L+o(L)}\), for \(0<a<1\). Every subset of the same size exponent expands by a power under addition. In particular, the parity entropy of a local limiting process must strictly exceed a under the stated assumptions. The hypotheses do not cover arbitrary escapes.

[The fair physical-clock increment](ramanujan/INCREMENTS.md) describes the one-sided generating function of consecutive inverse densities after dividing each coefficient by its positive index. The proposed moving contributions come from escaping components. A zero lower limit of the indicated norm still needs to be proved.

At [abf6620](https://github.com/GettysburgResearch/collatz/commit/abf662001ea39c91708d8970b8b1810c64aea9aa), the clean replay passed 32 of 32 Lean modules with 111 printed axiom checks, and the checkout regression suite passed.

## At the critical integer-translation bias

[Distinct first gaps](pressure/SPLIT.md) give a uniform \(L^{1+\epsilon}\) bound on the fair collision interaction, using a fractional real moment for matched trajectories and a record-height decomposition. [The exact critical clock law](pressure/CLOCK.md) uses this bound to pass joint mixing through the product. The proposed result for the population at bias \(3/4\) is
\[
     \mathbb E K_n=\mathcal D\sqrt{n/(2\pi)}+C_0+O(n^{-1/2}).
\]
It sharpens the lower limit and sublinear upper bound of PR 215. The unrestricted collision energy is \(\mathcal D n+C_1+O_A(n^{-A})\) for every fixed A. These are written proofs, with the joint mixing and cubic cap taken from the cited literature. The tilt \(3/4\) is distinct from the entropy threshold for absolute continuity.

[At a fixed total](pressure/ROWS.md) the same calculation predicts order \(n^{1/4}\) for the conditional mean at central totals under the tilt, with an explicit crossover to the much larger means from rare totals. [Lean](pressure/SplitTransfer.lean) verifies the finite inequality transferring the mixing estimate through restricted products. [An integer replay](pressure/check_clocks.py) checks the two-clock recurrences directly on 199,139 words through depth 10 with totals at most 18.

## Finite numerators and an analytic formulation of full convergence

[Additional ternary digits](noether/OVERHANG.md) concerns raw finite numerators beyond the number of odd steps. Positive entropy of the entering phase must be paid for again on disjoint windows of increasing length. The proposed bound includes an explicit cost for changing the source law.

[The unweighted logarithmic input](ramanujan/HARDY.md) includes periodic components as well as escapes. Under the stated comparison input, convergence of every positive orbit to the cycle of 1 is equivalent to a subsequence of the indicated analytic iterates converging to zero in measure after the two trivial coefficients are removed. The proof does not establish that vanishing.

At [6ca8182](https://github.com/GettysburgResearch/collatz/commit/6ca8182ce96986bbd78f3859e60e4b863261cd55) all 33 Lean files rebuilt with warnings treated as errors. There were 116 printed axiom checks and the checkout regressions passed.

The [Lean equivalence](ramanujan/Hardy.lean) checks the exact iterated coefficients and both logical directions assuming the two named inputs Tail and Charge. [Additive growth §§7–8](iris/SUMPRODUCT.md) now treats sums with arbitrary nonzero coefficients and limits the weight of zero-entropy components in the orbit's local law.

[A finite three-interval argument](pressure/CHARGE.md) now derives the signed lower bound from positive lower density and the high-source estimate. [Lean](pressure/Charge.lean) checks this implication and the resulting conditional equivalence.

[One physical date](pressure/ONECLOCK.md) gives a full harmonic law for a moving parity window, including the following single-date criterion. Write \(T\) for the shortcut map. Under the cited inputs, universal convergence is equivalent to
\[
             \limsup_{n\to\infty}\frac1n
                \sum_{x=1}^{2^n}\frac{(-1)^{T^n x}}{x}\ \ge\ 0 .
\]
This sharpens the time average in PR 225. Establishing this sign for the actual parity permutation remains open.

[Entropy along a long inverse word](noether/RADIATION.md) proves a strict gain under the stated maximal conditional entropy assumption and an averaged consequence on interior partitions. [OrbitSum.lean](iris/OrbitSum.lean) formalizes the finite additive covering and projection inequalities in the single-orbit argument.

The last full replay at [e777025](https://github.com/GettysburgResearch/collatz/commit/e777025455655a22a2e403baad24d4f048d2a0eb) passed all 35 Lean modules, with 126 printed axiom checks. The checkout regression suite passed separately.

[Conditional trit entropy](noether/SIDE.md) allows an arbitrary jointly ergodic side process. Under its hypotheses the output entropy per gap given the side process is the smaller of the conditional input entropy and \(\log_2 3\). A consequence for a maximal inverse family is a threshold for how much information remains after observing a fixed periodic selection of gaps. [Fate.lean](pressure/Fate.lean) and [OneAverage.lean](pressure/OneAverage.lean) give the sign gap on individual ordinary paths and the approximation by finitely many such paths.

[The size of a covering class](iris/MAXWELL.md) proposes a Maxwell limit for the multiplicity of the fair finite real and ternary affine walk at an endpoint sampled from its law. A uniform lower-tail estimate gives the support volume \(2/\sqrt{\pi n}\,(1+o(1))\) and a transition at power \(-2\) for integrals on the occupied set. This result uses the cited coalescing grade theorem for a finite number of arms. It concerns random endpoints.

[HighSources.lean](pressure/HighSources.lean) derives the full signed estimate Tail by partial summation and an octave telescope. Its sole hypothesis is an unweighted comparison for the starting trit and an arbitrary terminal set.

[Every dyadic fibre](iris/SOLENOID.md) proposes a uniform version of the class-size law including the zero fibre. In particular this predicts \(2^{n+1}/\sqrt{\pi n}\,(1+o(1))\) distinct residues of the affine numerator modulo \(2^n\), with all normalized moments on the occupied set of orders above \(-2\).

## A fixed positive test and a converse about delayed starts

[AtFour.lean](pressure/AtFour.lean) checks an alternative conditional equivalence with the same two inputs. It uses only the sum \(c_n\) of reciprocal starts arriving at 4 after n shortcut steps. [Four](pressure/FOUR.md) gives a written proof that the changes in this sequence are absolutely summable and that its limit is \(\frac12\log(4/3)\) times the logarithmic density of the usual basin. Achieving the full constant remains open.

[Late visits](pressure/LATE.md) uses a moving cutoff in the arrival time. A single start x surviving through \(2N\) forces a weighted average of the deficits over \([N,2N]\) to be at least a constant times \(1/x\) up to an error smaller than any fixed inverse power of N. The proof also applies to very slow starts in the usual basin when the comparison uses the actual limit.

[Middle grades](noether/RENEWAL.md) gives a separate test on just the binary words of weight \(\lfloor n/2\rfloor\). The written argument gives a local limit and a moderate-deviation correction.

[Variation.lean](pressure/Variation.lean) proves a uniform bound on the sum of absolute successive differences of \(c_n\) over **every finite set of dates** using just the trit comparison. [Transport.lean](pressure/Transport.lean) verifies the weighted identities and the three-interval bound in Late visits.

[Recovering all earlier grades](iris/SOLENOID.md#5-one-unmarked-fibre-suffices-even-modulo-two) uses just the parity of each multiplicity in one deeper fibre and a small prefix table. The [integer check](iris/solenoid_check.py) reconstructs and compares every grade through depth 12. Section 6 gives a separate support-only argument using a longer prefix.

[Comparing exponents](pressure/EXPONENTS.md) combines the late-visit inequality with Shaik's fixed-exponent descent. A polynomial upper bound on individual times in the ordinary basin is equivalent to some inverse-polynomial rate for the one-sided deficit of the reciprocal sum at 4 relative to its own limit. Using the full comparison value \(\frac12\log(4/3)\) instead gives the equivalent question for all starts, requiring convergence too.

[A single upper grade](noether/RAY.md) gives a different positive test. With \(q_n(x)\) counting odd departures in n steps, it suffices to have a zero lower limit of the reciprocal mass through \(2^n\) with \(q_n(x)=\lceil4n/7\rceil\). The critical slope \(\log_3 2\) tests the absence of escapes. [Gaps in the support](iris/SOLENOID.md#7-exact-two-sided-gap-law-in-the-support) estimates how many points carry a copy of the complete smaller parity table.

At [15b6334](https://github.com/GettysburgResearch/collatz/commit/15b633485e0d1805ae65a6155f17885ffb0510ad) the clean build with warnings treated as errors passed 46 of 46 Lean modules with 163 printed axiom checks. The checkout regression suite passed separately. None of these replays verifies the outside analytic inputs.

[The moment threshold](pressure/CLOCK_MOMENTS.md) identifies the optimal polynomial decay exponent of the one-sided deficit at 4 with the supremum of the bounded absolute moments of the normalized time to the pair. Below that threshold the proposed moments are Gaussian. No positive order is assumed to lie below it. [One upper tail](noether/DELAY.md) detects the same exceptional starts by the excess of odd bits at one date. The [exponent bounds](pressure/EXPONENTS.md) also record a version using the numerical barrier of PR229.

[SupportSign.sufficient](pressure/Support.lean) combines the [finite reconstruction](iris/Anchor.lean) with the convergence theorem. It suffices to prove the lower sign bound at arbitrarily late dates for the linear statistic on a single unmarked residue support at each date, with its two finite row tests. These tests are part of the witness. The converse uses availability of suitable rows, for which the asymptotic result in [SOLENOID](iris/SOLENOID.md) gives a written argument.

[The moment function on starts without early descent](ramanujan/PRESSURE.md) identifies the decay exponent at 4 with the threshold of the reciprocal-weighted time moments on those starts. The same threshold persists when the required interval of no descent grows faster than all powers of log x, provided its length is still subpower in x and meets the stated lower bound.

[Ray.lean](noether/Ray.lean) verifies the implication to universal convergence from an arbitrarily small reciprocal mass on the square dates \(112m^2\) at grade \(63m^2\), assuming a central first-arrival estimate for each fixed target prime to three. [The converse](noether/RAY.md#5-square-sampling-and-the-formalized-implication) is a written argument. [An additional restriction](ramanujan/PRESSURE.md#5-a-further-restriction-to-the-least-members-of-local-meeting-classes) retains the moment thresholds using only starts that cannot reach an early meeting with any smaller positive start.
