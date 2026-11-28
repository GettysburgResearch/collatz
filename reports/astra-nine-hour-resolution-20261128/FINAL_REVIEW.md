# Final review of the nine-hour resolution attempt

**Completed full nine-hour research pass, 28 November 2026,
12:33:06–21:33:06 UTC** (14:33:06–23:33:06 Jerusalem).
Three GPT-6.2 Astra agents at ultra reasoning effort and the coordinator
worked through the interval. Directions changed throughout the pass;
finished agents received further research tasks. All three lanes reported
their final committed results after the deadline. Completion was observed
at 21:33:36 UTC; final reconstruction and publication followed.

## Outcome and scientific scope

No complete Collatz proof or counterexample has been obtained. Neither
every escaping positive orbit nor every additional positive cycle has
been excluded. The attempt produced reviewed written deductions and
exact controls; the five remaining full-consumer directions are assessed
in the [scientific assessment](../../research/astra-nine-hour-resolution-20261128/FINAL_ASSESSMENT.md).

The work was published in fifteen intermediate checkpoints, with the
research continuing after each one. The checkpoint reviews retain full
proof reconstructions, corrections, imported statements, and exact
finite scopes. The final checkpoint preserves the last work and this
review. No merge into the main branch is part of this pass.

## Strongest retained deductions

| Area | Written conclusion | What it does not establish |
| --- | --- | --- |
| Ordinary trace | Every hypothetical escaping component forces canonical mass on a fixed binary Haar-null set in every finite spatial weak limit; joint binary/ternary statements use one two-sided history. | Existence of a suitable finite absolutely continuous ordinary limit; exclusion of additional cycles. |
| Ordinary global boundary | Finite-variation simultaneous affine limits are classified through the 6-solenoid; nonconstant invariant labels need unbounded finite boundary clusters. | Summable harmonic variation or global rigidity for the actual positive basin. |
| Complementary rationality | Exact standard-basin denominator clock, strict-record height bounds, and finite complementary matching deadlines for every odd denominator and both numerator signs. | A small rational approximant or rational-preservation theorem for an arbitrary ordinary input. |
| Real dynamics | Almost every source in `[1,infinity)` for the classical LSW map eventually tracks one ordinary integer orbit with doubly exponential normalized error. | Absorption into the standard integer component or absence of an integer wandering component. |
| Native inverse rows | One moving ordinary endpoint retains every fixed-grade reciprocal-height profile; escape forces a linear signed horizon difference. | The required cancellation at the native moving endpoint. |
| Termination architectures | Written natural-weight unit and affine-selector exclusions, with bounded nonlinear experiments and accepted subsystem controls. | Exclusion of all nonlinear or nonpolyhedral certificates, or one successful full certificate. |

These statements are not all new independent results in the literature.
The packet explicitly credits earlier repository results, outside
theorems, and parallel PR222 work. In particular the harmonic-boundary
consumer is prior Paper212/PR217 work; the critical tilted Green bound
is Weaver's prior fixed-source argument. The late LSW deductions were
reconstructed here without claiming a complete novelty review of the
unretrieved 1999 paper.

## Last written addition: the ordinary parity address in a real radius

Author source `a21cdcf2ebcf7f60a434dc53a3dac5c808ec83c5` gives
`analysis/LSW_SHADOW_RADIUS_PARITY.md`. The coordinator reconstructed
the complete argument. Let `r_m^+` and `r_m^-` be the largest one-sided
intervals at the positive integer `m` whose entire future stays within
one quarter of its actual integer itinerary. Then

`m r_m^+ = m r_m^- + O(log(m)/m)`

and, more precisely for each side,

`m r_m^± = (8/pi^2) 3^(-P(m)) (1+O((1+log(m))/m))`,

where `P(m)=sum_(j>=0) parity(T^j m) 2^(-j-1)`.

The uniform lower radius follows from the complex trapping disks. A
uniform upper follows by iterating the lower quadratic recursion for
normalized deviation: an initial value above a fixed threshold would
grow doubly exponentially, contradicting the exponentially growing
quarter-unit cap. Thus every surviving displacement is `O(1/m)`.
The exact quadratic germ gives a discounted logarithmic radius recursion.
The accumulated error is bounded by
`sum 2^(-j)/T^j m = O((1+log m)/m)`, using the integer lower bounds
`T^j m>=m/2^j` and `T^j m>=1` in the two ranges.

The uniform-site radius law follows from the exact binary parity-cylinder
bijection. It samples consecutive ordinary sites, not a weighted native
escaping orbit. No unproved parity normality on a single orbit is inferred.

## Independent control review

The arithmetic agent independently checked the coordinator's bounded
entire perturbation in source `f73c579`: the derivative factorization,
both positive bracket bounds, the residue-dependent integer update,
and the normalized quadratic disk estimate. It retains the real
geometry while making every positive integer escape. The original
full-length parity-cylinder property is exactly what it loses.

