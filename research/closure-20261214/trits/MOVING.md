# A relative trit estimate that resolves the ordinary record roots

**PROPOSED written theorem, source-qualified.** This compares successive
denominator levels for a single strict record cone, with an error
small compared to the ordinary density of the cone even when that density
is arbitrarily small. For a union of failing components the comparison
is one trit coefficient. In that case the answer is a positive sum of
Gaussian profiles translated by the actual root heights. We obtain
a uniform comparison of ordinary and stationary mass as well. There
is no estimate here proving that the failing roots are absent.

Use [RECORD_CONES (1)–(5)][R], [DENSITY (1)][D],
[JOINT §1][J], and the **positive-depth** estimate of
[NOMINAL (3)][N] including its inputs. The fixed-mark comparison is
in [CROSSING (2)][C] and [EXTRA][E]. An additive error smaller than
every inverse power of the denominator depth need not be small
enough in the result below. The extra estimate is (7), which prices
the boundary shifts by the *stationary mass of the mark*.

## 1. A single ordinary target

Write $\gamma=\log_2 3$, $\lambda=2-\gamma$, $\nu=\ln2-(\ln3)/2$.
Use the shortcut T, odd step S, odd part o and odd count $Q_t$
of [SURVIVORS](SURVIVORS.md). Put $D_t=22t-35Q_t$.
For odd $u\ge3$, include an integer n in $A_u$ if for some $t\ge0$
$$
              T^tn=u,\qquad D_t(n)>D_i(n)\quad(0\le i<t).
$$
In particular $u\in A_u$. Let $F_u$ be the indicator on odd
integers. Then $F_u(o(n))=\mathbf1_{A_u}(n)$ since prepending
a halving preserves the condition and a positive-length word can
lose an initial halving. Write
$$
            p_u=\frac{\lambda_u}{\nu u}
$$
for the ordinary density from RECORD_CONES. It is comparable to
$1/u$ for $3\nmid u$ and zero for $3\mid u$.

For **any** mark F on positive odd integers define the finite average
$$
 M_d(F,X)=
 \int_0^1\frac{1}{3^d X2^v}
    \sum_{1\le a\le 3^d X2^v} F\big(S^d(o(a/3^d))\big)\,dv .
$$
The number of odd steps is always d, even if the denominator
reduces. Write $\Delta_d=M_{d-1}-M_d$, keeping X fixed.
For $X\ge1$, $d\ge2$, set
$$
                 s_u=\frac{\log_2(X/u)-\lambda d}{\sqrt{2d}}.
$$
Let $\Phi,\phi$ be the standard Gaussian distribution function and
density. Uniformly, for any $\epsilon>0$,
$$
 \boxed{\begin{aligned}
  M_d(F_u,X)&=p_u\Phi(s_u)
                 +o_d(1)/u+O_\epsilon(u^{-2+\epsilon}),\\
 \sqrt{2d}\,\Delta_d(F_u,X)&=\lambda p_u\phi(s_u)
                 +o_d(1)/u+O_\epsilon(u^{-2+\epsilon}).
 \end{aligned}}                                                   \tag{1}
$$
The $o_d(1)$ tends to zero as d increases independently of u and X.
Thus for a unit u tending to infinity there is relative accuracy on
any bounded range of $s_u$, with **no comparison between d and u**.
For this single target $\Delta_d$ compares two different depths.
One cannot interpret it directly as a first trit average because
$F_u$ need not be invariant.

## 2. When the comparison is a trit coefficient

Let F indicate any nonempty union of ordinary components disjoint
from the component of 1. Write p for the natural density, b for the
stationary odd probability $\pi(F)$, m for the minimum, and
$$
        E_F=\{u\ge3:F(o(u))=1,\ D_t(u)\le0\text{ for all }t\ge1\}.
$$
Every such root is odd. By RECORD_CONES (5),
$$
        F(o(n))=\sum_{u\in E_F}\mathbf1_{A_u}(n),\qquad
                    p=\sum_{u\in E_F}p_u\asymp\sum_{u\in E_F}1/u .
                                                                    \tag{2}
