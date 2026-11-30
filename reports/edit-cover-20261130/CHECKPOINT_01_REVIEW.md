# First checkpoint: independent reconstruction and replay

**Published scientific source:** [PR227 at `80c62ff9aa5750c4d269770166ab03ae37bc9b55`](https://github.com/GettysburgResearch/collatz/pull/227), on `research/edit-cover-20261130`, based on main `ab7a62cbbb83860ea9436c5d3cf6cf7ce501066a`. Its complete Git tree is `73ee3bb32c59913b9aa9b4d2973ef390fa7de75b`, identical to local reviewed/tested commit `a42c79dd6b844be8fabc22db28d7407967bf72c9`. The distinct commit identities reflect publication through the GitHub connector after direct Git lacked a write credential; the source bytes are identical. This report is a later receipt commit. The review does not extend to later changed bytes, and it does not claim a Collatz proof.

## Written arguments

The coordinator independently read and reconstructed the following claims at the pinned source. The verdicts concern the displayed arguments, with the external-input boundaries below; they are not claims that Lean formalizes the full papers.

| Source under `research/edit-cover-20261130/` | Narrow verdict and reconstruction |
|---|---|
| `explorer_a/CHEAP_DATES_FORCE_STANDARD_BASIN_PEAKS.md` and `INTERIOR_HEIGHT_PROFILE.md` | VERIFIED at the elementary written level: octave image compression bounds the correction product on a simple positive orbit; gain ratios charge at most a factor 3 per edit; nonmeeting shared runs force their full dyadic and traversed ternary factors. The peak and occupation inequalities retain the actual comparison source and endpoint. |
| `explorer_a/GLOBAL_EDIT_SUBLEVEL_COUNTS.md`, equations (1)–(2) | VERIFIED at the elementary written level: use a separate optimal witness to bound each cheap native endpoint; use one terminal alignment to bound its comparator heights; count cheap departures only in the last bounded number of positions of each matching run. Summing over the previous edit count gives the coefficient `3/2` in the quadratic global sublevel estimate. The all-time quantifier follows by bounding predecessors of every putative cheap terminal date. |
| Same note, summability and sparse schedules | VERIFIED WITH EXTERNAL INPUT for the equivalences covering both failure modes. Escape summability follows from the elementary quadratic count. Nonstandard-cycle exclusion uses PR225's pinned quantitative Subspace Theorem argument, not a new local formal proof. The Lipschitz thickening and multiplicative-interval packing were checked separately. Divergence of the proposed series for every positive source remains OPEN. |
| `explorer_b/UNIFORM_STRICT_HALF_EDIT_COVER.md` | VERIFIED WITH EXTERNAL INPUT. The supplied-vertex balanced routing claim is explicitly Weaver–Wren Paper 48 v2, Theorem 8, equations (81)–(83). Its exact clock, grade and modulus quantifiers were inspected in the retrieved source. The reviewer reconstructed the CRT payload, legal positive lifting, connector shift averaging and nested-partition energy step. The connector is chosen before its shift, so that arithmetic dependence does not invalidate averaging. The external analytic routing proof was not independently proved or compiled. |
| `explorer_c/EXACT_GRADE_PROJECTION.md` | VERIFIED at the elementary written level. Comparator lengths remain unrestricted; trimming or leading-zero padding supplies the exact fixed-grade minimum. This optimizes over placements of the native ones, not a specified parity word. The stopping-time limsup relation uses its stated first-hit correction bound and permits infinite limsup. |
| `explorer_c/SPARSE_ORDINARY_EDIT_SYNDROME.md` | VERIFIED at the written algebra/search level. The six edit defects telescope with the stated length/grade powers. Whole-word integrality forces actual parity legality by reduction modulo 2 at each branch; a positive terminal value excludes a nonpositive source. The meet-in-the-middle weights depend only on the edit's rank and cut. Retaining the least left end cursor at a residue is therefore valid for joining a right half. |
| `explorer_c/STANDARD_PHASE_REQUIRES_INDELS.md` | VERIFIED at the elementary written level. The terminal modulo-3 obstruction proves the one-sided substitution statement. In the synchronous case the distinct terminal phases prevent any aligned meeting, so the backwards run estimate applies even within the standard cycle. Allowing insertions/deletions restores the one- or two-edit constructions shown. |
| `coordinator/EXACT_EDIT_AUTOMATON.md` and `exact_edit_cover.py` | The coordinator constructed the exact graph, dominance rule and suffix-height bound. A separate explorer reconstructed them independently; its report pins the source bytes it reviewed. The coordinator additionally compared the implementation against complete bounded-depth inverse trees and independent string dynamic programming. The later formal-scope paragraph does not change the graph or its analysis. |

The quoted prior PR224, PR225 and PR226 claims retain their own full source pins in each scientific note. They are prior work and are not counted as new local formal verification.

## Actual clean-checkout executions

The full publication checkout was clean at `a42c79dd6b844be8fabc22db28d7407967bf72c9` before and after:

```bash
python3 -X utf8 -B tools/validate.py --regressions --receipt ../checkpoint01-integrity.json
```

The command exited 0. The complete receipt is retained as `checkpoint01-integrity.json` in this report directory after execution outside the checkout. It covers repository integrity and the repository's specified bounded regressions, not the new infinite mathematical claims.

The independently rerun finite programs are recorded with exact commands, source hashes, outputs and exit codes in `checkpoint01-finite.json`. They include the automaton in normal and optimized Python, the native-height profiles, balanced connector arithmetic/alignment checks, full small-word grade enumeration and sparse syndrome search. All six executions exited 0. These finite comparisons do not substitute for the stated proofs.

## Local Lean compilation, separately scoped

All four new modules were copied from this frozen commit into fresh temporary directories, compiled with `-DwarningAsError=true`, and then imported by a separate fresh audit module. The audit printed the types and axioms of eleven selected roots:

- `EditAlignmentLedger.lean`: four roots proving the edit-column factor, inverse upper bound, aligned suffix bound and supplied-cap consequence.
- `MatchedRunInterior.lean`: three roots proving the matched-difference endpoint identity, dyadic divisibility and interior factorization.
- `BalancedConnector.lean`: two roots proving the column mismatch inequality and the cancellation for a balanced connector.
- `SparseSyndrome.lean`: two roots proving one-column and whole-list telescoping.

Every build and fresh import exited 0 under **Lean 4.36.0**, commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`. The exact axiom output is preserved in `checkpoint01-lean.json`; no `sorryAx` is reported. No external Lean package was rebuilt in this checkpoint. External formal-build reports, where cited by prior sources, remain attributed to those sources. The analytic routing theorem, global asymptotic estimates and universal covering claim are outside these eleven formal kernels.

## Next obligation

The new finite tools can find and certify ordinary comparison paths, and the cheap-date theorem weakens the required supply of successful comparisons. They do not prove such a supply for every fixed positive integer. The ongoing pass is directed toward that positive construction or an alternative complete argument.

The published scientific commit was subsequently fetched into a clean checkout and passed the default integrity command directly; `checkpoint01-published-integrity.json` records commit `80c62ff9aa5750c4d269770166ab03ae37bc9b55`. The earlier finite/Lean/regression receipts retain their actual local execution commit and the identical tree above; no receipt identity has been rewritten.
