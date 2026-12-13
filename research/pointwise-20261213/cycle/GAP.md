# A forbidden interval around fourfold spread

**PROPOSED elementary theorem.** Consider a primitive cycle of distinct
positive odd integers
$$
  2^{a_i}x_{i+1}=3x_i+1,\qquad a_i\ge1,\quad
  s=\min x_i\ge64,\quad X=\max x_i .
$$
Then
$$
             |X-4s|>\sqrt{s}.
$$
There is no height ceiling or computational input. Cycles on either side
of this interval remain open. The starting point is the
[sorted gap argument](../sorted/README.md). We allow negative second
differences at the outset. A return from negative to positive requires
two special centers. The ordinary equations between those centers
force a short near equality of powers.

## Normalizing triples at the end of the sorted interval

Put $\Delta=\max(X-4s,0)$ and $z=\log_2s$. The following arguments
apply when $\Delta\le s$, which implies $3X+1<16s$.
Fold each odd state uniquely
into $[4s,8s)$ by multiplying by $c\in\{1,2,4\}$. Sort the labels
$Y_r$ and their tags $c_r$, $0\le r<p$, and extend by
$Y_{r+p}=2Y_r$, $c_{r+p}=2c_r$. We have $Y_0=4s,c_0=4$.
The numerators $3Y_r+c_r$ increase strictly. Indeed consecutive
differences are nonnegative and equality would give equal successors.
The last numerator is less than twice the first. Folding these
numerators back divides by $2^{b_r}$ with $b_r\in\{1,2\}$. Hence
the successor permutation is $\sigma r=r+e\bmod p$, where $e$
counts the twos, and $b_r=1+\mathbf1_{r+e\ge p}$.
This permutation is transitive. Summing the winding logs gives
$$
  1+e/p=\log_2 3+\frac1p\sum_i\log_2(1+1/(3x_i))\in(3/2,2).
$$
In particular $p\ge3$ and the last two windings are twos. Their
tags are even because $3X+1<16s$.

At center rank $i$ let $w_i=2$ for $i=p-1$ and 1 otherwise. Use
$$
 Z_j=Y_{i+j}/w_i,\qquad k_j=c_{i+j}/w_i,\qquad j=-1,0,1.
$$
These tags all belong to $\{1,2,4\}$, including at $i=0,p-1$.
Primes denote the next center $\sigma i$. Since
$2Y_{r+e}=3Y_r+c_r$ holds for every extended rank,
$$
 2^b Z'_j=3 Z_j+k_j,\qquad b=b_i+\log_2(w_{\sigma i}/w_i)\in\{1,2\}.
$$
Indeed $w_i=2$ requires $b_i=2$, while $w_{\sigma i}=2$ requires
$b_i=1$. Each $Z_j/k_j$ is the corresponding ordinary odd state.
Only two kinds of center can have $k_0=1$. An actual such center
has $4s<Z_0\le4s+\Delta$ and $i\ge1$. The sole other possibility,
called the end center, is $i=p-1$ with $Z_0<4s$ and $Z_1=4s$.

## A return from negative curvature

Set $F=Z_1-Z_0$, $H=Z_{-1}-2Z_0+Z_1$. Thus
$2^b H'=3H+E$, where $E=k_{-1}-2k_0+k_1$.

* If $H<0$ and $H'\ge0$, then $k_0=1$ and $H'=0$.
  For odd $H$ exactly one outer tag is one, so $E\le3$ and
  equality requires $k_0=1$. For even $H$ one needs
  $E\ge6$, forcing $(k_{-1},k_0,k_1)=(4,1,4)$.
  In both cases $k_1\in\{1,4\}$.
* If $H=0$ and $H'>0$, again $k_0=1$. Otherwise $E>0$ and parity force
  center tag two and outer tags two and four, or both four.
  The mixed case contradicts $H=0$ modulo four. The all-four
  outer pair contradicts it modulo eight since every label is an
  odd multiple of its tag.
