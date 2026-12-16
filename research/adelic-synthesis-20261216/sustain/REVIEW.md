# What survived the interrupted pass

**PR #244 is exploratory. Collatz remains open.** There are two possible counterexamples, an orbit escaping every bound and an orbit entering a positive cycle other than $1,2$. The latest arguments constrain both. None establishes universal descent.

The main change since the old summary is a way to count inverse histories **at a prescribed endpoint, even a moving one**. A single history with unusually large gain is still enough for escape. The bulk of a row and that one extreme history require different estimates.

## Where to start

1. [Exact minimum](dual/MIN_HEIGHT.md) gives an all-launch finite quantity $B_q$. Unboundedness would rule out escape. At 150 odd steps the first minimizing launch is 230,631 and $247404<B_{150}<247405$. This value is independent of the floating-point launch cutoff. No growth law follows.
2. [Every row](audit/EVERY_ROW.md) and [First entry](audit/FIRST_ENTRY.md) explain why counting predecessors can mislead. For $R=X/Y\to\infty$, even **one** eligible target in $(Y/2,Y]$ gets $R^{1+o(1)}$ first arrivals from a fixed relative interval at X, within $C\log_2 R$ shortcut steps for $C>2/\log_2(4/3)$. This is a proposed consequence of the policy construction. A power gain for each selected landing point would fail here.
3. [Envelope §5](audit/ENVELOPE.md) separates eventual meetings from those already visible at a given date. On an escaping ray, two starts can belong to the same synchronized class while having a very late first meeting. This distinction survives even an exact exponential count.
4. [Prefix](audit/PREFIX.md) and [Subdivision](bridge/SUBDIVIDE.md) give two ways to bound the total precision of low-rank descriptions of the same orbit. Neither builds them. [Reversals](circle/REVERSAL.md) uses ordinary integer spacings on the separate cycle problem.

## The work after the old summary

