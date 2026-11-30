# Nine-hour Collatz pursuit — scientific handoff

**Completed nine-hour research window. Collatz remains open.** Research continued through 2026-11-30 07:43:10 UTC; final packaging and publication checks followed.

Requested interval: **2026-11-29 22:43:10–2026-11-30 07:43:10 UTC**, or **30 November 00:43:10–09:43:10 Jerusalem**. Three GPT-6.2 Astra agents at ultra reasoning and the coordinator pursued the repository's global closing problems, with broad briefs, repeated redirection and independent reconstruction. Substantive outputs, source pins, failed approaches and verification receipts are preserved in [PR225](https://github.com/GettysburgResearch/collatz/pull/225), on branch research/astra-open-range-20261130.

The pass began from main at ab7a62cbbb83860ea9436c5d3cf6cf7ce501066a and the supplied [PR224](https://github.com/GettysburgResearch/collatz/pull/224) packet at 897d387afab16df2479220f5c77ec4cd2d6c1cd8. The [research index](README.md) has the complete checkpoint map. This handoff ranks the substantive outcomes and states the remaining gaps.

## 1. A complete square-comparison criterion, locally formalized

Let \(R(n)\) mean that the positive integer \(n\) has a finite shortcut iterate equal to one. The strongest complete formal statement produced in this pass is
\[
 (\forall n>0,\ R(n))
 \quad\Longleftrightarrow\quad
 (\forall n>0,\ R(n)\leftrightarrow R(n^2)).
\]

The right side is an unproved comparison premise. The theorem does not prove that premise and therefore does not prove Collatz.

The [complete proof and provenance](explorer_b/FULL_SQUARE_CRITERION.md) and [FullSquareCriterion.lean](explorer_b/FullSquareCriterion.lean) use only the local finite square kernel and Std. The literal final theorem has no outside analytic or descent hypothesis. All four researchers reconstructed the argument; the coordinator rebuilt both modules in a fresh directory and inspected the reported axioms. The proof derives tripling invariance from square compatibility and formalizes the prior elementary three-ray descent inside the same local argument.

The finite arithmetic hinge is an all-parameter collision between the square paths of
\[
 q=67+2^{20}v\quad\hbox{and}\quad 3q.
\]
Their square paths meet, while their root paths have distinct affine continuations. The [smaller sufficient arithmetic families](explorer_b/SQUARE_COMPATIBILITY_RIGIDITY.md) and the [two directed sparse tests](explorer_a/DIRECTED_SPARSE_SQUARE_TESTS.md) isolate narrower comparisons. The latter uses explicitly cited outside directed-branch results and remains a written theorem. A counterexample would force a quantitative supply of failures of those comparisons.

The [component-incidence theorem](explorer_b/COMPONENTS_AND_EVEN_POWERS.md) goes further at the written level. The bipartite graph from ordinary components to the components of their squares is connected, even with the two vertex copies kept separate. Every nonconstant invariant input label has quantitatively many disagreements with every decoder that sees only the square component. The same note extends the complete biconditional criterion to every fixed positive even power, and to every polynomial \(An^d+B\) of that form that is positive on all positive integers.

Connectedness does not by itself exclude a proper one-way closed set. Neither one-way square implication has been established unconditionally.

## 2. The edit-distance route now has a stronger cycle obstruction

The user's starting point was PR224's distance from a finite parity prefix to the word of any genuine positive integer path ending at one. We retained that ordinary, integer-valued target language.

The [quantitative inverse-periodic argument](explorer_a/QUANTITATIVE_INVERSE_PERIODIC_PIECES.md) gives, for every positive cycle disjoint from the endpoint,
\[
 D_1(N)\ge c_C\log N\log\log N
\]
for all sufficiently large \(N\), with cycle-dependent constants. The comparison path may have arbitrary depth, starting height and edit alignment. The proof uses the quantitative S-adic Subspace Theorem, with maximal periodic pieces and exact binary valuations to handle the varying alignments. Its onset is not claimed effective.

The [elementary escape argument](explorer_a/SUPERLOG_CYCLE_TREE_SEPARATION.md#3-elementary-simple-orbit-input-for-corollary-3) gives the record-time lower bound
\[
 \liminf_{\text{late height records}}\frac{D_1(N)}{\sqrt N}
 \ge \frac1{\sqrt{\log_2 3}}.
\]
It removes the earlier interval-compression dependency from this implication.

Together they yield two clean complete criteria: a universal, orbit-dependent \(O(\log N)\) covering bound suffices, and even
\[
 D_1(N)=o_x(\log N\log\log N)
\]
for every fixed positive seed suffices. Convergent seeds have eventually bounded edit cost.

**The covering upper bound remains open.** This pass strengthened the obstruction and the sufficient target; it did not construct the required near-by paths to one. The finite sparse-column identities were locally checked in Lean. The Subspace-Theorem argument and the asymptotic conclusions are written mathematics.

## 3. Prime and prime-square supply no longer requires RH

The [prime-square fixed-target theorem](explorer_b/PRIME_SQUARE_FIXED_TARGETS.md) supplies a positive lower proportion of prime parameters \(p\) in each sufficiently large octave for which the actual path from \(p^2\) reaches any prescribed positive target coprime to three.

The [target-uniform refinement](explorer_c/TARGET_UNIFORM_PRIME_PREDECESSORS.md) gives absolute constants and a polynomial bound on the prime parameter for both prime and prime-square predecessors. It retains first arrival without a prior dip. The arguments are unconditional on RH and GRH, with their analytic dependencies stated explicitly.

The [bounded-gap product theorem](explorer_b/BOUNDED_GAP_PRIME_PRODUCTS.md) supplies products of consecutive primes within one fixed gap bound that reach any prescribed positive target coprime to three in the stated polynomial range of the prime parameter. More generally, every pair product in each supplied fixed-size prime cluster shares a common continuation with matched clocks and grades. Convergence of all products in the stated bounded-gap family would imply full Collatz. That convergence premise has not been established.

The [inverse-ray theorem](coordinator/UNCONDITIONAL_PRIMES_ON_INVERSE_RAYS.md) removes the RH and fixed-class GRH assumptions from almost-sure prime recurrence along the genuine canonical inverse rays at a fixed nonperiodic odd ternary-unit target. It uses uniform positive lower domination and the earlier unconditional second moment. Its logarithmic coefficient is weaker than the conditional coefficient in PR224.

These results concern actual positive integer paths and arithmetic supply. They do not identify the fate of a given factor with that of its product or square, and an almost-every inverse-ray assertion does not control one specified forward escape ray.

## 4. The final arithmetic direction: ordinary points in every preceding square gap

The late coordinated attack moved from random model estimates to exact clocks at one supplied ordinary root.

The [matched-square theorem](explorer_a/MATCHED_SQUARE_STATES_FROM_EVERY_ROOT.md) begins with many true ancestors of a fixed root at one exact odd depth and halving total. Its local source interval is only polynomially short relative to its height. A direct physical square-grid argument controls the square's actual grade and carry on that interval before restricting to the true inverse row.

The [signed pilot](explorer_b/SIGNED_PILOT_INVERSE_ROWS.md) then forces either sign of the square/root grade difference. The negative sign allows an exact match of the odd grades at a later actual square date. Dyadic padding removes the remaining clock difference and yields [many genuine incidences inside the preceding square gap](explorer_a/GENUINE_INCIDENCES_IN_EVERY_SQUARE_GAP.md).

The stronger [ordinary-population theorem](explorer_a/ODD_UNIT_POPULATION_IN_EVERY_SQUARE_GAP.md) replaces that padding by an actual inverse row at the observed excess grade and time. It obtains at least
\[
 c\,m/(\log m)^C
\]
distinct odd positive ternary units \(W\) inside \(((m-1)^2,m^2)\), for every sufficiently large positive ternary-unit root \(m\), even or odd. Each \(W\) shares a genuine forward state with the square of an ancestor of that same \(m\). One set of clocks and grades works for all the counted points:
\[
 T^su=m,\quad Q_s(u)=e,\qquad
 T^\ell W=T^{2s+\ell}(u^2),\quad
 Q_\ell(W)=g,\quad Q_{2s+\ell}(u^2)=2e+g.
\]

The [common-carry refinement](explorer_b/COMMON_CARRY_SIGNED_ARMS.md) also couples opposite grade signs across many pilot lengths on one and the same true inverse row. Their smooth square centers agree up to a vanishing error. Its remaining grade uncertainty does not supply an exact intermediate-value principle.

The second inverse row is disjoint across its different target states because its raw time is common. Its moderate-deviation loss is only a power of the logarithm, so the final population occupies an inverse-logarithmic fraction of the ordinary gap, with no remaining dyadic divisibility restriction.

This is an unconditional incidence theorem, qualified by the cited written atom-floor and moderate-deviation inputs. It does not assert that \(W\), \(m\) and \(m^2\) all have the same component. Under a directed square premise it propagates the appropriate component label into the gap; obtaining that premise or an unconditional label comparison remains the closing problem.

## 5. A late strict-power improvement in simultaneous synchronization

The [subquadratic synchronization theorem](explorer_a/SUBQUADRATIC_RECTANGLE_SYNCHRONIZATION.md) produces one actual binary prefix of length at most \(CH^{2-\delta}\), for an absolute \(\delta>0\), which makes **every** arm
\[
3^e v+c,\qquad 0\le e\le H,\quad 0\le c\le e^H,
\]
reach the same ordinary state with the same effective grade. This is a finite cylinder valid on every positive completion.

The initial compression leaves few representatives. The improvement then chooses a nearest pair of grades, forces their fusion, and uses a fresh finite suffix to reset the centered carries of every remaining arm. The product of the successive costs is polynomial in the number of representatives. This replaces the earlier exponential cleanup bound and saves a fixed power below the quadratic scale. All three explorers and the coordinator independently reconstructed the final argument. Its packing and scalar inputs remain explicitly source-qualified.

For every fixed power length \(X^\gamma\), \(\gamma<1\), and every positive-density mark preserved by all sufficiently high Collatz edges, the theorem gives \(X^{1-o(1)}\) ordinary centers whose unmarked fraction on every shorter interval through the center is at most
\[
\exp[-(\log X)^\sigma]
\]
for an absolute \(\sigma>0\). The selected centers can have vanishing proportion. The actual linear-fibre proof uses an exponential carry budget and proves its exceptional estimate inside each cell, which is necessary when the selected set is rare.

The [purity pullback](explorer_b/SQUARE_GAP_PURITY_PULLBACK.md) combines the dense gap theorem with a directed square premise to propagate low density across either folded square-root branch. Its exact width formula shows why a fixed power window admits only boundedly many useful pullbacks. At the strongest purity, the same conditional argument makes whole growing odd-unit neighborhoods of the selected square roots unmarked. The selected high intervals have not been paired with opposite-component roots. The new synchronization exponent does not by itself prove square compatibility.

## 6. Uniform real corrections and the limits of smoothing

The [uniform carry theorem](explorer_a/UNIFORM_ABSOLUTE_CARRY_MEASURES.md) constructs deliberately chosen probability laws on genuine first-hit inverse offsets at every positive odd ternary-unit root, with one common concentration bound.

One construction uses bounded inverse exponents and an exact 18-weight certificate on 162 unit rows modulo 243. It gives a uniform exponent \(51/100\); its finite inequalities were independently rebuilt in Lean. A separate construction using the pinned fixed-total atom floor gives a single family of laws satisfying
\[
 \mu_m(I)\le C_\varepsilon |I|
 \bigl(1+\log^+(1/|I|)\bigr)^{2+\varepsilon}.
\]
For two independent such laws, all ordinary root pairs share one exceptional slope set of Hausdorff dimension zero outside which the projected law has an \(L^2\) density.

The [physical restart theorem](explorer_c/PHYSICAL_LOG_UNIFORM_RESTART_CARRY.md) supplies a log-uniform weak angle law along actual high square paths, jointly with the restarted root's ternary digits. It persists after conditioning on any source event of positive limiting lower mass. A direct skew-product argument identifies the limiting law and gives a bounded density for the resulting effective real displacement.

Three boundaries remain explicit.

- The selected carry law is not automatically the law generated by the physical path or its conditional source weights.
- The [high-landing theorem](explorer_c/MATCHED_DOWNWARD_LANDINGS_AND_INCOMING_CORRECTIONS.md) shows that the whole incoming logarithmic-correction support collapses to zero at high vertices whose future minima stay bounded. A fixed-scale two-log smoothing argument therefore fails there.
- The [sparse-digit control](coordinator/NEAR_LENGTH_BOUNDS_AND_RATIONAL_SLOPES.md) shows that near-length concentration alone still permits every rational projection slope to be exceptional. Weak convergence to a continuous angle also does not give the required shrinking-scale comparison of integer labels.

The [physical cross-clock theorem](explorer_c/PHYSICAL_ROOT_SQUARE_CROSS_CLOCKS.md) separately controls joint parity windows of a root and its square near their respective descent clocks, with arbitrary logarithmic-power exceptional bounds. Their path segments are typically disjoint before a polylogarithmic low passage. Their final small states remain unclassified.

## 7. Approaches that were rejected or reduced to an explicit gap

The pass retained the failed routes rather than silently reusing them.

The [rational mixed-sign certificate](coordinator/RATIONAL_MIXED_SIGN_ENTROPY_FLOOR.md) disproves the specific proposed full-residue entropy bound for the seventeen signed arms at threshold \(3/5\), for every finite verification-range parameter. Its positive rational cycle gives a long fixed prefix, and the fair remaining suffix gives entropy at least \(8\log2/35\). The short zero-survivor computation was therefore not asymptotic evidence for that proposed bound.

The [growing-power tangent construction](explorer_c/POWER_ARM_LARGE_DEVIATIONS_AND_TANGENCY.md) shows that many power arms can share one common fair suffix. The resulting full-Haar rare-event estimate cannot pay the ordinary individual-residue cost at the proposed common clock. The bad tangent cylinders can be absent from the actual small-source interval; an estimate retaining ordinary real location is a different question.

The [first-arrival comparison](explorer_c/FIRST_LANDING_VERSUS_FULL_CONE.md), strengthened in the [fixed-power ratio theorem](explorer_c/POWER_LOSS_FOR_OWN_HEIGHT_FIRST_LANDING.md), disproves even a general subpower lower comparison between own-height first-arrival mass and full ancestor density. The ratio can lose a fixed positive power on many known convergent roots. The same loss survives an actual uninterrupted climb of a positive multiple of \(\log y\) steps to a power-larger height. At a minimum of the **entire** future, however, the first-arrival atom equals the global-minimum atom. A subpower lower ratio along unbounded true future minima would contradict the existing fixed-barrier power tail and exclude escape. That restricted lower bound remains open, and this route alone would not exclude additional cycles.

The [endpoint-list calibration](explorer_c/OWN_GAP_ENDPOINT_LIST_CALIBRATION.md) explains why the lower cardinality of actual gap populations, density information, exact doubling and square identities, and almost-everywhere shortcut invariance cannot replace exact invariance on every interior edge of the actual paths.

The [global worklog](coordinator/GLOBAL_CLOSURE_WORKLOG.md) records the remaining rigidity, inverse-offset, return-time, positive-component and physical-transfer attempts. Several earlier mechanisms were rediscovered during the pass; the [all-branch priority audit](../../reports/astra-open-range-20261130/PRIORITY_AUDIT.md) corrects their attribution.

## 8. What was actually checked

There are **46 selected locally rebuilt Lean roots**, plus **two separately counted PR224 roots**. These are counts of checked declarations, not counts of new discoveries or fully formalized manuscripts.

| Local packet | Selected roots | Scope |
|---|---:|---|
| Checkpoint 1 | 14 | Sparse edit identities, parity/polynomial lifts and translated-coset algebra |
| Checkpoint 3 | 9 | Resonant crossing and extremal-date arithmetic |
| Checkpoint 4 | 10 | Historical permutation/reset and rational-base drive identities |
| Checkpoint 6 | 4 | Critical word-trace lift and positivity identities |
| Checkpoint 10 | 3 | Exact square collision and the guarded-tripling reduction |
| Checkpoint 11 | 3 | Complete universal conditional square criterion |
| Checkpoint 14 | 3 | Exact absolute-carry coefficient and finite-row certificates |
| Separate PR224 replay | 2 | The original arithmetic kernel supporting the edit-distance argument |

The local compiler was Lean 4.36.0, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, with Std. The printed axiom reports use only standard Lean axioms where any are required. Exact Python controls were replayed at the scopes recorded in the checkpoint receipts; many also have matching optimized runs. Full analytic, geometric and limiting arguments remain written proofs unless explicitly stated otherwise.

### Outside verification that was not rebuilt here

| Outside work | Evidence used | Local status |
|---|---|---|
| Mazur predecessor density | ProofAtlas's reported complete 388-file Lean closure at c290ac229b379d2b51026d3e86140496870d6f39 | Statements and verification record inspected; outside project not rebuilt |
| Nashida fixed-barrier power saving | Author-reported Lean closure at 976fffb160744c56f1f26912f7bd23d195fe02d2; exact theorem and bridge inspected | Source pinned and cloned; no fresh local kernel replay |
| PR224's broader formal packet | Its author-reported checks at the supplied exact head | Two specified arithmetic roots recompiled; the full reported packet was not recompiled |
| Other cited analytic and formal sources | The individual manuscript and review records specify their role | No blanket claim of independent compilation or formal verification |

The [external minimum-value note](coordinator/EXTERNAL_MINIMUM_VALUE_MOMENT.md) explains the Nashida interface and credits the repository's earlier use of it. It does not produce an effective numerical tail constant or a forward stopping-time bound.

Each published checkpoint was prepared from explicitly frozen files, validated in a complete clean checkout, and published only after the API-created Git tree matched the validated tree. The repository gate runs eleven integrity and bounded regression commands. Passing it establishes repository consistency at that tree; it does not certify all mathematical arguments.

## 9. The remaining load-bearing step

The central unresolved task is still an assertion about actual ordinary integers. The two clearest complete routes now in the packet are:

1. Prove the universal edit-covering upper bound at the strengthened scale.
2. Prove the square-fate comparison, or turn the exact synchronized ancestor/square incidences into a sufficient ordinary component identity without adding that comparison as a hypothesis.

The separate future-minimum ratio route would exclude escape if its restricted lower bound were proved; it would still leave additional cycles to be treated. Its broader versions are now explicitly refuted.

The late incidence theorem removes an artificial time/grade mismatch and supplies many actual ordinary endpoints. The physical normality and carry laws remove several probabilistic ambiguities. They still do not show that an individual nonconverging orbit is impossible. No full proof or counterexample is claimed.
