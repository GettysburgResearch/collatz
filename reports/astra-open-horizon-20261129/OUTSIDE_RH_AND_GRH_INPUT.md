# Outside formal input: RH and Dirichlet GRH

**Status: SOURCE-QUALIFIED, externally verified formal theorem; not rebuilt locally in this pass.** The user expressly authorized relying on outside Lean verification while identifying that evidence separately. No local Lean declaration count in this research pass includes this development.

## Exact release and statements

The release is [lsernau/grh-lean at 72fead102f663d5c7a407964a13dc0cf9d977207](https://github.com/lsernau/grh-lean/tree/72fead102f663d5c7a407964a13dc0cf9d977207), published on 25 November 2026. The coordinator read the pinned root README and the compact edition's Statements.lean, Main.lean, lean-toolchain and lakefile.toml directly through GitHub. Exact content fingerprints for the latter four files are [recorded here](OUTSIDE_RH_SOURCE_FINGERPRINTS.json).

[Statements.lean](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/Statements.lean) imports only Mathlib. Its four named propositions state: the location of nontrivial zeta zeros; nonvanishing of every Dirichlet L-function strictly to the right of one half, with the principal pole excluded; location of every Dirichlet L-function zero in the open critical strip; and the corresponding primitive-character statement. The coordinator checked the quantifiers, exclusions and complex real-part conditions in the source. These are not implications from an assumed RH or GRH.

[Main.lean](https://github.com/lsernau/grh-lean/blob/72fead102f663d5c7a407964a13dc0cf9d977207/grh-compact/src/Main.lean) proves Mathlib's RiemannHypothesis as well as the four named propositions. It obtains the common nonvanishing input from New.grh, then applies the corresponding zeta and functional-equation implications. The project pins Lean 4.35.0 and Mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679. This is a different toolchain and dependency environment from the small Std-only certificates replayed locally in this pass.

## Verification performed elsewhere

[Andrew Sutherland's MIT verification report](https://math.mit.edu/~drew/shortgrh/) identifies the same release and reports successful builds, standard-axiom audits, module kernel replay, statement comparison and independent proof-checker acceptance for both editions. The compact edition's paranoid comparison passed on two machines. The readable edition passed on the larger machine; the smaller machine's memory-limited run has no verdict. The report also prints the elaborated mathematical statements and identifies the Mathlib definitions. The coordinator read the report and source statements, but did not download or replay the multi-gigabyte proof exports. These are outside execution claims, not locally reproduced logs.

The [Lean FRO and Mathlib Initiative's 21 November joint statement](https://leanprover-community.github.io/blog/posts/riemann-hypothesis/) separately certifies the statement and proof of RH in the original Alpöge development, describing compilation, statement matching and independent kernels. The shorter release is a subsequent rewrite. The public report distinguishes machine verification from a mathematician having read the complete argument.

## Use in the Collatz pass

The ordinary RH statement is enough for the proposed prime and balanced-prime-product sampling arguments. Their additional analytic step is the classical explicit formula for a smooth prime sum, followed by a mean-square estimate for a short multiplicative convolution. Those analytic derivations, the transfer through counted Collatz fusion, and any ordinary-orbit consequences must still be checked in their own right. The external Lean theorem does not formally verify them.

The earlier RH-free results retain their stronger independence from this input. A result labeled RH-sourced below means a written deduction using the pinned externally verified theorem; it does not mean that the entire Collatz deduction was compiled. Dirichlet GRH is available in the same release but is not silently substituted for ordinary RH when only the latter is needed.

Neither RH nor Dirichlet GRH by itself proves Collatz. In particular, a supply of prime or balanced semiprime predecessors does not establish that every member of such a family terminates. Any step from arithmetic population to an ordinary forward-orbit exclusion remains explicit.
