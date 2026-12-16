# A local count law for capped inverse paths

**Proposed consequence of [Drift](DRIFT.md).** Start from a ternary
unit $x$ and choose uniformly between the two legal inverse steps
with exponents 1 through 6. Write $X_j$ for the states, $E_j$ for
the exponents and $S_j=E_1+\cdots+E_j$. Let $N_n$ count the uses of
each exponent in $n$ steps. We keep only its first five coordinates,
so $k_6=n-\sum_{i\le5} k_i$ in an output vector $k$.
Put
$$
 p_n(k)=\frac{n!}{6^n\prod_{i=1}^6 k_i!},
 \qquad h_y=(2\cdot3^{m-1})^{-1}
$$
on admissible counts and unit residues $y\bmod 3^m$, with zero mass
on inadmissible counts. In the Haar average the labels are independent
uniform labels and the endpoint is an independent Haar unit by the
one-step change of variables. Here we keep the initial unit fixed.

## 1. Integer statement

There is an absolute $c>0$. Set
$M=\lfloor c\log n\log\log n\rfloor$ and let $n$ be sufficiently
large. Fix $A,B>0$ and $0<\eta<1/2$. Except for a fraction
$O_{A,B,\eta}(n^{-A})$ of unit classes modulo $3^{n+M}$, the
following holds for **every** positive odd integer representative $x$,
all $1\le m\le M$, every unit residue $y\bmod 3^m$, and every count
vector with $|k_i-n/6|\le B\sqrt n$ for all six labels.

The number of distinct length-$n$ odd ancestors with those counts,
all exponents at most six, unit states throughout, and final
residue $y$ is
$$
      \boxed{\quad
      2^n h_y p_n(k)\big(1+O_{B,\eta}(n^{-1/2+\eta})\big).
      \quad}                                                     \tag{1}
$$
Furthermore, at least half are in the interval
$$
      \left[\frac{2^{\sum_i i k_i}}{3^n}(x-12),\,
             \frac{2^{\sum_i i k_i}}{3^n}x\right].                 \tag{2}
$$
In particular this is a relative width $12/x$, even though the
counts and the final residue have both been specified. A positive
odd input stays positive odd under legal steps. Each terminal integer
determines the entire path by its unique forward odd steps, including
the exact exponent at each step. Thus there is no multiplicity factor
from different words with the same endpoint at this length.

The exception applies to initial classes. This does not show that
any specified integer eventually avoids the exceptions. [Paper
127][W127] treats the stationary law and empirical convergence also
for a specified start.

## 2. Uniform twists and endpoint independence

For $|z_i|=1$, $1\le i\le5$, set $z_6=1$ and define
$$
    P_z f(x)=\tfrac12\sum_{e:\,I_e x\in U}z_e f(I_e x),
    \qquad \lambda=\tfrac16\sum_{e=1}^6 z_e .
$$
Then $h(P_z f)=\lambda h(f)$. For every mean-zero function of
$m$ trits,
$$
        \|P_z^n f\|_2\le B(n/m)\|f\|_2,\qquad
        B(t)=C(1+t)^{-b\log\log(3+t)}                              \tag{3}
$$
uniformly over the torus, for absolute $C,b>0$.

Indeed, repeat [Drift §§1–4](DRIFT.md) with the pair
$(2,3,6),(6,2,3)$ of total 11. The constants $713,65$ differ by
$24\cdot27$, and both words have the same twist. Replace the
phase by $24a/3^m$ and the label total 8 in the loss by 11.
The reduced denominators and lift rule are unchanged. The conditional
mean of the total in a block is now
$(10.5-11\kappa)/(1-\kappa)>10.49$ since $\kappa\le1/432$.
This suffices for the same exponential estimate in Drift (6).
All higher primitive levels still shift up by one. A mean-zero
function of the first trit maps to the primitive second level,
since the entire domain of each label lies in a single input
class modulo 3 and its conditional output is Haar. Thus the orthogonal
summation remains valid.

Define the conditional count law $F_n(x;k)=\Pr_x(N_n=k)$ and
$$
       Q_{n,m}(x;k,y)=\Pr_x(N_n=k,\ X_n\equiv y\bmod3^m).