* If $H=H'=0$, then the three tags agree since $E=0$.

Write $D_r=Y_{r+1}-Y_r$. Some $H>0$ because
$w_iH_i=D_i-D_{i-1}$ and $D_{p-1}=2D_{-1}$. If any $H<0$,
follow the transitive permutation from a negative term to a positive
one. There exist distinct centers $i,l=\sigma^d i$ with $H_i<0$,
all $d\ge1$ subsequent values through $H_l$ zero, and $H_{\sigma l}>0$.
Both centers have $k_0=1$. At least one is actual. In particular
negative curvature is impossible when $\Delta=0$.

At an actual one of these centers $F$ is at most the left gap and
therefore at most $\Delta$. At either center $4s\le Z_1\le4s+2\Delta$.
Let $B$ sum the $d$ normalized windings from $i$ to $l$. The first
and third observations above give
$$
 2^B F_l=3^d(F_i+\alpha),\qquad
 \alpha=(k_1(i)-1)/3\in\{0,1\}.
$$
Thus $3^d\mid F_l$. If $l$ is the end center, the middle label
decreases from $i$ to $l$, so $3^d/2^B<1$ by the positive corrections.
In that case $F_l<F_i+1\le\Delta+1$. In all cases
$3^d\le F_l\le\Delta$, whence $d\le\Delta/3$.

On the right-hand path the product of the $d$ corrections lies
between 1 and $\exp(d/(3s))\le1+d/(2s)$, since $d\le s$.
Multiplying by $Z_1(i)/Z_1(l)$ gives $2^B/3^d$. Consequently
$$
 \frac1\Delta\le\frac1{3^d}
 \le\left|\frac{2^B}{3^d}-1\right|
 \le\frac{\Delta}{2s}+\left(1+\frac{\Delta}{2s}\right)\frac d{2s}
 \le\frac{3\Delta}{4s},
$$
where $d\le B\le2d$ and $1\le d\le\log_3\Delta<z$.
In particular negative curvature is impossible for $\Delta^2\le s$.

## Nonnegative curvature

Whenever all $H\ge0$ we have
$$
 m=D_{-1}\le D_0\le\cdots\le D_{p-1}=2m,\qquad
 2s\le mp\le4s
$$
for a positive integer $m$, by summing gaps. In fact $m\le|X-4s|$.

* If $X>4s$, some actual label has tag one, so $D_0\le\Delta$.
* If $2s\le X<4s$, the sorted list contains $2X$, giving
  $m=4s-Y_{p-1}/2\le4s-X$. For $X<2s$ use $m\le2s$.

At most $m$ values of $H$ are positive. Each run of zeros along
$\sigma$ ends at a center of tag one. There are at most
$1+\Delta/m$ such centers by the minimum gap and the single end
center. A run of length $l$ has $3^{l-1}$ dividing the final $F$
by the third observation, and $F\le2m$. Thus
$$
 2s\le mp\le m^2+(m+\Delta)(1+\log_3(2m)).
$$
If $|X-4s|\le\sqrt{s}$, the preceding section gives $H\ge0$ and
both $m,\Delta\le\sqrt{s}$. This would force
$2s\le s+2\sqrt{s}\,(1+\log_3(2\sqrt{s}))<2s$.
The last inequality holds at $\sqrt{s}=8$ and persists by the
derivative bound. This proves the elementary theorem.

## Applying the sorted count beyond fourfold spread

**PROPOSED counting lemma with finite block checks.** Assume $z\ge2048$ and
$$
 \Delta\le s/(5z^2),\qquad
 |2^B3^{-d}-1|>3\Delta/(4s)
 \quad (1\le d\le z,\ d\le B\le2d,\ d,B\text{ integers}).
