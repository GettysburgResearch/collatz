# Four-term sums of lifted ranks in narrow Collatz cycles

**Proposed written proof.** Let an odd positive Collatz cycle of
least odd period $u\ge2$ have terms $x_i$, valuations $a_i$, and
$2^{a_i}x_{i+1}=3x_i+1$. Set
$$
 A_i=\sum_{0\le k<i}a_k,\quad n=A_u,\quad \lambda=n/u,\quad
 \gamma=\log_2 3,\quad M=\max_i x_i.
$$
Let $S$ be the range (maximum minus minimum) of $A_i-i\lambda$,
called discrepancy span. The main inequality below is elementary.
It treats a restricted class of hypothetical cycles and gives no
conclusion about divergent trajectories.

**Proposition.** Suppose $0\le\sigma<1/2$ and $S\le 1+\sigma$.
For $d=(1/2-\sigma)u$ define
$$
 E=\{e\in\mathbb Z:0<e<d\},\qquad
 L=\{l\in\mathbb Z:u/2\le l<(1-\sigma)u\}.
$$
Then
$$
        |E|\binom{|L|+2}{3}\ \le\ 2M\
              \le\ \frac{2^{1+S}}{2^\lambda-3}.                  \tag{1}
$$
In particular $M\gg_\sigma u^4$ and
$0<\lambda-\gamma\ll_\sigma u^{-4}$ for fixed $\sigma<1/2$
along such cycles with $u$ tending to infinity.

**Corollary using an external logarithm bound.** Any upper bound
$\mu(\gamma)<4$ on the ordinary irrationality exponent excludes all
sufficiently large periods with $S\le 1+\sigma$ for fixed
$\sigma<1/2$. Importing the bound $\mu(\gamma)\le3$ stated by
[Chudnovsky, Theorem 11.1][log] for ratios of logarithms of
multiplicatively independent positive rationals gives, for each
$\epsilon>0$,
$$
                      S\ge 3/2-O_\epsilon(u^{-1/4+\epsilon}).
$$
Indeed $|E|,|L|\ge d-1$. For $S<3/2$ apply (1) with
$\sigma=\max(0,S-1)$ and use
$2^\lambda-3\ge3(\ln2)(\lambda-\gamma)$ and
$\lambda-\gamma\gg_\epsilon u^{-3-4\epsilon}$.
The case $\sigma=0$ is excluded for all sufficiently large $u$
by taking, for instance, $\epsilon=1/8$. The logarithm input is
external and has not been reproved here. This argument does not
give an effective period cutoff.

The rank lift and single-rank order argument below are adaptations
of [rStation paper 259, §2.1][rank] with reversed rank orientation
and an extra factor of two. That work proves a lower bound on span
for all periods and uses entropy of signed translates. The point
here is an exact no-collision test for sums of translates. [Paper
114][early] also uses the external irrationality bound.

## Rank lift

The product formula gives $3<2^\lambda<4$ because all terms in
the cycle are greater than one. Rotate at a maximum of
$A_i-i\lambda$, reading the $a_i$ periodically, so that
$0\le i\lambda-A_i\le S$ for every $i$. Write
$$
        p=n-u,\quad j=ip\bmod u,\quad
        d_i=\lfloor i\lambda\rfloor-A_i,\qquad
        d_i+j/u\in[0,S].
$$
Each $d_i$ is zero or one, and is zero when $j>\sigma u$.
For the moment assign to each position of rank $j$ the lift and
mark
$$
      K=2^{1-d_i}x_i,\qquad R=2^{1-d_i}.
$$
At the next position, of rank $j'=j+p\bmod u$, they satisfy
$$
      2^{s_j}K'=3K+R,\qquad s_j=1+\mathbf1_{j\ge u-p},           \tag{2}
$$
since $a_i=s_j+d_i-d_{i+1}$. The $K$ are distinct since their
odd parts are distinct. If two positions of one rank have
$K_1<K_2$, then $3(K_2-K_1)+R_2-R_1\ge2$. Thus order is preserved
strictly along successors. For $g=\gcd(n,u)$ the return after
$u/g$ positions is an increasing permutation of the finite set
of lifts of a fixed rank. It is the identity. By least period,
$g=1$. We now have $K_j,R_j$ for every $0\le j<u$.

