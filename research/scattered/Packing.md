# How much of an ordinary orbit can short periods cover?

**Explore · PROPOSED.** Write $T(2x)=x,\ T(2x+1)=3x+2$.
Use binary logs, $\gamma=\log 3$, and $J_i$ the number of ones
in the first $i$ shortcut parities. Define the slope excess
$$
       F(i)=\gamma J_i-i,\qquad
       R(u,v)=F(v)-\min_{u\le j\le v}F(j).
$$
Here $R$ is the greatest excess on a suffix of the interval,
including the empty suffix. It is at most $(\gamma-1)(v-u)$.

## 1. Bound for arbitrary gaps

Suppose $n\to\infty$, $\log x=O(n)$, and $x,Tx,\ldots,T^n x$
are distinct positive integers. Take any bounded number of
pairwise disjoint intervals of parity dates $[s_i,e_i)$ in
$[0,n)$ in chronological order. Suppose the parity word on
each interval has a period $p_i=o(n)$, possibly different on
each. A period satisfies $1\le p_i\le e_i-s_i$ and compares
every internal pair of symbols at distance $p_i$. With $e_0=0$,
$$
      \boxed{\displaystyle
      \sum_i(e_i-s_i)\ \le\
             \log x+\sum_i R(e_{i-1},s_i)+o(n).}                  \tag{1}
$$
Only growth on suffixes of the **omitted gaps** pays for
the selected intervals. Growth inside one selected interval
cannot be spent again on a later one. The final unselected tail
does not enter the right side.

In particular on a fixed positive escape, for any fixed number
of such intervals the upper limiting proportion covered is at most
$$
                       1-1/\log_2 3=0.36907024\ldots .           \tag{2}
$$
The same holds uniformly on simple segments with $\log x=o(n)$,
including one lap of any growing sequence of primitive positive
cycles started at the minimum, by [Orbits §3](../cycle-count-dec29/Orbits.md).
For a lap, use the first $n=P-1$ departures, dropping at most
one letter from the intervals and shortening the period to the
truncated length if needed. A piece crossing the origin can be
split, at a cost of just one extra interval. Indeed if $L$ is
the total selected length, (1) gives
$L\le\log x+(\gamma-1)(n-L)+o(n)$.

There is another consequence without any upper bound on the
growth outside the selected pieces. On each simple segment with
$\log x=o(n)$ the total of the $R$ terms is at most
$(\gamma-1)$ times the number of ones in the gaps.
Consequently (1) forces at least
$L/(\gamma-1)-o(n)$ ones in those gaps.

If all states are $\le2^{o(n)}$, the covered fraction tends
to zero, since every $R\le\max_{j\le n}\log T^j x$.
In contrast, on a segment of heights between $M$ and $M^{1+o(1)}$
with $n\asymp\log M$, (1) gives $L\le\log M+o(\log M)$
even for widely separated pieces, since the additive contributions
are positive and every $R$ is $o(\log M)$.

The [quantitative pieces theorem](../cycle-count-dec29/Pieces.md)
controls the number of pieces needed for an entire covering and
permits many more pieces. Here the gaps can be arbitrary.
The result does not exclude a nonperiodic escape or a nontrivial
cycle. See [Sampling](Sampling.md) for an information consequence
unrelated to assuming given periods.

## 2. More general rational comparisons

For an interval $[s,e)$ let $A_{s,e}$ be the rational affine
map obtained by applying the prescribed branches from that
interval, without testing their parities on other arguments.
It has slope $2^{F(e)-F(s)}$. It suffices for (1) that on
each selected interval there be rational numbers $a_i,b_i$
of log height $o(n)$ such that
$$
                  A_{s_i,e_i}(a_i)=b_i,\qquad T^{s_i}x\ne a_i.   \tag{3}
$$
The height of a reduced rational is the maximum of the absolute
numerator and positive denominator. This extension does not
require simplicity apart from the indicated noncoincidence.

