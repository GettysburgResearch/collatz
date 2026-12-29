# Precision for one source cylinder

**Explore · PROPOSED · auxiliary estimate for [TritBoundary](TritBoundary.md).**
We need a factor $3^{-m}$ in the error for *one* source class at
depth $m$, on top of arbitrary logarithmic savings. We include the
argument to make the dependencies explicit. The main ingredients
are [PR 246, Towers §1](https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/TOWERS.md)
and the Plancherel cut in [Transfer §1](https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/TRANSFER.md).
The observation concerning complete *fine* periods is in
[PR 225, Local ternary progression laws](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md).
That note gives a larger range by an external mixing result.
We use the simpler compactness proof and allow sublinear power
precision. We do not claim the range or rate is optimal.

## 1. Statement on geometric words

Let $G_i$ be independent with $\Pr(G_i=a)=2^{-a}$, $a\ge1$.
Set $S_j=\sum_{i\le j}G_i$, $Z_j=\sum_{i\le j}3^{i-1}2^{-S_i}$.
For $M=3^{n+m}$ let $P(s,z)$ denote the joint mass of
$(S_n,Z_n\bmod M)$ and let $U$ average $z$ over the lifts of
its residue modulo $3^n$, retaining $s$. For $0<\rho<1$ and
any $L>0$,
$$
     \sum_{s,z}|P(s,z)-UP(s,z)|\ll_{\rho,L}(1+n)^{-L},
                     \qquad 0\le m\le n^{1-\rho}.               \tag{26}
$$
When $m=0$ this is vacuous. For a centered test $g$ of depth
$m$ the transfer of [TritBoundary](TritBoundary.md) satisfies
$$
 \|K^n g\|_{L^1}\le\|g\|_\infty \sum_{s,z}|P(s,z)-UP(s,z)|.
$$
Indeed in $K^n$ one averages over $P$ with factor $3^n$ and
test $1_{z\equiv y\bmod3^n}\,g(2^s(y-z)/3^n)$. The term with
$UP$ vanishes by centering, and integration in $y$ cancels
$3^n$. The word is read from the outermost branch in this
formula.

## 2. Extra depth in the tower estimate

We detail the small change from Towers. Uniformly for
$3\nmid h$, $0\le j\le n^{1-\rho}$, $|w|\le1$,
$$
  |\mathbb E w(S_n)e(hZ_n/3^{n+j})|\ll_{\rho,L}(1+n)^{-L}.       \tag{27}
$$
In a phase the fraction $Z_n$ is reduced using modular inverses.
We use the following exact compactness input from Towers §1.
A tower $\theta$ satisfies $3\theta_{k+1}=\theta_k$ in the circle.
For every $\eta>0$ there is a fixed block length $D$ and a
neighborhood of $1/2$ such that, if the initial tower point has
distance at least $1/10$ from zero, independent bits $b_i$ with
common bias in that neighborhood and $R_i=\sum_{h<i} b_h$
satisfy
$$
    \sum_g\left|\mathbb E 1_{R_D=g}
       e\left(\sum_{0\le i<D} b_i 2^i\theta_{R_{i+1}}\right)\right|
                       \le\eta.
$$
This is the only part of Towers used without repetition.

At fixed $S_n=s$ put ones at positions $s-S_i$, starting from
position zero. The word has $b_0=1$ and its other $n-1$ ones are
uniformly located. Use independent bits after the first with
parameter $(n-1)/(s-1)$, conditioning on the prescribed total.
The tower to use is now
$$
 \theta_q=([h2^{-s}]_{3^{j+q}})/3^{j+q}\pmod1.
$$
At position $s-S_i$ the running count including that one is
$n-i+1$, giving exactly the desired phase. Restrict $s$ to
$|s-2n|\le\epsilon n$ with $\epsilon$ small enough to use the
compactness estimate and parameter in $[.49,.51]$. Omitted totals
have exponentially small mass by the geometric moment bound.

Starting at $i=1$, read a single bit when
$\|B_i\|<1/10$, $B_i=2^i\theta_{R_i}$, and otherwise take a
whole block of length $D$ retaining only its total, finishing
the last short remainder individually. Given the recorded values,
block interiors are independent with the corresponding count
laws. Their towers start at $B_i$, and the final total is
recorded. Each conditional phase magnitude $C$ has conditional
expectation at most $\eta$ before the block is read. For $J$
whole blocks, successive conditioning gives
$\mathbb E(\eta^{-J}\prod C)\le1$ since the decision to use
each block is predictable. Hence the magnitude with the
indicator of the prescribed total is at most
$\eta^{J_0}+\Pr(J<J_0)$ for any $J_0\ge0$.

Here is where $j$ enters. On a consecutive run of small points
from $i$ to $l$, centered lifts obey $3^{b_k}B_{k+1}=2B_k$
because the possible integer difference has magnitude less
than one. Since $\|B_i\|\ge3^{-j-R_i}$ at $i\ge1$,
$$
                \|B_l\|\ge2^{l-i}3^{-j-R_l}.
