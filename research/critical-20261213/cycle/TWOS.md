# Sparse high valuations and six reversed segments

**Proposed written theorem.** Take any positive trajectory of odd
integers with $2^{a_i}x_{i+1}=3x_i+1$, $a_i\ge1$. Put
$$
 \gamma=\log_2 3,\quad \tau=2^{-11},\quad
 l=\lceil(\log_3 H)/4\rceil,\quad n=6l,\quad y=x_n .
$$
For all sufficiently large $H$ the number of distinct starts satisfying
$$
 y\le H,\qquad \min(x_{n-l},x_0)\ge 2^{-l/100}y,
 \qquad \sum_{0\le i<n}(a_i-2)_+\le\tau n                         \tag{1}
$$
is at most $H^{.498}$. If all $a_i\le2$, the bound is $H^{.489}$.
There is no upper bound on intermediate heights. We use the
classical rational Subspace Theorem and
[an integer certificate](check_triples.py). The method combines
the two-group collision argument of
[BALANCE](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/tensor/BALANCE.md)
and the third moment idea of [SIX](SIX.md).

## 1. Consequences for cycles and infinite paths

Consider the union of **all** cycles with $a_i\le2$ at every date.
Let $N(H)$ count its odd states at most $H$. The map permutes the
union. For dates $y\le H$ where (1) fails there is an earlier
date at distance $l$ or $n$ with value below $2^{-l/100}H$. Thus
$$
         N(H)\le H^{.489}+2N(2^{-l/100}H),
         \qquad N(H)\ll H^{.489}.                               \tag{2}
$$
The second assertion follows by induction since $2^{-l/100}=o(1)$.
Consequently the sum of $x^{-u}$ on this union converges for every
$u>.489$. For an individual such cycle with minimum $s$, period $p$
and harmonic mean $X$, dyadic summation gives
$$
       p/X\ll s^{-.511},\qquad X\gg p s^{.511}.
$$
With [CLOCK](CLOCK.md), $p\ge X^{1/2-o(1)}$. As $s\to\infty$,
this forces $p\ge s^{.511-o(1)}$. Moreover all but $o(p)$
odd states exceed $p^{2.04}$ since $2.04\cdot .489<1$. Possible
cycles with sufficiently few low visits remain open.

The same proof of (2) on a simple infinite path adds only $n$
possible initial dates. More generally suppose every sufficiently
late $n$-window has excess at most $\tau n$, uniformly for all
sufficiently large $n$, with the first allowed starting date fixed.
Then use exponent $.498$ instead. In particular the path cannot
satisfy $x_j=O(j^2)$, since too many states would lie below $H$.
For a cycle of period $p$ with harmonic mean $X$, taking
$H=X^{1.003}$ and using CLOCK, all but $o(p)$ dates must either
exceed $H$ or fail a condition in (1). The estimate does not
assert a lower bound on the proportion below $H$.

## 2. Reversal and integer lists

Read the exponents backwards as $b_j=a_{n-j}$ for $1\le j\le n$.
Put $B_t=\sum_{j\le t}b_j$, $h_t=B_t-\gamma t$ and $B_0=0$.
The positive corrections imply $x_{n-t}\le y2^{h_t}$, so
$h_l,h_n\ge-l/100$. Also
$$
           y\equiv \sum_{j=1}^n3^{j-1}2^{-B_j}\pmod {3^n}.         \tag{3}
$$
In particular the word determines $y$ and then $x_0$.

Fix the excess vector $e_j=(b_j-2)_+$, of total $D\le\tau n$.
The number of possibilities is at most $2^{13\tau n}$ by
$\binom{n+\lfloor\tau n\rfloor}{\lfloor\tau n\rfloor}$.
On each piece $i=0,\ldots,5$ from time $il$ to $(i+1)l$
split at a minimum of $h$ including endpoints. Fix the split
positions and sums of $b_j$ on the twelve subpieces, costing
only polynomially many choices. Define
$$
 R_i=h_{(i+1)l}-\min_{il\le t\le (i+1)l}h_t,\qquad
 C_i=\sum_{j=1}^l 3^{j-1}2^{B_{(i+1)l}-B_{il+j}} .
$$
Then $0<C_i\le l3^l2^{R_i}$. The contribution in (3) is
$3^{il}2^{-B_{(i+1)l}}C_i$. Let $U_i$ be its least nonnegative
residue modulo $3^n$, divided by $3^{4l}$ and rounded down.
The sum of the six rounded values has boundedly many possibilities
modulo $3^{2l}$ by $y\le H\le3^{4l}$.

Separate even and odd piece indices. In a collision of two sums
of three $U_i$ in one group, fix the difference of the two
integer numerators on one piece. Let $j,k$ be the remaining indices
and $R'_i=R_i+\mathbf1_{i=0}l/100$. There are at most
$$
                    2^{R'_j+R'_k+o(l)}                           \tag{4}
$$
possible pairs of remaining differences.

Indeed bin the two differences in intervals of lengths
$3^l2^{-\mathbf1_{i=0}l/100}$, using at most
$O(l^2 2^{R'_j+R'_k})$ boxes. If one box has at least $2^{\eta l}$
distinct pairs infinitely often, subdivide each edge by
$\lfloor2^{\eta l/3}\rfloor$ and subtract two in the same
subbox. This yields differences of differences $d_i$,
not both zero, of magnitude $O(3^l 2^{-\mathbf1_{i=0}l/100-\eta l/3})$.
Undoing the floors gives
$$
            z+\sum_{i=j,k}T_i\equiv0\pmod {3^n},\qquad
     T_i=3^{il}2^{-B_{(i+1)l}}d_i,\qquad |z|\ll3^{4l}.
