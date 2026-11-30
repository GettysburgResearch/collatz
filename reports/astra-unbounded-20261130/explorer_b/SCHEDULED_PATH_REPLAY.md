# Dated first-minimum path weights

The two written arguments are [Time-dependent parity weights in ordinary Mellin transfer](../../../research/astra-unbounded-20261130/explorer_b/TIME_WEIGHTED_NATIVE_MELLIN_TRANSFER.md) and [Two entire factor count paths at a true product landing](../../../research/astra-unbounded-20261130/explorer_b/WHOLE_PRODUCT_GRADE_PATHS_ON_ONE_INTEGER.md). Their passage, signed-trit, Fourier, diffusion and prime-rectangle estimates are source-qualified written mathematics.

Lean 4.36.0 with Std compiled [ScheduledPath.lean](../../../research/astra-unbounded-20261130/explorer_b/ScheduledPath.lean). Its three roots prove the finite scheduled-sum translation identity, cancellation of a constant weight for two equal-grade words, and the concatenation identity for the doubled centered count. The printed dependencies were:

| Root | Dependency report |
| --- | --- |
| ScheduledPath.subtractFrozen | propext, Quot.sound |
| ScheduledPath.equalGrade | propext, Quot.sound |
| ScheduledPath.centeredAppend | propext |

[The finite checker](../../../research/astra-unbounded-20261130/explorer_b/check_scheduled_paths.py) passed both normally and under Python optimization. It used the exact shortcut trajectories from 2 through 2049 and comparison gaps 1, 3, 7, 13. For the compact integral triangle schedule it checked 8,192 date-indexed first-edge identities. For 1,524 pairs reaching a same-date, same-grade merger before or at both first minima, it checked the common suffix and the frozen-prefix error bound at three external dates, including a merger at raw date 94. These finite checks do not address asymptotic transfer or any open Collatz assertion.