$$
Set $L=\lceil\log_3(4m)\rceil$. Then
$$
  p\le2^{270}L^4m^{13/18},\qquad
  2s/p\le m\le 4s/p,\qquad
  m>G(s):=2^{-157}s^{18/31}/z^{72/31}.
$$
Moreover every pair of distinct states satisfies
$|x_i-2^k x_j|\ge m/4$ for every integer $k$.

Indeed these assumptions rule out negative curvature. The bound
on $mp$ above implies $m^2\ge s$, since otherwise
$(m+\Delta)(1+\log_3(2m))\le(\sqrt{s}+s/(5z^2))z<s$.
Hence $64\le L\le z-1$ using $m\le2s$. For the pair spacing,
multiply the difference by the tag of $x_i$. This compares its
folded label with a power of two times the folded label of $x_j$.
For multiplier one the labels are separated by at least $m$.
Otherwise the scaled second label lies at or below
$Y_{p-1}/2=4s-m$, or at or above $8s=Y_{p-1}+2m$.

We explain how to apply [§§2–5 of the sorted count](../sorted/README.md#2-the-calendar-and-admissible-letters)
without strict increase of every gap. Use its parameter $M=m$.
The winding ratio remains between $1.5849$ and $1.5851$. Use
that proof's block partition and divide all labels and tags by
two on the fundamental interval. Call the $A$ actual tag-one ranks
before division high. Then $A\le\Delta/M$. As in the sorted count
we may assume $p\ge M^{13/18}$ to prove the period bound.

In addition to that proof's exclusions of starts, discard a start
if any of the four ranks is high on any date $0,\ldots,L$, or
if its first two initial gaps agree. The remaining labels are
integers with tags one or two throughout their records, satisfying
exactly the same letter equations. The scaled gaps lie in
$[M/2,M]$ and the nonnegative scaled second differences have
sum $D_0/2\le M$ over all ranks by telescoping with the doubled
extension. On kept starts the first gap identifies the rank by
monotonicity and the exclusion of ties to its right.

The per-lap losses for leaving the fundamental interval, visiting
high ranks, and the tie test are at most
$$
 (3+4A)(L+1)+(1+A)(1+\log_3(2M))
 \le (4+5A)(L+1)\le p/L ,
$$
using $p\ge M^{13/18}\ge2^{13z/36}>8L(L+1)$,
$p\ge2s/M$ and $5L(L+1)\Delta\le s$.
The two curvature size tests cost at most $2p/L$. For the
cancellation argument assign score zero to an absolute block
whenever its four ranks leave the fundamental interval or visit
a high rank during it. The remaining block scores and their
coefficients are unchanged. The same calculation with total loss
at most $3p/L$ therefore gives the claimed period bound. Consequently
$2s\le Mp\le2^{270}L^4 M^{31/18}$. Since $269\cdot18/31<157$
and $L<z$, this proves $m>G(s)$.

## Effective consequences with no height ceiling

For $z\ge2048$ the counting lemma applies whenever
$X\le4s+2^{-379}s/z^{52}$. Indeed
[an elementary integral estimate](../sorted/LOG.md) gives
$|2^B3^{-d}-1|>2^{-378}d^{-52}$ throughout the required range.
The emphasis here is on effective constants. Earlier asymptotic
estimates such as
[PR 237, PROJECTED](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/period/PROJECTED.md)
give smaller limiting period exponents under sparse high visits.

In particular for **all** $s\ge64$ we obtain
$$
                   |X-4s|>\max(\sqrt{s},G(s)).
$$
Indeed $379+52\log_2 z<157+13z/31$ for $z\ge2048$, so the
margin $2^{-379}s/z^{52}$ exceeds $G(s)$. Within that margin use
$|X-4s|\ge m$. For $6\le z\le2048$ the elementary gap suffices
since $\log_2(G(s)/\sqrt{s})=5z/62-157-(72/31)\log_2 z$
is convex and negative at both ends. The stronger term exceeds
$\sqrt{s}$ throughout $z\ge4096$.
