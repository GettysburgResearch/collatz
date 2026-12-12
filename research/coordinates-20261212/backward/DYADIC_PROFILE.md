# The harmonic dyadic trace with and without integer samples

**PROPOSED written theorem**, conditional on the inputs to
[SURVIVAL](../section/SURVIVAL.md), including (S) and the
one-extra-trit estimate of [MARKED](../section/MARKED.md).
Use $D\ge1$, $L=3^D$ and **fixed** q prime to six. Rescale
the fold of [PROFILE](../section/PROFILE.md) by setting
$$
 U(t)=U_D^q(t/q)
   =q^{-1}\sum_{a<q}(B_D-B_0)((t+2La)/q).
$$
In the finite sum $0\le a<q$. Use period $2L$ for U and
write $\langle n\rangle$ for the average over $2La/n$,
$0\le a<n$. Thus $U\langle n\rangle=(B_D-B_0)\langle qn\rangle$
without a coprimality condition on n. Use the positive source
s of [SHALLOW](../section/SHALLOW.md) and write
$g_i(x)$ for the i-th gap of $x\in X_q$, $t_i=\sum_{l\le i}g_l$.
The odd states are $S^i x$ and
$c_i(x)=\prod_{j<i}3S^j x/(3S^j x+1)$.

Let $n_b$ be the time of the b-th one on an independent
sequence of fair bits, starting time at one. Set
$$
 \gamma=\log_2 3,\quad R_b=n_b-\gamma b,\qquad
 \mathcal B_h(z)=\sum_{b=1}^h\Pr(R_b\le z).
$$
Thus every summand is the probability of at least b ones
in $\max(0,\lfloor z+\gamma b\rfloor)$ fair tosses. Use
either the constant $\omega=1$ or
$$
 \omega_N(t)=1-\frac1{N^2}\left|\sum_{r=0}^{N-1}e(rt)\right|^2,
 \qquad e(t)=\exp(2\pi i t),
$$
where N is any power of two at least $(D+2)^2$. Then
$$
 \boxed{\displaystyle
  \sum_{k\ge1}(\omega U)\langle2^k\rangle
    =\frac1q\sum_{x\in X_q}s(x)\sum_{i=1}^D c_i(x)
           \sum_{a=0}^{g_i(x)-1}
                 \mathcal B_{D-i}(\log_2 S^i x+a)+O_q(D).}       \tag{1}
$$
The constant is independent of N. In particular the two tests
differ by at most $O_q(D)$, even though $\omega_N$ deletes
**every** integer. The expression with a general dyadic N,
including $N=2$ for half the weight in
[OFF_INTEGER](OFF_INTEGER.md), is given in (8) below.
The subsequent [FAIR_CONTINUATION](FAIR_CONTINUATION.md)
combines (1) with the other parts of the prime multiplier.

## 1. Removing the fair outer bits

We always have $0\le\omega\le1$ and its total variation on a
unit interval is $O(1)$. Indeed for $\omega_N$ use the
derivative bound $O(N)$ at distance $u\le1/N$ from an
integer and $O(1/(Nu^2)+1/(N^2u^3))$ at $1/N\le u\le1/2$,
by the sine quotient. By [OFF_INTEGER §§1,4](OFF_INTEGER.md),
U has variation and integral of its absolute value $O_q(L)$
on the period. Therefore $\omega U$ also has variation
$O_q(L)$, by bounding the supremum of $|U|$ on each unit
interval by its integral and variation there. Its average
vanishes. In fact averaging U over the L shifts by multiples
of two gives zero since the $qL$ shifts before rescaling
include all trit translates of each term. This averaging is
unchanged by the weight. Consequently the series in (1)
converges absolutely and it suffices to include grid sizes
$2^{k+1}$ for
$$
                   0\le k\le T=\lfloor\gamma D\rfloor
$$
at a total cost $O_q(1)$ by ordinary grid quadrature.

For a fair word e of k bits write
$F_e(y)=\beta_e+A_e y$ as in
[DYADIC_TOWER §1](DYADIC_TOWER.md) with outer map first,
$b=\#1(e)$ and $A_e=3^b2^{-k}$. Set
$$
 h=(D-b)_+,\qquad Q=q3^{(b-D)_+},\qquad Q'=q3^b,\qquad
 J_e(y)=\frac{A_e y}{F_e(y)+1/3},\qquad
 f_e(y)=J_e(y)\omega(qF_e(y)).
