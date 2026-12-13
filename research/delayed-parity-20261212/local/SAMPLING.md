# One terminal congruence from a uniform interval

**PROPOSED written theorem.** Choose a positive integer uniformly
from an initial interval. Neither reciprocal weights nor a
condition on the total odd count are needed for the first result.
Use $T(2u)=u,\ T(2u+1)=3u+2$. Let
$$
         a=\tfrac12\log 3,\qquad \nu=\log 2-a,\qquad
         \rho=\log2/\log(10/3)
$$
with natural logs. The input is
[TAO (1)–(2)](../harmonic/TAO.md), using
[Tao, Proposition 7.3](https://arxiv.org/pdf/1909.03562v7),
and the component identities in [CURRENT](../harmonic/CURRENT.md).
See also [PR 229, one terminal bit](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/ONEBIT.md)
for a reciprocal test on an entire period.
The vanishing estimate for the excess here remains open.

## 1. A single class modulo nine

For positive integers n put $X=(4/3)^{n/2}$ and
$$
             P_n=\frac{\#\{1\le x\le X:T^nx\equiv8\pmod9\}}
                                {\lfloor X\rfloor}.
$$
Let $d_E$ be the logarithmic density of starts never visiting one.
We have
$$
 \boxed{\displaystyle
 \frac{\log3}{4}(2\rho-1)d_E
      \ \le\ \liminf_n(P_n-11/63)
      \ \le\ \limsup_n(P_n-11/63)
      \ \le\ \frac{3\log3}{4}d_E .}                               \tag{1}
$$
Consequently every positive start reaches one exactly when
$\liminf P_n\le11/63$, in which case $P_n\to11/63$.
Indeed $d_E>0$ in case of any failure by CURRENT §3.
In [RECORDS](RECORDS.md) a set of trit residues varying with
n makes the comparison value zero.

## 2. The sampling law

Let $X$ now satisfy $N=(\log X)/\nu\asymp n$ with fixed
comparison constants. Put $J=n-N$ and
$b=(\log X-\nu n)/\sqrt n$, allowing b to be unbounded.
Let $\phi,\Phi$ be
the standard normal density and distribution function. Use
a test $0\le F\le1$ of the last l parity bits and the positive
terminal integer, where $0\le l=o(\sqrt n)$. All errors below
are uniform over these tests for a given l sequence.
Write $F_j(x)$ for the test ending at date j on input x, for
$j\ge l$. It satisfies $F_{j+1}(x)=F_j(Tx)$. Choose any integer
$u\ge 2l+2n^{1/8}$ with $u=o(\sqrt n)$.

For each meeting component C use its minimum $m_C$ and
logarithmic density $d_C$, including the standard basin.
Define
$$
 \begin{split}
 A_n(F)&=\frac1{\log 3}\sum_{X/3<x\le X}\frac{F_n(x)}x,\qquad
 B_n(F)=\frac1X\sum_{1\le x\le X}F_n(x),\\
 P_n^*(F)&=\frac{\nu}{a\sqrt N}
       \sum_C d_C\sum_{j=u}^{n-1}
            \phi\left(\frac{\nu(j-J)}{a\sqrt N}\right) F_j(m_C).
 \end{split}
$$
The mass $P_n^*(1)=\Phi(-b/a)+o(1)$ by summing the Gaussian
and $\sum_C d_C=1$ as in [TERMINALS §5](TERMINALS.md).
Indeed the lower Gaussian argument at zero is
$b\sqrt{n/N}/a$. When b stays bounded we have $N/n\to1$,
and if $|b|\to\infty$ the two distribution functions still
differ by $o(1)$ since the arguments have the same sign.
The factor $1/X$ in B can be replaced by $1/\lfloor X\rfloor$
at negligible cost.

Use a fair binomial $Q$ of length $n-u$ and define the two
shorter-time terms by
$$
 Y=X3^Q 2^{u-n},\qquad
 A^0=\mathbb E\left[\frac1{\log3}\sum_{Y/3<x\le Y}\frac{F_u(x)}x\right],
 \qquad
 B^0=\mathbb E\left[\frac1Y\sum_{1\le x\le Y}F_u(x)\right].
$$
Then
$$
 \boxed{\begin{split}
   A_n(F) &= A^0+P_n^*(F)+o(1),\\
   \frac{\log3}{2}P_n^*(F)-o(1)
       &\le B_n(F)-B^0\le
                      \frac{3\log3}{2}P_n^*(F)+o(1).
 \end{split}}                                                       \tag{2}
$$
The first equality holds also for signed tests with $|F|\le1$.
The inequalities use positivity. The interval of ratio three
appears because a unit change of grade multiplies a dilation
by exactly three. One cannot simply differentiate the first
formula to obtain a pointwise interval law.

Two useful choices have explicit shorter-time terms.

* If the test uses only the last l bits, let p be its mean on
  independent fair bits.
* If the test uses only the endpoint modulo M, with
  $\log M=o(\sqrt n)$, let p be its mean under $\omega_M$
  in [TERMINALS §6](TERMINALS.md). For $M=3^e m,\ 3\nmid m$,
  the residue is uniform modulo m and independently distributed
  modulo $3^e$ as $\sum_{i=1}^e3^{i-1}2^{-S_i}$ with $S_i$
  the sum of i independent positive gaps, each with mass $2^{-g}$
  at g. Powers of two are inverted modulo $3^e$.

In both cases
$$
                         A^0,\ B^0=\Phi(b/a)p+o(1).               \tag{3}
$$
Indeed $\log Y/\sqrt n$ has asymptotically the normal law with
mean b and variance $a^2$, in uniform distribution-function
distance. The tests at date u have period at most $2^u M$
using $M=1$ for a bit test. Their period means are p or
$p+o(1)$ by TERMINALS §6. On $Y\ge n 2^u M$, averaging the
periodic test on the indicated intervals costs $O(1/n)$ by
partial summation. At $Y<1$ both terms vanish. The intermediate
Y cost $o(1)$ in probability and the terms are bounded there.

To deduce (1) at $b=0$, use $F(y)=\mathbf1_{y\equiv8\ (9)}$.
Its mean under $\omega_9$ is $22/63$, by two geometric gaps
summed modulo six. Explicitly the nine probabilities in order
starting at residue zero are
$$
                  (0,8,16,0,11,4,0,2,22)/63.
$$
The standard pair contributes zero to $P_n^*$. In any other
component the first t odd count from the minimum satisfies
$q_t\ge\rho t$ since the states never fall below the minimum
and odd departures multiply by at most $5/3$.
Among the first t departures there are at least $2q_t-t-1$
occurrences of two consecutive odds, each giving an endpoint
congruent to $-1\bmod9$ by the affine formula $(9x+5)/4$.
At $b=0$ the Gaussian weights in $P_n^*$ decrease, so partial
summation gives
$$
       (2\rho-1)d_E/2-o(1)\le P_n^*(F)\le d_E/2+o(1)
$$
since omitting the first u dates costs $o(1)$. This proves (1).

## 3. Exact interval transport

Write $L=\log3$ and use either of the functions
$$
 g_A(t)=L^{-1}\mathbf1_{-L<t\le0},\qquad
 g_B(t)=e^t\mathbf1_{t\le0}.
$$
We apply the recursion to
$\sum_{x\ge1}F_n(x)g(\log(x/X))/x$.
For $u\le j<n$, $m=n-j$ and $y>0$ put
$$
  W_j(y)=\sum_{q=0}^{m-1}\pi_{m-1}(q)
       g\big(\log(y/X)+m\log2-(1+q)L\big),\qquad
       \pi_t(q)=2^{-t}\binom tq .
$$
The initial term after $n-u$ splittings is $A^0$ or $B^0$.
The remaining sum is exactly
$$
 \sum_{j=u}^{n-1}\sum_{x\ge1} F_j(x)
   \left[\frac{3\mathbf1_{x\equiv2\ (3)}}{2x-1}W_j(x-1/2)
                        -\frac1{2x} W_j(x)\right].                \tag{4}
$$
To check this, use the two possible preimages $2x,(2x-1)/3$.
The first produces a half weight at scale $X/2$.
For the odd one add and subtract the half weight at scale
$3X/2$ and retain the argument shift by $1/2$ in the actual
term. Iterating the two fair continuations over $m-1$ steps
gives (4), with one additional odd step in the forcing.
Everything is finite. In particular the nonzero x in (4)
lie below $X(3/2)^n+1$, so only $O(n)$ binary octaves occur.

We need two bounds. For $i\ge0$, let $D_i=[2^i,2^{i+1}]$ and
$D'_i=[2^i-1/2,2^{i+1}]$. Variation below is on the real
interval, including jumps with their chosen values. Uniformly
in i and n,
$$
       \sum_{u\le j<n}
           \big(\sup_{D'_i}|W_j|+\operatorname{Var}_{D'_i} W_j\big)
                                  \ll 1 .                         \tag{5}
$$
Also for fixed $y>0$, in the aligned case $g_A$,
$$
        \sum_{u\le j<n}
        \left|W_j(y)-\frac1{a\sqrt N}
                \phi\left(\frac{\nu(j-J)}{a\sqrt N}\right)\right|
                                   =o(1).                         \tag{6}
$$

For a proof of (5) define
$\ell=\lceil(\log(y/X)+m\log2)/L\rceil$.
For $g_A$ only $q=\ell-1$ occurs. On $D'_i$ the possible
values of $\ell$ are within a fixed constant of
$(i\log2-\log X+m\log2)/L$. For $g_B$ write $q=\ell-1+d$
with integer $d\ge0$. The coefficient of each resulting
binomial mass is at most $3^{-d}$, and its variation over a
piece with constant $\ell$ is at most this as well.
There are boundedly many pieces. It therefore suffices to
sum the bound for the binomial mass, with the factor $3^{-d}$
in the second case. For fixed d, putting
$t=(\log X-i\log2-dL)/\nu$, the binomial point bound gives
$$
 \pi_{m-1}(\ell-1+d)\ll m^{-1/2}\exp(-c(m-t)^2/m).
$$
Here $\ell-1+d-(m-1)/2=\nu(m-t)/L+O(1)$.
The sum over $m\ge1$ is bounded uniformly in real t.
For large positive t, on $[t/2,2t]$ sum a Gaussian of width
$O(\sqrt t)$ with prefactor $O(t^{-1/2})$, and on each
outer part use exponential tails. For t bounded above the
same exponential tail suffices. Summing d proves (5).

For (6), at $|j-J|\le D\sqrt N$ and fixed y the local binomial
formula gives
$$
     \pi_{m-1}(\ell-1)
       =\frac2{\sqrt N}\phi\left(\frac{\nu(j-J)}{a\sqrt N}\right)
                                +O_{D,y}(1/n)
$$
by rounding the argument, using evenness of $\phi$ and
replacing $m-1$ by N in the scale. The preceding Gaussian
bound at $t=N+O_y(1)$ discards the remaining j as D
grows. Since $2/L=1/a$, this proves (6).

## 4. A uniform tail for arbitrary observations

For any $I\ge1$, restricting (4) to $x\ge2^I$ costs
$$
                         O_N(I^{-N}+n^{-N})                       \tag{7}
$$
for every N. To prove this first replace $W_j(x-1/2)$ by
$W_j(x)$ on the octave of index i. The total error there
is $O(2^{-i})$ by (5), since the intervals $[x-1/2,x]$
are disjoint for distinct integers x.

The remaining coefficient is $b(x)W_j(x)$ with
$b(x)=3\mathbf1_{x\equiv2\ (3)}/(2x-1)-1/(2x)$.
For $j\ge r=\lfloor i/4\rfloor$ and $j-l\ge r$, the test
$F_j(x)$ is readable from $T^r x$. Apply TAO (1) as in
[TERMINALS (5)](TERMINALS.md), then partial summation
with W. This costs $O_N((1+i)^{-N})$ on the octave after
summing j via (5).

By the choice of u, $j-l\ge j/2$. For $j-l<r$, use the same Tao
bound on pieces of length $2^{j-l}$ and a shorter remainder.
The cost at that date before the W factor is
$O_N((1+j-l)^{-N}+2^{j-l-i})$. Since $j-l\ge n^{1/8}$ and
$i>4(j-l)$, this sums to $O_N(n^{-N})$ over the $O(n)$
octaves after increasing the exponent. This proves (7)
for the stated range of u.

## 5. The aligned and uniform intervals

For $g_A$ truncate at fixed I in (4). Use (6) at each fixed
x and $x-1/2$. For one start x and the least member $m_C$
of its component, the paths match after a fixed shift.
The test labels agree on matched windows after finitely
many steps beyond the beginning of the l-bit window.
Dropping a fixed number of dates and shifting the Gaussian
weights by a fixed number cost $o(1)$, uniformly in F.
The same reasoning as in TERMINALS §5 groups the coefficients
$b(x)$ in sum norm into $\nu d_C$ before the cutoff is removed.
This proves the first relation of (2).

For $g_B$ we use positivity to compare the late term with the
aligned interval law, without assuming cancellation of a
rotation against an arbitrary test. For each fixed I let
$$
      S_{I,n}=\{T^j x:1\le x<2^I,\ 0\le j\le n\}.
$$
In (4) for any test restricted to terminal states outside
$S_{I,n}$, the entire forcing is $O_N(I^{-N}+n^{-N})$ by (7).
For either interval law, its shorter-time term on $S_{I,n}$
is $o_I(1)$ uniformly in the test. Indeed at most
$2^u |S_{I,n}|$ integers can map there after u steps.
Discard $1\le Y<n^3 2^{u+I}$ by the normal estimate in (3).
The remaining probability cost is $O(n^{-2})$, and $Y<1$
costs zero. Thus $B_n(F)-B^0$ differs from $B_n$ restricted
to this finite trajectory set by at most
$O_N(I^{-N})+o_I(1)$.

Split $[1,X]$ into the intervals
$(X3^{-r-1},X3^{-r}]$ for $r\ge0$. On the r-th interval
the uniform mass of the restricted nonnegative test lies
between $L3^{-r-1}$ and $L3^{-r}$ times its normalized
reciprocal sum there. For each fixed r this latter sum
differs from $P_n^*(F)$ by at most $O_N(I^{-N})+o_{I,r}(1)$.
In fact (2) for A applies at $b-rL/\sqrt n$, with N changed
by $O_r(1)$, so the new Gaussian weights differ in sum norm
by $o_r(1)$. Moreover the
part outside $S_{I,n}$ has only the shorter-time contribution
up to the tail (7). On $S_{I,n}$ that contribution is
negligible as just shown. The omitted uniform mass of shells
with $r\ge R$ is at most $3^{-R}$. Keep finitely many shells,
let n grow, and then increase I and R. Summing the geometric
bounds proves the second line of (2).