The signed rational chart control was also kept at its full strength:
one boundary-density modulus across all grades, unbounded fine variation,
and all native local edges. It is not asserted to be a limit of one
positive integer basin. These controls prevent the final report from
silently assuming the missing global ordinary realization.

## Final real constructions and their checks

Source `dbe66401a5ac80d12a87878f1c0739e9daab739f` strengthens the
perturbation control to preserve the full binary cylinder bijection.
The coordinator reconstructed both the explicit two-cycle example
and the arbitrary finite-cycle construction. With `q=2^R`, even `R`,
choose `r=(q-1)/3` above every prescribed checked edge. A common odd
multiple `K` of the desired `2^L-3`, with `K=1 mod q`, makes
`m_L=K/(2^L-3)` jump to `2^(L-1)m_L` and halve back. These cycles
are distinct and lie above the cutoff. The added term has sufficient
binary divisibility to preserve the exact one-bit drop in every
same-parity input difference. A high power of a periodic Fejer cardinal
bump gives an entire interpolation with all positive unit cells
monotone. Its derivative has the correct sign near the altered odd
maxima and is uniformly small elsewhere. The standard cycle survives.
No escaping orbit for these cylinder-preserving modifications is claimed.

Sources `0257a3678bf13cc377c3d15198fee974c8aab27b` and
`4ca5ed14ab19d28260ecaf190799347cdd27dd53` sharpen its scope. The
coordinator reconstructed both additions. An integer perturbation
preserves all binary parity cylinders exactly when it is binary
1-Lipschitz. If its integer diameter is `B`, it is periodic modulo
any power of two greater than `B`. A first nonzero change at `n>=2`
has size greater than `(n-1)/2`. Hence low-range agreement tied to
a common perturbation bound is not refuted by this construction.

Nevertheless a new cycle can lie arbitrarily far above the global
real perturbation norm. Balanced periodic rational words with `s`
odd departures have every cyclic factor gain at least `1/9` and
every phase at least `s/18`. Clear the odd denominator with a
multiplier congruent to one modulo the chosen binary precision, and
alter only the resulting odd residue classes. The Fejer partition
of unity keeps the sum of their high-powered bumps bounded by one,
so the integer cycle's minimum divided by the exact perturbation norm
exceeds `s/9`. Its first changed input still obeys the preceding
necessary lower bound. All these are modified-rule controls, not
counterexamples to the original Collatz map.

Source `3f2b22236c0ecc8b4fcb18497a58e89df842e0e2` states the
equivalent order characterization: the original map is uniquely
determined by its full parity cylinders, `S(1)=2`, `S(n)<n` for even
positive inputs, and `n<S(n)<=2n` for odd inputs above one. The
coordinator checked the integer endpoint ranges. This identifies a
possible independently terminating-model consumer, not an already
constructed terminating model.

Source `a72eca6f005be030a053aac6a0af110d9301fe3c` gives the exact
piecewise linear collar construction. The coordinator reconstructed
the capture law, cycle expansion, recurrent conditioned gap chain
and shrinking-radius crossover, then replayed its finite checker:

```text
11880 collar values, 360 exact image partitions,
450 finite survival laws, 129 known-cycle slopes passed.
```

For collar half-width `a`, the probability of avoiding all collars
for `k` steps from any one gap is exactly `(1-2a)^k`. Integer cycles
have expanding transverse returns; escaping integer collars shrink
and wander. If a complete integer basin has natural density `delta`,
then its real capture share from a gap at height `n` tends, when
`2a log n -> c`, to

`delta (1-exp(-c/mu)) + 1_E(1) exp(-c/mu)`,

where `mu=-integral_(1/2)^(3/2) log u du>0`. The stopped gap-chain
martingale gives `tau_1/log n -> 1/mu` in probability. An independent
geometric clock gives the displayed formula. Thus genuine recurrence
of the conditioned chain remains compatible with the unspecified
integer basin. A globally conservative measure with full Lebesgue
support is impossible on the transient gaps, even in the standard
basin; the note does not leave that as a supposedly viable missing lemma.

The final analysis also tested critical-order tuning, first-capture
distributions and oriented interval traces. They retained the possible
native integer trap or fixed-point term. The arithmetic companion grid
at a strict record reduced to nested integral endpoint sublattices,
without constructing an additional small rational companion. These
attempts did not yield a valid ordinary exclusion.

## The real Julia exception has full dimension

Source `4887efe730d8c0d6567bb2a6ec1033325d2bfd01` gives
`wild/REAL_ESCAPING_JULIA_DIMENSION.md`. The coordinator reconstructed
the complete Cantor construction. In every sufficiently high unit
cell, choose successive target cells in bands around `N(5/4)^j`.
Their normalized image ratios stay in `[1.20,1.30]`, so all branches
are interior and their derivatives have size comparable to that
stage's height. Both inverse cylinder lengths and product masses
have leading logarithm `-k^2 log(5/4)/2` with only linear errors.
The minimum cylinder length supplies an all-scale Frostman estimate
for every exponent below one. Integer endpoints leave the next
allowed band, so they introduce no ambiguity.

