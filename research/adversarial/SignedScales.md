# A bound uniform in the height ratio

**Explore · PROPOSED, with the quantitative Subspace Theorem.**
With the notation of [Signed](Signed.md), on **any** sequence
of primitive positive cycles of unbounded odd period k, every
nonzero signed closing relation with $|e_i|\le 2$ uses
$$
                 \gg (\log k)\log\log k
$$
nonzero entries. In particular this is a simultaneous minimum
distance bound for the entire trit collection, independent of
any comparability of the heights of the ordinary states.
The result applies as $k\to\infty$ and is weaker than a
positive relative distance. Here and below logs are binary.

More generally, on any interval of N dates defining a positive
integer track
$$
              2^{g_i}m_{i+1}=3m_i+e_i,\quad
                g_i\ge1,\quad e_i\in\{-2,-1,0,1,2\}
$$
let J count the powers $r=8^j$, $j\ge0$, with
$\log(m_0+2)\le r$ and $8r\le N$. For every integer $h\ge0$
the number of nonzero entries is at least
$$
           (h+1)\max\{0,J-\exp(100(h+1))\}.                     \tag{1}
$$
We give the changes needed in the [nonnegative proof][int],
using the same notation and its exponent count. The signed
claim does not require a dominant initial term.

## The exceptional subspace

Use the windows $[r,8r)$. Since
$m_i+2\le(3/2)^i(m_0+2)$, their initial values are at most
$2^{2r}$. For an arbitrary track of length $l=7r$ starting
with $z\le 2^{2r}$, the halving count n is in $[7r,19r]$
by $2^{g_i}m_{i+1}\le5m_i$. Write $A_i=\sum_{j<i}g_j$,
numbering from zero inside this track.
Form the signed vector with coordinates
$$
             3^l z,\qquad 2^{A_i}3^{l-1-i}e_i\quad(e_i\ne0).
$$
Every nonempty subsum is nonzero. If it contains a marked
date, the last such date has strictly lower ternary valuation
than every other summand since $3\nmid e_i$. Otherwise only
the root remains. This property persists under division by a
common gcd.

Now [Interruptions §1][int], from (4) through (5) and its
count of exponent arrays, applies unchanged upon taking
absolute values for the sizes of the coordinates and digits.
Indeed the cost outside two and three of every $|e_i|$ is
one, the log size sum including z is at most $9r$ and the
root costs at most $2r\le n/2$ bits outside three. The sum
form at two still evaluates to a nonzero integer, of size
at most d times the maximum coordinate size, with d the
dimension. The resulting primitive height H is between
$2^{n/4}$ and $2^{7n}$ for $n\ge32$. Signs do not affect
the total variation bound on local exponents.

In [Evertse–Ferretti, Corollary 1.3][ef] the exceptional
subspace is defined by vanishing subsums, as specified after
that corollary. The observation above excludes it. Hence the
same bound $\exp(100(h+1))$ on the number of dyadic bins for
n allowing at most h nonzero entries holds here. No bin
meets two of the ranges $[7r,19r]$ for different powers of
eight. The windows are disjoint, giving (1).

## Applying the bound at a minimum

Rotate to the least odd state M. Change both signs if needed
as in [Signed §1](Signed.md), so that the associated track
is positive. By the formula with positive weights there,
$m_0\le2M$. The full-lap correction
$L=\sum_i\log(1+1/(3x_i))\ll k/M$ equals $n-k\log 3$.
[Baker–Wüstholz, Theorem 10][bw] gives $L\gg k^{-C}$ for
some absolute C, since $n=O(k)$. Thus $\log(m_0+2)=O(\log k)$.

Take $N=k$ and $h+1=\lfloor\ln(J)/200\rfloor$, where
$\ln$ is natural. Then $J\asymp\log k$ gives the assertion.

The same argument works after **every** start of height
at most $k^B$ on windows extending $k^\alpha$ dates forward
for fixed $B,\alpha>0$, $\alpha\le1$. It does not give a
frequency on a single prescribed scale or a bound on where
the exceptional bins occur. [check_signed.py](check_signed.py)
checks finite identities used here. There is no inference
from finite data to the quantitative theorem.

[ef]: https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf
[bw]: https://me.aau.at/~cheuberg/publications/pdf/nt98.pdf
[int]: https://github.com/GettysburgResearch/collatz/blob/15cbfd855ce51b9c3cc49389c1e7e8211b6d46fd/research/nine-escape-20261217/bridge/INTERRUPTIONS.md
