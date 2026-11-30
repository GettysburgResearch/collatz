# Open-range Collatz research, 30 November 2026

Status: active research; Collatz remains OPEN. This is a source-pinned exploration, not an integration of all prior branches.

## Request and timing

The user requests a nine-hour sustained research pass, three GPT-6.2 Astra agents explicitly at ultra reasoning, broad independent mathematical exploration, periodic substantive GitHub checkpoints, and continued/reassigned work when an agent finishes. The objective is a complete proof or counterexample, with emphasis on decisive new arguments rather than small local improvements. The user explicitly encourages outside works and externally reported Lean verification, provided that external verification and locally executed checks are distinguished. Avoid overly prescriptive assignments; change direction when a promising approach emerges. Keep chat brief and put full proofs and records in Git.

Start clock: 2026-11-29 22:43:10 UTC = 2026-11-30 00:43:10 Asia/Jerusalem. Requested endpoint: 2026-11-30 07:43:10 UTC = 09:43:10 Asia/Jerusalem. These are a requested work window, not a claim that it has elapsed.

## Workspace and sources

- Working repository: `/workspace/scratch/947654fc2f19/collatz`.
- New branch: `research/astra-open-range-20261130`, based on main `ab7a62cbbb83860ea9436c5d3cf6cf7ce501066a`.
- Read-only PR224 worktree: `/workspace/scratch/947654fc2f19/prior224` at `897d387afab16df2479220f5c77ec4cd2d6c1cd8`.
- Full cloned remote branch history is available through `git show origin/<branch>:<path>` and `git ls-tree`; do not mutate or check out another branch in this shared tree.
- Read root AGENTS.md, README.md, docs/RESEARCH_MAP.md, research/RESULTS_CATALOG.md, and research/integrated/ERRATA.md. Initial research lives in `research/astra-open-range-20261130/explorer_a`, `explorer_b`, `explorer_c`, and `coordinator` respectively. Root handles git commits/pushes and integration. Stay inside your assigned write directory unless coordinated.

## Current highlighted ideas, not a fixed agenda

PR224's `research/astra-open-horizon-20261129/explorer_b/ORDINARY_EDIT_DISTANCE_TO_INVERSE_TREES.md` defines ordinary edit distance D_x(N) from the first N shortcut parities of x to the parity word of any actual positive integer path ending at 1. It claims eventually at most one edit for converging orbits, at least a constant times sqrt(N) at late record times for escaping orbits, and a logarithmic lower bound for nontrivial cycles. A universal upper bound `limsup D_x(N)/ln N < 3 ln 3` would settle both escape and cycles; this upper bound is OPEN. The two supporting arithmetic lemmas were reported locally Lean checked, not the full analytic result.

PR224 explorer_c contains `ROUGH_TWO_FACTOR_PREDECESSORS.md` (RH-free exact semiprimes with both factors above X^{c(d)} in every component of positive density d), `NEAR_EQUAL_PRIME_PREDECESSORS.md` (under RH a family of increasingly balanced prime products suffices for Collatz), and explorer_b contains `PRIMES_ON_ALMOST_EVERY_INVERSE_RAY.md` (under RH almost every sampled backward ray from a fixed nonperiodic unit odd target contains infinitely many primes). The forward path of each fixed source remains uncontrolled. Check hypotheses directly before reuse.

## Broad previous frontier and pitfalls

PR224 reported 133 finite/algebraic Lean roots and five clean-checkout integrity checks; its analytic results are written proofs and outside RH/Dirichlet-GRH packages were not locally rebuilt. Other recent branches include PR223 `research/astra-resolution-20261129`, PR222 `research/astra-global-pursuit-20261128`, PR221 `research/astra-nine-hour-resolution-20261128`, PR220 `research/semiprime-factor-clocks-20261128`, PR219 `research/astra-wild-nine-hour-20261128`, PR218 `research/astra-full-proof-20261128`, PR217 `research/astra-collision-factor-bridge-20261128`, PR216 `research/median-merger-lower-20261128`, PR215 `research/astra-nine-hour-20261128`, PR214 `research/astra-critical-rigidity-20261128`, PR213 `research/astra-diagonal-frontier-20261127`, PR212 `research/astra-infinite-descent-20261127`.

Known unresolved directions include ordinary inverse-tree covering, a synchronous collision lower bound 1/8, positive minimum-time moments, actual full reduced denominator one, fixed-source escape entropy, ordinary source/coefficient rigidity, physical first passage, and cross-clock merging. Distinct route targets must not be silently combined.

Known failed shortcuts include: finite witnesses changing with depth versus one fixed ordinary source; arbitrary 2-adic completion versus positive integer; statistical/density-one control versus every integer; orbit sparsity versus basin sparsity; fixed-window scores; transported-law reuse without hypotheses; inverse-only descent; large factors of an unreduced cycle denominator versus the complete reduced denominator; fresh-shell contraction as uniform survival; finite legal scripts as all-time legality; and bounds on random backward paths as bounds on a prescribed forward orbit. Many thermal, mixing, product-smoothing, additive-uniformity and mixed-adic constraints have explicit countermodels. Re-open an argument only with a materially new mechanism.

## Expected working style

Explore freely and look for genuinely decisive structure. Read widely enough to avoid repeating the large prior effort. Useful computation should test an actual mechanism or verify a precise result. Do not stop at a negative obstruction if a new attack is available. Send root short progress/finding messages and write detailed proofs, failed attacks, source pins and handoffs in your directory. On any plausible full proof, ask for immediate independent reconstruction. Explicitly label PROPOSED, VERIFIED (with precise scope), SOURCE-QUALIFIED, REFUTED, EMPIRICAL, and OPEN; never hide a closing assumption. Root will independently review major results and re-prompt for the full requested work window.
