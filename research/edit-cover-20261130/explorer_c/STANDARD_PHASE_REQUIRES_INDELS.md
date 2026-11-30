# The standard cycle itself tests whether a proposed cover preserves edit operations

**PROPOSED elementary written theorem.** Use the positive shortcut map. At every odd horizon `N=2t+1`, the word of the fixed seed 1 is `w=(10)^t1`. It ends at state 2. The following costs all refer to the genuine ordinary inverse tree of 1.

| Permitted edits and comparison depths | Cost for `w` |
| --- | --- |
| Levenshtein, arbitrary positive comparison source and depth | Exactly 1 |
| Levenshtein, comparison depth exactly `N` | At most 2 |
| Both kinds of substitution, equal depth, synchronous Hamming cost `H_N` | At least `ln N/ln(2 ln 2/ln 3)−O(1)` |
| Only `1→0` substitutions at equal depth | Exactly `(N+1)/2` |

Removing the last one gives a true path from 1 back to 1. Cost zero is impossible because reversing the last odd bit at 1 is illegal. At depth exactly `N` the standard word starting at 2 is `0(10)^t`: remove the last native letter and prepend one zero. These are actual paths and the empty comparison at `N=1` is allowed in the first line.

For the last line, a length-`N` word with positive grade and final odd position `d` (zero-based) can terminate at 1 only if `N≡d mod 2`. Indeed the terminal carry equation modulo 3 has just its last odd term: `2^N≡2^d mod 3`. All the native ones in `w` are at even positions, whereas `N` is odd. Retaining any one while changing some other ones to zeros cannot yield a legal comparator. Changing all the ones to zeros realizes the positive source `2^N`.

For the third line align an arbitrary depth-`N` ordinary path to 1 synchronously with `w`, charging each mismatch one. At no time can the two aligned states agree: deterministic forward iteration for the common remaining time would give the same final state, but the terminal states are 1 and 2. This permits the elementary backwards matched-run argument of [PR224, cycle section](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_b/ORDINARY_EDIT_DISTANCE_TO_INVERSE_TREES.md) even though both terminal states *are on the same cycle*. The required fact here is synchronous nonmeeting for these specific alignments.

Read backwards from the two endpoints. Let `Y` be the maximum of 2 and their two current positive heights. On a matched run of length `l` and grade `a≥(l−1)/2`, `3^a` divides the nonzero difference at its later endpoint. Hence `l≤1+2 ln(Y)/ln 3`. At the earlier end of this run its heights are at most `sqrt(3) Y (2/sqrt(3))^l` by homogeneous inverse multiplication, including the always-bounded native arm. A following mismatch costs at most another factor of 2. Thus the next run starts with

\[
 \log Y_{\rm next}\le C+\frac{2\log2}{\log3}\log Y
\]

for an absolute `C`. Starting at `Y=2` and summing the bounds on the `s+1` runs with `s` mismatches gives `N≤C' (2 ln2/ln3)^s`. The resulting coefficient `1/ln(2 ln2/ln3)` is about 4.30 and exceeds the original threshold `3 ln3`, about 3.30. Thus the PR224 upper bound would already fail on the standard positive seed if Hamming distance replaced Levenshtein distance. The obstruction is specific to synchronous substitutions. It is not an objection to equal comparison lengths when one allows the two insert/delete edits exhibited above.

Finite independent inspection used the existing small inverse-tree enumerator through depth 27. At the odd depths `1,3,…,27`, the minima of synchronous Hamming cost over all depth-exact positive comparator words were `1,2,3,4,4,5,5,6,6,6,7,8,8,8`. The enumeration at the last depth comprised 3,629 words. These exact finite values illustrate the distinction; the lower bound follows from the written run proof. No quantitative Subspace Theorem is required.
