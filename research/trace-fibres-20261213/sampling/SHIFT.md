# Which relative sample positions agree with their dyadic cells?

**PROPOSED written theorem.** Use the notation and inputs of
[TORSION](TORSION.md). Let $0\le a<1$ be **fixed**. Put
$$
       B_a(J)=\sum_{j=1}^J D_j(a).
$$
Suppose $B_a(J)=O_a(J)$. Then for each fixed $C>0$,
$$
\boxed{\displaystyle
 \sup_{k\in I_n}\mathbb E_P
   \left|D_k(2^{-n}(a-P))-\overline D_{k,n}(P)
      -\sum_{j\ge1}(D_j(a)-1)\mathbf1_{K_j(P)=k}\right|\to0 .}   \tag{1}
$$
Furthermore
$$
 \boxed{\displaystyle
   \mathbb E_P\left|D_{\lfloor n/2\rfloor}(2^{-n}(a-P))
             -\overline D_{\lfloor n/2\rfloor,n}(P)\right|\to0
           \quad\Longleftrightarrow\quad B_a(J)\sim J .}         \tag{2}
$$
The growth assumption in (2) is unnecessary. Both conditions
hold at Lebesgue almost every a. The case $a=0$ is the open
ordinary orbit question. Here the sample position a is the
same at every depth and in every cell.

## 1. The comparison for fixed a

In the late part of TORSION use the odd signed starts z
and weights $f(z+2^h a)$, with no integration over a.
Their total at initial grade j is precisely $D_j(a)$ by
OVERLAP (4). At $B_a(J)\ll_a J$ we show that the replacements
in TORSION at each fixed central k again cost $o(1)$.

We need a bound on $|x|=|T^h z|$ independent of h at fixed j.
The real endpoint $x+3^j a$ is positive. For each fixed x the
terms have total weight at most $3^j f(x+3^ja)$, by forgetting
the trit congruence in the stationary expansion through j gaps
as in [PR 232 DYNAMICS_SOLENOID §2][S]. Thus at grade j the
weight with $|x|>3^j n^3$ is $O(n^{-3})$. Retain only
$j\le J=\lceil\sqrt n\log n\rceil$ and those small x.
The cost at prescribed k by TORSION (3) and the subsequent
binomial maximum is
$$
              \ll \frac{\sqrt{J+\log n}}{n} B_a(J)=o(1).
$$
The larger j are negligible by the binomial tail as there.
For early dates use the same proof as TORSION §3, replacing
$a_b$ there by the integral error comparing
$f(2^{-b}(l+a))$ with $f(2^{-b}(l+\alpha))$. Dominated
convergence applies for every choice of a. This proves (1).
By TORSION §4, $B_a(J)\sim J$ now implies the left side of (2).

## 2. The converse

Suppose the sampled mass alone tends to one for
$k=\lfloor n/2\rfloor$. At each n the late part has exact
total mass
$$
        \sum_{j\ge1} D_j(a) b_{n,j},\qquad
        b_{n,j}=\Pr(j+\operatorname{Bin}(n,1/2)=\lfloor n/2\rfloor).
$$
This uses only uniformity modulo $2^n$ in (2) of TORSION.
The early part has limit $1/2$ by §1 and the integrated
late mass $\sum_{j\ge1} b_{n,j}\to1/2$. Since
$b_{n,j}\gg1/\sqrt n$ for $1\le j\le\sqrt n$, positivity
already gives $B_a(J)\ll_a J$.

For each $s>0$ put $n=\lfloor sN^2\rfloor$. By the local
binomial limit with its Gaussian tail and this growth bound,
$$
   \frac1N\sum_{j\ge1}D_j(a)\exp(-2j^2/(sN^2))
                   \longrightarrow \int_0^\infty e^{-2u^2/s}\,du.
$$
Indeed on $j\le BN$ the binomial weights are
$N^{-1}(\sqrt{2/(\pi s)}e^{-2j^2/(sN^2)}+o(1))$ uniformly,
and dyadic tails are negligible as $B\to\infty$.
Thus the measures with atoms $D_j(a)/N$ at $j/N$ converge
on compactly supported continuous tests to Lebesgue measure
on $[0,\infty)$. For an elementary justification, multiply
each by $e^{-u^2}$ and push to $[0,1]$ by $u\mapsto e^{-u^2}$.
Every nonnegative integer moment, including the total mass,
has the stated limit. Polynomial approximation gives weak
convergence on that compact interval, which yields the claim.
Since $[0,1]$ has null boundary under the limiting measure
on the half-line, we have $B_a(N)/N\to1$. This proves (2),
even with the absolute discrepancy there weakened to the
absolute difference of total masses.

## 3. Almost every fixed shift

At date h the unrestricted weight is
$$
          F(2^{h-1}a),\qquad F(u)=\sum_{z\text{ odd}} f(z+2u).
$$
F is bounded and periodic of period one, with mean $1/2$.
By the ergodic theorem for doubling its sum through date H
is $H/2+o(H)$ for almost every a.

For each fixed $0<\epsilon<1/2$, the total weight over all
dates h outside $|Q_h(z)-h/2|\le\epsilon h$ is finite for
almost every a. Indeed its integral in a is finite by the
tiling calculation in TORSION §2 and a binomial tail bound.
Thus $B_a(J)$ lies between the unrestricted date sums through
$\lfloor J/(1/2+\epsilon)\rfloor$ and
$\lfloor J/(1/2-\epsilon)\rfloor$, up to a finite error
depending on a and $\epsilon$. Taking a countable sequence
$\epsilon\downarrow0$ proves $B_a(J)\sim J$ almost surely.

[S]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/grid/DYNAMICS_SOLENOID.md
