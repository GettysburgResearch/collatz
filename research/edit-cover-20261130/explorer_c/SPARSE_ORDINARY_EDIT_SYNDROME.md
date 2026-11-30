# An exact sparse arithmetic test and construction for ordinary edit covers

**PROPOSED written theorem with executable construction.** Fix a positive ordinary source `x`, its true raw shortcut states `x_0=x,…,x_N=z`, and an arbitrary positive target `b`. A comparator is any true path from an unrestricted positive integer to `b`, with unrestricted depth, including zero. We use unit insertion, deletion, and substitution costs. All the arithmetic below is integral. There is no height-record assumption or distinctness requirement.

For any fixed budget `s≥1` the construction produces an optimal witness of cost at most `s` or proves none exists, using at most

\[
 O_s((N+1)^{\lceil s/2\rceil}) \tag{1}
\]

arithmetic operations with expected constant-time dictionary lookups, after the supplied native states have been formed. A deterministic comparison sort or balanced search tree adds at most `O_s(log(N+2))` to the cost *as a multiplicative factor*. Integers have `O(N+s+log(x+1)+log(b+1))` bits, excluding general implementation overhead of copying or hashing such integers. For two edits the arithmetic count is linear in the horizon. The modular test concerns all alignments and reconstructs a genuine positive path when successful. The threshold of interest for the conjecture grows with `N`; (1) is a fixed-budget complexity statement.

## Sparse defect identity

Describe an alignment in forward order, using holds when a letter is absent. For each column write `i` for the number of native bits previously consumed, `c` for the indicator of a new native letter, `l` for the indicator of a new comparator letter, and `g` for the comparator odd-bit indicator. Thus `g=0` on a comparator hold. The quantity

\[
 H=2^l x_{i+c}-3^g x_i-g
\]

vanishes on a matched bit. At each of the six types of edit its value is given by the following table. An insertion at `i=N` is allowed, while native-consuming edits require `i<N`.

| Edit | Native / comparator | `H` |
| --- | --- | --- |
| `D0` | even / hold | `−x_i/2` |
| `D1` | odd / hold | `(x_i+1)/2` |
| `I0` | hold / even | `x_i` |
| `I1` | hold / odd | `−x_i−1` |
| `S01` | even / odd | `−(2x_i+1)` |
| `S10` | odd / even | `2x_i+1` |

Let `p` and `h` be the comparator length and grade before the column, and `m,K` its total length and grade. If `d` denotes comparator state minus aligned native state, the formal comparator update is `2^l d_next=3^g d−H`. Telescoping gives

\[
 3^K(y-x)=2^m(b-z)+\sum_{\text{edits}}2^p3^{K-h-g}H, \tag{2}
\]

where `y` is the comparator's formal source. In particular an exact test for the proposed edit script is

\[
 \boxed{\quad \sum_{\text{edits}}2^p3^{K-h-g}H
       \equiv 2^m(z-b)\pmod {3^K}.\quad} \tag{3}
\]

All heights inside `H` come from the one supplied ordinary trajectory. The summands may be negative. Modulus one at `K=0` is valid. A matched run of any length adds zero.

To check sufficiency, (3) gives an integer `y` by (2). For the edited binary word `v`, the formal affine equation is `3^K y+C_v=2^m b`, with `C_v=Σ_j 2^{d_j}3^{K-j}` and `d_j` the zero-based positions of its ordered ones, indexed by `j=1,…,K`. For `m>0` its reduction modulo 2 says `y mod 2=v_0` because `3` is odd and only position zero can contribute an odd carry. Hence the actual first shortcut branch on the signed integer `y` agrees with the word. Substitute its integral image, cancel one factor of two and iterate on the suffix. The signed path reaches the positive integer `b`. Since every nonpositive integer maps to a nonpositive integer, `y` was positive. For the empty word `y=b` directly. This proves both full branch legality and positivity from the single modular test. In the implementation a successful script is also inverted one letter at a time and independently replayed forward.

## Split the ordered edits into two arithmetic sums