The [summary pin](https://github.com/GettysburgResearch/collatz/commit/95161cf091cb6b4b06778fe512ce7f2ec83c0e2b) preceded the [reviewed head](https://github.com/GettysburgResearch/collatz/commit/acbe78c7c8753de832e02fcc4cdd663272e34bc8) by [27 commits](https://github.com/GettysburgResearch/collatz/compare/95161cf091cb6b4b06778fe512ce7f2ec83c0e2b...acbe78c7c8753de832e02fcc4cdd663272e34bc8). The difference was 24 notes and three Python checks, 4,965 lines in all. At the latter pin the entire PR contained 403 commits and 333 files. Those are historical counts.

| Question | Notes in that difference | Limitation |
| --- | --- | --- |
| How many inverse paths end at a given unit? | [Carry](audit/CARRY.md) and [Policy](audit/POLICY.md) provide a uniform source of paths. [Ladder](audit/LADDER.md) bounds counts at final multiplier minima. [Every row](audit/EVERY_ROW.md) matches it for odd fraction from 1/3 to 1/2. [Radii](audit/RADII.md) and [Envelope](audit/ENVELOPE.md) relate class growth and full rows to minimal heights and clocks. [Check](audit/check_every_row.py) | The estimates have subexponential slack. Envelope's original weighted formula stops at order one. The escape mass uses order two. |
| How much can a translation keep two odd counts together? | [Clearing](orbit/CLEARING.md), [Support](orbit/SUPPORT.md), [Triangles](orbit/TRIANGLES.md), [Hexagon](dual/HEXAGON.md) and [Hexagonal](orbit/HEXAGONAL.md) give an elementary lower exponent about 0.16705. [Quarter](dual/QUARTER.md) gives $1/4-\epsilon$ under an outside input. [Frequencies](orbit/FREQUENCIES.md) and [Diagonal frequencies](dual/DIAGONAL_FREQUENCIES.md) study the exceptional shifts. [Check](dual/check_diagonal_frequencies.py) | The initial state is binary Haar random. The example matching the quarter exponent has a growing denominator. |
| What carries back to ordinary launches? | [Replica law](bridge/REPLICA_LAW.md), [Final bits](bridge/FINAL_BITS.md), [Count tails](bridge/COUNT_TAILS.md), [Full shift](renewal/FULLSHIFT.md), [Contact](renewal/CONTACT.md) and [Landing levels](bridge/LANDING_LEVELS.md) compare clock and landing statistics. [Gowers](renewal/GOWERS.md) tests patterns. | Read the hypotheses in each note. Conditional transfer and density assumptions do not decide the fate of an individual launch. |
| How expensive is an invariant Boolean label? | [Superlinear](renewal/SUPERLINEAR.md) and [Separation](bridge/SEPARATION.md) improve the modular lower bound for **vanishing** disagreement. | Assuming their inputs and mean strictly between 0 and 1, $r\log_2 m/\log_2 X\to\infty$. A fixed positive error has a different bound. No upper construction is given. |
| Can products of actual states coincide? | [Triples](rigid/TRIPLES.md) bounds nontrivial collisions among triples from $a$ selected odd dates by $O(a)$. [Check](rigid/check_triples.py) | The minimum log height must be at least a million times the block length. The result still permits exceptional products. |

## Recovered work and separate proposals

Four additional drafts were present beside the complete matching source packet. [Block clock](bridge/BLOCK_CLOCK.md) supplies a finite full-period argument for the clock comparison in Replica law (7). [Cover](orbit/COVER.md) relates binary separation to the cost of covering Fourier defects, conditional on the indicated arithmetic estimate. [Voter](renewal/VOTER.md) proposes a joint law for finitely many levels. A reference to an unavailable process-level continuation was removed. [Progression](../rank/PROGRESSION.md) preserves an alternative small-shift argument whose fixed-rank conclusion is already covered by later work.

The following are new proposals made during review. No review verdict below is transferred to them.

* [Lower Rényi orders](audit/BELOW_ONE.md) derives the range $0<v<1$ from the Shannon result. At $v=1/2$ the tilted law has proposed rate 1.47130 bits per trit, strictly below the naive minimum formula. [Averaging the carry estimate](audit/QUARTER_CLOCK.md) extends the uniform exact-clock range down to odd fraction 1/4 and gives a lower exponent for all unit cylinders.
* [Prefix](audit/PREFIX.md) gives a shorter fixed-launch proof and an error-dependent bound on precision. [Subdivision](bridge/SUBDIVIDE.md) proposes an elementary replacement for the Subspace Theorem step in the exact-fit argument under the stated length and floor hypotheses. The fixed-rank bound is $O(\sqrt N)$.
* [Reversals](circle/REVERSAL.md) imposes length at least 107 per aligned block in the two-axis case and 281 in the three-axis case, **assuming a missing triple of frequency directions**. No upper bound on the block length follows.
* [Cutoff plan](bridge/CUTOFF_PLAN.md) identifies a missing quantitative comparison for the ordinary meeting law. [Saved experiments](dual/SAMPLES.md) show why a leading asymptotic alone can be a poor finite prediction.

## Narrow review record

All paths below are relative to **research/adelic-synthesis-20261216/sustain/** at **PR #244, acbe78c7c8753de832e02fcc4cdd663272e34bc8**. These are internal, claim-level reconstructions. VERIFIED means the indicated inference was reconstructed with the stated dependencies. It grants no blanket review, external certification, formal proof or integration status.

| Source and claim | Verdict | Reason and boundary |
| --- | --- | --- |
| [INVERSE §4](dual/INVERSE.md), [MASS (2)–(4)](dual/MASS.md) using [EDGE §2](rigid/EDGE.md) | VERIFIED | A gain comparable to the endpoint forces bounded launches. Finitely many such starts give one recurring source along a subsequence. Grouping by the unique next-odd endpoint and using the summable majorant gives the mass limit. |
| [RENYI (1), (10)](audit/RENYI.md), [SHARP_EXCESS (1)](audit/SHARP_EXCESS.md) | VERIFIED | Tilting the output retains conditional histories. The entropy surplus is forced into later trits. Cutting a history at maximum deficit reduces the unbounded depth case to bounded depth relative to excess. Only exponential rates follow. |
| [ENVELOPE (1), (2), (6)](audit/ENVELOPE.md) | VERIFIED given the cited record and uniform count inputs | At a fixed cut clock, positivity of the suffix partial multipliers leaves at most $j+1$ suffixes. An initial nonunit can be replaced by $4y+1$ at cost two zeros. The last formula uses minima merged **by** the observation date. It presupposes an escape. |
| [GRID (1)](audit/GRID.md), [FIXED (1)](audit/FIXED.md) | VERIFIED | A single minor accounts for independent erasure sets by column losses at each prime depth. On a cycle a nonzero bounded minor of the cyclic shifts cannot absorb unbounded divisibility. The fixed-launch dimension is two exactly for reaching 1. |
| [WALSH (2), (9)](circle/WALSH.md) | VERIFIED under the missing-frequency hypothesis | At a run boundary an inactive nonzero difference forces the multiplier to agree on the whole run. Thus the product of the three coprime group orders divides the odd count. Rational models of the restrictions exist. |
| [SUPERLINEAR §§4–5](renewal/SUPERLINEAR.md) | VERIFIED conditional implication | Two subset-sum cancellations convert a bounded modular budget into a relation on separated samples, contradicting the assumed separation law. No density or transfer input is certified here. |
| [INVERSE §5](dual/INVERSE.md), [MASS §3](dual/MASS.md), [FIXED §2](audit/FIXED.md) | GAP/BLOCKED for closure | The signed sum at positive representatives is uncontrolled. An exceptional moving atom can survive the Haar estimates. No argument gives the requisite small-rank descriptions from non-descent. |

## What to try next

**First priority for escape.** Test whether persistent exponential growth on a fixed positive orbit is possible. It is a meaningful intermediate case before trying to force the entire minimum in [Min height](dual/MIN_HEIGHT.md) to diverge. For growth rate above $\log(6/5)$ in odd time, [Companion (3)–(4)](rigid/COMPANION.md) gives a unique smaller integer sequence with many bounded entries where the nearby sum propagates exactly. The missing inference is to control the interruptions of this exact propagation. Test any proposed argument on the constant companion for gaps one and two. Excluding exponential growth would still leave slower escapes.

**Second priority.** Pick a concrete source of congruences and try to obtain exact fits at fixed rank on one full cube above a growing future minimum. With $N/\log_2 X\to c>2\log 2/\log(4/3)$ finite, it would suffice to force $W/\sqrt N$ unbounded. Distinct primes dividing isolated entries have no such implication. The [finite floor example](audit/FIXED.md) also prevents a general shortcut from short non-descents.

**For cycles**, use the reversal inequalities on several neighboring runs with the *same* integer differences and the full cycle denominator. A further rank lower bound alone cannot exclude a full-support cycle.

## Checks and limits

At the reviewed head all 75 packet checkers passed on bounded inputs. At [the extended packet](https://github.com/GettysburgResearch/collatz/commit/f8c0dbdbecf5c66d4d28c49afff96424c29f357a) all 79 passed. Run Python with assertions enabled. From the parent packet, 78 scripts run with default arguments. The other one reads the mass CSV described in [Blocks](dual/BLOCKS.md).

    set -e
    for check in $(find . -name 'check_*.py' ! -name check_blocks.py | sort)
    do
        python -X utf8 -B "$check"
    done
    g++ -O3 -std=c++17 -fopenmp sustain/dual/mass_blocks.cpp -o /tmp/mass_blocks
    /tmp/mass_blocks 0 16 500 2 > /tmp/mass-small.csv
    python -X utf8 -B sustain/dual/check_blocks.py /tmp/mass-small.csv

Seven extended checks covered all mixed minors at the scripted sizes, date and determinant depths 7 and 6, local places through 9, reciprocity through 7 and three orbit tests through 7. The depth-six determinant needed a longer retry. Four C++ builds passed their self-tests or small-grid checks. [Samples](dual/SAMPLES.md) distinguishes reused, regenerated and incomplete runs. Structural validation used the repository regression suite. No Lean proof, exhaustive review of all manuscripts or complete regeneration of the large experiments is claimed.