$$
Use the same letters with argument $z$ for their generating
polynomials in the five recorded counts. The polynomial for
$Q_{n,m}(x;k,y)-h_y F_n(x;k)$ is
$P_z^n(\mathbf1_y-h_y)(x)$. By (3), torus Parseval and
$\sum_y\|\mathbf1_y-h_y\|_2^2\le1$,
$$
   \left\|\left(\sum_{k,y}|Q_{n,m}(x;k,y)-h_y F_n(x;k)|^2
                 \right)^{1/2}\right\|_{L^2(h)}
        \le B(n/m).
$$
Consequently the nonnegative random variable
$$
          D_{n,m}(x)=\max_{k,y}
                |Q_{n,m}(x;k,y)/h_y-F_n(x;k)|
$$
has $L^2(h)$ norm at most $2\cdot3^{m-1} B(n/m)$. Choose $c$
small enough that for every $A>0$,
$$
         \|D_{l,m}\|_2\ll_A n^{-A}
             \qquad (n/2\le l\le n,\ 1\le m\le M).               \tag{4}
$$
This is possible since $\log(l/m)=(1+o(1))\log n$. One may use
$m=M$ to bound the smaller $m$ by averaging. Thus all these
normalized endpoint errors vanish faster than any fixed power for
Haar almost every start by Chebyshev and Borel–Cantelli.

## 3. Count corrections to all orders

For a polynomial use $|\cdot|_1,|\cdot|_\infty$ for the sum and
maximum of its absolute coefficient values. For every integer
$r\ge0$ there are functions $c_\alpha(x)$ with all finite moments,
$|\alpha|\le r$, $c_0=1$, such that
$$
 \begin{aligned}
   F_n(x;z)&=\lambda^n\sum_{|\alpha|\le r} c_\alpha(x)(z-1)^\alpha
                                 +R_{n,r}(x;z),\\
  \big\||R_{n,r}|_1\big\|_{L^p(h)}
       &\ll_{r,p} n^{-(r+1)/2},\\
  \big\||R_{n,r}|_\infty\big\|_{L^p(h)}
       &\ll_{r,p} n^{-(r+6)/2}        \qquad (1\le p<\infty).
 \end{aligned}                                                   \tag{5}
$$
The coefficients can be fixed simultaneously for all $r$.
The same rates hold pointwise with constants depending on $x,r$
for Haar almost every $x$.

To prove this put
$$
      L_j=F_j-\lambda F_{j-1}=P_z^{j-1}(P_z1-\lambda),\qquad
      F_n=\lambda^n+\sum_{j=1}^n\lambda^{n-j}L_j .                 \tag{6}
$$
The function $P_z1-\lambda$ is mean zero of precision two.
Torus Parseval, (3) and at most $(j+1)^5$ count vectors show that
$\||L_j|_1\|_{L^2(h)}\ll_A j^{-A}$ for all $A$. Also $|L_j|_1\le2$,
so all fixed finite $L^p$ norms have the same rapid decay.
In particular $\sum j^a |L_j(x)|_1$ has all finite moments for
each fixed $a\ge0$.

Let $A_{j,r}$ be the Taylor polynomial through total degree $r$
at $z=1$ of $\lambda^{-j}L_j$. Its constant term is zero.
Its coefficient sum in powers of $z-1$ is at most
$C_r j^r|L_j|_1$ by the binomial theorem. Take the correction
polynomial in (5) to be $1+\sum_{j\ge1} A_{j,r}$.

For fixed $s=|\alpha|$ we use the elementary bounds
$$
   |(z-1)^\alpha\lambda^N|_1\ll_s(1+N)^{-s/2},
   \qquad
   |(z-1)^\alpha\lambda^N|_\infty\ll_s(1+N)^{-(s+5)/2}.            \tag{7}
$$
Indeed the coefficient of $(z_i-1)\lambda^N$ at $k$ is
$6(k_i-k_6)p_{N+1}(k)/(N+1)$ with counts at length $N+1$.
Its absolute sum is $O((N+1)^{-1/2})$ by variance. Split the
power into $s$ comparable pieces when $s>0$ and use convolution.
For the maximum estimate reserve half the power and use
$\max_k p_N(k)\ll(1+N)^{-5/2}$, also immediate by integrating
$|\lambda|^N$ on the torus since
$1-|\lambda|^2\gg\sum_{i\le5}|1-z_i|^2$.

