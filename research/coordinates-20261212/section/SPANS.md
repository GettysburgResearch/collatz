# A quantitative obstruction to sparse signed sums on every ordinary path

**PROPOSED written theorem.** This argument gives an explicit
order $\log N\log\log N$ lower bound for the number of interruptions
of maximal growth. In fact, outside a common set of at most
exponentially many dyadic scales in K, even K pieces with
**arbitrary changing periods** of total length up to $n/(100K)$
do not suffice on a simple path. The arithmetic argument handles
signed cancellations and unbounded valuations.

The external theorem is [Evertse and Ferretti, *A further improvement
of the quantitative Subspace Theorem*, Annals 177 (2013), Theorem 2.3
and Lemma 15.3](https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf).
Write EF for this source. In particular we use the interval theorem
and the special shape of **its** exceptional subspace.

For context, see the earlier
[ineffective superlogarithmic separator bound](https://github.com/GettysburgResearch/collatz/blob/8a79401bbf4259e4e190e2b001d500ace183fc7a/research/pointwise-run-defects/UNBOUNDED_SEPARATORS.md),
[fixed dictionaries](https://github.com/GettysburgResearch/collatz/blob/1d6eb06efc9b91823bcf7ba1e8b9dce11e0ce1bd/research/sparse-periodic-deviations/FINITE_DICTIONARIES.md),
and [PR 229, dyadic scale counting with copied carries](https://github.com/GettysburgResearch/collatz/blob/432081cc25f188a20a8b07dc4d390330845e1802/research/pursuit-20261211/pointwise/Pointwise63Greedy.md).
The distinction in this argument is that we pay for each coefficient
separately. This allows dimension at most K. Two points are important
for the single exponential estimate. A zero subsum pays for a whole
interval of exponents, and the two ordered exponent lists can both
be rounded using only exponentially many arrays.

## 1. The arithmetic statement

All logarithms are base two unless indicated. A dyadic scale j
consists of the integers $2^j\le n<2^{j+1}$, $j\ge0$.
Let $K\ge1$ be an integer. A sample at n consists of positive
integers $k\le K$, $p\le3n$, exponents
$$
       0=a_1\le\cdots\le a_k\le p,\qquad
       0\le b_1\le\cdots\le b_k\le3n
$$
and nonzero signed integers $z_i$. Put
$$
       X_i=z_i 2^{a_i}3^{-b_i},\qquad H_i=\log |z_i|.
$$
Require
$$
 \begin{gathered}
   \sum_{i=1}^l X_i\ne0\quad(1\le l\le k),\qquad
   v_2\left(\sum_{i=1}^k X_i\right)\ge p,\\
                   \sum_i H_i\le p-n/5.                             \tag{1}
 \end{gathered}
$$
Then
$$
 \boxed{\#\{j:\text{some n on scale j admits a sample}\}
                                           \le 2^{160K}.}            \tag{2}
$$
The exponents, coefficients and even the number of summands can
change with every n. The bound counts the exceptional scales without
locating the last one.

## 2. Covering by spans of cancellations

Decompose the index set by repeatedly taking out a minimal nonempty
zero subsum from those remaining, as long as one exists. The final
set is nonempty by (1), with no nonempty zero subsum. Each removed
set I contributes the closed interval from its first to its last
$a_i$. For the final set use p as the right endpoint.

These intervals cover $[0,p]$. Otherwise take a point of a missing
open interval strictly between 0 and p and distinct from all $a_i$.
The indices to its left are nonempty since $a_1=0$. They are a
union of entire removed sets, hence a vanishing prefix. This is
forbidden by (1). The argument includes ties among the exponents.

For each removed set delete its last term, so the sum of the
others has valuation at least the right endpoint. Those others
have no nonempty zero subsum by minimality. For the final set keep
all terms. Every resulting set has positive size d. Write L for
its original interval length and h for the sum of the retained
$H_i$ in that set. By coverage and nonnegativity of the costs,
$$
                    \sum (L-h)\ge n/5,\qquad \sum d\le K.
$$
Choose one set with $L-h\ge dn/(5K)$. Subtract its left endpoint
from each retained binary exponent and renumber the indices.
The resulting coordinates are
$$
 Y_i=z_i 2^{e_i}3^{-b_i},\quad
 0=e_1\le\cdots\le e_d\le3n,\quad 0\le b_1\le\cdots\le b_d\le3n,
$$
with the three properties
$$
 \begin{split}
   &\text{no nonempty subset of the coordinates sums to zero},\\
   &v_2\left(\sum Y_i\right)\ge L,\quad L\le3n,\\
   &\sum_{i=1}^d \log|z_i|\le L-dn/(5K).                         \tag{3}
 \end{split}
$$
The case $d=1$ is impossible since $v_2(z_1)\le\log|z_1|$.
We need only bound the number of scales allowing (3).
There is no factor for the possible partitions.

## 3. A single family of forms

Use rational coordinates in dimension d, and the coordinate
forms at every place except two. At two replace the first form
by the sum of all the coordinates. Thus the two height parameters
$\Delta_{\mathcal L}$ and $H_{\mathcal L}$ of EF (2.11)–(2.12)
are one, since all systems have determinant of absolute value
one, and the same holds for every maximal minor of the combined
list. Take $R=2d$ in EF.

We specify upper bounds $n w_{iv}$ on the base-two logarithms of
the absolute values of the forms. Put $M=100K$ and
$$
 E_i=\lfloor M e_i/n\rfloor,\quad
 B_i=\lceil M b_i\log 3/n\rceil,\quad
 Z_i=\lceil M\log|z_i|/n\rceil,\quad
 D=\lfloor M L/n\rfloor .
$$
Use weights
$$
 Mw_{i,\infty}= E_i+2-B_i+Z_i,\qquad
 Mw_{i,3}=B_i,\qquad
 Mw_{i,2}=\begin{cases}-D&i=1,\\ -E_i&i>1.\end{cases}
$$
At every other place put zero, valid by integrality there.
At infinity the extra two handle both roundings of exponents.
At two we use (3). Since $E_1=0$,
$$
 S=\sum_{i,v}w_{iv}
    =\frac{2d+\sum_i Z_i-D}{M}
    \le-\frac d{5K}+\frac{3d+1}{100K}
    \le-\frac d{8K}.                                                \tag{4}
$$
All weights have modulus at most 10. Subtract the mean of each
column and divide by 64 to get $c_{iv}=(w_{iv}-\bar w_v)/64$.
The column sums vanish and the sum of their maxima is bounded by
$60/64$. Set
$$
            Q=2^{64n},\qquad \delta=1/(512K).
$$
These data satisfy EF (2.4)–(2.10). The twisted height of Y in
EF (2.13) is at most $2^{nS/d}\le Q^{-\delta}$ by (4).
By EF Lemma 15.3 the proper exceptional subspace from Theorem 2.3
requires the vanishing of a nonempty coordinate subsum. Property
(3) excludes membership, including if some $Y_i$ are negative.

## 4. Counting the scales

For fixed d and array, EF Theorem 2.3 puts Q below $d^{1/\delta}$
or in one of at most
$$
         1+10^5\,4^d d^{10}\delta^{-2}\ln(6d/\delta)
$$
intervals of the form $[Q_i,Q_i^\omega)$, with
$\omega=\delta^{-1}\ln(6d)$, using natural logs in these two
expressions. The first range meets at most
$2+\log(1+512K\log K)$ dyadic n-scales. Each later interval
meets at most $2+\log\omega$ such scales, by taking logarithms
of Q. For $K\ge d\ge2$ the number of intervals is at most
$2^{50K}$ and either scale count per interval is at most $2^{12K}$.
For instance bound $\ln(3072Kd)\le3072K^2$ and $K\le2^K$.

The E and B arrays are nondecreasing lists in $[0,300K]$ and
$[0,500K]$ respectively, while $\sum Z_i\le300K+d$. The numbers
of choices are at most
$$
 \binom{300K+d}{d},\qquad
 \binom{500K+d}{d},\qquad
 \binom{300K+2d}{d}.
$$
Each is at most $2^{11K}$ by increasing d to K and using
$\binom{m}{K}\le (\mathrm e m/K)^K$. There are $300K+1$
choices for D and at most K dimensions. Multiplication gives
(2) with room to spare. For $K=1$ there was no possible sample.

For applications to individual trajectories and repeated parity
patterns see [RUNS](RUNS.md). This arithmetic statement uses
only the signed sum and the order of both exponent lists.

## 5. What is checked in Lean

[Spans.lean](Spans.lean) proves the signed selection of §2,
`Erasure.Spans.signed_span`. Clear the common odd denominator
of the coordinates before applying it, and use the real charge
$c_i=H_i+n/(5K)$. Since $k\le K$, (1) gives the allowed total
charge. The hypothesis on integer cuts follows from $a_1=0$,
the nondecreasing order and the nonzero prefixes. The theorem
returns a nonempty subset u and endpoints l and r with minimum
exponent l, no nonempty zero subsum, valuation at least r and
total charge at most $r-l$. Dividing by $2^l$ and undoing the
odd denominator gives (3) with $L=r-l$. The proof in Lean uses
the number of cuts with nonzero partial sum, which is subadditive
under splitting off a zero subsum. This avoids recording a full
partition. The Subspace Theorem and the scale count are separate
written arguments.
