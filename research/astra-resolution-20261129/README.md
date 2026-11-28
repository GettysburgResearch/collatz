# Second sustained nine-hour pursuit of a complete Collatz resolution

**Active research. No complete solution is established.**

The full interval is 29 November 2026, **00:17:05–09:17:05 Jerusalem**
(28 November 22:17:05 through 29 November 07:17:05 UTC).
Three GPT-6.2 Astra ultra agents and the coordinator pursue the complete
ordinary conjecture with broad freedom to change approaches and combine
around a promising proof mechanism.

The [pass brief](../../reports/astra-resolution-20261129/PASS_BRIEF.md)
records the authorized duration, context and source pins. This branch
continues [PR221](https://github.com/GettysburgResearch/collatz/pull/221)
at eaa4ecb79f44e35d3258530e13f746b5cce1d2f6 and reads the completed
parallel [PR222](https://github.com/GettysburgResearch/collatz/pull/222)
at 27f3b98e3f00e910b1e469947fb8087468f7503a.

## Current arguments

- [Every-progression basin value distribution](analysis/PROGRESSION_BASIN_VALUE_DISTRIBUTION.md):
  a nonconstant ordinary basin label forces divergent zero counting for
  almost every value on every finite value segment. The required conflicting
  upper bound is not proved.
- [Rotation-field cycle denominators](arithmetic/ROTATION_FIELD_DENOMINATORS.md):
  exponential denominator exclusion for cycle profiles with controlled
  polynomial complexity; arbitrary profiles remain open.
- [Independent refinement clocks](unrestricted/INDEPENDENT_REFINEMENT_CLOCKS.md):
  persistent rational boundaries with two nonzero cyclic shadows are
  excluded, with exact finite run covers. Zero shadows and irrational
  addresses remain open.

[Checkpoint 1 reconstruction and scope](../../reports/astra-resolution-20261129/CHECKPOINT_01_REVIEW.md)
contains the coordinator's proof checks and exact computation receipts.
[Fresh source corrections](../../reports/astra-resolution-20261129/SOURCE_CORRECTIONS.md)
clarifies the outside bounded-Tao claim and the stronger known minimum-tail
estimates.

The local executor disconnected after the initial 529-file checkout passed
all five default integrity checks. Later work is being published through
GitHub. Both new BigInt checkers were independently replayed in the V8 tool
runtime; no later local repository check or Lean build is claimed.
