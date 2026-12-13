# Consecutive primes at distance at most 246 with the same first arrival

**PROPOSED written theorem.** Let $T(2v)=v,\ T(2v+1)=3v+2$
and $Q_t(x)$ count odd departures in the first t steps.
Fix **any** positive integer y prime to three, including
$y=1$, and a constant $C>0$. For every sufficiently large
t and every integer j satisfying
$$
                   |j-t/2|\le C\sqrt t,\qquad R=2^t/3^j,
$$
there are
$$
              \boxed{\displaystyle\gg_{y,C}
                         \frac{R}{t^{50+1/2}}}                    \tag{1}
$$
positive integers x with both properties below.

* $[x,x+246]$ contains at least two primes.
* Every integer z within $\exp(c\sqrt t)$ of x first reaches
  y at **exactly date t** with $Q_t(z)=j$. These integers
  already have a common state and odd count by a common
  earlier date $\lfloor c' t\rfloor$, for some $0<c'<1$.
  All of them satisfy $11i/20-Q_i(z)<11t/20-j$ for $0\le i<t$.

Here $c,c'>0$ can depend on y,C. In particular the primes
may be taken consecutive. There is no conclusion prescribing
a particular gap. For any fixed $m\ge1$ one may instead
require at least $m+1$ primes in $[x,x+D_m]$, replacing
50 in (1) by a constant $k_m$ and allowing all constants
to depend on m, with $D_m\le\exp((4+o(1))m)$ as $m\to\infty$.

The inputs are [MAYNARD](MAYNARD.md), [HITS](HITS.md)
for the elementary first-visit argument, and
[SHARP](../primes/SHARP.md) with its finite certificate
and arithmetic inputs, or [CLUSTERS §2](../primes/CLUSTERS.md)
for general m. For the full neighborhood use the mixed
affine family estimate from PR 222 as cited in
[TRANSFER §4](../primes/TRANSFER.md).
For just a fixed neighborhood, the failure estimate
of [SPARSE (3)](SPARSE.md) and a union bound suffice.
The assertion differs from membership in a prescribed
component in that both clocks and the first visited
target are fixed here. It gives no upper bound on the
number of components.

## 1. A fixed sufficiently large target

Suppose first y is large enough to use the interval I and
strict cell E of CELLWEIGHT directly. Choose $k=50$ and
the fixed admissible tuple of span at most 246 from SHARP,
or use the choices of CLUSTERS §2 for the given m.
Take the weights of MAYNARD (5). The strict variational
inequality in SHARP (3), applied as in SPLIT §2 with
the modified support calculations of SHARP §1, gives
$$
  \lim_{N\to\infty}N^{-1}\sum_{N\le x<2N}
                  \left(\sum_{i=1}^k w_i(x)-m w_0(x)\right)>0
$$
in the case $m=1$. This is the ordinary **arithmetic**
mean, before any dynamical test. For general m use
CLUSTERS (3) and (4). The normalizations are the same
with $N=2^L\asymp R$. By MAYNARD (3), and replacing the
log-weighted prime indicator as permitted there,
$$
  N^{-1}\sum_{x\in E}
       w_0(x)\left(\sum_{i=1}^k\mathbf1_{x+h_i\text{ prime}}-m\right)
                            \gg \rho,\qquad \rho=|E|/N.          \tag{2}
$$
Indeed $A^2\ge2AB_i-B_i^2$ for the smooth weights defining
$w_i$ there, and the original square $w_0$ is nonnegative.

Use $l=\lfloor\kappa L\rfloor$ in the binary upper bound
MAYNARD (1). Among all classes modulo $2^l$, the fraction
where the states and counts at date l do not agree for
every translate within $D=\lfloor\exp(c\sqrt t)\rfloor$
of x is
$$
                 \ll (1+\log(2+D))/\sqrt l .
$$
This is the unweighted estimate in TRANSFER §4 with
slope one. Simultaneous agreement is decided on these
classes because a translation of x by $2^l$ shifts every
state of the same grade q by $3^q$. With $w_0$ on E the
cost in (2) is therefore $O(\rho(c+o(1)))$ by (1) of
MAYNARD since $L\asymp t$. Choose c sufficiently small.
On agreement all translates are positive for large t
and belong to E, because all strict checks up to l are
automatic on the final grade. They also first hit y at
date t by the strict suffix argument of HITS for $y\ge3$.

On the remaining starts with positive contribution to
(2), at least $m+1$ of the designated translates are prime.
Their $w_0$ weight divided by N is $\gg\rho$. By
Cauchy and the fourth power bound MAYNARD (6), the
fraction of these starts in I is $\gg \rho/\ell^k$,
where $\ell=\log N\asymp t$. Since
$\rho\asymp_C t^{-1/2}$ this proves the stated count.
The earlier agreement persists at every later date,
so one may use any fixed $c'<1$ exceeding the limiting
ratio $l/t=\kappa(1-(\log_2 3)/2)+o(1)$.

## 2. All targets prime to three

For $y\ge3$ first use target $2^a y$ at clocks $t-a,j$,
where a is fixed and large enough for §1, and append a
halvings. Strictness is preserved and precludes an
earlier visit to y as before. For $y=1$ or 2 first use
$2^a5$, then a halvings, then the e steps from 5 to y
with $e=4$ or 3. The clocks for the large target are
$t-a-e,j-1$. Every nonempty suffix of the appended
segment has odd fraction below $11/20$. There cannot
be an earlier visit to y since a path starting at 1 or 2
cannot later reach $2^a5$, and the appended path first
visits y at the last step.

In each case the new R is a fixed positive multiple of
the original, and the new grade is still within a constant
times the square root of the new date from half that date.
Reducing c and increasing $c'<1$ if needed proves (1)
and the other conclusions.
