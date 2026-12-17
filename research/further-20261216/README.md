# Arithmetic tests for a single positive Collatz orbit

**Exploratory research. Collatz remains OPEN.** We use the shortcut map \(T(2x)=x,\ T(2x+1)=3x+2\) and the odd return map \(2^{a_i}x_{i+1}=3x_i+1\) with odd positive states. Results in these notes are proposed deductions. The external statements in [the MIT report](https://math.mit.edu/~drew/alpoge-anon-claude/further/index.html) are treated as inputs, with their hypotheses identified in each argument. We have not rerun the external Lean projects.

**[Start with the short guide](GUIDE.md)** for the deduction from rational abc, a comparison of the four- and six-date results, and the missing step for convergence. The [unrestricted-length test](words/WINDOWSET.md) uses only rational abc. The [future drop](states/GROWTH.md) uses additional arithmetic and geometric inputs.

## A test that would decide convergence

Use shortcut time, \(X\) uniform on the integers in \([N,4N)\), \(\nu=\log 2-\frac12\log 3\) in natural logs, and \(n=\lfloor\log N/\nu\rfloor\). The proposed [one-residue test](sieve/NINE.md), conditional on the earlier progression and arrival estimates specified there, is
\[
 \text{all positive integers reach one}
 \ \Longleftrightarrow\
 \liminf_{N\to\infty}\Pr(T^nX\equiv 8\bmod 9)\le 11/63.
\]
The right-hand estimate is open. Two adjacent odd departures force this residue. A least bad launch would supply extra mass through its incoming paths.

A [nested variant](sieve/TRIT_TAIL.md) tests the same endpoint against sets of residues modulo increasing powers of three. The proportion of allowed residues decays exponentially. A single failure would put a positive proportion of endpoints inside all the tested sets simultaneously. The missing estimate would show that this proportion tends to zero along a subsequence.

[Phase](sieve/PHASE.md) analyzes the law on an ordinary interval at the critical date. [Lag](sieve/LAG.md) gives a test for escape alone using total variation between successive dates. Its predicted threshold at the center of the transition on $[N,3N)$ is $1/8$. Nonstandard cycles would be invisible to this lag test.

## Four dates at every launch

[The four-date power test](words/FOURPOWER.md) gives a proposed result for **every** fixed positive odd launch X. For every reduced modulus greater than two and any four offsets, once the last date N is sufficiently late, primes detecting any relation active at N have total log weight at least $\delta_X N$. The only possible exceptions require reduced modulus two and an exact square of the unweighted product. The reduced modulus is the original modulus divided by its common gcd with all the coefficients. [Fourth powers](states/FOURTH.md) rules out divisibility by four with just eleven integer sums. [Gaps between visits](words/LACUNARY.md) shows that there are at most $O_X(1+\log T)$ exceptional quadruples through date T. [Lean](words/Lacunary.lean) checks the last spacing inequality. [Prime factors of the states](states/STATEPRIMES.md) gives additional restrictions on such a square. [Smith invariants](states/SATURATION.md) determines the valuation lattice and the degree of the real radical extension.

[Counts for longer lists](words/COUNT.md) uses the six-date estimate below to bound the fraction of bad lists of any fixed length at least seven by $O_s(R^{-3})$ for last date between R and 2R, outside finitely many launches. The corresponding bound at every fixed launch is $O_{s,X}(R^{-2})$. [A set of dates](words/SUBSEQUENCE.md) gives simultaneous separation after deleting at most logarithmically many dates through T for lists of up to six and four respectively.

## Arbitrary powers at three dates

For any fixed odd launch, [the three-offset estimate](words/COEFFICIENTS.md) gives multiplicative independence modulo **every kth power** of any one, two or three distinct late offsets. The proof uses [the triple argument](offsets/TRIPLES.md), then excludes polynomial identities using root orders. [Lean](words/Roots.lean) checks this last exclusion for arbitrary lists and multiplicities. [Prime multiplicity](words/RANK.md) gives a separate abc-only bound for larger products with exponent one on every factor.

## A prime occurring once across four offsets

Write $2^{A_n}x_n=3^nX+C_n$, where $A_n$ counts the halvings through n odd steps. The [shortest proof](offsets/DIAGONAL.md), assuming rational abc and rational-point truncated Vojta on fixed surfaces, gives a uniform estimate. Outside finitely many positive odd launches, choose any one to four positive dates ending at a sufficiently large N. The product of the primes occurring **exactly once in the full product of offsets** is at least $2^{N/1000}$, even after excluding the divisors of $6X$. The threshold for N depends on X. A separate estimate gives independence for arbitrary exponents modulo every kth power.

[Two monomial ratios](words/TORUS.md) and an additional pair of coordinates give three inequalities on prime weights. [Lean](words/Torus.lean) checks the final contradictions with a loss of 1/1000 in the normalized weights. The prime counts and geometric inequalities are written proofs. The [pair bound](offsets/PAIRBUDGET.md) gives private primes at the last date against any two earlier dates.

[Larger sets of dates](offsets/FOLD.md) allow up to two algebraic dependencies among the normalized states when all terminal pairs are generic. [Common divisors](words/DIVISORS.md) treats arbitrary numbers of dependencies under a separate condition on the sets where pairs of coordinates take the value one. These two criteria use higher-dimensional truncated Vojta.

[A short interval of dates](offsets/CLUSTERS.md) and [small states](words/SMALLCLUSTER.md) allow any fixed number of earlier dates provided the number of halvings between the first and last of them is $o(N)$. The last offset at N can be arbitrarily far from this interval. The proposed independence estimate allows varying launches with $\log X=o(N)$ and assumes distinct states.

[Small earlier states](words/SLOWDATES.md) and [unit monomials](words/UNITCLOSURE.md) give a different result for each fixed start. All earlier selected states may have subexponential height in N with no spacing requirement. The terminal state is unrestricted.

## Five dates

[Five offsets](words/FIVE.md) and [Cubic](words/CUBIC.md) extend the statement on power relations to five dates for every odd exponent $k\ge3$. Under rational abc and truncated Vojta on the stated surfaces, for all but finitely many launches, take sufficiently late N and any five distinct positive dates ending at N. If $k\nmid B_N$, the product of primes outside $6X$ where $\sum_i B_i v_q(C_i)$ fails to be divisible by k is at least $2^{10^{-9}N}$. The threshold for N may depend on X. [Lean](words/Five.lean) checks the finite separation argument, including the allowed error, for all eleven cases in the first reduction. A [second Lean certificate](words/Cubic.lean) checks twenty cases covering all odd primes.

[Every modulus at five dates](words/PATH.md) reaches **all** $k\ge2$ with an ineffective absolute constant in place of $10^{-9}$. For the missing square case, [the dimension comparison](offsets/HILBERT.md) uses EffectiveSubspace over fields of degree at most two. Comparing jets at the origin with separate bases at three and infinity forces consecutive date ratios below $.587$ on any remaining surface. [Lean](offsets/JetBounds.lean) checks the resulting incompatibility with the prime weights, starting at the squared dimension inequality. No argument here forces a power relation from escape.

[Orders on a four-date curve](states/ODD.md) and [the cubic case](states/CUBE.md) exclude every odd prime exponent in the polynomial case even at a fixed launch. [Ratios on a surface](words/CONE.md) treats a different degeneracy. [Two units](offsets/UNITSPAN.md) restricts the function field if the weight of primes occurring once in a five-date product is negligible.

## Six dates

[How often can six offsets fail?](words/SPARSE.md) Under rational abc and the specified rational-point truncated Vojta inputs, outside finitely many odd launches there are at most **an absolute constant number of sextuples in each sufficiently late interval $R\le N<2R$** whose product of offsets has squarefree part below $2^{cN}$. Here N is the last date and $c>0$ is absolute. The threshold depends on the launch. This gives $O_X(\log T)$ such tuples through T. Every remaining small case must be an exact square. The arguments use written geometry and are open to review.

[Arbitrary powers](offsets/SIXPOWER.md), using the [fixed-locus comparison](offsets/ABSOLUTE.md) with EffectiveSubspace in bounded degree, gives the same sparsity for general power tests. For any modulus and coefficients active at N, either primes outside $6X$ detecting the relation have log weight at least $cN$, or the normalized product is an exact rational power after reducing the coefficients and modulus. The [integer certificate](offsets/check_sixpower.py) checks the dimension-three cubic step.

[The six-date alternative](words/SIXSQUARE.md) uses rational abc and rational-point truncated Vojta. Outside a finite set of launches, take any six distinct positive dates ending at sufficiently large N for the chosen launch. Either the product of offsets has odd-order primes outside $6X$ of total binary log weight at least $cN$ for some absolute $c>0$, or **the product is an exact square**. The exception requires the sum of the dates and the sum of their preceding clocks to be even, and the six normalized states must lie on a fixed finite list of surfaces. The list is ineffective. [Lean](offsets/ExactSquare.lean) checks the last arithmetic step from a cleared square identity. The proof leaves the exact squares open.

[The Laurent polynomial test](offsets/LAURENT.md) restricts the exceptional square surfaces admitting a parametrization by units outside two and three.

[The determinant argument](offsets/SURFACE.md) uses derivatives on a fixed surface to handle extra independent coordinates. It also gives a second proof of the five-date result above without EffectiveSubspace. It relies on the local differential estimates and the Wronskian argument in §§2–6, all on paper.

[Six offsets](words/SIXRANK.md) treats sequences on which all pairs of normalized states are generic and the algebraic locus contains the diagonal. Subject to the stated Vojta and abc inputs, if the primes of order one have negligible total log weight, the locus must be a surface or the last five coordinates must lie on a surface with the first free. The [integer calculation](words/check_six.py) verifies the exclusion of fourteen configurations in dimension three.

[The index bound](offsets/FRAME.md) uses the five-date theorem and rational abc. It gives the six-date power test whenever the modulus after cancelling all common factors with the coefficients exceeds an absolute constant. In particular any six offsets are multiplicatively independent over the rationals once the earliest date is sufficiently late, outside finitely many launches. [Small parameters](words/MOVINGSIX.md) confines one remaining polynomial case to $\kappa>0.94$. [A Taylor estimate](words/TAYLOR.md) strengthens this to $\kappa>0.96$.

## Information about possible exceptions

For each fixed positive odd launch X, the [product of any one, two or three prefix offsets](offsets/TRIPLES.md) at distinct positive dates through a latest date N has squarefree part at least \(2^{\eta_X N}\) once N is large, for some \(\eta_X>0\). There is no growth restriction. The proposed proof combines the pair estimate below with truncated Vojta. On an exceptional curve it finds polynomials vanishing together at a rational parameter. At that parameter the triple product after normalization is negative, yet on the actual points it is positive. This rules out a constant times a polynomial square.

For [four dates](offsets/QUARTIC.md) there is a proposed extension for an escaping orbit when each earlier date paired with the last eventually avoids every fixed algebraic curve. Dependencies among the three earlier dates are allowed. A [rational certificate](offsets/check_quartic.py) verifies the 240 finite inequalities.

For a related estimate on two sampled dates see [Regular](offsets/REGULAR.md). That argument uses the real limit of the normalized states of an escape. It controls repeated prime factors in a larger set of labels, with a condition on the sampled dates.

## A test on every pair of offsets

Let \(2^{A_j}x_j=3^j X+C_j\), where \(X=x_0\) and \(A_j\) counts the halvings through j odd steps. Our [strongest pair estimate](offsets/DISTANCE.md) gives, with an absolute \(\delta>0\),
\[
 \sum_{p:\ v_p(C_j)\not\equiv v_p(C_l)\ (\mathrm{mod}\ k)}\log_2 p
       \ge \delta l
 \quad(1\le j<l,\ 1+\log_2 X\le\delta l,\ k\ge2).
\]
This uses rational abc and the effective Subspace Theorem in degree at most two. For squares it means that the squarefree part of \(C_jC_l\) is exponentially large. A [rational variant](words/REFINEMENT.md) gives an explicit cutoff for exact equality of classes. Both are written proofs. [Frames.lean](offsets/Frames.lean) verifies the numerical margins and local polynomial identities in the first proof.

[Power classes of the offset](offsets/CLASSES.md) uses rational abc twice, once on an individual prefix and again on the interval between two matching classes. At all sufficiently late dates from each fixed launch a square class occurs at most twice. For every higher power a class occurs at most once. The proof permits unbounded individual valuations. [The Lean proof](offsets/Conclusion.lean) takes the classical abc statement as a hypothesis and proves the eventual multiplicity bounds from the path equations. No step yet forces a repeated class on a hypothetical escaping trajectory or nontrivial cycle.

[Mixed](offsets/MIXED.md) reduces the four-date squarefree problem to a single curve containing all four coordinates. In this case [Curve4](words/CURVE4.md) excludes parameter degrees up to 17 by a [finite search](words/check_curve4.py) and a polynomial divisibility argument. [Gaps](words/GAPS.md) and [interpolation at zero](offsets/MOMENTS.md) extend the exclusion through 25. For arbitrary degree the [Wronskian argument](words/WRONSKIAN.md) and [weighted lattice estimate](words/TINY.md) exclude a sequence of such polynomial models whose first degree is negligible compared with the last. The finiteness proof uses none of these finite searches. It gives no explicit upper bound to compare with 25.

[A four-date estimate at every fixed launch](states/BAND.md) gives an exponential lower bound on the squarefree part of $C_{n_0}C_{n_1}C_{n_2}C_N$ if $n_0\ge N/4$, $n_1\notin(N/12,N/2)$, $n_2\notin(N/8,2N/3)$, or $x_N\le3^{N/8}$. The constant may depend on the launch. The [integer verifier](states/check_band.py) checks 26 cases with 379 terminal inequalities.

[A binary linear system](states/BINARY.md) now forces degree at least 101 in the remaining four-date case on a curve. The [C++ check](states/check_binary.cpp) enumerates the candidates through degree 100 using the earlier inequalities and a test in the ramified 2-adic ring.

[The first 2-adic radius](states/GAUSS.md) gives a restriction from the polynomial square itself. A proposed calculation in characteristic two rules out every odd denominator for its valuation.

[Five labels on a curve](offsets/FIVECURVES.md) and [parameters of small height](offsets/MOVINGFIVE.md) give simple-prime estimates. In the remaining rank-two case with all pairs generic, even the second smallest of the five state log heights must be of order N on any sequence of violations. [Logarithmic Kodaira dimension](words/KODAIRA.md) gives a more general restriction on algebraic dependence over units, using Vojta and the indicated results on quasi-Albanese maps.

## Other tests on an individual orbit

[Parity word complexity](words/SIMPLEX.md) uses EffectiveSubspace from the [parent project](https://math.mit.edu/~drew/alpoge-anon-claude/index.html). An ordinary escape would require at least a constant times \(n\log\log\log n\) different binary blocks of length \(n\) for every sufficiently large \(n\). The argument uses a finite prefix, with an explicit though impractical threshold. High complexity is compatible with a bias toward odd steps. The proof is written mathematics.

[Private primes](offsets/PRIVATE.md) addresses larger products. Assuming rational abc, for any fixed number of tested dates with subexponential endpoint heights, the last offset has a prime occurring exactly once and missing from all the other offsets. The argument separates small rational approximations to ratios of dates from exact rational powers. The finite inequality (1) is elementary.

[Power classes of actual states](states/INCIDENCES.md) uses uniform bounds on rational points. On any positive-density sample of a simple odd trajectory of length N and linear total clock, the number of square classes is at least a constant times \(N^{4/7}\). The estimate also holds on one primitive period. See [elliptic twists](states/TWISTS.md) for the product of three states and [prime coordinates](states/CODES.md) for elementary bounds. These are written proofs. None gives an incompatible upper bound on the number of classes.

[Longer walks](states/HIGH_POWERS.md) use a [higher abc argument](states/HIGHER_ABC.md) to give almost linear growth in the number of classes for large exponents. [The floor argument](states/FLOORS.md) treats all exponents when the log heights of the sampled states are bounded by a fixed multiple of the log of N times the minimum of the segment.

The [Lean incidence proof](states/FINITE.md) checks the finite calculation from the affine relations, multiplier cutoffs and an explicit rational point bound to the edge inequality. A [degree obstruction](states/LIFTS.md) limits direct encodings of Collatz by the expanding projective maps in the further statements.

[Weighted windows](states/WINDOWS.md) and [products of three or more states](states/CURVES.md) use a [moving-parameter argument](states/MOVING.md) for local products on a path. [Entropy](states/ENTROPY.md) treats individual states on high segments. If the minimum $m$ has $\log m\ge N^\alpha$ for fixed $\alpha>0$, one may discard $o(N)$ dates and separate all remaining reduced state ratios by a positive multiple of $\log m$ in log height. With abc and heights at most a fixed power of $m$, this gives $N-o(N)$ distinct square classes.

[Local estimates](states/LOCAL.md) allow deep excursions outside the two sampled dates. [Windows with growing gaps](states/CLOCK_WINDOWS.md) gives a corresponding product test for bounded numbers of dates. [Matrix scaling](states/SCALING.md) retains the full exponents in the prime factorizations. Under rational abc the vectors of prefix offsets at any positive density of dates through N have rational rank at least a constant times $N^{2/3}$, even after removing primes of sufficiently small total log weight.

[Rank at small states](states/LOW_RANK.md) raises the bound to a constant times $N/H$ when the marked states have log height at most H.

## Choosing a predecessor

[Routing](inverse/ROUTING.md) and [Fixed](inverse/FIXED.md) give elementary constructions using one independent exponent per row. Given a modulus D, all residues compatible with oddness, and any odd target prime to three, the number of odd inverse steps and the threshold for the total halving budget are both $O((1+\log D)^{8/5})$. Every exact budget above the threshold works. [Linear](inverse/LINEAR.md) recovers the earlier logarithmic order using a two-logarithm input and a small variation of the interval spacing. This selects a new start and cannot force the future of the prescribed target.

[First arrivals](inverse/ARRIVALS.md) counts launches with a prescribed arrival time, number of odd steps, congruence and a small affine intercept. At the central clock a single chosen target can collect a positive fraction of all possible launches in the interval. The target can vary with the clock.

## What transfers between launches

[Matching finite prime records](sieve/TARGETS.md) combines a [large-prime argument](sieve/CLUSTERS.md) using truncated Vojta with earlier local mixing and first-arrival inputs. Even extensive agreement of prime data and initial parities can be arranged on paths to different prescribed targets. The conclusion is about existence of other launches. [Joint trajectory estimates](sieve/TRAJECTORIES.md) track divisibility at many dates.

[Separated powers of three](bands/BANDS.md) uses the rational effective Subspace Theorem for a mean-square bound on terminal parity correlations under several translations. An average over translations leaves the statistic at one specified translation open.

[Specified translations](bands/OFFSETS.md) gives a separate proposed proof for fixed numbers of affine images using a full binary period. A critical unresolved issue is replacing the uniform input over that period by a much shorter interval of ordinary starts.

[Exact intercepts](inverse/CONTACTS.md) gives an elementary necessary condition for escape. In every sufficiently large octave there would have to be a target with many inverse words sharing exactly the same large dyadic intercept. A stronger quantitative version uses a prescribed-target merger estimate. The matching upper estimate that could exclude escape is open.

[Fractional starts](bands/FRACTIONAL.md) and [Clock](bands/CLOCK.md) recover component information from residues along an inverse path. [Scale](bands/SCALE.md) expresses the first hitting time as a weighted correlation on a finite rational grid. [Lean](bands/Scale.lean) checks the common-target and clock identities. A proof of the required positive correlation would give convergence.

[Affine lines](bands/AFFINE.md) gives a proposed independence theorem for integer landings. For example, draw a uniform unit u modulo $3^m$. The integer labels at u, $-u$ and $5u+3$ converge jointly to three independent draws from the same distribution. The proof compares two copies over the same low trits. Multiplication by powers of two or three alone falls outside its hypotheses.

[Fixed differences](bands/SHIFTS.md) and [Triangles](bands/TRIANGLES.md) extend this to the case of equal slopes on averaging over depths, including the pair u and $u+2$ on an allowed class. [Uniform](bands/UNIFORM.md) gives a relative asymptotic at a specified integer landing, with a Gaussian transition for exponentially large landings.

[Curved phases](sieve/CURVATURE.md) treats the measures in Phase. With the estimates cited there, any smooth change of angle with second derivative bounded away from zero gives Fourier decay faster than every inverse power of the log frequency.

[Regeneration](sieve/REGEN.md) analyzes the distribution of a ternary intercept on fair paths that stay below a fixed linear boundary for their odd counts. Under the cited inputs, the Fourier coefficients have summable p-th powers for some $p<2$. [Pressure](sieve/PRESSURE.md) and [Gaps](sieve/GAPS.md) handle the random lengths of the blocks. A [finite check](sieve/regeneration_check.py) compares the lifts with direct sums.

[Uniformity in the initial frequency](sieve/UNIFORM.md) and [Gaussian tails](sieve/GAUSSIAN.md) give additional estimates. [Curvature on individual ternary fibres](sieve/POWER.md) gives power decay for almost every target under trit Haar probability. A fixed positive integer is outside this guarantee.

[Separating two shifted paths](bands/RELEASE.md) uses EffectiveSubspace to strengthen the quarter-power lower bound on ordinary integer displacements. [Powers](bands/POWERS.md) gives a sharp asymptotic for the expected absolute difference of odd counts at displacement $(4/3)^j$.

[Parity sums](inverse/GAIN.md) uses the rational Subspace Theorem to gain an exponential factor in a Fourier first moment at odd-count proportions away from $1/2$. [Ternary consequences](inverse/TRIT_GAIN.md) uses the proposed entropy arguments cited there to enlarge the range of fixed-count lower bounds at every unit target.

[Mixed frequencies](sieve/MIXED.md) keeps real frequencies arbitrary in a Fourier estimate over ternary characters. [Restricted lifts](inverse/RESTRICT.md) bounds the Fourier energy of ordinary origins of a common endpoint on a prescribed set of trit frequencies, assuming typicality of the parity tapes.

[Physical scales](inverse/FISHER.md) and [weighted records](inverse/LADDERS.md) extend this restriction estimate with errors depending on the lengths of the intervals. A polynomial bound on the record sums would improve the errors and is open.

[Weighted energy](inverse/WEIGHTED.md) gives a sixth-power estimate at arbitrary grades, using the dyadic result below and earlier entropy arguments. [The critical atom test](inverse/THERMAL.md) uses [the location of long zero runs](inverse/JITTER.md) and [a second trit path](bands/DUAL.md). Subject to the earlier inputs, a uniform bound $L(g)\ll_\epsilon (2+g)^\epsilon$ for every $\epsilon>0$ would force divergence of the critical weighted series for the tree of $-1$. This concerns the negative tree. The uniform bound is open at $p=1/3$. [Continuation in the bias](inverse/TILT.md) uses the interval calculation below to show, under the indicated inputs, that the subpolynomial condition on $L_p$ is equivalent to boundedness and holds on a relatively open subset of $[.19,1/3]$ containing $[.19,.20+\epsilon)$ for some $\epsilon>0$. Closedness at a possible first failure remains an issue.

[Pure masks](bands/PURE.md) uses EffectiveSubspace to bound certain grade sums of complex phases. [Binary orders](inverse/BINARY.md) applies the theorem to the rational tables from PR 244, giving a growing improvement over the square-root lower bound on their binary divisibility at every positive endpoint.

## Dyadic summability at bias one third

[Fourth moment](sieve/QUARTIC.md) gives a proposed computer-assisted proof of the stronger estimate $\sum_\xi|\widehat\eta_{1/3}(\xi)|^4<\infty$. Thus the sum of **two** independent binary starts already has a square-integrable density. The calculation bounds the fourth-power sum in a normalized averaging recursion by $0.847752<1$. It uses [integer Fourier transforms](sieve/quartic_masks.cpp), [pure phases](sieve/quartic_pure.cpp) and [a certificate for the recursion](sieve/check_quartic.py).

[Prescribed counts at four](pressure/RENEWAL.md) gets the sharp fourth-power rates $O(n^{-3/2})$ over primitive frequencies and $O(n^{-2})$ for a single grade. [Four independent counts](pressure/FOUR.md) then gives an integer local limit. With $k_i/n$ in a fixed neighborhood of $1/3$, the number of ordered solutions to $D_1+D_2-D_3-D_4=h$ is of order $2^{-n}\prod_i\binom n{k_i}$, uniformly for $|h|\le R2^n$ at each fixed R. The same estimate holds with three plus signs and one minus. [Lean](pressure/PairDigits.lean) checks the additional finite digits.

[Sixth moment](bands/SIX.md) gives a proposed computer-assisted proof that $\sum_\xi|\widehat\eta_{1/3}(\xi)|^6<\infty$, over **all** dyadic characters, when the successive shortcut parities of the starting value are iid Bernoulli of parameter $1/3$. This settles the sixth-moment estimate asked for in [Loops](https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/weights/LOOPS.md) subject to review. In particular the sum of three independent such starts has a square-integrable density on the binary integers. This is an ensemble statement.

The proof combines a [finite mask calculation](bands/certify_masks.cpp), [integer bounds](bands/check_six.py) and a one-dimensional heat estimate. After taking sixth powers the resulting upper bound for the normalized sum is $0.271368$, apart from finitely many starting levels. This forces convergence. The finite calculation and written proof use no external Diophantine input.

[Uniform real frequencies](bands/INTERIOR.md) bounds the transform of a parity digit with prescribed count at every real phase. If either the depth at zero or the depth after multiplication by $3^k$ lies T bits inside its indicated range, the bound is $O(T^{-1/2})$. Near bias one third the proof uses just the summable pure-phase estimates and conditioning at a deterministic date.

[Entropy of trit labels](bands/RAW.md) bounds the amount of information in the labels of a Fourier path given all its clock values. The estimate applies to selected intervals, including ones where the incoming phase is unknown, and uses a direct recurrence for the smallest phases.

[A polynomial bound suffices](bands/POLYNOMIAL.md) for the negative-tree problem at bias one third. With the listed inputs, a bound of any fixed polynomial order on the strict record masses would already give a uniform bound and convergence faster than each inverse power for the increments. [A weaker sufficient condition](sieve/FLOOD.md) only requires $\log(1+L(g))\ll_\epsilon (g+2)^\epsilon$ for every $\epsilon>0$. It uses [prediction on sparse intervals](sieve/SHADOW.md). [Sparse supports](sieve/ISLANDS.md) and [the crossing argument](sieve/CROSSINGS.md) extend this to any one fixed exponent strictly between zero and one. [A diagonal argument](sieve/DIAGONAL.md) and [an explicit varying exponent](bands/DRIFT.md) weaken the required estimate further. The available subexponential bound still falls short. [Real frequencies](inverse/REAL_PACKET.md) and [all prefixes at once](inverse/CHRONOLOGY.md) give restrictions on a failure of rapid decay. [Repeated recovery](inverse/GROWTH.md) gives a quantitative lower bound on the jump count. [Joint accounting](bands/JOINT.md) improves the exponent using the marginal law of the clocks. [Window](inverse/WINDOW.md) treats all sufficiently long prefixes at once.

[Interval calculation](bands/INTERVAL.md) gives, for each $p\in[.19,1/3]$, a finite even d for which both dyadic summability and $d H_2(p)>2(d-1)p\log_2 3$ hold. The [integer check](bands/check_interval.py) reuses the same finite mask bounds at bias one third.

[Low orders](bands/SMALL.md) with a [second integer certificate](bands/check_small.py) gives the quantitative bound $\sum_{\xi\ne0}|\widehat\eta_{1/3}(\xi)|^6<1/250$. At every precision the probability of every residue for a sum of six independent binary starts with arbitrary odd coefficients lies within $0.4\%$ of uniform.

[Exact counts at one third](pressure/EDGE.md) proves the sharp upper rate $O(n^{-5/2})$ for the primitive sixth moment and $O(n^{-3})$ for the unnormalized mass at a single count. It works with arbitrary bounded functions of finitely many terminal bits, uniformly in an interval of biases about $1/3$. The proof uses the same integer computation, with no Subspace Theorem step.

[Six signed words](pressure/SIGNED.md) then gives an exact integer local limit. For all $k/n$ in a sufficiently small fixed neighborhood of $1/3$ and every $|h|\le R2^n$ the number of solutions to $D_1+D_2+D_3-D_4-D_5-D_6=h$ is of order $2^{-n}\binom nk^6$ at fixed R. All six words have count k. The proof of positivity uses mixing under multiplication by three on $(\mathbb R\times\mathbb Z_3)/\mathbb Z$ and short blocks of fixed grade.

[Near the fair source](pressure/FAIR.md) gives a proposed sharp decay bound for the dyadic Fourier moments of a random starting value with independent Bernoulli-p parities. For each fixed $d>3$, sufficiently close to the fair source, the d-th power sum at exact denominator $2^n$ is at most $C_d |1-2p|^d n^{-(d-1)/2}$. Together with the packet lower bound this puts the limiting critical summability exponent at three. The proof uses a two-step variance estimate and the earlier conditional mask bound. The separate calculation above reaches $p=1/3$.

[Exact odd counts](pressure/GRADES.md) and [integer coincidences](pressure/LANDINGS.md) give a local limit for the intercepts $D_w$ in $2^n T^n X=3^k X+D_w$. If $k/n$ is sufficiently close to $1/2$, each integer $|h|\le\delta 2^n$ has at least $c\,2^{-n}\binom nk^4$ ordered representations $D_1+D_2-D_3-D_4=h$ by length-n words with exactly k odd steps. The constants are positive and ineffective. The argument separately handles the binary, ternary and real restrictions on h. It does not require h to be typical. The four starting residues are free.

[Three central counts](pressure/CENTRAL.md) handles any three prescribed odd counts within a fixed multiple of $\sqrt n$ of $n/2$. Under the stated inputs it gives a local limit with power error for the signed sum of three numerator integers and a positive lower bound at every residue modulo $2^n$. [Three integer numerators](pressure/TRIADS.md) then proves strict positivity throughout the interior of the support on the real and ternary product. In particular with any three such counts, every $|h|\le R2^n$ at fixed R has order $4^n/n^{3/2}$ exact representations $D_1+D_2-D_3=h$ for n sufficiently large. [Lean](pressure/TripleDigits.lean) certifies the four finite digit sets used for this extension.

[A cubed energy bound](pressure/HEAT.md) gives an explicit sixth-moment estimate for a binomial recursion with prescribed boundary terms. [Lean](pressure/Heat.lean) verifies the estimate on every finite horizon, including its constant $3/2$.

## Critical incoming paths

[Logarithmic limit](ladder/LOGARITHMIC.md) gives a pointwise weighted Green sum limit for Haar-almost every ternary target at critical bias. The formula applies in both cases of the stopped-block dichotomy. [Collisions](ladder/COLLISIONS.md) tests the square-integrability criterion to 1,536 trits and bounds the identical-word contribution. Boundedness remains open. Neither an almost-everywhere assertion nor the empirical results settle any particular positive orbit.

## Reproduction

Use Lean 4.26.0 and mathlib at `2df2f0150c275ad53cb3c90f7c98ec15a56a1a67`. From that project run `lake env sh /absolute/path/to/further-20261216/replay.sh`. The [runner](replay.sh) builds in temporary directories and runs the Python checks. The fourth- and sixth-moment certificates need Python 3.10 or higher and g++ with C++17 and signed 128-bit integers. The polynomial degree check needs C++20.

The Lean files check the deductions identified above. The Python scripts replay bounded examples and include floating-point comparisons where indicated. These checks do not verify the written asymptotic results or the external theorems.
