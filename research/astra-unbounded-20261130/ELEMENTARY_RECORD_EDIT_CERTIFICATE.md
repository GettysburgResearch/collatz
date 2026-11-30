# An elementary finite certificate at height records

**Written proof.** Use the positive shortcut map
`T(n)=n/2` on even integers and `T(n)=(3n+1)/2` on odd integers.
This note removes the outside interval-compression input from the
record-height edit separation in [PR224, frozen at
897d387afab16df2479220f5c77ec4cd2d6c1cd8](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_b/ORDINARY_EDIT_DISTANCE_TO_INVERSE_TREES.md).
It supplies an exact integer sufficient test for a displayed finite
alignment. The sharper suffix cap below was independently reconstructed
from [the parallel PR225 checkpoint, section 3](https://github.com/GettysburgResearch/collatz/blob/c4c3c2a586f7cca1d46d25ef1081d1e61cf51fc9/research/astra-open-range-20261130/explorer_a/SUPERLOG_CYCLE_TREE_SEPARATION.md).
It does not construct the alignments required for convergence.

## Finite statement

Let `x_i=T^i(x)` for `0≤i≤N`, with `N≥1`, and assume the `N`
departures `x_0,...,x_{N-1}` are distinct. Suppose `x_N` is a height
record for this segment. Align its `N` parity bits to the parity word
of any positive integer path `y_0,...,y_m=b`, allowing insertions,
deletions and substitutions, each with unit cost. Let `s` be the
cost of this particular alignment. Set

\[
 A=xb\,3^s(N+1),\qquad L=\lfloor\log_2 A\rfloor.
\]

If no aligned vertex has equal states, then

\[
                         N\le (s+1)L+s.                         \tag{1}
\]

Consequently a displayed alignment satisfying the strictly reversed
inequality is a certificate that the *original* orbit reaches `b`
by date `N+s`. This statement is entirely finite and uses no outside
Collatz theorem or finite verification floor. For `b=1`, it is an
ordinary convergence certificate.

## Distinct positive heights pay for the nonlinear correction

For any set of `r≤N` distinct positive integers `u_1,...,u_r`, order
them increasingly as `v_1<...<v_r`. Since `v_j≥j`,

\[
 \prod_{j=1}^r\left(1+\frac1{3u_j}\right)
 \le \prod_{j=1}^r\left(1+\frac1{v_j}\right)
 \le \prod_{j=1}^r\frac{j+1}{j}=r+1\le N+1.                 \tag{2}
\]

This less sharp finite budget replaces the absolute reciprocal budget
in the cited proof. Its logarithm grows only as `O(log N)`.

## A suffix comparison at every aligned vertex

Write a positive step as the nominal multiplier `1/2` or `3/2`,
times the correction `1+1/(3u)` on odd departures. A hold has
multiplier one. The ratio of the two nominal multipliers is one on
a match and at most three, in either direction, on an edit. The
native correction product on any suffix is at most `N+1` by (2);
the comparator correction product is at least one. Therefore at
every aligned vertex `(i,j)`, including vertices adjoining holds,

\[
                x_Ny_j\le x_i b3^s(N+1).                       \tag{3}
\]

At `(0,0)`, since `y_0≥1`, this bounds the record by

\[
             Z_N:=\max_{i\le N}x_i=x_N\le x b3^s(N+1)=A.     \tag{4}
\]

Because `x_i≤x_N`, equation (3) also gives
`y_j≤b3^s(N+1)≤A` at every aligned vertex. Thus all states on
both paths are at most `A`. At the initial vertex of every matching
run, its nonzero integer difference satisfies

\[
                         0<|x_i-y_j|\le A.                    \tag{5}
\]

A matching run of length `ℓ` and odd grade `a` satisfies
`2^ℓ(x_{i+ℓ}-y_{j+ℓ})=3^a(x_i-y_j)`. Coprimality forces
`2^ℓ` to divide the initial difference, so `ℓ≤L`. There are at
most `s+1` matching runs and `s` edited columns. The number of
native steps is at most the number of columns, yielding (1).

If an aligned meeting occurs at consumed lengths `(i,j)`, the
native orbit can follow the comparator's remaining `m-j` steps
to `b`. The remaining arm lengths differ by at most the remaining
edit cost, so `i+(m-j)≤N+s`. This proves the certificate claim.

## A stronger record coefficient from the suffix cap

For a fixed escaping positive source `x` whose orbit avoids a fixed
target `b`, all native departures are distinct and every comparator
ending at `b` is disjoint from it. Let `D_b(N)` be the least edit
distance to the entire ordinary inverse tree of `b`. At height
record dates, (1) gives

\[
 N\le (D_b(N)+1)\bigl[\log_2(xb)
      +(\log_2 3)D_b(N)+\log_2(N+1)\bigr]+D_b(N).
\]

Hence

\[
 \liminf_{\substack{N\to\infty\\x_N=Z_N}}
       \frac{D_b(N)}{\sqrt N}\ge
       \frac1{\sqrt{\log_2 3}}.                                \tag{6}
\]

To justify the limit, if the ratio has a bounded subsequence, divide
the displayed inequality by `N`; its logarithmic terms vanish and
the quadratic term gives (6). If it has no bounded subsequence,
the lower bound is automatic. An escaping orbit has unbounded
record dates. Thus even an `O_x(log N)` covering bound contradicts
escape using elementary finite arithmetic alone. A separate argument
is still needed for repeated nonstandard cycles, and the covering
upper bound itself remains unproved.

**Priority and scope.** The whole inverse-tree comparison and the
earlier coefficient `1/sqrt(2+log_2 3)` belong to PR224. The first
version of this note at `563cca1f9488d689cd3f2c654ccc318ca3844847`
recovered that coefficient with elementary harmonic bounds. The
suffix cap and improved coefficient used in this revision are
credited to the parallel PR225 checkpoint linked above, and were
independently reconstructed here. The finite meeting certificate
retains the exact deadline `N+s`. The critical unproved task remains
the construction of ordinary covers.
