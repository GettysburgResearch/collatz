# Checkpoint 2: native clocks, periodic inverse complexity, and exact product structure

**Subsequent attribution review:** the independent native-clock Brownian mechanism is prior work; this checkpoint's actual first-minimum transfer is separately scoped. See [the all-branch priority audit](PRIORITY_AUDIT.md) and the amended paired-normality note. A verified reconstruction is not itself a claim of first discovery.

**Status: independent written reconstruction of the frozen sources identified in CHECKPOINT_02_REPLAY.json. Collatz remains OPEN.** The coordinator checked the mathematical interfaces below against the actual source statements. The infinite conclusions have not been formalized in Lean in this pass. The three Astra 6.2 Ultra researchers continue working after this checkpoint.

## 1. Actual paired words through the first global minimum

Source: `explorer_b/TRUE_PREMINIMUM_PAIR_WORDS.md`.

**Verdict: source-qualified written theorem reconstructed.** Fix an odd integer multiplier P greater than one and prime to three, and a fixed integer shift d. For ordinary inputs n in an octave, the actual synchronized trajectories from n and Pn+d have uniform paired parity-word frequencies through the typical full first-minimum clock. The same is true at either actual first-minimum clock and their minimum or maximum. The prime-input version is unconditional. These are convergence-in-probability statements as the initial source grows, not a theorem about a fixed integer's infinite tail.

The first crucial ingredient is a uniform finite-clock exceptional bound `exp(-c m/(log m)^C)` for affine comparison slopes `P 3^s`, uniformly in binary-integral intercepts and `|s| <= m^2`. The embedded grade walk gives a residue occupation estimate; the logarithmic-form valuation bound controls its physical holding times. Exponential martingale bounds, rather than merely almost-sure convergence, pay for a growing union of possible continuations. A finite large conductor is chosen only after the desired word length and tolerance. Fourier cancellation and collision entropy then force the required finite-word law, with no unjustified growing-conductor limit.

The second ingredient is the actual one-source preminimum height law. Leen's original version-2 theorem and Height Process proposition give tight first-minimum clocks and deviations from the logarithmic chord. Distinct positive preminimum states bound the additive logarithmic toll by a harmonic sum. Thus, at every actual common date before either minimum, the true pair belongs to a list of at most `exp(O((log X)^(3/4)))` affine continuations. This list is small enough for the near-exponential exceptional bound. The true continuation selected by the preceding history is not assumed to have a fresh Haar law.

At each lower height cut, the bad mark is the union over that entire list and all relevant window lengths. This one bounded mark is transported by Wren's first-landing comparison. Taking the union before transporting is essential: no multiplier equal to the number of possible continuations is applied to the landing error. The moderate source has enough original binary digits for all its short tests. A finite collection of logarithmic shells covers the descent except for an arbitrarily small proportional terminal strip. The order of limits is source size first, then the strip proportion and word tolerance.

