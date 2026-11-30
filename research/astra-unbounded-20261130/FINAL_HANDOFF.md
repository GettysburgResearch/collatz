# Nine-hour Collatz pursuit: closing handoff

**Collatz remains open.** This packet contains proposed written theorems with named earlier inputs, independently reconstructed arguments, exact finite certificates, locally compiled arithmetic and conditional criteria, and an explicit record of the remaining implications. No density theorem, rational approximation, or conditional equivalence below is presented as universal convergence.

The requested nine-hour working interval ran from **2026-11-29 22:43:43 UTC** through **2026-11-30 07:43:43 UTC**. The coordinator's first closing clock read was **07:43:48 UTC**; final review and publication continued afterward. Three independent GPT-6.2 Astra explorers at ultra reasoning were repeatedly reignited with broad mathematical freedom, with the coordinator reconstructing proofs, auditing dependencies and priority, replaying arithmetic, and publishing sixteen checkpoints. The exploration was deliberately broad; directions changed when exact ordinary statements became available. The [execution record](../../reports/astra-unbounded-20261130/FINAL_EXECUTION_RECORD.json) distinguishes the research window from its closing checks.

The result is in [draft PR226](https://github.com/GettysburgResearch/collatz/pull/226). The [research index](README.md) links the complete mathematical manuscripts. The coordinator reviews and execution receipts are under [reports/astra-unbounded-20261130](../../reports/astra-unbounded-20261130/). The starting main commit was `ab7a62cbbb83860ea9436c5d3cf6cf7ce501066a`; the actual starting-source table in the index and the execution record are authoritative for exact pins. The user-selected PR224 was frozen at `897d387afab16df2479220f5c77ec4cd2d6c1cd8`. Parallel PR225 was read and attributed at successive frozen heads; its code was not rewritten by this pass.

## 1. The strongest new closing target: strict minimum descent at exact prime squares

Let
\[
m(n)=\min_{t\ge0}T^t(n),\qquad
T(n)=\begin{cases}n/2,&n\text{ even},\\(3n+1)/2,&n\text{ odd}.\end{cases}
\]
The most direct new criterion from the closing phase is
\[
\boxed{\quad
\text{Full Collatz}
\quad\Longleftrightarrow\quad
\liminf_{P\to\infty}
\frac{\#\{p\in(P,2P]:p\text{ prime},\ m(p^2)>1,\ m(p^2)\ge m(p)\}}
{\#\{p\in(P,2P]:p\text{ prime}\}}=0.
\quad}
\]

The right side is **unproved**. It asks that on some sequence of prime octaves almost every square either reaches one or attains a strictly smaller global minimum than its prime root. Both numbers are allowed to be nonconvergent when that strict descent occurs. This differs from requiring pointwise agreement of their convergence labels.

The mechanism is a support theorem. Write \(\pi\) for the ordinary global-minimum probability law. On any limiting sequence of prime octaves, the actual transitions \(m(p)\to m(p^2)\) support a stationary probability flow with both marginals \(\pi\). The physical prime weights themselves are not asserted stationary. Every positive-mass vertex of a countable stationary probability flow lies on a finite directed cycle. A nonconverger would supply a positive-mass minimum above one. The proposed prime estimate would force every edge into that part of the graph strictly downward, which excludes such a cycle.

The proof pays for a rare binary selection *inside each residue pair*, before moving to actual primes. A global error estimate independent of the selected mask would not suffice. It also proves the needed tightness explicitly: fixed ordinary minimum densities, together with Tao's logarithmic almost-bounded-minimum theorem and a slow diagonal, force total mass one. Pointwise finiteness of each individual minimum is insufficient on its own.

[Exact prime-square minimum cycles](explorer_b/EXACT_PRIME_SQUARE_MINIMUM_CYCLES.md) · [Relative two-degree comparison](explorer_b/ONE_PRIME_AND_A_DIFFERENT_DEGREE_POWER.md) · [Coordinator reconstruction, checkpoint 15](../../reports/astra-unbounded-20261130/CHECKPOINT_15_REVIEW.md)

### A finite clock test is now sufficient

The final version replaces the unknown global minima in the test by finite observations. Let b be a prime's binary length. Inspect p through any horizon at least 5b and p² through any horizon at least 10b. Let (t1,k1) and (t2,k2) be the raw and odd clocks at the earliest minima actually observed. A certificate is
\[
2^{t_2-2t_1}3^{2k_1-k_2}\le3/2.
\]
Neither observed trajectory has to reach one. Full Collatz is equivalent, in the stated source-qualified framework, to upper prime-octave density one of primes possessing some such finite certificate. A hypothetical counterexample forces a fixed positive fraction in every large octave to fail every admissible test, with ratio greater than 27/16.

The square needs only one simulation, at its minimum allowed horizon. Its normalized running minimum is nonincreasing; continuing the square makes the ratio worse, while continuing the prime makes it better. The exact example p=167 succeeds at horizons 40 and 80, with observed minima 5 and 91 and ratio 531441/2097152. Both finite replays passed.

The ratio gap imports the finite simple-path residue bound of Nikzad–Frinkle–Bagherzadeh; its external finite record inputs were not replayed or formalized here. Optionally importing Bařina's published verification below 2^71 raises the admissible threshold to 2^70. This larger computational verification is external, not a new result of this pass.

The necessary density-one supply remains open. The closing timing analysis identifies why an apparent shortcut fails: the reduction survives any fixed earlier shift of order √log p, with a positive obstructing fraction depending on that shift. At a sufficiently large earlier shift of order √(log p log log p), the analogous test already succeeds at high density unconditionally. Comparing those regimes requires a uniform relative estimate that the proof does not provide.

[Finite clock certificates](explorer_b/FINITE_CLOCK_CERTIFICATES_ON_PRIMES_AND_SQUARES.md) · [Closing criteria review, including external inputs and cross-audits](../../reports/astra-unbounded-20261130/FINAL_CRITERIA_REVIEW.md)

### Whole patterns of powers of one prime

The relative comparison extends to every fixed finite list of distinct monomial degrees. It produces a process on \((m(p^d))_{d\ge1}\) with ordinary marginal \(\pi\), invariant under every dilation of the degree index. Every positive finite cylinder of this process has a positive limiting frequency of actual witnesses coming from **the same prime**. This is stronger than assembling unrelated prime-square edges into an abstract cycle.

For each fixed odd target prime to three and each fixed finite length, there are a bounded exponent step and many primes in every sufficiently large octave for which the prime and the entire corresponding geometric list of its powers all first enter at that target. A finite Szemerédi argument chooses the exponent step before any native-tail or rare-mask parameters. The degree list may be enormous but is fixed before the physical scale tends to infinity. The result does not produce an infinite list for a single prime, force the step to one, or assign a favorable sign to the change in global minimum.

[All powers of the same prime](explorer_b/ALL_POWERS_OF_THE_SAME_PRIME.md)

## 2. The edit-distance route is sharper, but its upper cover is still absent

The user-selected PR224 asked for a universal upper cover below a fixed logarithmic coefficient. This pass gives a proposed written strengthening of the obstruction from a fixed nonstandard cycle:
\[
\frac{D_1(N;x)}{\log(N+2)}\longrightarrow\infty
\]
for a source eventually entering that cycle, where the comparison ranges over **every actual positive integer path ending at one**, with arbitrary comparison source and depth. Insertions and deletions are included. The proof uses two endpoint versions of the rational \(p\)-adic Subspace Theorem, with constants allowed to depend on a fixed edit budget, followed by a block argument. It credits the earlier forward Hamming-separation proof rather than claiming the Diophantine mechanism as new.

Combined with the escaping-record lower bound, the sufficient and necessary covering assertion can therefore allow an arbitrary source-dependent coefficient:
\[
\forall x>0,\qquad D_1(N;x)=O_x(\log(N+2)).
\]
**Those upper covers were not constructed.** This is the most economical remaining edit target: its proof would settle both escape and nonstandard cycles.

The pass also found an obstruction to one tempting way of obtaining the covers. There are exponentially many changing sources already known to converge whose long, bounded-height record segments have linear edit separation. Thus finite record geometry alone cannot supply a source-uniform upper theorem. Later, exact positive sums and common raw/odd calendars on preselected ordinary inverse rays coexist with pairwise linear edit separation. Neither result disproves the fixed-source logarithmic cover; each identifies information that a proof of that cover must use beyond the supplied geometry or calendars.

[Two-ended periodic edit rigidity](explorer_a/TWO_ENDED_PERIODIC_EDIT_RIGIDITY.md) · [Convergent records far from the tree](explorer_a/CONVERGENT_RECORDS_FAR_FROM_THE_TREE.md) · [Exact sums on preselected ordinary rays](explorer_a/EXACT_SUMS_ON_PRESELECTED_ORDINARY_RAYS.md)

## 3. The prime programme now reaches fixed families without RH

Several of the prime conclusions go beyond merely finding a semiprime in a positive-density component. They remain written deductions from the explicitly named ordinary Collatz inputs and published analytic number theory.

**Consecutive prime products.** For every fixed ordinary target prime to three, there are many predecessor products of two consecutive primes whose gap is bounded by one absolute constant. Complete product tables from bounded-diameter prime clusters can be brought to common counted states. Hence convergence of every consecutive-prime product in one sufficiently large fixed bounded-gap family would imply full Collatz. Convergence of that family remains open. This sufficient family does not require RH.

**Independent prescribed destinations.** Balanced primes, their products, and finite symmetric prime-product tables can have separately assigned first-entry destinations, subject to the precise target hypotheses in the manuscripts. The square entries of product tables are treated as product entries; prescribing a prime's own destination and its square's independently is a distinct issue, which motivated the later relative curve comparison.

**Every sufficiently large fixed odd sum.** Three prime summands can be required to reach independently prescribed targets while their sum is fixed at each sufficiently large eligible odd total. The proof removes the external Dirichlet-GRH hypothesis from the earlier marked prime lower-count result by pricing exceptional binary-Goldbach targets relative to all selected masks. It explicitly credits the previous marked Goldbach work; it does not claim to have invented that programme.

**Polynomial values at primes.** Fixed positive-leading polynomial images of primes have prescribed first-entry destinations, including a moving-target range at a fixed small power of the parameter scale. Same-leading-degree families can be synchronized. The later different-degree theorem is needed for a prime and a power of that same prime; the old common-degree result cannot simply be reused there.

[Consecutive-prime targets](explorer_b/CONSECUTIVE_PRIME_PRODUCT_TARGETS.md) · [Prescribed prime-product tables](explorer_b/PRESCRIBED_SYMMETRIC_PRIME_PRODUCT_TABLES.md) · [Prime summands at every fixed total](explorer_a/PRIME_SUMMANDS_WITH_PRESCRIBED_TRAJECTORIES_AT_EVERY_TOTAL.md) · [Polynomial values at primes](explorer_b/POLYNOMIAL_VALUES_AT_PRIMES_REACH_MOVING_TARGETS.md)

The common unresolved issue is a universal forward comparison or a terminal descent. Supply of many predecessors in every component is compatible with the existence of several components. No sieve or prime-distribution estimate in this packet proves that the relevant sources themselves converge.

## 4. Genuine factors and preselected rays: several selection gaps were closed

The pass moved from independent factor samples to factorizations of one ordinary integer, then to literal vertices on two independently sampled ordinary inverse rays.

For a typical anchored integer there are many genuine factor pairs approximating its complete native grade path, prescribed clock residues and minima. A large smooth-divisor cube gives repeated joint factor clocks. These approximate or repeated factor clocks need not equal the product's own exact clock. The prime-donor sufficient lemma is locally formalized at the arithmetic level, but the universal surplus of actual odd departures that it needs remains open.

On two independently preselected natural inverse rays, arbitrarily late selected factors divide infinitely many product vertices. Their actual cofactors return to any specified outward vertex of the product ray, with raw and odd clock residues prescribed. At the same chosen factor, every compatible cofactor progression occurs. The factor can be as small as a logarithmic scale, up to the stated iterated-logarithm factors, in the product height. This is an actual divisibility and cofactor theorem, not an assertion about independent surrogate samples.

There are still limits to the selection. A third independently preselected factor ray is not supplied by this construction. Baire-generic product paths can be null for the natural ray law. Density-canceling first moments for moving targets need not be uniformly integrable, and the relevant success probability can tend to zero. These distinctions matter when trying to use a stationary result to decide a fixed forward integer.

[Factorizations of one ordinary integer](explorer_b/FACTORIZATIONS_OF_ONE_ORDINARY_INTEGER.md) · [Prime donors at a terminal landing](explorer_b/PRIME_DONORS_AT_THE_TERMINAL_LANDING.md) · [Cofactors on two independent rays](explorer_b/COFACTORS_RETURN_TO_THE_INDEPENDENT_PRODUCT_RAY.md) · [Profinite cofactor shadows and power rows](explorer_b/PROFINITE_COFACTOR_SHADOWS_AND_POWER_ROWS.md)

## 5. Ordinary fixed-base powers and finite observations

For every fixed odd positive base \(n>1\), almost every index in every sufficiently long translated interval gives a counted merger of
\(n^{2^j},3n^{2^j},n^{2^j}+1\).
The exceptional count is \(O(K/\sqrt{\log K})\), uniformly in the base and initial index. This is a deterministic result along that base's own exponent tower. The proof uses an exact rotation of normalized binary residues after a varying native prefix; the original unnormalized powers all approach one in the binary topology and do not sample Haar. The older rotation mechanism and simultaneous fusion bound are credited.

For any finite dictionary of even-degree polynomials whose explicit positive signed-pivot values converge, there is one ordinary binary cylinder on which all paired polynomials at \(n,3n\) coalesce while the two linear branches remain distinct. A primary directed-cut theorem then prevents that finite vector of polynomial components from deciding any nonconstant invariant binary label. This yields a bounded variable-power recurrence criterion equivalent to full Collatz. Its recurrence hypothesis is still open.

The same decoder obstruction holds for fixed positive-degree shifted polynomials with convergent positive constant terms, even if the decoder also sees the input's binary valuation. It does not cover arbitrary valuation-dependent formulas. One explicit cylinder for degrees 2, 4, 8, 16 and 32 was replayed on the actual positive native trajectories, as well as symbolically across the whole cylinder. A later rational pivot reduces the auxiliary pure-power checks to the first ordinary states reached by 3^(−d). Exact integer trajectories for 519 degrees were checked, permitting a common dictionary with all even degrees through 1,024 and all dyadic degrees through 131,072. This removes the auxiliary pilot coordinates for that fixed dictionary; the two-label universal recurrence premise remains open.

[Fixed-base powers and Fermat cofactors](explorer_a/FIXED_BASE_DYADIC_POWERS_AND_FERMAT_COFACTORS.md) · [Finite power dictionaries and bounded returns](explorer_a/FINITE_POWER_DICTIONARIES_AND_BOUNDED_RETURNS.md)

## 6. Very strong approximation can coexist with the missing ordinary implication

The signed construction was pushed to exact raw/odd clocks, sharp deadlines, an exact closed real fibre with boundary attainment, and universal signed-product criteria. The complete signed landing and conditional equivalence roots were locally compiled in Lean. Their convergence premise was not proved.

The final positive rational construction is especially useful for testing proposed compactness arguments. Given an ordinary sum, any real split in its interior, any finite binary precision, any finite modulus away from three, two separately prescribed ordinary destinations, independent clock and grade residue classes, and any compatible ternary angular mark, there are positive rational arms in \(\mathbb Z[1/3]\) satisfying them simultaneously. Both paths first reach their own destinations at the same raw date and odd grade. Their common denominator is the largest possible: one ternary factor must cancel exactly when the terminal residues are equal and nonzero modulo three.

The uncontrolled coordinate is the ternary valuation, which tends to minus infinity as precision grows. Real and all other finite local convergence do not supply an ordinary member with the prescribed destination. At an ordinary midpoint the two arms follow its actual parity prefix, but the first differing bit destroys integral midpoint invariance. A theorem transferring convergence of target-one brackets to every ordinary midpoint would itself be equivalent to full Collatz. The small example around one with target three only disproves transfer of an exact visit to three; it is not a counterexample to convergence transfer.

[Exact real fibre and ordinary diagonal](explorer_c/EXACT_REAL_FIBRE_AND_ORDINARY_DIAGONAL.md) · [Positive synchronized pairs](explorer_c/SYNCHRONOUS_POSITIVE_PAIRS_AT_EVERY_REAL_BINARY_POINT.md) · [Two destinations at all finite places](explorer_c/TWO_INDEPENDENT_TARGETS_AT_ALL_FINITE_PLACES.md) · [Universal signed Lean source](explorer_c/SignedLanding.lean)

### The closing construction does give ordinary additive triples

A later construction removes the rational denominator for a different, precisely stated task. For any terminal triple \((n,m,n+m)\) of positive ternary units, any independent binary prefixes on two source coordinates, and any ternary residue classes, it gives genuine positive integers \((u,v,u+v)\) whose three paths first enter their own target intervals simultaneously, with equal native odd counts. All sufficiently late raw dates work once the source cylinder is fixed.

The elementary seed has exactly two odd departures per arm and an exact additive carry identity. An arbitrary binary prefix is completed by balancing three grades, contracting the integral displacement from the additive plane, and using nineteen exact finite resets. Chinese remainder conditions then make the inverted source coordinates ordinary integers. These are actual source trajectories, with no denominator tending to infinity.

There is a physical version at every sufficiently large scale \(X\), uniformly for moving terminal targets and binary/ternary precision up to a small multiple of \(\log\log X\):
\[
u=\lambda n+O_\epsilon(e^{C_\epsilon\sqrt{\log X}}),\quad
v=\lambda m+O_\epsilon(e^{C_\epsilon\sqrt{\log X}}),\quad
|\lambda/X-1|<\epsilon.
\]
The common raw date is \(\log_2X+O_\epsilon(\log\log X+1)\), and the common grade is \(O_\epsilon(\log\log X+1)\). The small absolute error is from the target ratio line; the prescribed magnification is located only to its stated relative window.

If a counterexample existed, a least one would give a fixed bad unit target split into two smaller convergent targets. This theorem would then supply convergent summands with a bad sum in every prescribed local product cylinder and along every large window on that terminal ratio line. That consequence is compatible with the assumed counterexample. The remaining gap is to control a **specified forward source**, rather than a source selected from the bad target's inverse tree.

[Ordinary two-odd Schur triples](explorer_c/ORDINARY_SCHUR_TRIPLES_WITH_SYNCHRONIZED_FIRST_LANDINGS.md) · [Every cylinder and physical scale](explorer_c/BINARY_CYLINDERS_ON_ORDINARY_SCHUR_TRIPLES.md) · [Closing coordinator review](../../reports/astra-unbounded-20261130/CHECKPOINT_16_REVIEW.md)

### A return-rate criterion for each specified ordinary integer

For a fixed positive integer w, let p_w(N) be the fraction of residues u modulo 2^N for which the actual words from u,w−u,w have the same odd count and their endpoints still add exactly at date N. This is a finite binary-split count; w−u may be a signed representative. The closing theorem gives
\[
\begin{aligned}
w\text{ reaches one}&\ \Longrightarrow\ p_w(N)\ge e^{-C_w\sqrt N},\\
w\text{ misses one}&\ \Longrightarrow\ p_w(N)\le e^{-cN},
\end{aligned}
\]
eventually at every sufficiently large specified date. Thus w converges exactly when the upper, or lower, nth-root rate equals one.

This count has a literal arithmetic form: 2^N p_w(N) is the number of ordered pairs of length-N carries, each having the actual odd grade of w, whose sum equals w's actual carry. Equality is over the ordinary integers, not only modulo 2^N. The good-side lower bound uses exact grade balancing and finite sum repair in O_w(√N) extra steps; the bad side follows from the total's forced odd frequency above one half. The finite repair and padding were independently replayed, and explorer B cross-audited the full written argument.

For two independent Haar binary inputs, exact addition with equal odd counts recurs infinitely often almost surely. A planar martingale and contracting-intercept argument proves this, and Fubini supplies upper nth-root rate one for almost every binary total. **Obtaining the lower rate on positive ordinary totals is the missing step.** The almost-everywhere result does not include all such totals.

It would already suffice to prove a density-one subexponential lower bound on ordinary w in each large [X,2X] at the single date N=⌊D log X⌋, for any fixed D>(log 2−½log(10/3))^−1, approximately 10.97. Every bad total has an exponential upper bound uniformly at this date, and a nonstandard component has positive ordinary octave density. Direct residue sampling only transfers the ambient recurrence for 2^N=o(X), leaving a concrete clock gap.

[Exact-date criterion and carry formula](explorer_c/EXACT_DATE_RETURN_RATE_RECOGNIZES_THE_ORDINARY_FATE.md) · [Two-input recurrence](explorer_c/RECURRENT_EXACT_ADDITION_ON_TWO_HAAR_STARTS.md)

## 7. Verification, imports, and priority

The verification categories are deliberately separate.

| Category | What was actually checked | What is not implied |
|---|---|---|
| 60 selected supporting arithmetic Lean roots | Fresh Lean 4.36 builds, independent imports and axiom printouts recorded across checkpoints | The full analytic, measure-theoretic or prime theorems are not formalized by these roots |
| Three universal signed roots from this packet | Fresh build/import of exact universal landing and conditional-equivalence statements; standard axioms only | The convergence premise of the equivalence is still open |
| Three universal square roots from parallel PR225 | Independently rebuilt locally from pinned sources; attribution retained | The universal square-compatibility premise is not proved |
| One separately disclosed finite native-decision cover | Its native evaluation axiom is recorded separately | It is not included among standard-axiom roots |
| Exact finite Python/C++ certificates | Normal/optimized runs, and optimized plus undefined-behavior-sanitized C++ where stated; source hashes and scope recorded | Exhaustive finite coverage is not infinite ordinary membership |
| Written infinite arguments | Coordinator reconstruction of the significant estimates, quantifiers, relative errors, and source hypotheses | Reconstruction is not a kernel check or independent published peer review |
| Outside formalizations | Authors' or external checkers' stated verification is credited where relied on | They are not labeled locally recompiled unless a local receipt exists |

The locally rebuilt standard-axiom roots use Lean 4.36.0, compiler commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`, with warnings treated as errors and independent imported `#print axioms` checks. The closing Schur module adds five newly rebuilt arithmetic roots, including full finite-word sufficiency and nineteen exact reset words; the complete cylinder and physical-window theorems remain written. See [checkpoint 12 universal signed receipt](../../reports/astra-unbounded-20261130/COORDINATOR_CHECKPOINT_12_REPLAY.json), [parallel square replay](../../reports/astra-unbounded-20261130/PARALLEL_SQUARE_CRITERION_LOCAL_REPLAY.json), and the numbered execution receipts for the finite arithmetic roots.

In particular, the assembled Mazur external Lean corpus at `c290ac229b379d2b51026d3e86140496870d6f39`, containing 388 files, was **not rebuilt locally in this pass**; its reported compilation remains externally verified. The outside Lean claim associated with Paper 245, the fixed-barrier formal work, and the cited Isabelle additive-combinatorics formalization retain their outside-only status. This pass does not promote those claims to local verification. Published prime and ergodic theorems are mathematical inputs, not locally formalized modules.

The full-history audit found direct predecessors for several mechanisms initially reconstructed here: sharp family fusion, stable inverse-ray clocks, stationary endpoint decoding, local algebraic parity complexity, rational-cut control and periodic exclusions. The affected manuscripts and PR descriptions were corrected. PR182's older `1011` bound of 9,209 is stronger than this packet's alternative 294,895 certificate; the local period-24 census also lies within its larger prior range. These computations are retained as explicitly scoped checks, not sold as improvements. See the [priority audit](../../reports/astra-unbounded-20261130/PRIORITY_AUDIT.md).

## 8. Where a further complete attack would have to add information

The most direct remaining targets are the finite prime-square clock-certificate density, the fixed-total subexponential return count, the all-source logarithmic ordinary edit cover, and an ordinary universal recurrence strong enough to meet the finite dictionary criterion. Each has a proved implication to full convergence in its cited written or formal framework; none has its universal premise supplied here. The two new finite counting criteria and their exact source qualifications are reconstructed in the [closing criteria review](../../reports/astra-unbounded-20261130/FINAL_CRITERIA_REVIEW.md).

For a route through real or local limits, the outstanding task is ordinary membership with controlled ternary denominators or a valid theorem transferring fate to the limiting ordinary input. For a route through factors or inverse rays, it is an exact physical product clock and a terminal comparison, rather than another approximation to a typical clock. For the square programme, it is the fate of the square of an actual ancestor versus the ancestor's target, using the interior forward edges rather than only endpoint density.

The parallel PR225 head `95836ea73ef61280f52a2978dfa407dec1fd9426`, read near the end of this pass, constructs at least \(cm/(\log m)^C\) true odd-unit outputs in each eligible preceding square gap, each sharing a state with the square of a genuine ancestor of \(m\). Its accompanying calibration shows why endpoint populations and almost-everywhere invariance still do not force the needed comparison. This is attributed parallel written work; its new modules were not added to the local Lean count.

The final [circle comparison model](explorer_a/FLAT_CIRCLE_MARKS_WITH_CONSTANT_POWER_PROCESS.md) makes one of these limits explicit. It has nonconstant labels, approximate invariance under every degree and any specified countable rotation family, uniform Fourier flatness on moving annuli and smooth charts, and independent product-graph patterns, yet its entire limiting degree process is a single repeated random label. It does not construct ordinary trajectories. Thus those strong statistics alone cannot force connected positive-weight support in the prime power law.

The pass therefore ends with sharper global criteria, literal ordinary prime and cofactor populations, and explicit limits on several plausible selection and compactness bridges. The remaining steps above are mathematical gaps, not unrun finite computations.