$$
Then
$$
                          m^{-2}\ll b\ll p/m .                     \tag{3}
$$
Also $\Delta_d(F,X)$ is exactly $M_d(F,X)$ with multiplier
$3\mathbf1_{3\mid a}-1$ inside the sum, by invariance and the
change of variable $a=3a'$. The following estimates hold uniformly
for all such unions:
$$
 \boxed{\begin{aligned}
  \frac{M_d(F,X)}p
      &=\sum_{u\in E_F}\frac{p_u}p\Phi(s_u)
                           +o_d(1)+O_\epsilon(m^{-1+\epsilon}),\\
  \frac{\sqrt{2d}}p\,\Delta_d(F,X)
      &=\lambda\sum_{u\in E_F}\frac{p_u}p\phi(s_u)
                           +o_d(1)+O_\epsilon(m^{-1+\epsilon}).
 \end{aligned}}                                                   \tag{4}
$$
This includes the shift of the whole transition when the surviving
roots are very large. For example, as $m,d\to\infty$ with
$\log m=o(\sqrt d)$ and $X=2^{\lambda d+s\sqrt{2d}}$, the two
expressions on the left are $\Phi(s)+o(1)$ and
$\lambda\phi(s)+o(1)$. Indeed $p\gg1/m$ by applying the cone lower
bound at the unit odd target $Sm\le2m$ and invariance. There are
$O(Y^{1-\eta})$ roots in $[Y,2Y)$ for some absolute $\eta>0$
by their grade requirement at $\lfloor\log_2 Y\rfloor$ and the
binary parity bijection. Consequently $\sum_{u>m^C}p_u=o(p)$ for
fixed $C>1/\eta$. On the retained roots $s_u=s+o(1)$.

The comparison in (3) strengthens the separate upper and lower
bounds of [CROSSING §7][C] by retaining p in the upper bound.
Its constants remain ineffective. In particular counting finitely
many verified starting values does not here suffice to conclude
$b<p$ for the remaining failing set.

## 3. Cost of a small mark on the rational grids

For a cone mark let $b_u=\pi(F_u)$. We have
$$
                        b_u\asymp 1/u^2 .                         \tag{5}
$$
In fact each member of $A_u$ is at least $c u$ by the bounded
correction and strict multiplier bound of [RECORD_CONES §1][R],
and the count through Y is $O(Y/u)$ by its (3). Sum the
inverse-square upper bound of DENSITY over doubled intervals
starting at $cu$. The member u itself gives the lower bound by
DENSITY. This proof applies also to a multiple of three.
Sum (5) using (2) to get the upper bound in (3), and use the member
m itself for the lower bound there. Likewise (1) gives (4) by
summing the errors of the disjoint cones.

For the rest of the proof let $0\le G\le1$ be an arbitrary odd
integer mark, $b_G=\pi(G)$ and $g_j(a)=G(S^j(o(a/3^j)))$. The
stationary identity [JOINT §1][J] gives for $D=3^j$
$$
              \frac2D\sum_{a\ \mathrm{odd}>0}
                       f(a/D)g_j(a)=b_G ,
$$
where f is the stationary real density of DENSITY. To see the
normalization, each odd point on the grid of denominator $3D'$
maps to exactly one odd point of denominator $D'$, and the sum
over inverse gaps, with factor $1/3$, carries f to f. Iterating
gives the identity with the displayed denominator retained.
Using $f(x)\asymp(1+x)^{-2}$ at the grid points, we obtain
$$
   \frac1D\sum_{a\ge1}(1+a/D)^{-2}g_j(a)
          \ll b_G\big(1+\log(1/b_G)\big)=:\mathcal B .             \tag{6}
$$
Use zero on the right if $b_G=0$. Indeed on writing $a=2^l n$
with odd n, the l-th contribution is $O(b_G)$ by the identity,
since $g_j(a)=g_j(n)$. It is also $O(2^{-l})$ by the unmarked
sum compared to the integral of the decreasing weight.
Sum the lesser of the bounds. In particular the estimate is uniform
even at denominators much larger than $1/b_G$.

