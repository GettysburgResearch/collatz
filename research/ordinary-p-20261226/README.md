# Can ordinary Collatz reuse computed bits?

**Explore · PROPOSED · 26 December 2026.** Use the positive shortcut $T(2x)=x,T(2x+1)=3x+2$. At the actual binary length $n$ of the input $X$, ask for $F(X)=T^n(X)\bmod 2$ or $G(X)=[\exists 1\le j\le n:T^j(X)<X]$. Both belong to P by iteration. The objective is P-hardness under deterministic logspace many-one reductions. **OPEN** for both in this packet.

[Forward and inverse prediction](Permutation.md) puts the unresolved question in a single permutation. Its final bit forward is logspace many-one equivalent to ordinary prediction. The inverse final bit is P-complete. A reduction from the inverse bit to the forward bit remains open. Run `python3 -B check_permutation.py` for 200 predictions and 280 round trips.

[One delayed addition](SingleTap.md) gives **P-completeness for both questions on a modified map**. A single residue, 9 modulo 32, triggers an addition determined only by the current bit length. This sends each zero from a Rule 110 row to its cell in the next row. The proof includes a separate width-parameterized variant whose delayed addition is a power of two. Removing the feedback on these same launches gives the constant answer 1 to both ordinary questions. See §8 for the certificate and replay.

[Padding and exact encoding](Padding.md) proves a conditional limit on replacing the correction by an ordinary launch. If a logspace encoder can reproduce the prescribed stream for all padded inputs then L = P, even for the expanding table in PR 254. A divided difference over several widths extracts a whole computed row. A closed formula reads its individual bits in either direction. Run `python3 -B check_padding.py` for three cell tables and 156 row reconstructions.

[One changed bit](Neighbor.md) gives an unrestricted prediction equivalence. We can supply the complete departure tape of an even neighbor with exactly 12 odd steps per 18-step block. Predicting the odd neighbor at its true binary length still includes every polynomial-horizon prediction, under a linear-length deterministic logspace transformation. The odd trajectory stays strictly above its launch through that deadline. The two descent answers are fixed. See §6 for the C++ coverage and Python replay commands.

[Affine feedback](AffineFeedback.md) studies how an ordinary departure tape could encode the next layer of a computation. An odd affine change of launch preserving a proper independent symbol alphabet can only permute individual cells in the interior. This holds at finite precision even with varying weights. With **one extra symbol**, we construct a translation computing a nonlinear gate on every neighboring pair. Run `python3 -B check_feedback.py` from this directory for the ordinary trajectories on all 8,190 rows of lengths 1–12 and an exhaustive affine symmetry calculation on six small product sets. These are finite checks, separate from the proofs.

The obstacle to iteration is that the output still distinguishes the two directions of a change. Only its observed Boolean value has discarded that distinction. The next gate needs a way to use this value without an external recoding pass.

This follows the ordinary computation question in [PR 261](https://github.com/GettysburgResearch/collatz/blob/bada10b5a007fd287f4854452b64a8fb04fce763/research/three-multipliers-20261226/PolynomialSupport.md). No hardness result for a modified map is assumed.

## Where expansion can still be easy

[Large corrections](CriticalCorrections.md) gives an exact logspace test with polynomially many candidate corrections per date and a sharp failure scale for the simplest choice on a uniform binary shell. [Phrase jumps](PhraseJumps.md) skips previously unseen repetitions in the departure word by comparing two orbit values modulo powers of two. It gives NC and polynomial-time polylogarithmic-space prediction when every interval between recognizable states has polylogarithmically many greedy phrases. There can be arbitrarily many such intervals. Both algorithms report failure outside their tests.

Run `python3 -B check_corrections.py` and `python3 -B check_jumps.py` here for the finite checks. These include 4,096 complete phrase parses and 510 lists of candidate states tested with two budgets.

## Other ways of reading the ordinary orbit

[Range and bit length](Range.md) recovers the entire odd count by one endpoint length after changing the input. Two lengths suffice for ordinary parity. Membership in the range of a particular nondecreasing map that moves any integer by at most one is equivalent to ordinary parity under logspace truth-table reductions.

[Displacement](Displacement.md) bounds the number of positive solutions of $T^p(x)-cx=h$ by a polynomial in $p$ for each fixed nonzero integer $c$, independently of $h$. [Weighted displacement](WeightedDisplacement.md) treats powers of three and two as coefficients. [Monotone observations](MonotoneObservations.md) gives an elementary bound for several observations including the initial value. [Periodic signals](PeriodicMasks.md) rules out a form of long-term memory even when individual periods have an exponentially large least common multiple.

Run the remaining checks with `python3 -B` followed by each of `check_range.py`, `check_displacement.py`, `check_weighted.py`, `check_monotone.py` and `check_masks.py`. All conclusions in this directory are research notes. No Lean verification is claimed.
