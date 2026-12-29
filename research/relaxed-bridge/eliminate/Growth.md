# A uniform loss from maximum possible ordinary growth

**Explore · PROPOSED, source-qualified.** The arithmetic input is
[Patterns §1](Patterns.md), through the Subspace Theorem. The
result is ineffective. It controls extreme growth, leaving
ordinary convergence and even subexponential growth open.
[SmallRepresentatives](SmallRepresentatives.md) uses it at a
range of inverse moment orders.

Use the ordinary shortcut $T$, the positive odd return map $S$
from [Moment](Moment.md), and $E_n(x)$ for the number of even
departures among the first $n$ shortcuts. For all $A>0$,
uniformly for positive integer $x$ and $n\ge0$,
$$
 \begin{aligned}
    2^{-E_n(x)} &\ll_A
                 \left(1+\frac{n}{1+\log x}\right)^{-A}, \\
    \frac{T^n x+1}{(3/2)^n(x+1)} &\ll_A
                 \left(1+\frac{n}{1+\log x}\right)^{-A}.       \tag{1}
 \end{aligned}
$$
The second bound also holds with $S$ in place of $T$ for odd
$x$. In particular for each fixed $x$,
$E_n(x)/\log n\to\infty$.

## 1. Even shortcuts at every scale

Fix any $K\ge1$. We claim that for all $y\ge1$, the first
$$
                       \lceil2\log_2(y+1)\rceil+C_K
$$
shortcuts have at least $K$ even departures. Indeed for large
$y$ consider just the first $\lceil 2\log_2 y\rceil$.
If there are fewer than $K$ even departures, the binary word
has at most $2K+1$ constant runs. Apply Patterns §1 with
$\epsilon=1$, $\beta=1/2$ and $k=2K+1$, encoding each run by
one bit repeated. Some state is below $y^{1/2}$, yet all of
them are at least $2^{-K}y$ since an odd shortcut increases a
positive integer. This fails for large $y$. The remaining
finite set can be absorbed into $C_K$ since a run of odd
departures from any positive odd $z$ has finite length
$v_2(z+1)$.

Take $m=\lceil2\log_2(x+1)\rceil+C_K$. Since
$T^j x+1\le(3/2)^j(x+1)$, from date $j$ the next $m+2j$
shortcuts contain at least $K$ evens. Iterating from date zero
leads to successive dates $m(3^l-1)/2$, whence
$$
               E_n(x)\ge K\lfloor\log_3(1+2n/m)\rfloor .       \tag{2}
$$
This proves the first bound in (1) by choosing $K$ sufficiently
large relative to $A$.

## 2. Both ordinary clocks

For $T$ an odd shortcut multiplies the shifted value $x+1$ by
$3/2$ and an even shortcut multiplies it by at most one. Use
(2). For $S$ put $h=v_2(3x+1)$ at the current odd start. Then
$$
            \frac{Sx+1}{(3/2)(x+1)}
            =2^{1-h}\frac{3x+1+2^h}{3x+3}
            \le 2^{-(h-1)/2}.
$$
Indeed at $h=1$ there is equality, at $h=2$ the ratio is at
most $2/3$, and at $h\ge3$ use $2^h\le3x+1$. The sum of
$h-1$ over the first $n$ odd returns counts all even shortcuts
through these returns, at least $E_n(x)$. This proves the
remaining assertions.

## 3. A restriction on an escaping orbit

Fix any finite dictionary of binary words containing both
single bits. Measure a binary word by the minimum number of
pieces in a partition into substrings of infinite repetitions
of dictionary words. On a hypothetical escaping positive orbit,
the measure of the first $n$ departures divided by $\log n$
must tend to infinity. In particular the number of changes
between odd and even runs would have this property as well.

Indeed, from any sufficiently late date $j$ the next $j$
departures require more than $K$ such pieces for any fixed $K$.
Otherwise split each piece into at most two bounded fragments
and a dictionary power. The total cost of these at most $3K$
pieces in [Patterns §2](Patterns.md) is bounded. Also
$\log T^j x\le j\log(3/2)+O_x(1)$, so its condition (3) would
hold for a fixed $\eta>0$ and length $j$, forcing a visit to a
fixed bounded set. This is impossible on every sufficiently late
tail of an escape. Cutting a minimal partition at dates $2^l$
increases the number of pieces by at most one per cut. Summing
the lower bounds over completed intervals and taking $K$
arbitrarily large proves the claim.

For a quantified loss of order $\exp(-c\log R\log\log R)$
in (1), $R=2+n/(1+\log x)$, and a corresponding lower bound
on the number of changes even without escape, see
[Scales](../grid/Scales.md).
