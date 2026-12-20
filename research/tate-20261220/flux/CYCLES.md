# A subexponential bound on the length of a cycle with m minima

**PROPOSED written theorem.** The inputs are the exceptional-scale
count [Scales (2)](SCALES.md), which uses the quantitative Subspace
Theorem, and the classical lower bound on a nonzero linear form
in $\ln 2,\ln 3$ specified below. This is an asymptotic restriction
on a hypothetical cycle. It gives no new numerical exclusion of
small values of $m$.

## 1. Statement

Let $P$ be the **least** period of a positive shortcut cycle,
and $m$ the number of local minima in one lap. Then
$$
       \boxed{\qquad \log P\log\log P\ll m,\qquad
                   P\le \exp\left(C\frac m{\log(2+m)}\right).\qquad} \tag{1}
$$
Logs in asymptotic estimates can use any fixed base greater than
one. The first estimate concerns large $P$ and the second holds
for all such cycles with an absolute constant. The exponential
in (1) is subexponential as a function of $m$. The mechanism
is different from bounding each monotone run separately. It
counts scales at which there can be few changes in parity.

More generally let $b_i$ be the parity at the $i$th vertex,
subscripts cyclic. For every fixed $0<\delta<1$ and all
sufficiently large $P$,
$$
 \min_{1\le a\le P^{1-\delta}}
       \#\{i\bmod P:b_i\ne b_{i+a}\}
                      \gg \delta\log P\log\log P.                 \tag{2}
$$

## 2. The size needed at the initial vertex

Start at the least cycle member $x$. If there are $q$ odd
departures, multiplying around the lap gives
$$
    0<P\ln 2-q\ln 3
       =\sum_{i:\ b_i=1}\ln(1+1/(3T^i x))
       \le q/(3x).
$$
Both types of step must occur. We use only a lower bound
$P\ln2-q\ln3\gg q^{-C_0}$ for large $q$ in this setting.
For example see [Simons, §2, step 4(a), (9)][Simons], which
quotes Rhin with $K=q$ and $K+L=P$. Thus $x\ll P^{C_0+1}$.
Even a bound $\log x=P^{o(1)}$ suffices below.

## 3. Counting changes

Apply Scales (2) to dyadic lengths $h$ with
$P^{1-\delta/2}\le h\le P/4$, and use disjoint windows $[h,2h)$
of the parity word of this lap. The state at date $h$ satisfies
$$
                    T^h x+1\le(3/2)^h(x+1),
$$
so the launch there is at most $2^{3h/4}$ for large $P$.
All states in the window including its terminal state are distinct
by minimality of the period. As in Scales §4 take
$k=\lfloor c_0\log\log P\rfloor$ with a sufficiently small positive
constant. There remain $\gg\delta\log P$ nonexceptional windows,
since only $O(\sqrt{\log P})$ lengths need be discarded. For
each allowed $a$, cutting before the later letter of each
disagreement inside a remaining window gives pieces of period
at most $a\le h/(100k)^{8(k+2)}$. Hence there are at least $k$
such disagreements per remaining window. This proves (2).

Take $a=1$ and $\delta=1/2$. An odd step increases and an even
step decreases. The cyclic number of changes is exactly $2m$,
which gives the first bound in (1). For the inversion let
$u=\log P$. If $u\le\sqrt m$ the desired conclusion holds
immediately for large $m$. Otherwise $\log u\ge(\log m)/2$,
and use $u\log u\ll m$. Enlarge the constant to cover small cases.

## 4. Scope of the comparison

[Simons, §2, (6), (9)–(10)][Simons] compares a lower bound
from logarithms with an upper bound involving the factor
$(\log_2 3)^{m-1}$. The bound here removes an exponential
dependence on $m$ asymptotically. The constants from the scale
argument are very large. We make no claim of an exhaustive
comparison with the literature, of a better bound for any
specified small $m$, or of a contradiction for unbounded $m$.

[Simons]: https://www.impan.pl/shop/publication/transaction/download/product/82891?download.pdf=
