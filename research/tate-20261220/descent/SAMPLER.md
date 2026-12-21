# A deterministic family of high-bit shifts

**PROPOSED written argument, 21 December 2026.** For the ordinary
shortcut $T(2a)=a,\ T(2a+1)=3a+2$, let $Q_j$ count odd
departures in the first $j$ steps. Write
$$
  G(X)=[\,T^j X<X\text{ for some }1\le j\le\ell(X)\,]
$$
on positive integers of binary length $\ell(X)$.

For every fixed rational $\delta>0$ there is a **deterministic
uniform constant-depth threshold truth-table reduction** from
the following promise problem to $G$, with $t$ in unary or a
polynomially bounded horizon supplied in unary. For integers
$0\le q\le t$, distinguish
$$
            Q_t(x)\le q-\delta t
       \qquad\text{from}\qquad
            Q_t(x)\ge q+\delta t,\qquad x,t\ge1.
$$
Use $0<\delta\le1$ below. Each query uses $O(t+1)$ bits.
Asking at all thresholds gives additive error $\delta t+1$
for every count up to any polynomial horizon (use the relevant
date for $t$). A logspace transducer can generate the questions
and a logspace counter can take the majority. The degree of the
polynomial sample size depends on $\delta$.

[PR 249, Equivalence][orig] recovers exact counts with random
bits or nonuniform advice. We use its leading ascent. Here the
shifts are explicit and the guarantee is for a proportional
gap. The proof does not give P-hardness, a many-one reduction
for this promise, or deterministic exact-count recovery.

## 1. A sampler for every relevant bit window

Fix $N\ge2$, positive window length $k$ and $B=2^k$. We need
one odd prime $p$ of size polynomial in $N,B$. Use the list
$$
           H_r=r p^{-1}\pmod {2^N},\qquad 0\le r<p .
$$
In this section probability means the fraction of the list.
For all integers $0\le j\le N-k$, $0\le u\le 2N$, $a,d$,
each possible value of
$$
         \left\lfloor\frac{a+3^u H_r}{2^j}\right\rfloor+d
                                  \pmod {2^k}                   \tag{1}
$$
has probability at most $5/B$. No promise on $a$ is needed.

To construct $p$, put $M=2^{j+k}$ and $D=3^u p^{-1}\bmod M$.
Require
$$
       \|bD/M\|\ge B^2/p \qquad (1\le b<B)                      \tag{2}
$$
for all $j,u$, where the norm is distance to the nearest
integer. Failure implies there is a signed residue $s$ of
$bD\bmod M$ with $|ps|<MB^2$. Then $ps$ is the least
nonnegative residue $v$ of $b3^u\bmod M$ plus $lM$ for
$|l|\le B^2+1$. Here $v\ne0$ since $0<b<B\le M$ and $3^u$
is odd. Each nonzero $v+lM$ has at most $N+2k+3$ distinct
prime factors. Thus fewer than
$$
  F= 2+(N+1)(2N+1)B(2B^2+3)(N+2k+3)
$$
primes need be excluded, including 2. There is a suitable prime
below $2(F+2)^3$. For completeness, for $m=(F+2)^3$ the central
binomial coefficient is at least $2^m$ for $m\ge3$. Each prime
power dividing it is at most $2m$, by counting multiples of
each prime power in the factorials, each level contributing at
most one. Thus $\pi(2m)\ge m/\log_2(2m)>F$. Test (2) directly
for all candidate odd primes and select the first passing one.

For a proof of (1), the residues correspond to an interval of
width $1/B$ on the circle for $rD/M$, up to translation. If
$\theta$ is the displacement from its midpoint, the squared
magnitude of $\sum_{b=0}^{B-1}e^{2\pi i b\theta}$ on that
interval is at least $4B^2/\pi^2$ by the sine formula. Its
average over $r$ is at most
$$
 B+B(B-1)/(2B^2)<2B