For the stated periodic pieces, use the unique fixed point
of the first period's affine map. Its slope cannot equal one.
The integer coefficients of the numerator with denominator
$2^{p_i}$ are at most $4^{p_i}$ by induction. Hence the fixed
point, and also its image by the partial last copy, have log
height $O(p_i)$. These furnish $a_i,b_i$. Coincidence with
the actual start of the piece would give a physical return after
$p_i$ steps, forbidden by simplicity. This comparison with the
rational periodic point also occurs in [Pieces](../cycle-count-dec29/Pieces.md).

## 3. The estimates at three places

For every selected piece use the nonzero number
$$
 Z_i=2^{s_i}3^{-J_{s_i}}(T^{s_i}x-a_i)
          =2^{e_i}3^{-J_{e_i}}(T^{e_i}x-b_i).
$$
The equality is from (3). The end gives
$\log |Z_i|_2\le-e_i+o(n)$ and the start gives
$\log |Z_i|_3\le\gamma J_{s_i}+o(n)$.
At infinity subtract consecutive coordinates. With $Z_0=x$,
$$
     \log |Z_i-Z_{i-1}|
           \le -\min_{e_{i-1}\le j\le s_i}F(j)+o(n),             \tag{4}
$$
where a zero difference can be treated as log $-\infty$.
Indeed $2^j3^{-J_j}T^j x$ increases at each odd step by
$2^{-F(j)}/3$ and stays unchanged at an even step.
The two rational endpoint corrections cost only $o(n)$
in the logarithm. For the first coordinate itself this gives
$\log |Z_1|\le\log x-\min_{[0,s_1]}F+o(n)$,
since the minimum includes zero and $x\ge1$.

## 4. Accounting for all selected intervals

Suppose (1) fails with linear slack and fix the number of
intervals on that subsequence. Choose a fixed rational linear
subspace of smallest dimension containing infinitely many of
the vectors $(Z_i)$. Restrict to these vectors. Use the
coordinate forms on this space, all nonzero, and the following
bases as in [Channel §5](../cycle-pressure/Channel.md).

* At three take the greedy basis $B$ in chronological order.
* At two take the greedy basis $B'$ in reverse chronological order.
* At infinity take $B$, replacing each selected coordinate after
  the first by its difference from the immediately preceding
  coordinate in the **original list**. This is triangular since
  every earlier coordinate belongs to the earlier span.

Any accidental zero evaluations of the chosen forms can be
discarded, by minimality. Then
$$
                \sum_{i\in B'} e_i-\sum_{i\in B} s_i
                                   \ \ge\ \sum_i(e_i-s_i).      \tag{5}
$$
At a generic cut $z\in[0,n]$, the forms with $s_i<z$ and those
with $e_i>z$ span the dual together. Their ranks sum to at least
the dimension, and exceed it by at least one on a selected
interval, because that nonzero coordinate belongs to both spans.
Integrating gives (5), since the two ranks count the corresponding
basis elements.

By (4) and (5) the log of the product of these basis evaluations
at their respective places is at most
$$
  \log x+\sum_{i\in B}R(e_{i-1},s_i)-\sum_i(e_i-s_i)+o(n).
$$
Nonnegativity of $R$ gives an upper bound $-\epsilon n$ for
some fixed $\epsilon>0$. Clear the powers of two and three
in all denominators by a common factor supported at these
primes, leaving the product unchanged. The remaining denominators
cost $2^{o(n)}$ by the fixed number of comparisons.
In fixed independent coordinate parameters, the resulting
integer vectors have size $2^{O(n)}$ and the three bases are
fixed rational bases. Thus the [finite-place Subspace Theorem][st]
forces a proper rational subspace recurring infinitely often,
contrary to minimality. In dimension one use the product formula
directly. This proves (1). The onset in this argument is
ineffective.

[st]: https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf
