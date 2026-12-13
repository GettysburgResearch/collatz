# Two sides of one Fourier series

**PROPOSED written theorem.** A series on a circle has different
tests on the two sides of zero. From one side, its logarithmic
growth detects every failure of positive Collatz. From the other
side, there is always at least logarithmic growth, by the elementary
lower bound for the odd proportion on the negative integers.
This also proves that the uniform mixed Fourier estimate of
[JOINT](JOINT.md) has the right order, as detailed in §7.

**Prior work.** Our $C_h$ are exactly the constants $G_h$ of
[Wren and Weaver, Paper 95](https://rstation.ai/problems/collatz/papers/95)
as normalized in
[PR 229, Profile (3)](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/symbolic/Symbolic63Profile.md).
That note already proves nonvanishing and uses the two sides of
zero, with [Octave](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/OCTAVE.md)
for the equivalence. Compare
[Balance](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/weights/BALANCE.md)
and the signed raw-date expansion in
[Profile Energy (2)](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/weights/PROFILE_ENERGY.md).
Here we give another derivation for smooth windows with a
single factor-three average, the explicit formula (2) with
no component density input, and the mixed sharpness application
(12). For (12) alone, Profile's nonvanishing can be used directly
instead of §§2–6.

We use the [joint series](README.md), the real density in
[PR 229, DENSITY](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md)
and [the one-trit bound](../harmonic/TAO.md) from
[Tao, Proposition 7.3](https://arxiv.org/pdf/1909.03562v7).
The decoding in §3 is related to
[PR 233, CLOCK_ATOM](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/CLOCK_ATOM.md)
and
[PR 232, DYNAMICS_SOLENOID](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/grid/DYNAMICS_SOLENOID.md).
We contrast odd and even representatives, sum over *all* trit
depths and use the terminal sign to justify the reordering.
Compare [PR 233, FREQUENCIES](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/FREQUENCIES.md)
for a different potential with exact cancellation on each family.

## 1. Statement

Put $e(x)=\exp(2\pi i x)$ and use the notation $F_s$ of JOINT.
For odd integers h, positive or negative, form
$$
 B_s(h)=F_s(h/2,h/2)
 =\mathbb E e(3^s hR/2-\{3^s hZ/2\}_3),\qquad
 C_h=\sum_{s\in\mathbb Z} B_s(h).
$$
Use conjugation for negative h. These sums are absolutely
convergent with $\sum_s|B_s(h)|\ll1$ uniformly, by JOINT §2
and shifting s to remove powers of three. Thus $C_{3h}=C_h$.
For even nonzero h the analogous sum is zero by JOINT (6).

Choose any nonnegative smooth w compactly supported in $(1,2)$
of integral one. Write $\widehat w(v)=\int e(vu)w(u)\,du$,
$\gamma=\log_2 3$, $\alpha=1/\gamma$, $\nu=\log2-\tfrac12\log3$,
with unmarked logs natural. Take $\sigma=\pm1$ and define for
integers $N\to\infty$
$$
 L_N^\sigma=-\frac1\gamma\int_0^\gamma
        \sum_{h\ {\rm odd}} C_h
             \widehat w(\sigma h\,2^{-N-b-1})\,db .
$$
Each sum here is absolutely convergent by smoothness. The
quantities are real. We claim
$$
 \boxed{\begin{aligned}
    L_N^+&=o(N) &&\text{under positive Collatz},\\
    \liminf_N L_N^+/N&>0 &&\text{if any positive integer fails},\\
    \liminf_N L_N^-/N&\ge (\alpha-1/2)(2\alpha-1)>0
                                      &&\text{in either case}.
 \end{aligned}}                                                    \tag{1}
$$
Both are $O(N)$. In particular **some $C_h$ is nonzero**.
We do not identify a specific h or prove the upper bound
$L_N^+=o(N)$ unconditionally.

For more precision use
$$
 T_\sigma(x)=\frac{3^e x+\sigma e}{2},\quad e=x\bmod2,\qquad
 E_j^\sigma(x)=2(T_\sigma^j x\bmod2)-1,\qquad
 U_N^\sigma(x)=\frac1N\sum_{j=0}^{N-1} E_j^\sigma(x)
$$
on positive integers. Here $T_-$ gives the absolute values of
the ordinary signed shortcut map on negative inputs. Let f be
the real density from DENSITY, zero on the nonpositive axis.
For fixed $M\ge3$ we will prove
$$
 \boxed{\displaystyle
 \frac{L_N^\sigma}{N}
  = \sum_{p>0\ {\rm odd}} f(p) U_N^+(p)
      +\frac{\nu}{\log3}\frac1{\log M}
           \sum_{M<x\le M^2}\frac{U_N^\sigma(x)}x
      +O(1/\log M)+o_M(1).}                                      \tag{2}
$$
The big-O constant is independent of M and N. The first term
uses positive orbits for **both** signs. It comes from small
perturbations of the stationary density at fixed integers.

This implies (1). For each fixed x, $\liminf U_N^-(x)\ge2\alpha-1$
since $1\le T_-^N x\le3^q x/2^N$ for q odd departures.
On the positive side $U_N^+(x)\to0$ if x reaches one. For
every other x all the states are at least three, and each odd
step multiplies by at most $5/3$. Hence
$\liminf U_N^+(x)\ge 2\log2/\log(10/3)-1>0$. The weights f(p)
are positive and summable by DENSITY, and a failing integer
would give a failing odd one. Take limits first in N, then in M,
using $\nu/\log3=\alpha-1/2$.

## 2. Reading the series on a circle

Use the circle $\mathbb R/2\mathbb Z$ with ordinary length measure.
For $s\ge0$ put $X_s=3^sR\bmod2$. For $s=-j<0$ let $y_0$ be the
even lift of Z modulo $3^j$ taken modulo $2\cdot3^j$ and set
$$
                       X_{-j}=(R-y_0)/3^j\bmod2.
$$
The h-th character $\mathbb E e(hX_s/2)$ is exactly $B_s(h)$.
Use the period-two kernel $K_\delta$ obtained by periodizing the
density of $-\sigma\delta u$ with u of density w. Write
$\delta=2^{-N-b}$. Fourier expansion gives
$$
 L_N^\sigma=\frac1\gamma\int_0^\gamma
   \sum_s\mathbb E\big[K_\delta(X_s-1)-K_\delta(X_s)\big]\,db .   \tag{3}
$$
Indeed the coefficient multiplier is
$(({-}1)^h-1)/2$, and the constant cancels. Interchanging
the h and s sums is justified by the uniform absolute bound
above for odd h. The **total** contribution of $s\ge0$ is
$O(1)$, uniformly in N. We prove the needed real grid bound
in §6 below.

## 3. Signed endpoints at negative indices

For a signed odd integer p let $T$ be the original shortcut
map with the plus sign, acting on all integers. Write
$e_t(p)=T^tp\bmod2$ and $q_t(p)=\sum_{0\le i<t}e_i(p)$.
For $j\ge1$ the summand in (3) at $s=-j$, before the b average,
equals
$$
 \sum_{t\ge1}\ \sum_{\substack{p\ {\rm odd}\\ q_t(p)=j}}
       (2e_t(p)-1)\int w(u) f(p-\sigma 2^t\delta u)\,du.           \tag{4}
$$

Indeed expose the outermost j geometric gaps, total length t,
in the series. The conditional real map is
$v\mapsto\beta+3^j2^{-t}v$, and $Z\equiv\beta\bmod3^j$.
In the first kernel take all odd lifts y of this residue,
in the second all even lifts. At $R=y-\sigma3^j\delta u$
the seed argument is $p-\sigma2^t\delta u$ with
$p=2^t(y-\beta)/3^j$. The Jacobian in the scaled circle
coordinate is $2^t$, cancelling the word probability $2^{-t}$.
Peel off each gap by $y\mapsto(2^g y-1)/3$. The congruence
forces integrality at each step and the result is odd.
In forward time p starts odd, has j odd departures before
date t, and y is the endpoint. The last gap can stop at any
date after the last odd departure up to and including the
next odd state. Conversely for $(p,t)$ with $q_t(p)=j$ these
gaps are uniquely determined by the odd dates, reading the
list in reverse order. This proves (4), first for the two
nonnegative sums separately. At fixed depth their total masses are finite
since each kernel is bounded.

For $1\le t<N$ the positive odd p give, summed over t,
$$
                  N\sum_{p>0\ {\rm odd}} f(p) U_N^+(p)+o(N).
$$
In fact for $N-t\to\infty$ use continuity at positive integers
and dominated convergence with $f(v)\ll(1+v)^{-2}$ for $v>0$.
Both properties are given in DENSITY. The finitely many t
within fixed distance of N cost a bounded amount per date,
and the omitted date zero is harmless. Negative p give zero
for $t<N$ by the support of w.

For $t\ge N$ put $X=2^{t-N-b}$ and $w_X(v)=X^{-1}w(v/X)$.
Replace the integral in (4) by $w_X(\sigma p)$, with **total**
absolute error over p and these t of $O(1)$. Indeed the integral
is $\int_0^\infty f(v)w_X(\sigma(p-v))\,dv$. Summing the
absolute differences of the translated kernels over p costs
$O(\min(1,v/X))$ for $X\ge1$ by the derivative and support
bounds. Integration gives $O((1+\log X)/X)$. The few smaller
X are bounded below by $1/3$ and use a constant. For $t<N$
the replacement kernel itself vanishes at every integer,
so we may extend the replacement sum down to $t=1$.

What remains is the b average of
$$
   \sum_{t\ge1} B_t^\sigma(2^{t-N-b}),\qquad
   B_t^\sigma(X)=\sum_{x>0\ {\rm odd}} E_t^\sigma(x)w_X(x),       \tag{5}
$$
where $B_t^\sigma$ is a signed sum on positive starts, distinct
from the Fourier coefficients $B_s(h)$. There is an order of
summation issue in passing from (4) to (5). We justify it in
§4 by proving absolute summability after **grouping by both
date and grade**, without claiming absolute summability over
all individual inputs.

## 4. Summing dates with the grade retained

Suppress $\sigma$ in this section. Put
$$
 \begin{split}
 A_j(Y)&=\sum_{x\ge1}E_j(x)w_Y(x),\\
 D_j(Y)&=\sum_{x\ge1}E_j(x)
  \left[\tfrac32\mathbf1_{2x\equiv\sigma\ (3)}
                   w_Y(x-\sigma/2)-\tfrac12w_Y(x)\right].
 \end{split}
$$
The names here refer only to this proof. The inverse branches
give the exact identities
$$
 \begin{split}
 B_t^\sigma(X)&=\tfrac12 A_{t-1}(3X/2)+D_{t-1}(3X/2),\\
 A_t(X)&=\tfrac12 A_{t-1}(X/2)+B_t^\sigma(X).
 \end{split}                                                       \tag{6}
$$
The same holds for arrays indexed by total grade, shifting
the whole right side of the first line up by one grade.
In the second line the halving term has no shift.
Use the sum of absolute values over grades as norm.
Uniformly in $j\ge0$, for all $a>0$ and $Y\ge1$,
$$
       \|D_j(Y)\|\ll_a(1+\log Y)^{-a},\qquad
       \|A_0(Y)\|\ll 1/Y .                                       \tag{7}
$$
Both are bounded for smaller Y and vanish for $Y\le1/4$.

Here is a verification of (7), including the sign change.
The one-trit bound [TAO (1)](../harmonic/TAO.md) applies with
any chosen residue and any interval of **signed** inputs
for the original shortcut map. For residues see TAO §3.
To use it on a signed interval, translate to a positive
one by a sufficiently large multiple of $3\cdot2^j$.
The first j parities are preserved, and the terminal shift
is the initial shift times $3^q/2^j$, determined by grade q.
It can be absorbed into the terminal test. Reflecting the
negative interval gives the same conclusion for $T_-$.

Moving the weight by $\sigma/2$ in $D_j$ costs $O(1/Y)$.
For $j\ge(\log_2 Y)/3$ apply TAO and partial summation
with any grade signs times $E_j$. One may apply it on all
initial subintervals of the support of length $\gg\sqrt Y$,
bounding shorter ones trivially. For smaller j the joint
test of grade and terminal parity has period $2^{j+1}$.
Multiplication by $3\mathbf1_{2x\equiv\sigma\ (3)}-1$
gives mean zero on a period $3\cdot2^{j+1}$ by coprimality,
so the cost is $O(2^j/Y)$. These arguments work as well
on subintervals of $[Y/2,3Y]$ with weights of supremum
and total variation $O(1/Y)$. The estimate for $A_0$ uses
the alternating parity on consecutive integers.

For every real $m=N+b$ we now have
$$
 \sum_{t\ge1} B_t^\sigma(2^{t-m})
   =\sum_{q\ge1} A_0(2^{-m}3^q)
       +\sum_{j\ge0}\sum_{q\ge1} D_j(2^{j-m}3^q).                 \tag{8}
$$
To see this, iterate (6), retaining both date t and grade.
Each ordinary fair split multiplies the scale by $1/2$
or $3/2$. The first step in $B_t^\sigma$ uses the odd
branch. A term ending at $A_0$ with q ones has coefficient
$\tfrac12\pi_{t-1}(q-1)$, where
$\pi_l(v)=2^{-l}\binom lv$ and values out of range are zero.
Its coefficient summed over t is one since
$\sum_{l\ge0}\pi_l(v)=2$ for every integer $v\ge0$.
For $D_j$ there is a direct term of coefficient one
at $t=j+1,q=1$. At $t\ge j+2$ the first and last splits
are odd, giving coefficient $\tfrac12\pi_{t-j-2}(q-2)$
for $q\ge2$. Again the sum is one.

The calculation with the right sides replaced by their
grade norms is an upper bound for the sum over t of the
grade norms of $B_t^\sigma$. Grade shifts preserve the norm.
By (7) the resulting bound is $O(1+N)$, since at $j\le m$
the geometric scales above $1/4$ cost a bounded amount per j,
and at $j>m$ the tail is summable. This proves the required
absolute convergence for the grouped sums in §3 and (8).
It also gives the bound $O(1)$ for the $A_0$ contribution.

Averaging over $b\in[0,\gamma]$ tiles the scales exactly.
For each j this gives
$$
 \frac1\gamma\int_0^\gamma\sum_{q\ge1}D_j(2^{j-N-b}3^q)\,db
          =\frac1{\log3}\int_{2^{j-N}}^\infty D_j(Y)\frac{dY}{Y}.
$$
For $j\le N-2$ we can lower the endpoint to zero for free.
All $j>N-2$ together cost $O(1)$ by (7).
Consequently (5) after averaging is
$$
     \frac1{\log3}\sum_{j=0}^{N-1} c_j+O(1),\qquad
               c_j=\int_0^\infty D_j(Y)\frac{dY}{Y}.              \tag{9}
$$

## 5. A logarithmic boundary

Uniformly in j and real $H\ge3$,
$$
 c_j=\sum_{x\le H}E_j(x)
       \left[\frac{3\mathbf1_{2x\equiv\sigma\ (3)}}{2x-\sigma}
                       -\frac1{2x}\right]
                   +O_a((1+\log H)^{-a}).                       \tag{10}
$$
Indeed the truncated expression is the integral for $c_j$
with $x\le H$, by $\int_0^\infty w_Y(v)\,dY/Y=1/v$ when $v>0$.
Use the subinterval version of (7) for $x>H$ and integrate
over $Y\ge(H-1)/2$ with one more power of saving.

Change the positive term in (10) to the odd predecessor
$y=(2x-\sigma)/3$ with $y\le(2H-\sigma)/3$. Add and subtract
the even predecessors $y\le 2H$ with weights $E_{j+1}(y)/y$.
Each such term equals $E_j(y/2)/y$. Thus (10) equals
$$
 \sum_{y\le2H}\frac{E_{j+1}(y)}y
 -\sum_{x\le H}\frac{E_j(x)}x
 -\sum_{\substack{2H/3<y\le2H\\y\ {\rm odd}}}
                  \frac{E_{j+1}(y)}y
       +O_a((1+\log H)^{-a}),
$$
absorbing $O(1/H)$ for the changed boundary. Average over
$0\le j<N$. Replacing each $E_{j+1}$ average by $U_N$
costs $O((\log H)/N)$. We obtain
$$
 \frac1N\sum_{j<N}c_j
   =\sum_{H<y\le2H}\frac{U_N(y)}y
      -\sum_{\substack{2H/3<y\le2H\\y\ {\rm odd}}}
                  \frac{U_N(y)}y
      +O\left(\frac1{\log H}+\frac{\log H}N\right).
$$
Finally average over $M\le H\le M^2$ with $dH/(H\log M)$.
The intervals yield factors $\log2$ and $\log3$ on
$M<y\le M^2$ divided by $\log M$, with $O(1/\log M)$
from the two fixed-ratio boundary bands. In this window
the odd sum equals half the full sum to within
$O(1+(\log M)/N)$ before division, since
$U_N(2x)=U_N(x)+O(1/N)$ and moving both ends by a factor
two costs $O(1)$. Hence the coefficient of the full sum
after averaging is $\nu/\log M$. Together with §§3–4
and the bound in §6, this proves (2).

## 6. The real grid

Here we prove for every $a>0$,
$$
 \sup_{u\in\mathbb R}
 \left|3^{-s}\sum_{m\in\mathbb Z}(-1)^m f((m+u)/3^s)\right|
                   \ll_a (1+s)^{-a},\qquad s\ge0.                \tag{11}
$$
This bounds the difference of the two folded real densities
in (3) for $s\ge0$ even before smoothing.

We spell out the regularity needed from
[PR 229, DENSITY §1](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md),
since pointwise convergence of Riemann sums alone would
not justify summing the errors. Let $P_i(x)$ be the average
of f on $(x-2^{-i},x]$. In DENSITY (2)–(3) the differences
$P_{i+1}-P_i$ are sums over words of length i with q ones
of terms at $2^i x-B_w$, where the nonnegative integer
$B_w$ has at most $q^2$ binary ones. For each q the sum
over i and these words of the absolute values is
$O_b((1+q)^{-b})$ uniformly in x for every b. The terms
are zero at nonpositive arguments. At
$p=\lfloor2^ix\rfloor-B_w\ge2^{k-1}$, $k>10(q+1)$, the
part with $p<2^k$, summed over i and the words, is at most
$$
         O\big((q^2+k+1)^2\,3^{q/2}2^{-k/2}\big).
$$
This is the positive-p estimate in that proof from distinct
offsets, the trailing-zero count and $\mathbb E\sqrt R<\infty$.
Also $P_i(x)\to f(x)$ at every x.

Take $I=\lfloor s/2\rfloor$ for s large. Outside $0<x\le s^{a+2}$
the grid sums with $f,P_I$ have total absolute cost
$O(s^{-a-2})$ by the density tail and support.
In the difference $f-P_I$ discard $q>s^{1/4}$ and
$p\ge2^{\lceil s^{2/3}\rceil}$ for the remaining q,
at a pointwise cost smaller than any power of $1/s$ by
the preceding bounds. On the support of what remains,
$\lfloor2^i x\rfloor=B_w+p$ for some $i\ge I$, so
$\lfloor2^I x\rfloor$ has at most $s^{1/2}+\lceil s^{2/3}\rceil$
ones by subadditivity and truncation. In the indicated
range its bit length is at most $I+O_a(\log s)$. Thus at most
$2^{o(s)}$ intervals of length $2^{-I}$ are required,
by a binomial count. Their normalized grid count is at most
$2^{o(s)}(2^{-I}+3^{-s})$ uniformly in the translation.
Both $f,P_I$ are bounded, so this exceptional cost is negligible.
Finally $P_I$ has total variation at most $2^{I+1}$ by
convolution. Pair consecutive grid points in the alternating
sum for $P_I$ to get a bound $2^{I+1}3^{-s}$. This proves (11).

## 7. Sharpness of the mixed character theorem

By (1) choose a fixed positive odd h prime to three with
$C_h\ne0$, using conjugation and $C_{3h}=C_h$. Let
$k=k(n)$ be integral with $(2k-n)/\sqrt n\to z$ finite.
For the standard normal density $\varphi$,
$$
 \boxed{\displaystyle
       n F_{-k}(2^n h,2^n h)
                  \ \longrightarrow\ -2z\varphi(z) C_h .}         \tag{12}
$$
Indeed by JOINT (6) the left side is
$$
   \frac n2\sum_{d\in\mathbb Z}
       \left(\pi_n(k+d)-\pi_n(k+d-1)\right) B_d(h).
$$
For fixed d the multiplier of $B_d(h)$ tends to
$-2z\varphi(z)$ by the adjacent probability ratio and
the binomial local limit formula. Uniformly in d the
multiplier is bounded, for example by splitting the
binomial into two halves and using the maximum of the
first kernel and the sum norm of the difference of the
second. Dominated convergence proves (12).

Taking $z=1$ and $n=2k-\lfloor\sqrt{2k}\rfloor$ gives a
lower bound $\gg1/k$ for every sufficiently large k
in (1) of JOINT, with real frequency $2^n h/3^k$ and
primitive ternary numerator $2^n h$. Thus its uniform
order is sharp. The existence proof of h and this lower
bound use DENSITY and TAO as above. No implication from
this lower bound alone to positive Collatz is intended.