$$
Except at probability $O(\exp(-c s^{1-\rho/2}))$, all
$l\ge s^{1-\rho/2}$ have $R_l\le.55l$ by the binomial bound.
A run cannot reach $l\ge\max(s^{1-\rho/2},10i)$ for large
$s$, since $.9>.55\log_2 3$ and $j=o(s^{1-\rho/2})$.
The first block thus starts before $2s^{1-\rho/2}$ and each
successive upper bound on the next start, including the terminal
remainder, can be increased by a factor 12 for fixed $D$.
Thus $s-D\le2s^{1-\rho/2}12^J$. Take
$J_0=\rho\log s/(4\log12)$ and choose $\eta$ small enough
in terms of $L,\rho$. Conditioning on the final count costs
only $O(\sqrt s)$ by the central binomial estimate. This proves
(27), including the arbitrary clock weight.

For (26), split after $d=\lfloor.9n\rfloor$ gaps. Remove
$S_n>8n$, $S_d<1.7n$, and $Z_d>n^B$ in **real** absolute value,
at total cost $O(n^{-B/2})$ for any fixed $B$. The first two
claims are exponential, and the last uses
$\sup_d\mathbb E\sqrt{Z_d}<\infty$ from the first-gap recursion
and $\sqrt3/(2^{3/2}-1)<1$. At retained $u=S_d$, the prefix
subprobability on residues modulo $M$ has each mass at most
$2^{-u}+n^B/M\ll n^B/M$. Indeed the integers $2^uZ_d$ for
different prefix words with that total are distinct. At the
first unequal binary position from the low end after cancellation
of the equal terms, the coefficient is odd. Counting such
integers in a progression modulo $M$ proves the bound. The sum
of squares of its unnormalized Fourier coefficients is thus
$O(n^B)$ by Parseval.

At fixed $u,s=S_n$ we convolve with the remaining $n-d$ gaps,
scaled by $3^d2^{-u}$, on their clock slice $s-u$. On every
frequency surviving $1-U$ the reduced denominator of this
tail character is $3^{n-d+j}$ with $1\le j\le m$.
Apply (27) with $\rho/2$, admissible for large $n$, and the
clock slice as weight. Cauchy–Schwarz and Parseval bound the
sum norm of the difference at this pair $(u,s)$ by
$O_{\rho,L'}(n^{B/2-L'})$. Choose $B>2L$, then $L'>B/2+L+3$
to cover all $O(n^2)$ clock pairs. Removing the tails before or
after $1-U$ costs at most twice their mass. This proves (26).

## 3. Individual source classes

Let $c(x)$ be any complex coefficients on positive odd integers
with $|c(x)|\le1/x$, satisfying (22) of
[TritBoundary](TritBoundary.md) with $|\zeta|=1$. For an interval
$J\subseteq[X,2X)$, an arbitrary residue $r$ and
$1\le m\le(\log X)^{1-\rho}$, we have
$$
 \left|\sum_{x\in J,\ x\ {\rm odd}}
          c(x)(1_{x\equiv r\bmod 3^m}-3^{-m})\right|
          \ll_{\rho,L} 3^{-m}(\log X)^{-L}.                    \tag{28}
$$
Take $n=\lfloor(\log_2 X)/10\rfloor$. Omit gap totals $s>4n$
at exponentially small cost in $n$. Such launches have fewer
than $n+1$ odd departures in $4n$ shortcuts, so count their
$4n$-bit parity words and use $2^{4n}\ll X^{.4}$. This error
is smaller than the displayed bound for large $X$.

For a reversed gap word of total $s\le4n$ and odd endpoint $y$,
the source is
$$
                    x=2^s3^{-n}(y-Z_n).
$$
It is an odd integer exactly when $y\equiv Z_n\bmod3^n$.
The integral intermediate values then follow by reduction
modulo smaller powers of 3 from the outside in. Each positive
odd integer on a permitted inverse branch gives another positive
odd integer. The source class $r$ requires the finer condition
$Z_n\equiv y-3^n2^{-s}r\bmod3^{n+m}$. By (22) its weight is
$\zeta^{-n}3^n2^{-s}c(y)$. The true interval in $y$ is
$3^n2^{-s}J+Z_n$. Replace it by $3^n2^{-s}J$. The real offset
is $O((3/2)^n)$ by $S_i\ge i$, so each word changes $O(1)$
points on its coarse progression of step $2\cdot3^n$. Each
weight is $O(1/X)$ on the union of both intervals. There are
$O(2^{4n})$ words in total.

At each $(s,y)$ in the new range the signed count is exactly
$$
      2^s(P-UP)(s,y-3^n2^{-s}r).
$$
Indeed each word has probability $2^{-s}$, and removing the
average over all fine classes implements the centering.
The number of odd $y$ in the new range for any fixed argument
of $P$ modulo $3^{n+m}$ is $O(1+X2^{-s}3^{-m})$. Multiplying
by $2^s/X$ costs $O(3^{-m})$, uniformly for our $s,m$.
Use (26) with $\rho/2$ to finish. The count of full fine
periods is why the factor $3^{-m}$ survives.

Taking $X\ge\exp((1+m)^A)$ with $A>1$ and
$0<\rho<1-1/A$ permits (28) on each dyadic band from $X$
onwards. Summing with $L>1$ gives the individual $O_A(3^{-m})$
tail used in [TritBoundary §4](TritBoundary.md).