$$
Write $M^{[h]}(y)=K^{[h]}(y,y)/y$,
$g(y)=G(y)/y$. The depth-zero function uses no trits.
With $Y_m=\{r/m:r\in\mathbb Z_{>0}\}$, we have
$$
 (\omega U)\langle2^{k+1}\rangle=
  \tfrac12\,\mathbb E_e\left[
      \frac1Q\sum_{y\in Y_Q} M^{[h]}(y)f_e(y)
     -\frac1{Q'}\sum_{y\in Y_{Q'}}g(y)f_e(y)\right].             \tag{2}
$$
Impose a common upper cutoff $F_e(y)\le Y$ and then let
Y grow. Indeed the fold and grid together sample all
positive $v=r/(q2^k)$, with weight $\omega(qv)$, and the
first trit test acts at v. Exposing e in the stationary
series gives $y=(v-\beta_e)/A_e$. Of the original trits
$\min(b,D)$ give the divisibility needed for the first
grid in (2), contributing the factor $3^{\min(b,D)}$ to
the trit density. The rest test the independent series at
y. Subtracting the depth-zero fold gives the second grid.
Only positive y contribute and the remaining multiplier
is exactly $J_e(y)$.

## 2. The initial harmonic background

Use M and r from SHALLOW, and write $M(y)=M(y,y)$.
Replace $M^{[h]}$ in the first sum in (2) by M for
$h\ge1$, keeping $M^{[0]}=g$ otherwise. We claim the
resulting differences have total absolute cost $O_q(D)$
after summing k and averaging the words. All estimates will
be uniform in the common cutoff.

On a large octave $[2^m,2^{m+1})$ M uses $l=O_q(m^\epsilon)$
trits for a fixed $\epsilon<1$, and its supremum plus
variation in y with the trits held fixed is
$2^{-m+o(m)}$. Moreover
$$
             \int M(y,z)\,dz
                  =\frac{1+O((1+m)^{-5})}{y}.
$$
For g we can use $1/y$ at cost $O(2^{-m/2})$ per octave
after grid normalization. Bounded y costs $O_q(1)$ in all,
as $G(y)\le2y$, M is bounded and the grid denominators
are at least one.

For $m\ge16(k+1)$ group each grid by the numerator modulo
$2^k$ and, for M, also modulo $3^l$. In a fixed class
the periodic factor in $f_e$ is constant, since on every
grid of denominator $q3^s$ here its phase increments by
$3^{b-s}/2^k$ per numerator. The mean of the factor is
the **same** on each of these grids and independent of
the trit class. Ordinary progression summation against
$J_e$, increasing with values in $[0,1]$, now compares
both terms with this common mean times the integral of
$J_e(y)/y$. The cost is
$$
          O_q((1+m)^{-5}+2^{k-m+o(m)}),
$$
by summing supremum and variation over the residue classes.

For $m<16(k+1)$ the crude bound $O_q(1)$ per octave follows
from the same estimate without the periodic weight. This
suffices when $b>3k/5$, since the probability of that event
decays exponentially in k. Otherwise $A_e\le 2^{-c k}$
for an absolute $c>0$. Use only the trit classes, comparing
both terms with the integral of $f_e(y)/y$. Its additional
periodic factor has variation $O_q(1+2^m A_e)$ on the octave.
This gives a cost
$$
          O_q((1+m)^{-5}+2^{o(m)}(2^{-m}+A_e)).
$$
Summing over the indicated m bounds the cost by $O_q(1)$
per k on these words. This proves the claim in all cases.

## 3. Partial gaps from an odd source

Extend $s(y)=\sum_{a\ge0}r(2^a y)$ to all of $Y_q$ as in
SHALLOW. We use the moment bounds
$$
 \sum_{y\in Y_q}s(y)\ll_q1,\qquad
 \sum_{x\in X_q}s(x)(1+\log^+x)^2\ll_q1 .                       \tag{3}
