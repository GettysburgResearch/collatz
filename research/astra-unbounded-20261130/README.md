# Open Collatz proof pursuit, 30 November 2026

**Status: active research; Collatz is not resolved by this packet.**

This pass starts from main `ab7a62cbbb83860ea9436c5d3cf6cf7ce501066a` and reads the unmerged frontier at frozen commits. Its purpose is to pursue complete ordinary-integer convergence, with independent mathematical exploration and changes of direction when warranted. A theorem conditional on an unproved covering or recurrence assertion is not a proof of Collatz.

## Checkpoint 2

- [Exact near-equal factors](explorer_b/NEAR_EQUAL_FACTOR_FATES.md): under ordinary RH and the stated written Collatz inputs, observing either exact prime factor still leaves the product's limiting component law unchanged on a shrinking relative window. The three convergence bits are pairwise independent. Their combined mismatch has probability `b(1-b)`, also for the five-steps-per-digit test. An upper bound forcing this probability to vanish remains open.
- [Convergent critical records far from the tree](explorer_a/CONVERGENT_RECORDS_FAR_FROM_THE_TREE.md): exponentially many known-convergent changing sources have bounded no-descent record segments and linear edit distance. This rules out a source-uniform upper cover based only on that finite geometry, while leaving the fixed-source criterion open.
- [Reflected positive returns](explorer_c/ORDINARY_REFLECTED_RETURNS.md): exact signed companions yield ordinary descent tests and sparse high-floor returns. A complete finite affine census rejects a proposed universal one-deadline merger test.
- [Fixed-positive radial reconstruction](explorer_c/POSITIVE_BINARY_RADIAL_RECONSTRUCTION.md): conditional on escape, mixed atomic laws reconstruct the actual component measure with its binary source fixed. The ordinary boundary grades control total leakage over all radii. The [explicit partition calculation](explorer_c/ATOMIC_MIXED_COMPONENTS.md) separately distinguishes almost-sure finiteness from an infinite average.
- The [finite record certificate](ELEMENTARY_RECORD_EDIT_CERTIFICATE.md) now uses the sharper suffix cap from the independent parallel PR225 checkpoint, with explicit attribution. The strengthened record coefficient is `1/sqrt(log_2 3)`.

[Second coordinator reconstruction](../../reports/astra-unbounded-20261130/CHECKPOINT_02_REVIEW.md).
Sixteen finite Lean roots have now been freshly compiled and independently imported across the two checkpoints. The infinite theorems remain written and retain their individual source qualifications.

## Checkpoint 1

- [Two-ended periodic edit rigidity](explorer_a/TWO_ENDED_PERIODIC_EDIT_RIGIDITY.md): a fixed nonstandard positive cycle is superlogarithmically edit-separated from the entire ordinary inverse tree of one. Combined with the escape bound, this allows an arbitrary source-dependent coefficient in a logarithmic covering criterion. Construction of those covers remains open.
- [Elementary record certificate](ELEMENTARY_RECORD_EDIT_CERTIFICATE.md): the first version recovered PR224's square-root record coefficient without its outside interval-compression input. The current sharper revision and its parallel-source attribution are described above.
- [Polynomial coalescence](explorer_b/POLYNOMIAL_FUSION.md): the existing oriented binary absorption estimate extends to arbitrary integral polynomials, with a uniform bound that retains critical derivative strata and moving lower coefficients.
- [Consecutive-prime product tables](explorer_b/CONSECUTIVE_PRIME_PRODUCT_TABLES.md): on almost every sufficiently high short block of consecutive primes, bounded-degree products coalesce at early common clocks precisely according to their nonconstant polynomial coefficients. This is an RH-free sampled-family theorem; it does not identify their eventual components.

[Coordinator reconstruction and evidence](../../reports/astra-unbounded-20261130/CHECKPOINT_01_REVIEW.md).
Nine finite algebraic Lean roots were freshly compiled and independently imported. The infinite results remain written arguments with their exact inputs stated.

The map throughout is the shortcut map

\[
T(n)=\begin{cases}n/2&2\mid n,\\(3n+1)/2&2\nmid n.\end{cases}
\]

## Starting sources

| Source | Frozen head | Reason for reading |
|---|---|---|
| [PR224](https://github.com/GettysburgResearch/collatz/pull/224) | `897d387afab16df2479220f5c77ec4cd2d6c1cd8` | Whole ordinary inverse-tree edit separation; semiprime sufficiency; prime recurrence; critical ordinary ensembles |
| [PR223](https://github.com/GettysburgResearch/collatz/pull/223) | `665e998be60f4992765bdfd0094eab3230dbe46e` | Earlier sustained attempts and source/priority boundaries |
| [PR222](https://github.com/GettysburgResearch/collatz/pull/222) | `df768cc753e902553a54333e65e9188cb275a91a` | Independent structural, analytic and cycle results |
| [PR221](https://github.com/GettysburgResearch/collatz/pull/221) | `eaa4ecb79f44e35d3258530e13f746b5cce1d2f6` | Earlier full-resolution programme and failed strengthenings |

These sources are starting points, not limits on exploration. Their unmerged or source-qualified claims retain their stated status. Exact dependency and verification records will accompany each resulting claim.

## Evidence conventions

Written arguments, finite experiments, formalized statements compiled in this pass, and external formalizations reported by their authors or independent checkers are distinct evidence categories. Imported RH/Dirichlet-GRH claims retain their exact external source and local-build status. Repository integrity validation does not verify an infinite mathematical argument.

Research files belong to the three independent explorer subdirectories and coordinator additions in this packet. Review and execution records are under `reports/astra-unbounded-20261130/`. A closing handoff will identify the strongest surviving findings and the first remaining unsupported implications.
