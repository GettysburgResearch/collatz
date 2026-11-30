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

The first checkpoint contains the following written results and exact finite tools. None supplies the missing universal upper bound.

| Result | Scope and status |
|---|---|
| [Global count of cheap dates](explorer_a/GLOBAL_EDIT_SUBLEVEL_COUNTS.md) | PROPOSED elementary theorem: a fixed escaping source has only `O_x((S+1)^2)` dates in its entire lifetime with `D_x(N)<=S`. Together with the source-qualified cycle theorem, divergence of `sum q^D_x(N)` for any fixed `0<q<1` is equivalent to convergence. The needed positive lower supply remains OPEN. |
| [Geometry of cheap dates](explorer_a/CHEAP_DATES_FORCE_STANDARD_BASIN_PEAKS.md) and [interior heights](explorer_a/INTERIOR_HEIGHT_PROFILE.md) | PROPOSED elementary bounds force logarithmically cheap comparisons of an escaping source into unusually long, high terminating excursions. Includes an elementary simple-path reciprocal packing proof. |
| [Strict half-rate cover](explorer_b/UNIFORM_STRICT_HALF_EDIT_COVER.md) | SOURCE-QUALIFIED constructive upper bound, uniform over every binary text and every positive target coprime to 3: asymptotic edit fraction at most `1/(2+delta_*)<1/2`. The balanced inverse routing theorem is external; the bound remains linear. |
| [Exact grade projection](explorer_c/EXACT_GRADE_PROJECTION.md) | PROPOSED elementary formula for the best distance at a fixed grade, with the positions of the ones free. It does not determine a prescribed word's distance. |
| [Sparse ordinary edit syndrome](explorer_c/SPARSE_ORDINARY_EDIT_SYNDROME.md) | PROPOSED exact algebraic construction and executable finite search at every native date, including shifted alignments. Fixed-budget arithmetic cost is `O_s((N+1)^ceil(s/2))`; returned witnesses are actual positive integers. |
| [The standard phase requires indels](explorer_c/STANDARD_PHASE_REQUIRES_INDELS.md) | PROPOSED elementary control example: the fixed seed 1 needs only one Levenshtein edit at odd dates, while substitution-only variants have logarithmic or linear costs. |
| [Exact edit automaton](coordinator/EXACT_EDIT_AUTOMATON.md) | PROPOSED complete bounded-budget search against all comparison depths, with no imposed height cutoff. Its graph has at most `b*3^s*(N+1)^2` states at a simple native height record. |

The accompanying four Lean modules check narrowly identified finite algebraic or inequality kernels with Lean 4.36.0 and Std. They do not formalize the full asymptotic statements or the external routing and quantitative Subspace Theorems. Independent finite replays and exact source pins are recorded in the reports. The three explorers retain autonomy to select further approaches; the objective remains a constructive ordinary cover or another complete argument reaching the stated goal.

The [execution log](../../reports/edit-cover-20261130/RUN_LOG.md) records actual elapsed work and publication checkpoints. Repository integrity checks verify their stated software and preservation scope; they do not certify the unformalized infinite mathematics.

[First independent review and replay](../../reports/edit-cover-20261130/CHECKPOINT_01_REVIEW.md) pins the scientific snapshot and distinguishes the written theorems, finite executions and eleven locally imported Lean roots.