$$
In fact the sum of r on the m-th octave is $O_q((1+m)^{-5})$
by the trit mean and variation bounds of §2. For the mean
of $r=VM-M$ use the same estimate on the two changed
arguments, where the two harmonic contributions to VM are
each $1/(2y)$. The odd input counts every r once and all
inputs together count it at most $1+\log_2(qy)$ times.
This proves (3). Also
$$
             t_D(x)\le D\log_2(3+q)+\log_2(qx)                  \tag{4}
$$
since $3m+q\le(3+q)m$ for each positive numerator m.

For $h\ge1$, decompose the first sum of (2) after the
subtraction in §2. With $f=f_e$ including the upper cutoff,
set
$$
           T_i(f,x)=c_i(x)\sum_{a=0}^{g_i(x)-1} f(2^a S^i x).
$$
We have exactly
$$
 \begin{aligned}
   \sum_{y\in Y_q}(M^{[h]}(y)-M(y))f(y)
     ={}&\sum_{y\in Y_q}s(y)f(y)
        +\sum_{x\in X_q}s(x)\sum_{i=1}^{h-1}T_i(f,x)\\
       &+\sum_{x\in X_q}(g(x)-M(x))T_h(f,x).                    \tag{5}
 \end{aligned}
$$
Indeed expand the one-bit recursion of
[UNSMOOTHED §1](UNSMOOTHED.md) through the doubling
predecessors at each y. The term at $2^a y$ vanishes in
the limit by fixed-depth decay. If $y=2^a u$ for odd
numerator u, the odd predecessors in this expansion are
exactly x with $Sx=u$ and $g_1(x)>a$, each weighted by
$c(x)$. They use $M^{[h-1]}$ at x. For M the same expansion
subtracts $s(y)$. On the odd inputs
$M^{[h-1]}=\mathcal V^{h-1}g$ and $\mathcal V M=M+s$ by
SURVIVAL. Iterating gives (5). These expansions are
absolutely convergent at finite terminal cutoff by the
stationary identity and monotone iteration for M.

## 4. The endpoint estimate with an oscillating test

The first sum of (5) costs $O_q(1)$ per k by (3).
We show that the last sum of (5) costs $O_q(D)$ in all,
including the average and sum in (2). The multiplicity
of the final gap requires care. Work first on an input
octave $X=2^m\le x<2X$ for m large. Put
$$
             u=\lfloor m/128\rfloor,\qquad l=\lfloor m/1024\rfloor .
$$
On this octave we may replace $g-M$ by $(1-\rho_l)/x$
at absolute sum cost $O_q(m^{-3})$ before testing, by
[SURVIVAL (6)](../section/SURVIVAL.md). The same proof
uses the indicated smaller linear trit depth since it
still exceeds the SHALLOW cutoff on this octave. Here
$\rho_l$ is the l-trit density of the stationary series.

**Dates $h>u$.** Sum (2) over its words and k at each
$h=D-b>u$. The resulting test $f_h$ on the endpoints has
absolute value at most one since
$$
                \tfrac12\sum_{k\ge b}2^{-k}\binom{k}{b}=1.
$$
For *arbitrary* such tests we have
$$
 \sum_{u<h\le D}\left|
     \sum_{x\in X_q\cap[X,2X)}(g(x)-M(x))T_h(f_h,x)
                      \right|\ll_q (D+m)m^{-3}.                  \tag{6}
$$
To verify this, take arbitrary signs on the dates and use
(4), so even before cancellation the combined test is
bounded by $C_q(D+m)$. The replacement by $1-\rho_l$
therefore gives the stated error. Telescope this trit
factor through $0\le j<l$ and apply the one-trit argument
of SURVIVAL §§2–3. We specify the test to check that the
whole partial gap can be retained.

At the lifted input w with $S^j w=x$, the new test, after
incorporating $c_j(w)$, is the signed sum of
$$
             c_{h+j}(w)
              \sum_{a<g_{h+j}(w)} f_h(2^a S^{h+j}w)