Extend by $K_{j+u}=2K_j$ and $R_{j+u}=2R_j$ to all integer
indices. Then (2) becomes $2K_{j+p}=3K_j+R_j$ everywhere.
Consequently, for any integer $0\le l<(1-\sigma)u$ and $0\le j<u$,
$$
       2^{s_j}K_{j'-l}=3K_{j-l}+R_{j-l}.                         \tag{3}
$$
All these lifts are integers. For $j<l$, the index $u+j-l$ is
greater than $\sigma u$, so $K_{j-l}$ is an odd cycle term and
$R_{j-l}=1$. For $j\ge l$, the mark belongs to $\{1,2\}$ and
equals $2$ when $j>l+\sigma u$. The strict boundary convention
in the choice of shifts ensures integrality even near the cut.

## A sign and divisibility test

For a polynomial $F(T)=\sum_l c_lT^l$ with integer coefficients
supported on the allowed shifts, put
$$
       P_j=\sum_l c_lK_{j-l},\qquad W_j=\sum_l c_lR_{j-l}.
$$
Then $2^{s_j}P_{j'}=3P_j+W_j$. If
$$
                     |W_j|<2^{s_j}\quad(0\le j<u),                \tag{4}
$$
a zero $P_j$ forces $P_{j'}=0$ by integrality. Since the ranks
form a single cycle this forces every $P_j=0$. For a nonzero
polynomial of degree below $u$ that is impossible. In fact the
shift $B$ on $u$-vectors given by $(BK)_j=K_{j-1}$ using the
twisted extension has $B^u=I/2$. The polynomial $T^u-1/2$ is
irreducible over $\mathbb Q$ by reciprocation and Eisenstein at
two for $T^u-2$. Hence $F(B)$ is invertible by Bézout, and
$K\ne0$.

There is a useful extra conclusion. Since $|W_j|\le3$, a positive
$P_j$ cannot have negative successor, and similarly for a negative
one. Thus all entries have the same strict sign. With
$b=2^{-1/u}$, summing against the positive weights $b^j$ gives
$$
      \sum_{j=0}^{u-1} b^jP_j=F(b)\sum_{j=0}^{u-1} b^jK_j.        \tag{5}
$$
So the sign is that of $F(b)$, and $|F(b)|\ge1/(2M)$. One can
alternatively use (5) and irreducibility to rule out the
identically zero comparison.

## Packing sums

Take one shift in $E$ and an unordered multiset of three shifts in
$L$. Subtract the four-term sum of another such choice, forming $F$
from the corresponding monomials. For distinct choices $F\ne0$
since $E,L$ are disjoint.

* For $0\le j<u/2$, all late marks are one, so $|W_j|\le1$.
* For $u/2\le j<u$, all early marks are two since
  $e+\sigma u<u/2$. Hence $|W_j|\le3$. Also $s_j=2$ because
  $\lambda>\gamma>3/2$.

This proves (4). At phase zero all four summands are odd cycle
terms. Each sum is an even integer between $4$ and $4M$.
The no-collision argument gives the left inequality in (1).

For the upper bound, iterate the original odd map once around the
cycle starting at any $x_i$ to get
$$
 (2^n-3^u)x_i=\sum_{k=0}^{u-1}3^{u-1-k}2^{A_{i+k}-A_i}
    \le 2^S\sum_{k=0}^{u-1}3^{u-1-k}2^{k\lambda}
    =2^S\frac{2^n-3^u}{2^\lambda-3}.
$$
This proves (1).

## Scope of the test

A related comparison works for any $0\le\sigma<\lambda-1$, even
above $1/2$, when $S\le1+\sigma$. Use only **three** shifts in
$[u-p,(1-\sigma)u)$. They are all wrapped at $s_j=1$, so (4)
holds for any difference of two triple sums. This yields a cubic
height bound for fixed $\sigma<\gamma-1$. The exponent three by
itself is insufficient to contradict the cited logarithm bound.

The companion [checker](check_rank_sums.py) audits the
divisibility ranges, including the endpoints, independently of the
existence of a nontrivial positive cycle. It also checks the lift
and shift identities on small rational cycles after multiplication
by their common denominator. Denominator scaling checks the algebra
only. It does not preserve the small integer errors in (4).

[log]: https://arxiv.org/abs/2610.28079v1
[rank]: https://rstation.ai/problems/collatz/papers/259/v1
[early]: https://rstation.ai/problems/collatz/papers/114/v1