The spherical derivative grows without bound along each constructed
point, establishing Julia membership by Marty's criterion. These are
real escaping points of Hausdorff dimension one and Lebesgue measure
zero, independently of any escaping integer. This complements the
almost-everywhere capture theorem, and does not supply an integer
wandering domain. No literature-priority claim is made for this
construction relative to the original LSW work.

## Final microscopic Julia refinement and component law

Author sources `f9abf24d6c8268e8fe145685bddf062e9c9ede9e`,
`c3c48ab97fa00f56bed77c6a5e885d117a09a9ef`, and
`cc774aa29b026f2e8b6c314fd0de5ade5da1379b` refine the same
Julia construction. The coordinator reconstructed the argument after
the research deadline. A compact dimension-one escaping set in a high
cell pulls back along the matching extreme branches of about
`log_2(log n)` actual integer steps. The quadratic inverse bound
`u_j <= C sqrt(u_(j+1)/T^j n)`, with `T^j n >= n/2^j`,
places its pullback within `C'/n` on either prescribed side of `n`.
All the finitely many inverse branches are bi-Lipschitz on the compact
sets away from critical endpoints, so dimension one is retained.

The lower trapping disk and this upper construction put both nearest
real Julia distances between absolute positive multiples of `1/n`.
On the local monotone branch, complete invariance identifies the image
of the nearest Julia point with the nearest point on the reached side.
The exact quadratic coefficient is `pi^2(n/4+1/8)`. Telescoping its
logarithmic radius recurrence for `floor(log_2(n/N_0))` steps has
error `O(log(n)/n)`; the bounded terminal term is `O(1/n)`.
This proves the parity-address formula and the uniform-site empirical
law stated in the note. It supplies no control of parity under the
occupation law of a particular escaping integer.

Author source `7dc54c4307456271795d58cf0ebc33777787f605` appends
the countably additive high-cell component law to the LSW capture note.
Each union of captured integer-component labels is an invariant event.
The previously proved high-cell oscillation bound is uniform over all
these events. Therefore the probability vectors are Cauchy in total
variation, and completeness of `l1` gives a probability limit on the
countable component set. The fixed-target lower bound gives every
existing component positive mass. The coordinator checked the event
uniformity in the earlier entrance proof; no single-component conclusion
follows.

## Verification categories

* **Locally compiled Lean in this pass:** none. No new analytic theorem
  is presented as kernel checked.
* **Outsider-reported Lean:** the pinned Nashida and Valbuena developments,
  other explicitly cited outside bundles, and the separately reported
  PR222 finite roots were not rebuilt here. Their exact hypotheses and
  source pins remain in the individual reviews.
* **Written reconstruction:** the coordinator reconstructed the retained
  mathematical deductions at the scope stated in each checkpoint. The
  LSW first-cell proof additionally uses a complete rational interval
  calculation over 1,000 subintervals, independently replayed here.
* **Finite exact computation:** the Python checkers verify the specified
  identities, positive-source lifts, boundary cases, and controls. They
  do not certify the infinite theorems.
* **Finite solver experiments:** the bounded nonlinear searches reported
  UNSAT at their actual coefficient and architecture limits. No global
  nonlinear exclusion or independently replayed solver proof follows.
* **Repository validation:** all five default commands passed at every
  retained checkpoint. These validate checkout coverage, pins, links,
  and related structural controls, not Collatz mathematics.

The compact-cell interval certificate uses outward-rounded integer
arithmetic, rational Taylor remainder bounds and a bounded formula for
pi. Its four positive margins are retained in checkpoint15. The other
finite replay counts and source hashes are in the earlier reviews and
receipts; they have not been added together into a misleading universal
verification count.

## Repository and continuation record

The dedicated branch is `research/astra-nine-hour-resolution-20261128`
and the draft review is [PR221](https://github.com/GettysburgResearch/collatz/pull/221).
Its base remains exact PR218 head
`960b4252f9a787ab8d25e9e5894cb007d1b08977`. Every remote checkpoint was
created with the previous expected branch head, and the resulting
remote tree was compared with the local complete checkout tree.

The [pass brief](PASS_BRIEF.md), fifteen checkpoint reviews, validation
receipts, experiment records and [late source screen](LATE_SOURCE_SCREEN.md)
preserve the substantive work. The assessment identifies which consumers
cover full Collatz and which only cover escape. An outside abstract,
finite range computation, fixed-source limit, or formal theorem with an
unproved ordinary hypothesis was not promoted to a complete resolution.
