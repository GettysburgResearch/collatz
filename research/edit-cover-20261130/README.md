# Ordinary edit covering for Collatz parity words

**Active research; universal covering is OPEN.** This pass targets the ordinary inverse-tree edit-distance route of [PR224 at 897d387afab16df2479220f5c77ec4cd2d6c1cd8](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_b/ORDINARY_EDIT_DISTANCE_TO_INVERSE_TREES.md). It does not claim a complete Collatz proof.

We use the shortcut map `T(n)=n/2` for even positive integers and `T(n)=(3n+1)/2` for odd ones. Let `w_N(x)` be the first `N` parity bits of the orbit of `x`. The comparison language consists of the parity words of **all actual positive-integer paths ending at 1**, with arbitrary finite depth, including the empty path. `D_x(N)` is ordinary Levenshtein distance to this language: each insertion, deletion or substitution costs one.

The desired new ingredient is an upper covering theorem for every fixed ordinary positive source. The original sufficient threshold is `limsup D_x(N)/ln N < 3 ln 3`. The newer source-qualified cycle theorem below shows that even the more permissive orbitwise bound `D_x(N)=o(log N log log N)` would suffice. No such universal upper bound is established by the cited work.

## Starting sources and evidence

| Source | Frozen head | Relevant content |
|---|---|---|
| PR224 | `897d387afab16df2479220f5c77ec4cd2d6c1cd8` | Whole ordinary inverse-tree edit separation, square-root escape record bounds and logarithmic cycle bounds. |
| [PR225](https://github.com/GettysburgResearch/collatz/pull/225) | `bdcaaa01525a00fa1b07e5758eb42dbe7867e597` | [Quantitative cycle separation](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/QUANTITATIVE_INVERSE_PERIODIC_PIECES.md): `c_C log N log log N`, using the quantitative Subspace Theorem. Its upper covering side remains open. |
| [PR226](https://github.com/GettysburgResearch/collatz/pull/226) | `659b2cd58306ef98ba78571a73402f7da55d4107` | [Elementary finite record certificate](https://github.com/GettysburgResearch/collatz/blob/659b2cd58306ef98ba78571a73402f7da55d4107/research/astra-unbounded-20261130/ELEMENTARY_RECORD_EDIT_CERTIFICATE.md), independently reconstructed qualitative superlogarithmic cycle separation, and separate finite carry criteria. |

These sources are retained as prior work rather than relabeled as discoveries of this pass. External asymptotic theorems, written proof reconstructions, finite experiments and local Lean compilation are separate evidence categories. A report that an outside Lean package compiled is attributed to that source unless a new local replay is recorded here.

## Research packet

The checkpoints contain the following written results and exact finite tools. None supplies the missing universal upper bound.

| Result | Scope and status |
|---|---|
| [Global count of cheap dates](explorer_a/GLOBAL_EDIT_SUBLEVEL_COUNTS.md) | PROPOSED elementary theorem: a fixed escaping source has only `O_x((S+1)^2)` dates in its entire lifetime with `D_x(N)<=S`. Together with the source-qualified cycle theorem, divergence of `sum q^D_x(N)` for any fixed `0<q<1` is equivalent to convergence. The needed positive lower supply remains OPEN. |
| [Geometry of cheap dates](explorer_a/CHEAP_DATES_FORCE_STANDARD_BASIN_PEAKS.md) and [interior heights](explorer_a/INTERIOR_HEIGHT_PROFILE.md) | PROPOSED elementary bounds force logarithmically cheap comparisons of an escaping source into unusually long, high terminating excursions. Includes an elementary simple-path reciprocal packing proof. |
| [Strict half-rate cover](explorer_b/UNIFORM_STRICT_HALF_EDIT_COVER.md) | SOURCE-QUALIFIED constructive upper bound, uniform over every binary text and every positive target coprime to 3: asymptotic edit fraction at most `1/(2+delta_*)<1/2`. The balanced inverse routing theorem is external; the bound remains linear. |
| [Exact grade projection](explorer_c/EXACT_GRADE_PROJECTION.md) | PROPOSED elementary formula for the best distance at a fixed grade, with the positions of the ones free. It does not determine a prescribed word's distance. |
| [Sparse ordinary edit syndrome](explorer_c/SPARSE_ORDINARY_EDIT_SYNDROME.md) | PROPOSED exact algebraic construction and executable finite search at every native date, including shifted alignments. Fixed-budget arithmetic cost is `O_s((N+1)^ceil(s/2))`; returned witnesses are actual positive integers. |
| [The standard phase requires indels](explorer_c/STANDARD_PHASE_REQUIRES_INDELS.md) | PROPOSED elementary control example: the fixed seed 1 needs only one Levenshtein edit at odd dates, while substitution-only variants have logarithmic or linear costs. |
| [Exact edit automaton](coordinator/EXACT_EDIT_AUTOMATON.md) | PROPOSED complete bounded-budget search against all comparison depths, with no imposed height cutoff. Its graph has at most `b*3^s*(N+1)^2` states at a simple native height record. |

### Finite closing targets and constructive tools

The strongest new finite target is [two dates force an actual descent](explorer_c/TWO_DATES_FORCE_A_PHYSICAL_DESCENT.md). For an edit budget `s`, a horizon `H=O((s+1)(s+log x))` is explicit. Covers of the native word at `H` and at its highest point through `H`, each costing at most `s`, force the actual seed to hit 1 or fall below itself. This includes both hypothetical escape and nonstandard cycles and does not assume that the native segment is simple. Taking `s=C log x` asks for only two affirmative finite queries per seed, at lengths `O_C(log² x)`. **Their uniform affirmative answer is OPEN.**

| Result | Scope and status |
|---|---|
| [All-date forward parity jumps](explorer_c/ALL_DATE_FORWARD_PARITY_JUMPS.md) | PROPOSED exact bounded-budget search with no comparator height truncation. A longest match is computed from a 2-adic valuation. At every simple date of a fixed ordinary source, logarithmic budgets give a polynomial arithmetic bound, with constants depending on that source. Decidability of the queries does not establish that their answers are positive. |
| [Capped constructive prefix covers](explorer_c/CAPPED_CONSTRUCTIVE_PREFIX_COVERS.md) | PROPOSED exact dynamic program in a finite physical inverse tree and an elementary formula for the standard two-cycle. Every returned distance is a genuine unrestricted upper bound. The reported larger finite samples are EMPIRICAL upper certificates, not a universal bound or an exact computation of the unrestricted distance. |
| [Optimal suffix sources](explorer_a/OPTIMAL_SUFFIX_SOURCES_AND_FIXED_WIDTH_FAILURE.md) | PROPOSED exact suffix recurrence and explicit families requiring unboundedly many optimal boundary sources. A fixed-width pruning rule fails across changing, exponentially large positive sources; this does not rule out a method using one fixed small native seed. |
| [Exact cost of replacing boundary sources](explorer_a/UNIFORM_REPLACEMENT_OF_BOUNDARY_SOURCES.md) | PROPOSED exact directed-language cost in terms of a forward encounter and an inverse cut. Every finite threshold has a finite decision. For a ternary unit `b`, the cost of replacing its whole inverse language by the language of 1 equals the actual first hitting time of 1, including infinity. This is a characterization, not a proof that the time is finite. |
| [Bounded-cofactor extraction](explorer_a/BOUNDED_COFACTOR_ORDINARY_EXTRACTION.md) | SOURCE-QUALIFIED consequence of the previously proved closed null ordinary real fibre: a positive density supply of bounded-cofactor, bounded-surplus routes to shrinking ordinary residues would force an actual hit. The required positive supply is OPEN; balanced inverse routing alone does not give it. |

### Positive constructions and their ordinary-source boundary

| Result | Scope and status |
|---|---|
| [Sparse zero-suffix routing](explorer_a/SPARSE_ZERO_SUFFIX_ROUTING.md) | An elementary one-substitution construction routes a prescribed prefix to every positive ternary-unit terminal after an exponential zero suffix. A SOURCE-QUALIFIED use of Kerr–Mérai–Shparlinski short exponential sums gives logarithmically many substitutions with a shorter subexponential suffix. The produced paths are actual positive integer paths. The suffix is adjustable and cannot be treated as a late segment of one fixed positive native orbit. |
| [Sparse zero insertions between fixed-root trees](explorer_b/SPARSE_ZERO_INSERTIONS_BETWEEN_FIXED_ROOT_TREES.md) | PROPOSED elementary construction of two coherent ordinary inverse rays with edit count growing more slowly than any prescribed divergent function of their odd depth. One inverse gap per stage remains adjustable and can be very long. A bounded edit count along rays with infinitely many odd steps is possible exactly for forward-comparable roots. The construction does not prescribe a native forward source. |
| [Ordinary-source search ledger](coordinator/ORDINARY_SOURCE_SEARCH_LEDGER.md) | Exact identities, outside theorem interfaces and unsuccessful closure attempts from the coordinator's work. It identifies which fixed-source information is lost by real inverse relaxation, rational-base digit removal, multiplicative semigroup moves and freely selected inverse rays. No unproved transfer is presented as a theorem. |

These are positive path constructions, with the remaining gap stated explicitly. Further work is concentrated on repairs at actual mixed positions, genuine downward terminal routing, and source-aware physical coupling. The finite two-date target is a useful stronger sufficient target; the original weaker orbitwise asymptotic cover remains a valid goal and does not require a uniform stopping-time estimate.

### Ordinary distributions and the fixed-source distinction

| Result | Scope and status |
|---|---|
| [Ordinary clock transition](explorer_b/ORDINARY_EDIT_CLOCK_TRANSITION.md) | SOURCE-QUALIFIED changing-source laws: before the typical stopping clock most words require a linear-in-`log X` edit budget. Later laws separate actual convergence, a fixed escape component and a nonstandard cycle. Their ordinary-density conclusions do not control every fixed integer. |
| [Critical clock populations](explorer_b/CRITICAL_CLOCK_EDIT_POPULATIONS.md) | SOURCE-QUALIFIED positive ordinary populations of both already terminated sources and still-distant terminating sources in the central clock window. An exact first-entry precursor kernel preserves the physical starting integer and clock. |
| [Sparse clocks at first hit](explorer_b/SPARSE_CLOCKS_AT_AN_ORDINARY_FIRST_HIT.md) | SOURCE-QUALIFIED random-cut anti-concentration for a growing target set with a sparse list of clocks attached to each target. Together with the cheap-date count, it gives stronger ordinary-density separation. The external localized conditional density estimate is identified explicitly. |
| [Gaussian critical edit cover](explorer_c/GAUSSIAN_CRITICAL_EDIT_COVER.md) | SOURCE-QUALIFIED critical-window law for edit radii below the stated logarithmic threshold. A weaker fixed-radius equivalence uses only Inselmann's 2024 height approximation. These compare growing ensembles of ordinary sources, not the one-source upper bound needed for Collatz. |

The seven Lean modules check narrowly identified finite algebraic or inequality kernels with Lean 4.36.0 and Std. They do not formalize the full asymptotic statements or the external routing, ordinary-distribution and quantitative Subspace Theorems. Independent finite replays and exact source pins are recorded in the reports. The three explorers retain autonomy to select further approaches; the objective remains a constructive ordinary cover or another complete argument reaching the stated goal. Current effort is concentrated on that missing positive mechanism.

The [execution log](../../reports/edit-cover-20261130/RUN_LOG.md) records actual elapsed work and publication checkpoints. Repository integrity checks verify their stated software and preservation scope; they do not certify the unformalized infinite mathematics.

[First independent review and replay](../../reports/edit-cover-20261130/CHECKPOINT_01_REVIEW.md) pins the scientific snapshot and distinguishes the written theorems, finite executions and eleven locally imported Lean roots.