$$
over these h. As there, discard $t_j(w)>u$ by the
exponential trit-weighted tail, and at fixed remaining
$t_j$ move to the input octave of scale $X2^{t_j}/3^j$.
The scale is at least $X/3^l$. The endpoint moves and
the replacement of the early survival factors cost
exponentially little after division by $C_q(D+m)$, exactly
as in SURVIVAL (8). In detail the displacement relative
to the octave is $O((3/2)^j/X)$, and outside the fair tail
$t_u(w)>4u$ the first u gaps keep the input above
$(X/3^l)2^{-4u}$ up to an absolute factor, so $1-c_u(w)$
is exponentially small. The bound (4) also holds with
$D+l$ and the moved input in place of D and x, changing
only the constant. Since $h+j>u$, both the final gap and
its endpoint are determined by $S^u w$ after that early
part. The normalized test thus depends only on
$(t_j,t_u,S^u w)$, with the smooth initial reciprocal
weight handled by partitioning the octave. The comparison
of SURVIVAL §3 applies with these lengths. Its period and
endpoint errors are exponentially small because
$2^{4u}\ll (X/3^l)^{1/2}$, and the one-trit error saves
every power of m since $u\asymp m$. Including the
$O(m)$ trit increments and possible $t_j$ marks then
gives (6).

The same averaging of the tests handles bounded inputs
without cancellation, costing $O_q(D)$ by (4).

**Dates $1\le h\le u$, with $k\le m/8$.** Work with a
single word e of (2). The replacement error above is
$O_q(m^{-2})$ now by (4) at date h. Discard $t_h>m/2$
at exponentially small cost. For the density factor use
the joint numerator period dividing
$2^{\lfloor m/2\rfloor+1}3^l$ as in
[PROFILE §4](../section/PROFILE.md), giving a bounded
multiple of the fair tail since the independent trit
mean is one.

Each remaining word through h odd gaps of total t occurs
on one progression of numerator spacing $2^{t+1}$. The
numerator of $2^a S^h x$ advances by $2^{a+1}3^h$ on it.
The factor $\omega(qF_e(2^a S^h x))$ therefore has period
dividing $2^k$ in the progression index. It is independent
over complete periods of $1-\rho_l(x)$, whose mean is
zero. The partial sums of the product cost $O(2^k3^l)$
using $\rho_l\ge0$. On this progression $c_h(x)/x$ is
a decreasing reciprocal bounded by $1/X$, $J_e$ increases
and the cutoff is an interval. Thus summation by parts
costs $O(2^k3^l/X)$ per word and a. There are at most
$O(2^{m/2})$ words and $O(m)$ values of a, so this is
exponentially small in m in all. Summing the octave
estimates costs $O_q(1)$ per k.

**Remaining dates $1\le h\le u$ with $k>m/8$.** Then
$k>16h$ and $b=D-h>D-k/16>0.9D$ since $k\le T$.
The probability is $O(e^{-cD})$ for each k by the
binomial tail. Use (4) directly and the bounded harmonic
mass per octave, with $m<8k=O(D)$. This absorbs all the
remaining costs. Together with (6) this proves the
claimed bound on the last sum of (5). All bounds allow
the upper cutoff to grow, by the summable estimates on
the grouped octaves.

## 5. The kernel and the deletion of the integer samples

For $h\ge0,\ y>0$ define
$$
  \mathcal K_h^\omega(y)=
       \tfrac12\sum_{k\ge0}
          \mathbb E_e\left[1_{b<h}J_e(y)\omega(qF_e(y))\right].
                                                                    \tag{7}
$$
The series converges, even using $J_e\le1$, by the sum
on each b in §4. We may include $k>T$ in the contribution
of the middle sum in (5) at cost $O_q(D)$. Indeed for
$y=2^a S^i x$, $t=t_i-a$ and $b<D-i$,
$$
  c_i(x)J_e(y)
       \le \min(1,3c_i(x)A_e y)
       \le \min(1,3\cdot3^D 2^{-k-t}x).
$$
Above T its sum is $O(1+\log^+x)$ per endpoint. Now use
(3) and (4). We have proved for every weight considered,
even for small dyadic N,
$$
 \sum_{k\ge1}(\omega U)\langle2^k\rangle
    =\frac1q\sum_{x\in X_q}s(x)\sum_{i=1}^D c_i(x)
            \sum_{a<g_i(x)}\mathcal K_{D-i}^\omega(2^a S^i x)
            +O_q(D).                                               \tag{8}
$$

