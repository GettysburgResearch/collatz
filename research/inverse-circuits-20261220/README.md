# Inverse search, fixed-bit differences and computation near Collatz

**PROPOSED research · 20 December 2026 · [PR 251](https://github.com/GettysburgResearch/collatz/pull/251).** The ordinary map is $T(2x)=x,\ T(2x+1)=3x+2$ on positive integers. First descent means a strict drop below the launch. The decision problem G uses the binary length of the launch as its deadline. An eventual visit or merger can take arbitrarily longer. Both ordinary P-hardness and the Collatz conjecture remain open.

## What to review first

[One ordinary query](ordinary/PACK.md) combines a polynomial list of exact state-and-count checks into a single ordinary first descent, with an exponential rejection gap. This is a deterministic logspace many-one reduction. It still requires an encoding of Circuit Value to prove P-hardness. [Replay](ordinary/pack.py).

The [height-one pass](dyck/README.md) evaluates a harmonic sum on Catalan words and gives a [fixed suffix test](dyck/SUFFIX.md) for all positive starts. It also separates possible cycle ratios and gives an [exponential rate alternative](dyck/GAP.md) for biased layers. The guide credits the concurrent height-one law of PR 252.

The [third pass](records/README.md) gives a single ballot layer measuring the density of all failures. A size cutoff separates other cycles from escape. The [reflected sum](records/REFLECTION.md) has a full nonzero limit. The same analysis yields a [worst-case time equivalence](records/DEADLINES.md) from the exponential rate of ordinary deadline errors and [relative estimates](records/TILT.md) for exponentially rare counts. The translated comparison in PR 248 is the main shared input.

The [second pass](mixing/README.md) compares the native launch and its parity history on the same balanced last-step decision. [Skip](mixing/SKIP.md) proposes a parallel algorithm for the exact endpoint on almost all surviving inputs. [Native](mixing/NATIVE.md) uses an odd-count induction to exclude fixed-degree polynomial phase predictors on unconditioned binary inputs. The guide identifies overlapping work in PRs 248, 250 and 252, formalization limits and a small-parameter failure. Its replay instructions use only Python and Lean with Std.

| Topic | Claim and evidence | Main dependency or limit |
|---|---|---|
| [Fixed bits and ordinary meetings](LOCAL_LAW.md) | Proposed exact leading constants for the disagreement of ordinary neighbors, fixed displacements and any one fixed bit. Includes the nonmeeting probability with two free clocks. | Source-qualified. Check §3 on full binary blocks and §5 on the angular normalization. Uses PR 248 Renewal, PR 250 Ties and PR 230 Arcsine. |
| [Ordinary octave](OCTAVE.md) | A weaker-input criterion and a transfer of deadline errors at the rare-pair scale. The adjacent test uses ordinary positive integers and a deadline of $5n$ on $[2^n,2^{n+1})$. | Extends PR 250 Window. Excluding the leading term for target 1 requires new information. |
| [Ranked ancestors](ANCESTORS.md) | The k smallest distinct ancestors and first dates through a unary time budget are computable in polynomial time. One batch of G queries suffices under PR 248 Records. | [Rank.lean](Rank.lean) proves the crucial trajectory floor. The circuit reduction is a written deduction. |
| [One-unit perturbation](ONE_UNIT.md) | A single autonomous rule with P-complete first descent. Even inputs halve, odd shortcuts change by at most one. | Its controller reads stored digits and implements the local Rule 110 update. This is a modified map. |
| [Whole-trajectory agreement](THREE.md) | Another fixed rule has P-complete first descent and agrees at every date on all but at most $2^{O(n^\epsilon)}$ starts of each length n, for any prescribed fixed positive exponent. | Odd corrections are in $\{-2,0,1,4\}$. Lean proves the exact exceptional-ray identity given the support constraint. |
| [Arithmetic marker](SPARSE.md) | An alternative P-complete autonomous rule can use one congruence per length and a length-dependent addition. | A larger additive change permits a simpler trigger. |

## Earlier constructions and connection to the open questions

The [first commit](https://github.com/GettysburgResearch/collatz/commit/6b8d021a5ec5bffb2701875ada34fcc8c18452c2) preserves two initial notes and their checkers.

* [Winner pairs](Collatz-Winner-Pairs.md) gives a polynomial optimizer at one prescribed terminal and odd count. Under the incoming-winner results of PR 248, failure of Collatz, including cycles, forces two adjacent phases with permanent winners related by a descending odd return. This order optimizes a normalized ratio. The new ranked search instead minimizes ordinary starts on a bounded clock.
* [Weighted sums](Collatz-Weighted-Sums.md) uses Rule 110 and thirteen fixed delays at each size. It gives the initial weighted representation and counter construction. The three modified maps above remove the external counter in different ways.

For a resolution attempt the smallest test from this packet is a single low-bit toggle on the ordinary $5n$ visit table for target 1. Under the full inputs a liminf of zero after multiplication by $\sqrt n$ suffices. The analogous claim fails for target 5. This comparison separates steps using the particular target from those valid for every eventually invariant mark. The rare-pair law itself accommodates more than one component.

For ordinary P-hardness the main difficulty is storing and using computed data with **no correction**. The new rules display the exact powers being added. In the one-unit rule an odd half-state can choose either adjacent rounding, and a decoder reads selected earlier digits of a rescaled integer. In the unmodified dynamics an odd-to-odd step has only one possible destination. In the multiple-of-three rule an ordinary odd departure cannot even return to the active set. Density of agreement cannot by itself bridge either gap.

## Reproduction

Run in this directory with Python 3.10+ and assertions enabled. No third-party Python packages are required. Use Lean 4.24.0 and Mathlib f897ebcf72cd16f89ab4577d0c826cd14afaafc7 on the Lean search path.

~~~sh
python3 -B check_collatz_winner_pairs.py
python3 -B check_collatz_weighted_sums.py
python3 -B ancestors.py
python3 -B octave.py
python3 -B constants.py
python3 -B sparse_rule.py --long
python3 -B one_unit.py --long
python3 -B three.py --long
lean Rank.lean
~~~

The scripts test finite identities and examples. In the largest arithmetic-marker cases they batch the initial pure runs as described in Sparse §5. The finite H and J values output by constants.py are partial binary moments. No tail enclosure is asserted. The two Lean conclusions are **InverseRank.rankFloor** and **InverseRank.divergence**. Neither formalizes a limiting law or complexity reduction. All mathematical dependencies and their frozen source links are local to the respective notes.