The coordinator read [Wren Paper 7 v3, Proposition 6](https://rstation.ai/problems/collatz/papers/7), [Weaver Paper 18, A.2 and C.2](https://rstation.ai/problems/collatz/papers/18), and the original TeX of [Leen's Brownian-motion paper, version 2](https://doi.org/10.5281/zenodo.23269488). Their actual input is a law of a first landing at an ordinary integer, and the displayed scale ranges match the telescope. This is imported written mathematics; no local compilation of those developments is asserted.

### Why the prime statement needs no RH

For a fixed final tolerance, choose an early fusion clock `u = c log X` small enough that the removed prefix changes the word table negligibly. Average shifts up to `X^delta`. Counted adjacent fusion fails on prime inputs with probability `O(sqrt(delta/c))+o(1)`, using Brun–Titchmarsh on the binary cylinders. The interval upper bound for primes charges the shifted ordinary exceptional set by a fixed `O(1/delta)` multiple of its ordinary mass. That mass tends to zero. Taking `X -> infinity` before `delta -> 0` proves the prime concentration result. It requires neither an asymptotic for primes in short intervals nor equality of arbitrary nonzero component probabilities. Low minima and their actual attainment clocks are preserved by successful early fusion because every pre-fusion height is still much larger than the minimum cutoff.

## 2. A finite grade difference sees the actual postminimum fate

Source: `explorer_b/ORDINARY_POSTMINIMUM_GRADE.md`.

**Verdict: source-qualified written reduction reconstructed.** Choose a growing odd multiplier P with `sqrt(log X) << log P << log X`, take q in an ordinary or prime octave, and observe both q and Pq at the common typical first-minimum clock of Pq. After division by `log P`, the difference of their true odd counts identifies whether q reaches one, with vanishing classification error. This is an actual finite observable, not an infinite oracle hidden inside the test.

The growing-multiplier marginal law is justified separately. Averaging over the P residue offsets tiles one enlarged ordinary octave. Counted fusion transfers the minimum, its first date, and its accumulated grade to the sources Pq with failure `O(sqrt(log P/log X))`. For prime q the same sparse upper transfer as above supplies tightness; a positive limiting prime component probability is not silently assumed.

By the common deadline, q has spent `mu log P + O_P(sqrt(log X))` ticks after its own minimum, while Pq is within `O_P(sqrt(log X))` of its minimum. The full comparison reduces exactly to the deterministic grade on that postminimum strip, up to a negligible normalized error. Minimum one gives odd density one half. Every nonstandard minimum a is an odd integer at least three, and positivity gives

`Q_h(a) >= h log(2)/log(3+1/a) >= h log(2)/log(10/3)`.

This leaves a fixed positive separation. For escape, distinctness strengthens the normalized lower margin to `1/log(3)`. An upper bound making the positive signal negligible would prove full convergence once the stated positive-precursor theorem is imported. **That upper bound is not proved.** Whole-clock word errors of size `o(1)` permit an `o(N)` terminal strip of precisely this size, so the preminimum theorem cannot be substituted for it.

## 3. Higher-order word laws for independent parameters

Sources: `explorer_b/FACTORS_AND_PRODUCT.md`, `MONOMIAL_GRID_ENTROPY.md`, and the appended pair classification in `POLYNOMIAL_DIAGONAL.md`.

**Verdict: written proofs reconstructed, with classical martingale limit and arithmetic transfer inputs identified.** Independent binary parameters, all their individual trajectories, and one polynomial depending genuinely on every parameter have jointly uniform word frequencies. The factors and their exact product are a concrete case. The multivariate derivative normalization makes every new input bit fair and makes the output bit the XOR of all fresh bits. This supplies pairwise conditional independence, not instantaneous independence of all arms.

For full word normality, each individual grade difference is an ordinary lazy walk. At a primitive binary Fourier conductor, the output frequency and the grade vector determine all input frequencies. Summing squared coefficients therefore costs only the collision mass of the grade-residue law. One uniform grade marginal is enough to bound it, yielding bounded Fourier energy per conductor and full entropy rate.

The grid extension has a separate, explicitly proved occupation lemma. A bounded lattice martingale with one fixed nondegenerate covariance has residue occupation at most `C_eta M^(-d+eta)`. The proof uses a regularized radial function in covariance coordinates, a periodic cutoff, and a conditional second-order Taylor expansion. The positive drift at the designated residue dominates an `O(M^(-d+eta))` cutoff loss; bounded martingale averages and telescoping give the bound. Exact symmetry of the increments is not assumed.

Two copies of the grade-residue law reduce Fourier energy to the common kernel of two derivative matrices with independently rescaled rows. When the derivative rows split into two independent sets, one stacked determinant is a nonzero multiaffine polynomial. Successive conditioning bounds its truncated valuation moment polynomially in the conductor. Smith normal form bounds the common kernel, and entropy again forces the product law. The stated six-monomial and 3-by-4 grid examples meet the rank condition by explicit row partitions. No claim for every collection of monomials is made.

The complete polynomial-pair classification also checks. A positive affine slope `2^e 3^j` gives eventual relative-clock counted coalescence for almost every binary parameter; all other proportional or curved derivative cases give independent paired words. The offsets and grade signs agree with the exact affine identity. The result still allows exceptional fixed positive integers.

## 4. Quantitative cycle-to-inverse-tree distance

Source: `explorer_a/QUANTITATIVE_INVERSE_PERIODIC_PIECES.md`.

**Verdict: source-qualified written theorem reconstructed.** For any fixed positive cycle C and target b outside C, ordinary edit distance to paths ending at b is at least a cycle-dependent positive multiple of `log N log log N` for sufficiently large N. This strengthens the checkpoint-1 superlogarithmic statement. Together with the elementary escape record bound, universal convergence is equivalent to an orbit-dependent `o(log N log log N)` covering assertion. This remains a sufficient target, not an established upper bound.

The main new arithmetic feature is exact valuation separation after maximal extension of matching periodic pieces. On each noninitial maximal piece, the preceding actual parity disagreement forces `v_2(W_i) = -a_i`. Long pieces have well-separated starts. Trimming overlaps and discarding at most two early pieces loses only a controllably small fraction of the window, provided its near-end logarithmic height is small compared with its length.

Differences of the W coordinates produce nonzero integral gap numerators. Their total logarithmic height is charged to the discarded bits. After a common binary scaling, the coordinate sum is nonzero and divisible by a ternary power proportional to the window length. The ordered rounding mesh has only `exp(O(B))` profiles for B edits. The local exponent maxima are exactly `(1,0,0)` at infinity, two, and three; the sum of all exponents is uniformly negative.

The coordinator checked [Evertse 2010, condition (2.4) and Theorem 2.1](https://pub.math.leidenuniv.nl/~evertsejh/08-subspace.pdf). Its height is the inhomogeneous height used in the note, so the integer coordinates need no primitive-vector assumption. The stated large-height threshold is met. After the cumulative-sum column transformation, each later, geometrically separated window has strictly larger binary valuation drops. The increasing determinant permutation is the unique term of smallest binary valuation. Thus a proper subspace contains only a bounded number of those window lengths.

Finally, disjoint reverse-clock windows starting beyond the square-root clock have low near-end height because their common final endpoint is fixed. All but a small number require more than a logarithmic-logarithmic edit budget. Charging their actual alignment columns gives the theorem. This preserves insertions and deletions, arbitrary local cycle phases, and arbitrary positive comparator heights.

The [bounded-run comparison note](../../research/astra-open-range-20261130/explorer_a/BOUNDED_RUN_SOURCE_COMPARISON.md) explicitly records that its separate forward seed estimate was already implied, more strongly, by Weaver Paper 174. It is not promoted as a new theorem.

## 5. Sharp translated multiplicative energy and a positive-cycle fingerprint

Sources: `explorer_c/SHARP_TRANSLATED_PRODUCT_ENERGY.md`, `POSITIVE_CYCLE_ENERGY_FINGERPRINT.md`, and `CHARACTERISTIC_TWO_SUPPORT_TEST.md`.

**Verdict: source-qualified written energy theorems and elementary support equivalence reconstructed.** The sharp supremum of normalized translated multiplicative energy is `2/(3 p^3)`, where p is the least signed rational period of the negative translation, and is zero without such a period. Negative integer translations give a corresponding fingerprint for positive cycles, even in finite positive orbit segments arbitrarily far above the proposed cycle. The source integer changes with the desired finite shadow length.

The energy-to-group step repeatedly extracts positive-sized, small-doubling subsets by Balog–Szemerédi–Gowers. Freiman's dimension inequality places each in a bounded-rank coset. Combining the finitely many cosets into one before applying the earlier trajectory classification avoids a spurious factor. The remaining energy is small. Ordered differences give the sharp `(2m^3+m)/3` energy bound for an m-point positive set, and the Fourier L4 triangle inequality handles cross terms. A geometric progression along one recurring shadow phase supplies the exact lower constant.

For the positive-cycle fingerprint, the negative translation changes the cancellation analysis. If the unique negative term cancels the starting endpoint term, the other endpoint lies in a bounded finite set. Otherwise binary valuation forces the fixed constant term into the deleted sum; the resulting positive unit equation fixes the total exponent to finitely many possibilities. The remaining resonant words are exactly actual return words of the specified positive anchor. This checks the sign change rather than assuming it follows from the positive-shift theorem.

The coordinator read the primary [AFP Balog–Szemerédi–Gowers entry](https://isa-afp.org/entries/Balog_Szemeredi_Gowers.html), which reports both difference-set and sumset Isabelle formalizations, and [Matolcsi–Ruzsa, Theorem 1.1](https://math.bme.hu/~matolcsi/hullarxiv.pdf). The Isabelle development was not locally replayed. The characteristic-two equation is an exact finite-support encoding of a union of positive cycles, but its Artin–Schreier elimination recovers the original odd-map balance. No missing rigidity theorem is asserted.

## 6. Verification and continuing scope

The two new explorer-A exact Python controls are replayed in normal and optimized modes from frozen source bytes. They test 31,360 real alignments and 8,197 actual positive windows, including 7,705 noninitial periodic cores and 1,667 multicore cases. The signed negative cycle is an additional phase-overlap control, not a positive counterexample. The existing 14 new Lean roots from checkpoint 1 are unchanged; this checkpoint does not inflate their count to cover these analytic theorems.

[Checkpoint 1's complete clean-checkout receipt](CHECKPOINT_01_INTEGRITY.json) records local commit `ba248daacf554b6271b8c655812f658fec47d6a9`. Its entire tree `f5f06f8af2c0ed7a8c919c439070e7a2302b225d` is byte-for-byte the tree of published API commit `c4c3c2a586f7cca1d46d25ef1081d1e61cf51fc9`; only commit metadata differ. The receipt is preserved without rewriting its source identity.

The external minimum-value power saving is now separately pinned and its reported formal verification attributed in the coordinator source note. It does not by itself supply the still-open positive moments of minimum times or of physical inverse-parent heights. The active priority is an actual covering upper bound, a postminimum zero-drift argument, or another fixed ordinary-source closing mechanism.
