# Comparing real and ternary tests at finite times

**Explore · PROPOSED, source-qualified.** Use [Moment](../eliminate/Moment.md)
and freeze PR 264 at [bd700a4][pin]. We use its [real law and interval
estimate][real] §§1–3 and, only for the lower exponent $1.02$, its
[integer certificate proposal][lower]. This compares the sizes of
two tests even before taking a limit.

[pin]: https://github.com/GettysburgResearch/collatz/commit/bd700a4590ac5459c702c9c3e4fbab1235836bed
[real]: https://github.com/GettysburgResearch/collatz/blob/bd700a4590ac5459c702c9c3e4fbab1235836bed/research/tilted-compression/Shadow.md
[lower]: https://github.com/GettysburgResearch/collatz/blob/bd700a4590ac5459c702c9c3e4fbab1235836bed/research/tilted-compression/Local.md
[overlap]: https://github.com/GettysburgResearch/collatz/blob/bd700a4590ac5459c702c9c3e4fbab1235836bed/research/excursions/Overlaps.md

## A pointwise upper bound

Take fair independent bits $B_i$, $A_j=3^{B_1+\dots+B_j}/2^j$,
$A_0=1$, $R=\sum_{j\ge0}B_{j+1}A_j/2$ and $X=1+\lfloor R\rfloor$.
Then
$$
                 n^{-2.02}\ll\Pr(X=n)\ll n^{-1.1}.             \tag{1}
$$
The left side is [PR 264, Local §2][lower]. Its [elementary
alternative][real] §4 gives $n^{-1-\sigma}$ for
$\sigma=3/\log_2(8/3)$. We supply the right side.

Let $k=\lceil C\log n\rceil$ for $n$ large. The tail from term $k$
onward has the law of $A_k R'$ with an independent copy $R'$.
Its square-root moment is
$\mathbb E\sqrt R\,((1+\sqrt3)/(2\sqrt2))^k$, which is
$O(n^{-3})$ for a large enough absolute $C$. Outside a set of
probability $O(n^{-3})$ the tail is below one. Then $X=n$
forces some $A_j\ge n/k$ before $k$, since otherwise the initial
sum is at most $n/2$.

The probability of ever reaching this level is at most $k/n$
by the nonnegative martingale inequality for $A_j$. Stop at its
first crossing. Conditional on the stopped prefix, the continuation
contributes a fresh $R'$ multiplied by the stopped scale. Thus
the probability of $X=n$ given that prefix is
$O((k/n)^\beta)$ by [the pair argument][real] §3 with
$\beta=\log_2(4/3)/4>0.1$. Here we have dropped the small-tail
restriction after using it to force a crossing. Multiplication
gives the upper bound in (1), absorbing the logarithms.

## One comparison for every test

Write $V$ for the odd part of $X$. For **any** function $f$ on
positive odd integers with $0\le f\le1$ put
$z=\sum_{u\ {\rm odd}}u^{-2}f(u)$. Then
$$
                       z^{1.02}\ll\mathbb E f(V)\ll z^{0.1}.    \tag{2}
$$
Indeed the same bounds (1) apply to $V$ on odds by summing over
powers of two. For $z>0$ truncate at $K=\lceil 4/z\rceil$.
The omitted part of $z$ is at most $1/K$, so the lower bound
follows by charging $K^{-0.02}$ on the retained part. For the
upper bound pay $K^{0.9}z$ on the retained part and $O(K^{-0.1})$
in the tail. With the elementary lower bound the left exponent
becomes $\sigma$. At $z=0$ both sides vanish.

For the ordinary odd-return map $S$ take
$$
             f_d(u)=\prod_{i=0}^{d-1}
                    (1+1/(3S^i u))^{-2}.
$$
Now $z=Z_d$ in [Moment §2](../eliminate/Moment.md), within
$O(3^{-d})$ of $M_d=3^d\mathbb E Y_d^{-2}$ there. Hence
$\mathbb E f_d(V)$ decays exponentially precisely when $M_d$
does, and tends to zero precisely when $M_d$ does. The latter
equivalence tests escape alone. The exponent comparisons do
not preserve sharp rates.

Alternatively take $f$ to indicate escape. By [Calibration §3](../eliminate/Calibration.md),
$W(u)\asymp u$ uniformly on escaping launches. Indeed the octave
counts there have absolute constants and give a uniform bound
on the sum of reciprocals. Thus $z\asymp\lim M_d$ by the
product identity and dominated convergence. Since removing
initial halvings preserves escape, (2) bounds the limiting
escape frequency of [PR 264, Overlaps §1][overlap] between
constant multiples of $(\lim M_d)^{1.02}$ and $(\lim M_d)^{0.1}$.
No vanishing estimate for either observable is proved.
