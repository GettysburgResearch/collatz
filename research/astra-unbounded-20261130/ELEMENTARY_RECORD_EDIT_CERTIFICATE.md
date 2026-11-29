# An elementary finite certificate at height records

**Written proof.** Use the positive shortcut map
`T(n)=n/2` on even integers and `T(n)=(3n+1)/2` on odd integers.
This note removes the outside interval-compression input from the
record-height edit separation in [PR224, frozen at
897d387afab16df2479220f5c77ec4cd2d6c1cd8](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_b/ORDINARY_EDIT_DISTANCE_TO_INVERSE_TREES.md).
It supplies an exact integer sufficient test for a displayed finite
alignment. It does not construct the alignments required for convergence.

## Finite statement

Let `x_i=T^i(x)` for `0≤i≤N`, with `N≥1`, and assume the `N`
departures `x_0,...,x_{N-1}` are distinct. Suppose `x_N` is a height
record for this segment. Align its `N` parity bits to the parity word
of any positive integer path `y_0,...,y_m=b`, allowing insertions,
deletions and substitutions, each with unit cost. Let `s` be the
cost of this particular alignment. Set

\[
 A=x b^2\,12^s(N+1)^2,\qquad L=\lfloor\log_2 A\rfloor.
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

## Backwards caps at every aligned vertex

Start with `b≤b x_N`. Transport a cap `y'≤K u'`, `K≥1`, backwards.
On a matched even column it is preserved. On a matched odd column,
where `2u'=3u+1` and `2y'=3y+1`, positivity gives

\[
 y\le Ku+(K-1)/3\le Ku(1+1/(3u)).                              \tag{3}
\]

On any edited column the comparator's predecessor is at most twice
its successor, including a hold, while the native successor is at
most twice its predecessor. Thus the cap increases by at most four.
Each matched native odd departure is charged at most once. By (2),
at every aligned vertex `(i,j)`,

\[
                    y_j\le b4^s(N+1)x_i.                       \tag{4}
\]

No probability statement or distribution of either arm is involved.

## A positive endpoint comparison

Write a positive step as the nominal multiplier `1/2` or `3/2`,
times the correction `1+1/(3u)` on odd departures. A hold has
multiplier one. The ratio of the two nominal multipliers is one on
a match and at most three, in either direction, on an edit. The
native correction product is at most `N+1` by (2); the comparator
correction product is at least one. Therefore

\[
                x_Ny_0\le x b3^s(N+1).
\]

Since `y_0≥1` and `x_N` is the record,

\[
             Z_N:=\max_{i\le N}x_i=x_N\le x b3^s(N+1).        \tag{5}
\]

Combine (4) and (5). At the initial vertex of every matching run,
the nonzero integer difference satisfies

\[
        0<|x_i-y_j|\le b4^s(N+1)Z_N\le A.                    \tag{6}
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

## The same record coefficient without the outside input

For a fixed escaping positive source `x` whose orbit avoids a fixed
target `b`, all native departures are distinct and every comparator
ending at `b` is disjoint from it. Let `D_b(N)` be the least edit
distance to the entire ordinary inverse tree of `b`. At height
record dates, (1) gives

\[
 N\le (D_b(N)+1)\bigl[\log_2(xb^2)
      +(2+\log_2 3)D_b(N)+2\log_2(N+1)\bigr]+D_b(N).
\]

Hence

\[
 \liminf_{\substack{N\to\infty\\x_N=Z_N}}
       \frac{D_b(N)}{\sqrt N}\ge
       \frac1{\sqrt{2+\log_2 3}}.                              \tag{7}
\]

To justify the limit, if the ratio has a bounded subsequence, divide
the displayed inequality by `N`; its logarithmic terms vanish and
the quadratic term gives (7). If it has no bounded subsequence,
the lower bound is automatic. An escaping orbit has unbounded
record dates. Thus even an `O_x(log N)` covering bound contradicts
escape using elementary finite arithmetic alone. A separate argument
is still needed for repeated nonstandard cycles, and the covering
upper bound itself remains unproved.

**Priority and scope.** The square-root lower coefficient and the
whole inverse-tree comparison belong to PR224. This is a simplified
dependency route and an explicit finite integer version, not a new
coefficient claim. The critical unproved task is the construction of
ordinary covers, not improvement of the logarithmic remainder here.
