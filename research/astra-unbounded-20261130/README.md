# Open Collatz proof pursuit, 30 November 2026

**Status: active research; Collatz is not resolved by this packet.**

This pass starts from main `ab7a62cbbb83860ea9436c5d3cf6cf7ce501066a` and reads the unmerged frontier at frozen commits. Its purpose is to pursue complete ordinary-integer convergence, with independent mathematical exploration and changes of direction when warranted. A theorem conditional on an unproved covering or recurrence assertion is not a proof of Collatz.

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