$$
Drop zero terms. The $T_i$ have distinct 3-orders below $n$,
so $z\ne0$. Use the rational Subspace Theorem on $z$ and the
$T_i$, clearing powers of two. Use coordinate forms at infinity
and two, and at three replace the $z$ form by the sum of all
coordinates. Their product is unchanged by the clearing and
is at most $|z|3^{-n}\prod |d_i|\ll2^{-\eta l/3}$.
Heights are at most $2^{O(l)}$ since $B_n\le(2+\tau)n$.
A fixed linear relation must hold along a subsequence. This
is impossible by 2-orders. Each $T_i$ has 2-order between
$-B_{(i+1)l}$ and
$-B_{(i+1)l}+\gamma l-\mathbf1_{i=0}l/100-\Omega(l)$.
These intervals are separated linearly from one another and
from nonnegative orders since the group indices differ by at
least two, all $b_j\ge1$, and $B_l\ge\gamma l-l/100$.
This proves (4).

## 3. A 12-trit test

For a single piece let $P_i(t)$ count ordered pairs with
$C_i-C_i'=t$ within the fixed data. We prove
$$
 \log_2\sum_t P_i(t)^3
 \le 3.092l-6b(h_{(i+1)l}-h_{il})-2R_i+42D_i+O(1),               \tag{5}
$$
where $b=\log_2(13/12)<.116$ and $D_i$ sums the excess on the piece.

Reduce the three differences modulo $3^l$, which only enlarges
the count. The fixed total power of two can be removed from all
six words, leaving the local residues of the form (3). For a
length-$m$ word with symbols one and two use the independent
probabilities $u/(u+v),v/(u+v)$, respectively. Use $(u,v)=(12,13)$
before the split, $(21,29)$ after. On a marked date with $e_j>0$
replace symbol two by $2+e_j$, still allowing the first symbol in
the comparison distribution. Each actual symbol therefore has
the probability of the clipped symbol $b_j-e_j$.

Write $M(u,v)$ for the sum of cubes of the probabilities of all
pair differences modulo $3^{12}$ for twelve **unmarked** dates.
For three independent pairs, the probability that their differences
agree up to fixed relative translations is at most $M(u,v)$,
even when the six residues have been independently multiplied by
arbitrary units. Indeed Hölder reduces to the third moment for
one pair. For a probability law $\mu$ and units $a,c$, the
third moment of $aY-cY'$ equals
$$
 3^{-24}\sum_{r+s+t=0}\prod_{w=r,s,t}
           \widehat\mu(aw)\overline{\widehat\mu(cw)}
$$
by Fourier inversion, with all frequencies in $\mathbb Z/3^{12}$.
Cauchy and the two unit permutations bound this by $M(u,v)$.

Expose consecutive 12-blocks separately before and after the
split. Given all symbols exposed so far, agreement on the next
12 trits prescribes relative translations with unit multipliers
for the new blocks by (3). Ignore incomplete blocks and all
blocks touched by marks, using probability one there. Since
$M(u,v)\ge3^{-24}$ the cost over retaining the rate on every
block is at most $3^{24D_i+O(1)}$.

The check `python3 check_triples.py` builds the integer difference
histogram by enumerating $2^{12}$ words using weights $u,v$.
If $T$ is its sum of cubes, $M=T/(u+v)^{72}$. For either law
the script verifies
$$
 T^{250}<2^{773\cdot12}u^{624\cdot12}v^{876\cdot12},
 \quad
 \frac1{12}\log_2 T-
 6\big((2-\gamma)\log_2u+(\gamma-1)\log_2v\big)<3.092,
$$
where the second follows by $\gamma>1.584$ and $v>u$.
Dividing by the actual six word probabilities thus gives a cost
per subpiece of length $m$ and exponent sum $A$ of at most
$$
          3.092m-6\log_2(v/u)(A-\gamma m-D_{\rm sub})
$$
in addition to the lost blocks. The second subpiece has
$A-\gamma m=R_i\ge0$. The log odds increase by more than
$1/3$ at the split, and $6\log_2(29/21)+24\gamma<42$.
This proves (5).

## 4. Combining

Within one group the collision count is at most
$\sum_{\mathbf d}\prod_i P_i(d_i)$ over triples of occurring
differences. By Hölder and (4) this is at most
$$
      2^{(2/3)\sum_i R'_i+o(l)}
                 \prod_i \left(\sum_t P_i(t)^3\right)^{1/3}.
$$
Cauchy bounds the number of solutions for a prescribed total
by the geometric mean of the two group counts. Insert (5).
The $R_i$ cancel. Including all excess vectors and fixed data
the log count is at most
$$
     3.092l-b h_n+l/300+(7+13)\tau n+o(l).
$$
Here $h_n\ge-l/100$. Dividing by $\log_2 H=4\gamma l+O(1)$
gives exponent below $.498$ with $\tau=2^{-11}$ and below
$.489$ with $\tau=0$.
