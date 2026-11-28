# Fifth checkpoint: endpoint mass and arithmetic cycle comparisons

**28 November 2026. The nine-hour pass remains active through 21:33:06 UTC.**
No complete proof is asserted. This checkpoint preserves independently
reconstructed written deductions while the three agents continue pursuing
global arguments. A sufficient criterion alone is not treated as completion.

## Critical ordinary endpoint mass

Source `ff17bf8`, `analysis/ESCAPE_ENDPOINT_MASS.md`.

For a hypothetical escaping component, the survival variable is the positive
infinite product over the actual odd orbit. It tends to one along every
escaping forward ray. The new argument uses pairwise disjoint incoming
tributaries to quantify the ordinary mass near this endpoint.

The coordinator checked the following steps.

1. The fixed-total, bounded-real-intercept floor is used at a genuine positive
   unit target. A bounded prepended valuation makes the final intercept at
   most one half. Its congruence modulo nine keeps the intermediate target a
   unit. The choice is uniform in the original target.
2. Summing a square-root-width window of central depths cancels the local
   square-root factor in the number of inverse words. Sources at distinct
   depths are distinct because a nonperiodic target cannot be visited twice.
   This proves a lower natural density proportional to the reciprocal target.
3. Every partial inverse slope is at most three times its partial intercept.
   Consequently the same sources have an actual lower bound on every
   intermediate ordinary height. The exact survival transport is
   `F(source) = F(target) (1 - intercept/target)`.
4. At each state of a distinct odd ray, one of its two specified side parents
   is a unit. These parents are incomparable in the forward order. Their
   entire predecessor sets, and hence the capped carrier subsets, are disjoint.
   The product comparison places each carrier's survival at least as high as
   that of the corresponding original spine state.
5. On the tail after the last visit below p, the p-th-power increments are at
   most a constant times `p F(x)^p/x`. The first state of that tail is at most
   `(3p+1)/2`, so its p-th survival power is bounded away from one. The resulting
   telescope gives an absolute `c/p` lower bound for all sufficiently large p,
   not only on a selected subsequence.
6. For the stronger endpoint distribution, a small crossing jump leaves enough
   reciprocal mass on the succeeding tail. A large crossing jump is handled
   by a farther actual side parent of size comparable to `1/epsilon`, with
   capped incoming correction. Both cases give ordinary lower density at
   least `c epsilon` under the literal endpoint cutoff.

All sums over disjoint sets are first taken over finite families, using
superadditivity of lower density, then exhausted. The proof does not silently
replace lower density by a countably additive measure. Its absolute constant
adds over any fixed finite collection of escaping components; the onset may
depend on that collection.

The sampling input is **prior work**: Freelan Paper200/v1, Input3.3, explicitly
derives the Weaver–Wren fixed-total floor. The coordinator reopened that exact
version and checked its central-total, extra-precision, target-unit and
real-cap hypotheses against their use here. The uniform reciprocal packing
and predecessor floor are also external inputs. No new local Lean replay of
those sources is claimed.

### Minimum-height consequence

A future-minimum state between `2R` and `3R+1`, together with the same carriers,
gives lower natural density at least `c/R` of sources in the component whose
entire forward orbit stays above R. Integrating this tail proves that an
escaping component forces the supremum of the truncated natural first
moments of the orbit minimum to be infinite.

Infinitely many components force the same conclusion: a component of ordinary
minimum m has a unit representative of size at most `(3m+1)/2`, hence lower
density at least `c/m`; it contributes an absolute positive amount to the
first moment once the truncation exceeds m. Conversely, finitely many cycles
with all starts entering them bound the orbit minimum uniformly. This gives
the stated first-moment dichotomy. It does not distinguish one positive cycle
from several. Wren's earlier all-cutoff barrier criterion is explicitly
credited; the component-specific natural-density lower is the deduction here.

The current upper estimates have an exponent below one and do not contradict
either critical lower. The agents are pursuing a stronger mechanism at this
endpoint, without asserting it has been supplied.

## Actual jump intervals around a hypothetical positive cycle

Source `fd57a51576bbe817e500527c0f1cdcf3fa2eb832`,
`wild/CYCLE_JUMP_LAMINATION.md`.

Each odd edge first rotates by `log_2(3)` on the dyadic circle and then crosses
the projection of the actual interval `[3n,3n+1)`. The phase identity is prior
work. The additional integer geometry comes from the fact that all dyadic
copies are aligned dyadic cells. Two intersecting cells are nested. In a
union of ordinary cycles, their starts and endpoints are distinct; therefore
proper nesting imposes the strict slack inequalities in the note.

The coordinator derived the floor-function identity directly, checked both
half-open endpoints, and then summed it around the other cycle. This gives
the signed nesting count `q_C s_D - q_D s_C` with the stated orientation.
For the known cycle, exactly `2q_C-s_C` odd states of a different cycle have
the indicated binary significands. The lookup at a smaller ordinary odd part
has no containing jump; its resulting identity is also exact.

Swapping destinations at nested intervals creates two geometric cyclic
permutations, each with positive winding defect and with defects summing to
the original one. A best positive approximation record therefore has no
nesting. **The swapped edges need not be ordinary Collatz edges.** The proof
and statement retain that distinction; they do not infer a smaller ordinary
cycle from the geometric split.

## Closing an ordinary arc and the integrality cost

Source `deb1d9c`, `wild/CYCLE_SURGERY_DENOMINATORS.md`.

The coordinator reconstructed the affine numerator for an actual simple arc
from n to `2^k n+r`. Distributing k additional halvings multiplies its terms
by monotone powers of two. The two extreme placements consequently give the
displayed strict lower and upper bounds on the rational fixed point. All
intermediate distributions remain strictly between the same ordinary
endpoints. At the extremes, coprimality of the denominator with six gives
the exact divisibility tests.

For a single insertion at an arbitrary cut, both displayed positive
remainders are congruent to the new numerator up to units and signs.
Reciprocal packing bounds the prefix and suffix correction sums, and the
two-logarithm bound controls the positive denominator. Optimizing the two
remainder bounds gives the stated positive exponential coefficient. The
height ratio in this bound is retained; it is not dropped for a general arc.
The stronger two-endpoint estimate does not require that ratio.

The ordinary examples `47 -> 377` and `27 -> 433` were replayed with exact
Python integers. The checker verifies every weak distribution of the added
halvings, all single-site congruences, and the reduced denominators reported
in the table. The examples belong to the known basin and are not presented
as hypothetical-cycle witnesses. The external phase and linear-form sources
were reopened; no external formal build was replayed.

## Verification scope

The infinite statements above were checked by written reconstruction using
the named external inputs. The finite cycle-surgery replay is exact arithmetic.
No new Lean theorem is locally compiled in this checkpoint; outsider-reported
formal results remain labelled as such. Complete-checkout validation checks
repository structure and frozen records, not the truth of the analytic inputs
or a universal Collatz conclusion.
