# Other attempts and the remaining estimates

These are research leads, including abandoned calculations. They are separate from the proofs in the other files. Logs are binary and $\gamma=\log 3$. Write $2^{g_i}x_{i+1}=3x_i+1$.

## 1. Nearly periodic shifts and polynomial configurations

Suppose for now that $M\le x_i\le FM$ on a long interval, with $F$ fixed. A shift $q$ with $|q\gamma-p|\le1/q$ for some integer $p$ nearly returns the phase of the log. Take $r=2^{q\gamma-p}$. For an initial date $i$ set
$$
              Z_j=2^{G_{i:i+jq}-jp} x_{i+jq},\qquad
                     G_{s:t}=\sum_{s\le h<t}g_h .
$$
When $0\le j\le q$ and $jq\le M$ the exponents used for normalization are bounded in terms of $F$. Indeed telescope the log ratios. The exact affine recurrence gives
$$
     Z_j=r^j x_i
          \prod_{i\le h<i+jq}\left(1+\frac{1}{3x_h}\right)
        =r^j x_i+O_F(jq).
$$
Multiplying by a bounded power of two makes every $Z_j$ integral. For any fixed degree $d$ the main term is within $O_{d,F}(M(j/q)^{d+1})$ of
$$
                      x_i\sum_{a=0}^d \binom ja (r-1)^a .
$$
In particular for fixed $j$ and $q$ of size $M^{1/(d+2)}$, both errors are at most a constant times $M^{1/(d+2)}$. The availability of such a $q$ at the chosen scale is an extra condition. Irrationality alone gives good shifts along some subsequence, without prescribing their relation to $M$.

One possible use would be to forbid long approximate polynomial configurations in a parity-restricted alphabet. For $\theta=H_2(1/\gamma)$ the $n$-bit set with critical parity weight has at most $2^{\theta n+o(n)}$ elements. Thickening by $2^{\beta n}$ costs up to $\beta n+O(1)$ bits, already losing the density saving for $\beta\ge1-\theta$. Taking a large fixed degree can get below this loss, but the available sequence in $j$ is then short. Its length is at most $q$ even before bounding the $jq$ error. Equidistribution of the high digits of a polynomial at a fixed macroscopic scale would not test membership in the thickened low-digit alphabet. An estimate uniform in the coefficients, the degree chosen **before** the scale, and the additive error is missing.

A multidimensional version chooses several good shifts and samples all their Boolean sums. The leading term is a product of near-one ratios times $x_i$. Truncating the expansion gives a low-degree polynomial on the Boolean cube. Without controlling the individual additive errors this only gives approximate relations in the real metric. It supplies no exact rank defect at the two finite primes.

## 2. Where the determinant argument does and does not use separation

For $m$ dates the real rank-one approximation in [Determinants](Determinants.md) gives $|\det|\le M^{1+o(1)}$, independently of $m$. An initial idea was to force each of the last $m-1$ row differences divisible by $2^l$ with $(m-1)l>\log M$. Then a nonzero minor is impossible. There are two different obstructions to using this to ban long trajectories.

* For columns inside a matched parity word the recurrence on that word is already affine. Three or more rows with that same word lie in a subspace of dimension at most two, so the forced zero can be automatic. Keeping both binary information at a departure and ternary information at the end of the very same word can count the same degrees of freedom twice.
* For genuinely separated columns and a common $q$ of size $M^{1/m}$ or larger, [Lattice §3](Lattice.md) shows that a whole vector of residues has subpower fibres. Matching many rows there by pigeonhole requires far more points than the single-coordinate calculation suggests. The many-copy determinant estimate in [Determinants §4](Determinants.md) actually attains the real height entropy, within an arbitrary exponent tolerance.

A potentially useful direction is a common relation with coefficients significantly shorter than the lattice permits, **forced by global closure**. The calculation in [Lattice §4](Lattice.md) would even handle exact curves of bounded degree involving two separated states. A return at the full period does not give one of those tests when the period is much larger than the log height. The $O(\log M)$ lag hypothesis is needed in the lattice proof.

## 3. Why high product orders did not solve the height problem

