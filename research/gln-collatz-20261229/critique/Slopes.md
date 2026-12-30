# Gaps and counts for the slopes of nonstandard cycles

**Explore · PROPOSED.** This note uses the effective period
sum of [Third §1](Third.md) and no density theorem. It also
gives a finite form of the band test in that note.
[PR 237, Lattices §3][lattices] explains why one would care
about **distinct slopes** when interpreting frequencies.
Its transform calculation is not needed below.

For each hypothetical nonstandard positive cycle of
$T(2v)=v$, $T(2v+1)=3v+2$ write $p$ for its shortcut period,
$q$ for its odd count, and $P=p\log 2-q\log3$. Define
$$
   a=\log2,\qquad D=.17819,\qquad
   s=p/q,\qquad r=q/P=1/(a s-\log 3).
$$
Either $s$ or $r$ specifies the slope. Using the finite
arithmetic checks in Third,
$$
                    P>0,\qquad \sum_C P_C\le D.                 \tag{C65}
$$
The sum includes multiplicities, taking each cycle once.
The conclusions concern what an infinite spectrum would
have to look like, without assuming one exists.

## 1. A summable gap test

For two distinct slopes choose one cycle per slope. Then
$$
      |r_i-r_j|
         = \frac{a|q_i p_j-q_j p_i|}{P_i P_j}
         \ge \frac{a}{P_iP_j}.
$$
Any bounded interval of $r$ therefore contains finitely
many distinct slopes. In increasing order,
$$
  \boxed{\displaystyle
   \sum_i\frac1{\sqrt{r_{i+1}-r_i}}
      \le\frac1{\sqrt a}\sum_i\sqrt{P_iP_{i+1}}
      \le \frac{D}{\sqrt a}.}                                   \tag{C66}
$$
The last step uses the arithmetic mean and (C65).
It also applies to any increasing selection with the
corresponding sum budget. If $k\ge2$ slopes lie in
an interval of width $W$, convexity of the inverse square
root gives
$$
                     a(k-1)^3\le D^2 W .                         \tag{C67}
$$
Removing finitely many cycles so that the remaining sum is
arbitrarily small shows
$\#\{r\le R\}=o(R^{1/3})$ for distinct slopes. Likewise in
the case of infinitely many slopes their increasing listing
satisfies $r_i/i^3\to\infty$.

There is also a count in terms of the odd period alone. Suppose
$k$ different slopes occur with $q\le Q$ and choose a
representative as above with $q\le Q$ for each. Order their
corrections by size $P_{(1)}\le\cdots\le P_{(k)}$.
The first $j$ vectors $(q,P)$ in this ordering all lie in
the rectangle of sides $Q,P_{(j)}$. Order those vectors by
angle instead. Consecutive rays and the two corresponding
vectors form triangles from the origin with disjoint interiors
and areas at least $a/2$, by the same integer determinant.
Hence $QP_{(j)}\ge a(j-1)/2$. Summing gives
$$
                     a k(k-1)\le 4 Q D .                          \tag{C68}
$$
Removing finitely many cycles as before improves the count to
$o(\sqrt Q)$. This bound on different slopes does not count
all cycles. For a given reduced slope $p_0/q_0$, the sum of
the integer multipliers $(p,q)=j(p_0,q_0)$ over its cycles
is at most $D/(a p_0-q_0\log3)$ by (C65).

## 2. Which slopes can be visible in a finite fibre?

For a positive integer $y\ge3$ and a gap depth $n\ge1$, use
the trit measure $M_n^y$ of [Threshold](Threshold.md). Call
$y$ visible at that date if
$$
                         M_n^y([y/3,y/2])>0.
$$
This is a strict existence test on **finite words**. A word
of $n$ positive gaps with sum $s$ and intercept $Z_n$ contributes
precisely when the inverse launch
$x=(y-Z_n)2^s/3^n$ is a positive integer. For clarity,
$Z_n=\sum_{i\le n}3^{i-1}2^{-s_i}$, where $s_i$ sums the
first $i$ gaps read backwards from $y$. The ternary
congruence guarantees integrality at every step by first
clearing $2^{s_1}y-1$ modulo three and iterating on the
quotient. Each integral inverse is positive odd. Thus the
launch reaches $y$ in $s$ shortcut steps through $n$
odd departures. Conversely all such words from odd starts
occur with positive mass.

Visibility implies $y$ lies on a nonstandard cycle **already
at each finite date having a witness**. The product through
the visit is $1-Z_n/y\in[1/2,2/3]$, so the path cannot be
simple by (C60). A path passing through 1 cannot reach
$y\ge3$. Therefore a repetition has occurred and $y$ is
periodic. Up to the first arrival at $y$ the correction
is at most $D$ by Third §1 since every ancestor exceeds
the verified floor. Afterward there are some $j$ complete
laps, $j q\le n$. Thus
$$
         \log(3/2)\le D+jP\le D+n/r,
          \qquad r\le n/(\log(3/2)-D).                           \tag{C69}
$$
In particular the number of distinct slopes seen through
all dates $n\le N$ is $o(N^{1/3})$ and obeys (C67) with
$W=N/(\log(3/2)-D)$.

Conversely every nonstandard cycle has a visible address
by date $n\le (\log(3/2)+D)r$. Choose an odd cycle
state $y$, start at $y$ and run
$j=\lceil\log(3/2)/P\rceil$ laps. Then
$\log(3/2)\le jP<\log2$ by $D<\log(4/3)$, so this
word gives visibility at $n=j q$. The correspondence
is thus quantitative in both directions. The count bounds
permit a single slope to be present, and do not address
the possibility of an escaping component.

[lattices]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/poles/LATTICES.md