$$
by expanding the square. Each nonconstant frequency has
average magnitude of the exponential sum after normalization
at most $1/(2p\|bD/M\|)$ by the geometric series and (2).
This proves the bound. The same bound $5/2^{k'}$ holds for
shorter windows $k'\le k$ when $j+k\le N$, by taking the low
$k'$ bits of (1).

## 2. Passing from input bits to trajectory counts

Put $\lambda=\log_2 3$, $\kappa=1-\lambda/2$. Let $0<\eta<1/10$
be fixed. We claim that for every fixed integer $y\ge1$,
$0\le c\le N$ and $L\le N-k$, more than $3/4$ of these shifts
give, for $z=y+3^c H_r$,
$$
               |Q_j(z)-j/2|\le\eta j+k
                            \qquad(0\le j\le L).               \tag{3}
$$
The choices of the sample and bounds are independent of $y,c$.
The exceptional members may depend on them. Take
$$
  k_0=1000\lceil\log_2(N+2)\rceil,\qquad
  k=\lceil 10^5/\eta^2\rceil\lceil\log_2(N+2)\rceil .
$$
Assume $N$ is sufficiently large that $k<N$.

For a given trajectory write $s_j=\lambda Q_j(z)-j$. Its exact
state at $j$ is
$$
 T^j z=\lfloor 3^{Q_j(z)}z/2^j\rfloor+d_j,\qquad
 d_j=\left\lceil\frac12\sum_{i<j}(T^i z\bmod2)2^{s_j-s_{i+1}}
                                                   \right\rceil .
$$
This is the additive correction used in [PR 248, Records][rec].
At any running minimum of $s$ the integer $d_j$ is at most $N$.
We first make sure a recent running minimum exists at every
date. This avoids making a uniformity assumption **conditional**
on an earlier trajectory.

For every $j\le L-k_0$, every possible count $q'\le N$ and
every possible integer correction $0\le d\le N$, test the
hypothetical state
$\lfloor 3^{q'}(y+3^c H_r)/2^j\rfloor+d$. Its next $k_0$
departures are determined bijectively by its low $k_0$ bits.
Indeed adding $2^i$ preserves the first $i$ departures and
flips the next one. By (1), the proportion with at least
$0.6 k_0$ odd departures is at most
$5\exp(-0.02 k_0)$ by the fair binomial tail bound. Union over
these triples costs at most $5(N+1)^3\exp(-0.02k_0)<1/8$.
Outside this event every record of $s$ with $k_0$ dates
remaining is followed by a strictly lower score by that time,
since $0.6\lambda<1$. Hence at each $j\le L$ the most recent
running minimum is less than $k_0$ steps back. In particular
$s_j-\min_{i\le j}s_i\le k_0$ and $0\le d_j\le N2^{k_0}$.

Now use windows of length $k$, all $j\le L-k$, all counts
$q'\le N$ and all $0\le d\le N2^{k_0}$. The proportion with
any such hypothetical count differing from $k/2$ by more
than $\eta k$ is at most
$$
        10(N+1)^3 2^{k_0}\exp(-2\eta^2 k)<1/8.
$$
Partition a prefix into consecutive $k$-blocks and a remainder.
The two estimates imply (3). We used the short windows only
to control the range of the correction at the long windows.

## 3. A batch of ordinary descent decisions

Let $\eta=\delta/100$, $N=32(t+1)$, and take $t$ large enough
that $k\le\delta t/16$. Put $a=2t+4$ and choose the least $L$
such that
$$
 D-\kappa L\le0,\qquad D=\lambda(a+q)-a-t.
$$
Here $D>0$, $D-\kappa L>-\kappa$, and $L\le 10(t+1)$ by
$1.584<\lambda<1.586$. Equivalently choose the first $L$
with $3^{2(a+q)+L}\le2^{2(a+t+L)}$. Use the list from §1.
Choose the positive residue
$$
  1\le U_r\le 2^{t+L},\qquad
  3^a U_r\equiv x+2^tH_r+1\pmod {2^{t+L}},\qquad
  X_r=2^a(U_r+2^{t+L})-1 .
$$
This has exactly $a+t+L+1$ bits even at the endpoint of the
residue range. Its first $a$ departures are odd. Its next
$t$ copy the requested trajectory. No descent occurs there
because $(3/2)^a2^{-t}>1$. Its state after these parts is
congruent to $T^t x+3^{Q_t(x)}H_r\bmod 2^L$. Thus the next
$L$ parities satisfy (3) for more than $3/4$ of the list.

On such a query the log multiplier at suffix time $j$ differs
from $D+\lambda(Q_t(x)-q)-\kappa j$ by at most
$\lambda(\eta L+k)$. For all sufficiently large $t$ this is
less than $\lambda\delta t/2$.

* On the high side the score is at least one throughout
  the suffix. Even the one uncontrolled final step cannot
  lower it below zero, and the additive corrections are
  nonnegative. There is no strict descent.
* On the low side the score at $L$ is below $-1$. If there
  had been no descent by then, all multiplicative corrections
  together cost at most $\exp((a+t+L)/(3X_r))<2$, impossible.

Take the majority. For the bounded set of small $t$ the low
$t$ bits of $x$ give a fixed finite truth table.

The prime search uses only polynomially many trial divisors,
indices and integer comparisons. A modular inverse of an odd
integer $v$ modulo $2^m$ can be computed from
$\sum_{j=0}^{m-1}(1-v)^j$. Hence powers, products, sums and
comparisons all fit the [uniform threshold arithmetic theorem][hab].
Enumerate candidate lengths in parallel, using dummy inputs for
unused gates. The circuits can equivalently be evaluated one
output bit at a time in logarithmic space for query generation.

[orig]: https://github.com/GettysburgResearch/collatz/blob/c47976b92804bc5cba8504d6ce9405892adf6564/research/circuit-memory-20261220/EQUIVALENCE.md
[rec]: https://github.com/GettysburgResearch/collatz/blob/115c956643a5cb21435eee5f069cd200be97cdb9/research/complexity-20261220/space/RECORDS.md
[hab]: https://doi.org/10.1016/S0022-0000(02)00025-9