The corrected factors $x_0 3^i 2^{-G_{0:i}}$ have a small number of product labels for a fixed total date. On an interval of length $k$ above $M$, replacing the actual factors by the corrected ones can incur relative error $O(k/M)$ when $k\le M$. An integer product of $s$ factors of size $M$ can then vary by $O_s(k M^{s-1})$ in absolute value even within a fixed corrected label in a bounded strip. Real log bins at precision $M^{-1}$ improve this only to $O_s(M^{s-1})$. The residue entropy bounds in [TritSupply](TritSupply.md) and [IndependentRows](IndependentRows.md) apply at large fixed $s$. Even attaining all available bits in one joint residue of size $M$ leaves room in that interval.

An alternative was to let the same orbit occur both forward and reflected so that neighboring products determine their two factors locally. [Reflections §1](Reflections.md) implements that exact decoder. It has a convenient simple-root argument at both primes. The missing upper bound concerns the two observed products **together**. Treating them independently using the one-state alphabet costs too much. For comparison, allowing independent samples in each factor lets high-order products retain nearly every bit at the stated low precisions.

## 4. Alternatives in the pressure computations

* For the two-gap problem the binary language with no consecutive even departures is immediate for $g\in\{1,2\}$. An unweighted 14-bit search gave a pressure near $0.569$ with the simple box recursion. The direct ternary inverse alphabet has size exactly $2^l$ at $l$ trits and no edge penalty for incomplete binary gaps. Its improvement to below one half is in [TwoGaps](TwoGaps.md). For $g\in\{1,3\}$ a one-trit change of coordinate is needed before using that count.
* The fixed-ratio calendar boxes have numerical pressure about $0.499700$ at $5.64$. Within the same four frequency formulas the slope in $\log F$ is positive, and this choice is already above one half at $5.65$. Simply raising the permitted ratio without changing a local count does not extend that theorem. Isolating more successive types or keeping correlations between the terminal and initial height cap could change the cost. The terminal cap in [Calendar §2](Calendar.md) already transfers a bit to an adjacent type.
* Trying to condition on the entire list of exceptional positions and gaps at the outset leads to a cost proportional to the long observation multiplier $L$. For a positive prescribed exceptional frequency this obstructs a uniform numerical estimate. The per-block label method in [Excursions](Excursions.md) and [TwoGaps](TwoGaps.md) instead pays a label at every box vertex and **averages over blocks**. The resulting factor $\Omega$ depends on the recursion depth. This explains using fewer iterations for a positive exceptional fraction than for the pure calendar estimate.
* In the coherent winner case, the least-predecessor rule by itself gives a two-state weighted adjacency matrix. With weights $t^g$, a previous odd gap permits only $1,2$ and a previous even gap allows $1,2,3,4$. Its spectral radius is $t+t^2+t^4$. Checking all shorter subpaths in a length-13 block improves the word count as in [Coherent](Coherent.md). This rule allows more alternatives than a two-gap alphabet, and its interval exponent remains above a half. A switch of the permanent winner described in [Peak](../winners/Peak.md) is a separate case.

## 5. Why an isolated escape is still different

A fast-growing path may have only $O(\log M)$ terms below $M$, and even the existence of exponentially many visits to one subpower strip is unproved. A visit density bound at exponent $0.495$ in a restricted family, or an exclusion of low rank on most dates of a long segment, gives no contradiction in that regime. Similarly a near-identity corrected real height is compatible with a summable total of reciprocal states. See [EscapePotentials](EscapePotentials.md) for the failed attempt to promote the local ternary comparisons to a single global maximum and the outstanding continuation question.

[The two pressure controls](verify_controls.py) replay the failed binary cost $0.56888038\ldots$ (12 insertions, final slots $3,3,2,\ldots,2$) and a strict **lower** bound $0.5008687$ on the particular four-type cost at ratio $5.65$. The latter is a lower bound on this certificate's numerical expression, with no lower bound on actual trajectory counts implied. In the binary control the unrestricted initial residue is retained if its 14 shortcut parities contain no two consecutive zeros. The cyclic alphabet has size 987.

```sh
g++ -O3 -std=c++17 -Wall -Wextra two_gaps.cpp -o /tmp/two_gaps
/tmp/two_gaps binary > /tmp/binary_control.txt
cmp binary_control.txt /tmp/binary_control.txt
python3 -B verify_controls.py
```