## 4. The signed error in the parity recursion

Let $A_j(x)=2^{-x}\sum_{1\le a\le2^x}g_j(a)$, put $B_j(x)=A_j(x)$
for $x\ge\gamma j$ and $B_j(x)=b_G$ below that range, and define
$$
       E_j(x)=B_j(x)-\tfrac12 B_j(x-1)-\tfrac12 B_{j-1}(x-1)
                   \qquad (j\ge1).
$$
The estimate needed here is
$$
           \boxed{\displaystyle \int_{\mathbb R}|E_j(x)|\,dx
                          \ll \mathcal B \qquad (j\ge1).}           \tag{7}
$$
Below $\gamma j+1-\gamma$ all three terms are constant and the
error vanishes. Through $\gamma j+1$ bound each term separately
using (6) on a bounded physical interval. Above that point put
$D'=3^{j-1}$ and $L=2^{x-1}$. The even terms cancel exactly. The
odd inputs move by the bijection $n=(a+D')/2$ to integers in
$(D'/2,L+D'/2]$, with mark $g_{j-1}(n)$. Hence
$$
 |E_j(x)|\le\frac1{2L}
       \left(\sum_{n\le D'/2} g_{j-1}(n)+
                \sum_{L<n\le L+D'/2}g_{j-1}(n)\right).
$$
The first sum integrated in x costs $O(\mathcal B)$ by (6) and
$L\ge3D'$. In the second sum each n has integrated coefficient
$O(D'/n^2)$ by $dx=dL/(L\ln2)$. Use (6) once more. Notice that
a pointwise estimate by the total length of the displaced
interval would lose the crucial power of u for the cone mark.

In addition,
$$
                 |E_j(x)|\ll_A(1+j+|x|)^{-A}                       \tag{8}
$$
for every A by [NOMINAL §2][N]. Its proof at $j\ge1$ applies to
every such G, since the compact comparison used there is in sum
norm for the nominal grid, as detailed in [EXTRA §3][E].
The large physical range only uses boundedness and the interval
displacement above. In particular no invariance of G is needed.
Combining (7) and (8) for $G=F_u$ gives for every fixed $k\ge0$
$$
            \sum_{j\ge1} (1+j)^k \int |E_j(x)|\,dx
                            \ll_{k,\epsilon} u^{-2+\epsilon}.     \tag{9}
$$
Use (7), (5) through $j\le u^{\epsilon/(2k+4)}$ and (8) thereafter
with A sufficiently large.

## 5. Moving the initial data through the fair clock

Let $L_d$ be the date of the d-th one on an independent fair
binary tape, $L_0=0$. Let $K_l(i)=2^{-l}\binom li$ be zero off
$0\le i\le l$. By the exact recursion, stopped at depth zero,
$$
    B_d(x)=\mathbb E B_0(x-L_d)
        +\sum_{j=1}^d\sum_{l\ge0} K_l(d-j)E_j(x-l).
                                                                    \tag{10}
$$
The coefficient records the probability of being at depth j after
l bits, as in [NOMINAL §3][N]. Absolute convergence follows by (8).
Average over $x\in[t,t+1]$ with $t=\log_2 X+\gamma d$. Then the
left side is $M_d(G,X)$, and the summed errors have absolute value
at most
$$
     C\sum_{j=1}^d (1+d-j)^{-1/2}\int|E_j(x)|\,dx.
$$
Indeed the l translates tile disjoint unit intervals up to
endpoints and $\sup_l K_l(i)\ll(1+i)^{-1/2}$. For $G=F_u$
this is $O_\epsilon(u^{-2+\epsilon}/\sqrt d)$ by (9), since
$(1+j)(1+d-j)\ge d$. The bound holds at level $d-1$ as well.
Thus at both levels we need only examine the first term of (10).

Write $a_u=\log_2 u$. At depth zero the cone count gives
$$
 B_0(x)= b_u\mathbf1_{x<0}+p_u\mathbf1_{x\ge a_u}+R_u(x),
$$
where $R_u$ vanishes for $x<a_u-C_0$ with a fixed $C_0$, is
uniformly $O(1/u)$, and satisfies
$$
        \sup_{u\ge3,\ x\ge a_u+C} u|R_u(x)|\longrightarrow0
                                  \qquad (C\to\infty).            \tag{11}
$$
These are exactly the support and count estimates used in §3
and the uniform convergence of [RECORD_CONES (3)][R].
For the first line of (1), the term involving b costs $O(u^{-2})$.
The $R_u$ contribution is $o_d(1)/u$ by (11) and the
$O(1/\sqrt d)$ maximum atom of $L_d$ on each fixed-length
transition interval. The step gives the stated Gaussian via
the central limit theorem for d geometric variables of mean two
and variance two, uniformly in the threshold.

We give details of the difference, since differencing the first
line of (1) would give inadequate accuracy. Set
$$
        P(n)=\Pr(L_{d-1}=n),\qquad
        J(x)=\int_0^1 B_0(x+v)\,dv .
$$
Take an independent g with $\Pr(g=k)=2^{-k}$ for $k\ge1$.
The difference of the two initial terms in (10) after averaging is
$$
 \begin{aligned}
 \mathbb E_g\sum_n P(n)
                 \big[J(t-\gamma-n)-J(t-g-n)\big]
       &=\mathbb E_g\int_\gamma^g U(t-h)\,dh,\\
 U(r)&=\sum_n [P(n+1)-P(n)]B_0(r-n).
 \end{aligned}                                                     \tag{12}
$$
This uses $J'(x)=B_0(x+1)-B_0(x)$ almost everywhere and a shift
of the sum. The integral is oriented, including the case $g=1$.

The geometric sum law satisfies
$$
 \begin{split}
     \sum_n|P(n+1)-P(n)|&\ll d^{-1/2},\\
     \sup_n|P(n+1)-P(n)|&\ll d^{-1},\\
 \sup_n\left|\sqrt{2d}P(n)-
             \phi\left(\frac{n-2(d-1)}{\sqrt{2d}}\right)\right|
                      &\longrightarrow0.
 \end{split}                                                       \tag{13}
$$
For clarity, its characteristic function on $[-\pi,\pi]$ is
$(e^{iv}/(2-e^{iv}))^{d-1}$, with modulus bounded by
$e^{-c(d-1)v^2}$. Fourier inversion gives the supremum difference
bound on inserting $e^{-iv}-1$ and the local limit on centering
and rescaling by $\sqrt{2d}$, by dominated convergence. The sum
bound follows from unimodality by the explicit probability
$2^{-n}\binom{n-1}{d-2}$ for $n\ge d-1$.

Consequently the b term contributes $O(u^{-2}/\sqrt d)$ in
(12). For $R_u$ use the first two bounds of (13) at large and
bounded distances respectively in (11), giving
$o_d(1)/(u\sqrt d)$ uniformly in r. The step part of U is exactly
$$
                 p_u P\big(\lfloor r-a_u\rfloor+1\big).
$$
For $r=t-h$ with bounded h this equals
$p_u(\phi(s_u)+o_d(1))/\sqrt{2d}$, uniformly in the other
parameters. Use the largest atom and the geometric tail to
remove large g. Finally $\mathbb E(g-\gamma)=\lambda$. This
proves the second line of (1).

## Scope

All estimates on moving targets above are for the displayed
odd clock. On one individual cone the depth difference need not
have the trit interpretation of (4). On an invariant mark that
interpretation is exact, but the mark can still be unknown. In
particular (4) supplies a necessary positive first-order signal
for a large failing class. A cancellation estimate that contradicts
the signal would still be needed for exclusion.

[R]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md
[D]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md
[J]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/JOINT.md
[N]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/NOMINAL.md
[E]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/EXTRA.md
[C]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/translates/CROSSING.md