The polynomial $H_j=L_j-\lambda^j A_{j,r}$ vanishes through degree
$r$ at $z=1$. Write it as
$\sum_{|\alpha|=r+1}(z-1)^\alpha V_{j,\alpha}(z)$ with
$$
          \sum_\alpha |V_{j,\alpha}|_1
              \ll_r j^{r+1}|H_j|_1\ll_r j^{2r+1}|L_j|_1 .
$$
For the first bound use the one-variable integral Taylor remainder
along $1+t(z-1)$, $0\le t\le1$. The degree of $H_j$ is at most
$j+r$ and substitution of $(1-t)+tz_i$ cannot increase coefficient
sum. Applying (7) to $\lambda^{n-j} H_j$ for $j\le n/2$ gives
(5) after summation. Terms with $j>n/2$ in either the exact sum
or the infinite Taylor sum contribute less than any inverse power,
using the weighted sums of $|L_j|_1$. This proves the pointwise
and moment assertions.

## 4. Real positions within the count classes

Write
$$
             Z_n=\sum_{j=1}^n3^{j-1}2^{-S_j},\qquad
             X_n=2^{S_n}(x-Z_n)/3^n
$$
for the real affine calculation. The first expression makes sense
as a real random variable also from a purely ternary start.
For $r_e=3/2^e$ let $P_r$ be the corresponding positive operator.
The largest possible row sum is $(3/2+3/8)/2=15/16=:q$, using
the common parity of the two allowed labels. Since
$h(P_rg)=(\sum_e r_e/6) h(g)$, also $\|P_r\|_{L^p\to L^p}\le q$
for all $1\le p\le\infty$ by the positive weighted mean inequality.
Thus
$$
       \mathbb E_x Z_n=\tfrac13\sum_{j=1}^n P_r^j1(x)\le5 .          \tag{8}
$$

In fact, uniformly for all real 1-Lipschitz functions $G$ with
$G(0)=0$, all $k,y$ and $1\le m\le M$, outside exceptional
initial classes of fraction $O_{A,\eta}(n^{-A})$,
$$
 \left|h_y^{-1}
   \mathbb E_x[G(Z_n)\mathbf1_{\{N_n=k,\ X_n\equiv y\bmod3^m\}}]
       -p_n(k)\mathbb E_x G(Z_n)\right|\ll_\eta n^{-3+\eta}.       \tag{9}
$$
To verify this write $G(Z_n)$ as the sum of its successive
increments, each bounded in absolute value by
$3^{j-1}2^{-S_j}$. Condition at date $j$. For $j\le n/2$ the
resulting absolute error at that date is bounded by
$$
        \tfrac13 P_r^j\left(D_{n-j,M}+|R_{n-j,0}|_\infty+
                       Cj n^{-3}\right)(x).
$$
Indeed the remaining endpoint probability divided by $h_y$ is
$Q_{n-j,m}(X_j;k-N_j,y)/h_y$. Its difference from
$p_{n-j}(k-N_j)$ is bounded by (4) and the count remainder in
(5), pointwise using the random variables in those estimates.
One has $|p_{n-j}(k-N_j)-p_n(k)|\ll j n^{-3}$ for every
possible prefix. Average over an independent length-$j$ count
and telescope at most $2j$ single coordinate changes using (7).
For $j>n/2$ bound the total contribution by
$O(3^M q^{n/2})$ by (8). The bound is independent of $G,k,y$.
The sum of the $D$ terms has rapidly decaying $L^2$ norm by (4),
and the remaining sum has every fixed $L^p$ norm $O_p(n^{-3})$.
Markov's inequality with $p>A/\eta$ proves (9).

Finally (4) and (5) with $r=0$ similarly give
$$
       Q_{n,m}(x;k,y)/h_y=p_n(k)+O_\eta(n^{-3+\eta})
$$
outside such exceptional classes. The inequalities being tested
depend only on $x\bmod3^{n+M}$, since every inverse step consumes
one trit. For central counts $p_n(k)\gg_B n^{-5/2}$ by Stirling,
which proves (1). Equations (8) and (9) give a conditional mean of
$Z_n$ at most $5+O_{B,\eta}(n^{-1/2+\eta})$ for these counts
and each terminal residue. Consequently at least half have
$Z_n\le12$, proving (2).

[W127]: https://rstation.ai/problems/collatz/papers/127