Let `q_i` be the native grade before index `i`. Fix a list of `t` prescribed edit types out of the six above. Each type specifies `(c,l,g,e)`, where `e` is its consumed native grade or zero on a native hold. The totals `m=N+Σ(l−c)` and `K=q_N+Σ(g−e)` depend only on the type list. At its `j`th edit at native cut `i` the two exponents in (3) are determined by

\[
 p=i+\sum_{u<j}(l_u-c_u),\qquad h=q_i+\sum_{u<j}(g_u-e_u).
\]

Thus for this fixed type list, every possible edit position has its own residue independently of the positions of the other edits. Input letter compatibility is tested when the edit consumes a letter. Successive positions obey `i_{j+1}≥i_j+c_j`, which permits repeated insertions at the same cut and an insertion immediately before a substitution. Infeasible exponents or lengths can be discarded. All other stretches consist of untouched native letters.

Enumerate the first `floor(t/2)` positions in order. For each residue sum store a witness with *minimum* cursor `i_j+c_j` after the left half, using initial cursor zero if it is empty. Enumerate the remaining positions independently in order and look up the complement to the right residue sum in (3). A pair can be joined exactly when the stored left cursor does not exceed the first cut on the right. Keeping the minimum cursor preserves every possible cross-half join. This tests all placements, including adjacent edits and fully deleted words. For `t=0` use the empty sum; `m=N`, `K=q_N`. Trying `t=0,1,…,min(s,N)` in order gives the true minimum within budget, since the empty comparator always costs `N`.

There are at most `6^t` type lists, `(N+1)^j` positional tuples per half of size `j`, and `O(t(N+s+1))` arithmetic work to tabulate the powers and individual residues for any list. Witnesses for the left dictionary use at most `O_s((N+1)^floor(s/2)+N+1)` entries including the tables. This proves (1). For `s=0` a single scan suffices. The purely integer algebra does not treat the comparison words as an arbitrary 2-adic language.

## A sparse sufficient family for constructing covers

Suppose a method identifies disjoint two-letter blocks `01` or `10` and changes some of them by swapping their two bits. Each swap costs at most two edits. Let `q_i` again denote the native grade before its first position `i`. Length and grade stay fixed, `k=q_N`. Since the affine carries of `01` and `10` are respectively `2` and `1` at length two and grade one, the whole comparator carry is

\[
 C_v=C_w+\sum_{i\in S}\sigma_i2^i3^{k-q_i-1},\qquad
 \sigma_i=\begin{cases}-1&w_iw_{i+1}=01,\\+1&w_iw_{i+1}=10.\end{cases}
\]

Consequently this restricted positive cover exists precisely for the selected subset when

\[
 \sum_{i\in S}\sigma_i2^i3^{k-q_i-1}\equiv2^N(b-z)\pmod{3^k}.
\]

When the congruence holds, (2) or direct inversion constructs a true comparator at cost at most `2|S|`. Swapping an entire interval of bits is unnecessary. This particular subfamily fixes the homogeneous gain, so for `b=1` it cannot work when `3^k>2^N`: every positive comparator terminating at 1 has homogeneous gain at most one. The unrestricted six-edit test (3) allows both length and grade to change.

## Remaining covering question

For `b=1`, logarithmic covering asks for a matching sparse sum (3) along every fixed ordinary source and all sufficiently large horizons with the prescribed budget. The equivalence is exact, but a bound on the number of candidate sums gives no guarantee that the particular right side occurs. Both corpus-wide finite tests and changing-source examples are compatible with either universal outcome. The arithmetic identity and the independent reverse-graph algorithm are alternative finite witness tools. The graph method has the stronger complexity guarantee at simple height records when the budget is logarithmic. The syndrome search applies at arbitrary dates, can list plausible edit types before reconstructing any comparator state, and gives the linear fixed-two-edit search in (1).

[PR224, original ordinary inverse-tree distance](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_b/ORDINARY_EDIT_DISTANCE_TO_INVERSE_TREES.md) · [Executable construction](sparse_syndrome.py) · [Independent exhaustive small-word replay](check_sparse_syndrome.py).

The local Lean 4.36.0 `Std` file [SparseSyndrome.lean](SparseSyndrome.lean) checks the signed one-column telescoping law and its list induction. Its parameters are general integer scale factors and defects. Word realizability, alignment completeness and resource bounds above remain written arguments.