In particular, for $\omega(t)=1-\cos(2\pi t)=2\omega_2(t)$,
use twice the same formula. For this weight
$$
 c\min(h,\log^+y)-C\le \mathcal K_h^\omega(y)
                        \le C(1+\min(h,\log^+y)).                  \tag{9}
$$
The upper bound follows from (7) using either the sum
on b or $J_e\le\sqrt{3 A_e y}$ and
$\mathbb E\sqrt{A_e}=((1+\sqrt3)/(2\sqrt2))^k$.
For the lower bound take $2\le k<h$ with $3^k\le y$.
Then $J_e\gg1$ for every e since $\beta_e\le (3/2)^k$
and $A_e y\ge 2^{-k}y$. Conditional on all but the
outermost two bits, the words 01 and 10 give outputs
differing by $1/4$. Since q is odd their two weights
sum to at least $2-\sqrt2$.

For $N=2^M\ge(D+2)^2$ the periodic factor in (7) can
be replaced by one at total error $O_q(D)$ in (8).
To see this, first use $k\le T$. Condition on all but the
outermost $l=\min(M,k)$ bits. At any fixed number of ones
in these l bits the possible outputs on a fixed input
have equal slopes and distinct offsets modulo one on
the grid of step $2^{-l}$. Indeed the offsets are
$I/2^l$, and $3^b x+I\equiv0\bmod2^l$ fixes exactly the
input residue realizing this word in physical order, with
b here the number of ones in these l bits. Full
divisibility forces the earlier divisibilities since
the successive numerator multipliers are odd. Thus
coincident offsets at fixed b would force the same
parity word. Multiplication by q permutes the grid.
For any real t,
$$
        \sum_{r<2^l}(1-\omega_N(t+r/2^l))
                     =1-\omega_{N/2^l}(2^l t)\le1
$$
by expanding the square, also for $N/2^l=1$.
Consequently the expected deletion at k is at most
$(l+1)2^{-l}$, uniformly in the input. Summed through T
this is $O(1)$, as $2^M\ge(D+2)^2$. Apply (3)–(4)
again and use the same tail beyond T on both sides.

## 6. A bounded-error renewal estimate

In the case $\omega=1$ reverse the k bits in (7) into
physical order. For the fair clock used in the statement,
put $V_b=\sum_{i=1}^b 2^{n_i-1}/3^i$. Then
$$
             \mathcal K_h^1(y)=\sum_{b=1}^h
                                      \mathbb E\frac y{y+V_b}.
$$
Indeed the extra factor $1/2$ marks one further one at
time $k+1$, and its contribution converts $J_e$ to the
displayed fraction.

We claim
$$
       |\mathcal K_h^1(y)-\mathcal B_h(\log_2 y)|\ll1             \tag{10}
$$
uniformly in h and y. First, for every real interval I,
$$
                 \sum_{b\ge1}\Pr(R_b\in I)\ll1+|I| .            \tag{11}
$$
For a unit interval stop at its first visit. The expected
number of subsequent visits is bounded by
$\sum_{j\ge1}\Pr(R_j\le 1)<\infty$, using independence
and the positive drift $2-\gamma$ with exponential lower
tail. Cover a longer interval by unit intervals.

Write $z=\log_2 y$, so $V_b=\tfrac12\sum_{i=1}^b 2^{R_i}$.
On $R_b>z$ the error in replacing $y/(y+V_b)$ by the
indicator is at most $2^{1+z-R_b}$, summable in
expectation by (11). On $R_b\le z$ use the bound
$$
        \sqrt{V_b/y}\le
         2^{(R_b-z)/2}\sum_{r=0}^{b-1}
                                  2^{-(R_b-R_{b-r})/2}.
$$
At fixed r condition on the last r increments, of sum A,
independent of $R_{b-r}$. Over all $b>r$ the expected
first factor on $R_b\le z$ costs $O(1)$ uniformly in A
by (11) at the shifted threshold $z-A$. The other factor
has expectation
$$
     \mathbb E\,2^{-A/2}
        =\left(\sqrt3\,\mathbb E 2^{-n_1/2}\right)^r
        =\left(\frac{\sqrt3}{2\sqrt2-1}\right)^r,
$$
geometrically summable. This proves (10), hence (1) by
(3)–(4) and (8).
