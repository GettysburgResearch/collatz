# Third checkpoint: constructive routes with the source freedom exposed

The scientific snapshot is **`9c5cd80bc36f04f2929c213acd4a159c6f9809d5`**, tree **`572a0ce6614c8f603eaaf9f78a832de1bf871896`**. It is published on the existing research branch of draft PR227. The coordinator fetched this exact published commit and performed the independent replays below in a clean checkout.

**The universal ordinary upper cover remains OPEN.** This checkpoint adds two positive constructions of actual integer paths and a record of attempted transfers to a fixed source. The constructions deliberately expose the choices they require; those choices are not asserted to occur on a prescribed native orbit.

## Sparse suffix routing

The coordinator independently reconstructed the single-substitution argument and the Fourier proof. A prefix of grade `a` can be preserved exactly while changing one zero in an appended zero suffix of length `2·3^a`, routing the result to any supplied positive ternary-unit terminal. With `k` odd insertions into distinct freely chosen suffix windows, the congruence becomes a sum of independent weighted powers of 2 modulo `3^(a+k)`.

The short exponential-sum estimate imported from Kerr, Mérai and Shparlinski is precisely [Corollary 2.12 of *On digits of Mersenne numbers*, DOI 10.4171/RMI/1316](https://doi.org/10.4171/RMI/1316). The coordinator opened the paginated journal PDF [EMS file 39096](https://ems.press/content/serial-article-files/39096), checked its hypotheses and the stated bound, and checked the specialization to prime 3, base 2, primitive amplitude and `G=1`. The analytic proof itself was not formalized locally.

The arithmetic in the new application is explicit. Complete periods kill conductors 2 through `D+1`; conductor 1 contributes the correct unit-group main term, so the normalized mass at each unit is `3/2`. Every remaining nonzero frequency either vanishes in a factor or receives a product of short-sum bounds. The chosen window exponent `D=O((a+k)/k^(1/3))` makes the total error smaller than the main term. For `k=ceil(log(a+2))` this gives a suffix length `exp(O(a/(log a)^(1/3)))`. Full inverse integrality forces legal positive ordinary steps, rather than merely a residue solution.

The native obstruction is also checked: every positive shortcut word from fixed `x`, of length `N` and grade `q`, satisfies `N≤2q+log₂x`. The artificially supplied large zero suffix does not fit that inequality at late dates with the stated small odd budget. This theorem therefore constructs adjustable positive sources, not a universal cover of one fixed native source. The mixed-position identity retained in the note is exact, but no required spreading estimate for its actual native coefficients is claimed.

## Sparse edits between two coherent inverse rays

The new elementary identity transports the third coordinate `r=2v-u` through every common odd inverse gap. At exact ternary precision `m`, the first `m-1` gaps can be chosen freely while preserving units. The final common gap can be chosen so the transported third coordinate has any prescribed exact ternary valuation. Doubling just the second actual arm then makes that coordinate the new difference. All three auxiliary values and both actual arms remain positive as stated.

The coordinator checked the primitive-root congruence, the unit condition at the final common gap, and the scheduling argument. Prescribing the successive refreshed precisions produces a single coherent pair of infinite ordinary rays. Its edit count grows more slowly than any prescribed divergent function of the number of actual odd steps. The exceptionally chosen inverse gap may be extremely long; the theorem does not give a common bounded gap or a prescribed forward source.

The bounded-cost characterization was checked separately. Along one fixed native inverse ray with infinitely many odd steps, a uniform finite edit budget against independently selected comparator prefixes has a compactness limit. After its last edit, the two integer states share an infinite inverse word with infinitely many odd steps. Every power of 3 then divides their difference, so the states are equal and the supplied terminal roots are forward-comparable. The converse follows by a finite ordinary connecting path and a common inverse tail. The fixed-ray hypothesis is essential; it is not an assertion about arbitrarily changed native finite words.

The finite bounded-gap routing table is a separate experiment. It is not extrapolated to the all-precision quantitative router mentioned conditionally in the note, and that hypothetical router would still concern two jointly chosen rays.

## Independent finite and Lean replays

[checkpoint03-finite.json](checkpoint03-finite.json) records optimized Python executions at the exact scientific commit, with explicit failure checks that remain active under `-O`:

- Sparse suffix routing: 7,140 complete ordinary one-substitution replays, 2,737 native insertion identities, and the stated exhaustive small modular threshold table.
- Third-root routing: 135 independent word-enumeration cross-checks, all unit classes through the depth-six table (up to 1,062,882 unit classes in a row), and 360 actual paired path replays.
- An unsupported huge precision is rejected with exit status 2 before allocation. This checks the explicit NumPy integer-width guard; it is not an asymptotic runtime claim.

All expected checks passed. The coordinator read both implementations, including the cyclic interval union, physical reconstruction and modular recurrence.

[checkpoint03-lean.json](checkpoint03-lean.json) records a fresh Lean 4.36.0 build of `ThirdRootRefresh.lean`, followed by a separate fresh import and theorem-type/axiom inspection of `third_path`, `both_units`, and `last_gap_precision`. All three roots imported successfully. Only the reported standard axioms occur, with no `sorryAx`. This brings the pass to **seven locally rebuilt modules and nineteen selected imported roots**. The infinite scheduling, compactness and external analytic statements are written arguments, not formalized by those finite roots.

[checkpoint03-integrity.json](checkpoint03-integrity.json) records successful clean-checkout repository validation. Its software preservation scope is distinct from mathematical verification.

## Continuing work

The nine-hour run is still in progress; these replays finished at approximately **12:32 UTC on 2026-11-30**, after the 10:11:05 UTC restart. The target end is 19:11:05 UTC. The coordinator's [search ledger](../../research/edit-cover-20261130/coordinator/ORDINARY_SOURCE_SEARCH_LEDGER.md) records additional exact identities and attempted rational-base, semigroup and weighted-path transfers, including the precise unproved step in each.

The next efforts are source-aware: downward targets below a putative least counterexample, counted fusion with a larger ordinary source, actual local terminating copies with controlled heights, and physical adjacent boundaries. These remain research directions. A construction satisfying the weaker original orbitwise cover would suffice; the team is not imposing the stronger uniform quadratic-log stopping-time target as a requirement.
