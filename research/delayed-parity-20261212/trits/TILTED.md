# Sharp strong integrability through the second moment

**PROPOSED written results.** We use [CLOCKS](CLOCKS.md)
with its inputs. They include [PR 231, AC][A] and its
supporting arguments. This note obtains a specified norm in
that paper's rapid convergence, up to the full strong
threshold when the critical exponent is at most two.
[BRIDGE](BRIDGE.md) gives the corresponding asymptotic series
at a fixed physical clock and odd count.

## 1. Threshold

Write m for ternary Haar probability, $0<p<1$, and let
$\mu_p$ be the law on $\mathbb Z_3$ of
$$
 Y=\sum_{i\ge1} 3^{i-1}2^{-G_1-\cdots-G_i},
              \qquad \Pr(G_i=g)=p(1-p)^{g-1}
$$
for independent positive gaps. Put
$W_{p,k}(y)=3^k\mu_p(y+3^k\mathbb Z_3)$, and for $v>1$ write
$$
 B_v(p)=\frac{3^{v-1}p^v}{1-(1-p)^v}.
$$

**Theorem.** For $1<v\le2$,
$$
 \boxed{\displaystyle
       \sup_k\|W_{p,k}\|_v<\infty\quad\Longleftrightarrow\quad
       B_v(p)<1.}                                                 \tag{1}
$$
In the strict range, $\mu_p=D_p\,dm$ and for any integer
$r\ge0$ and real $A>0$,
$$
             \|\partial_p^r(W_{p,k}-D_p)\|_v
                          \ll_{r,A} (1+k)^{-A}.                  \tag{2}
$$
The derivatives are strong in $L^v(m)$, the constants uniform
for p in any compact subinterval of that strict range.
At equality the v-th moment is at least $c_v(p)(1+k)$,
and above equality at least $B_v(p)^k$.

The condition $B_v(p)<1$ is equivalent to
$$
              (1-p)^v+3^{v-1}p^v<1 .                            \tag{3}
$$
The left side equals one at $v=1$, and its derivative there
is $p\log3-H(p)$ with H the natural binary entropy. It is
strictly convex in v. Thus the unknown strong exponent in
[AC][A] is specified for every $1/2\le p<\theta_*$,
where $H(\theta_*)=\theta_*\log3$,
$\theta_*=0.6090897\ldots$. The endpoint is two at $p=1/2$,
and strictly below two for $1/2<p<\theta_*$. Higher norms
are already excluded by (1) and monotonicity in this range.

Compare the exponential-rate result of
[PR 231, FLATTENING §3][F]. A zero exponential rate by itself
would allow unbounded moments below the threshold.

## 2. Clock choice and the strict direction

Use the construction of [AC §1][A]. Read independent
Bernoulli-p bits from the output backwards in blocks of L
bits. Given the r ones of a block, at positions
$1\le s_1<\cdots<s_r\le L$, the outer affine map is
$$
       y\mapsto (d+3^r y)/2^L,\qquad
                d=\sum_{j=1}^r3^{j-1}2^{L-s_j}.
$$
Reveal only $t=(r,h)$, where h counts ones in the first
two slots. With $d_t=\binom{L-2}{r-h}$ the law is
$$
     \pi_t=\binom2h d_t\, p^r(1-p)^{L-r},\qquad Q_t=3^r .
$$
Within the clock take the uniform list from all choices
with the mixed initial pair placed with its one second.
The independent swap in that case supplies the mask
$s_t(x)=\cos^2(\pi\,2^{L-2}x)$, with unit mask for all
other clocks. The required separation modulo $2^L$ follows
by the least differing binary exponent. Condition (3) implies
$H(p)>p\log3$ and hence positive mean real drift.

Take $q=v/(v-1)$. To check the fractional moment hypothesis,
split off the first two slots. With $N=L-2$, the result is
$$
\begin{aligned}
 \mathbb E_\pi(Q/d)^{1/q}
  &= (1-p+3^{1/q}p)^2
       \sum_{j=0}^N\left[\binom Nj
             (3^{v-1}p^v)^j ((1-p)^v)^{N-j}\right]^{1/v}\\
  &\le (1-p+3^{1/q}p)^2 (N+1)^{1/q}
          ((1-p)^v+3^{v-1}p^v)^{N/v}.
\end{aligned}                                                     \tag{4}
$$
Fix L large enough so this is below one.

For a clock string $\omega$ in outer-first order, let
$g_{\omega,n}$ be the conditional trit density using that
string's first n blocks, with Haar input, and set $g_{\omega,0}=1$.
It does not depend on p. By [AC (3)][A] and orthogonality
$$
 \|g_{\omega,n}-g_{\omega,n-1}\|_2^2
       = Z_n(t_{n-1},\ldots,t_0)
$$
with the masks above. Reversal preserves the iid law.
As $q\ge2$, interpolation between the trivial 1-norm
bound two and this identity gives by [CLOCKS](CLOCKS.md)
$$
       \mathbb E_p\|g_{\omega,n}-g_{\omega,n-1}\|_v
         \le 2^{1-2/q}\mathbb E_p Z_n^{1/q}
                               \ll_A n^{-A}\quad(A>0).           \tag{5}
$$
Summation and Minkowski give the limit $D_p$ of
$\mathbb E_p g_{\omega,n}$ in $L^v$. Its measure agrees with
$\mu_p$, by almost sure divergence of the number of output
trits, or by testing on fixed cylinders.

### Uniformity and derivatives

Here is the parameter detail for (5). Take p in a compact
interval with (3) and choose one L with (4) bounded strictly
below one. The same holds for q decreased slightly. The
constants in [CLOCKS](CLOCKS.md) can be taken uniformly over
these clock laws. Indeed, in the contradiction proof pass
to a subsequence $\pi_n\to\pi_*$ with strictly positive limit.
The bounds of [PR 231, GAPS][G] are uniform since the finite
clock data are fixed, the minimum clock probability and drift
are bounded below and the binomial atom bound there uses two
fixed grades. In the marking argument the frequency tests use
the current law, with uniform exponential estimates by bounded
increments. The two-future argument in [PR 231, CUTS §1][U]
is unchanged along the subsequence, taking the limiting mean
grade in its asymptotic log sizes and using its strict drift.
Likewise the minimum jump argument of [PRESSURE §6][P] uses
only the finite clock data and a fixed positive drift margin.

In (4)–(5) **of CLOCKS**, the reference law in every divergence
in the tower becomes $\pi_*$. For the causal divergences first
pass to the limit on bounded age slices of finite measure,
discarding larger ages for their nonpositive contribution.
For the block type costs first pass to the limit on fixed k
and $D_0$ as there. In both cases divergence is continuous
jointly in its two arguments on the compact sets used. This
order avoids a substitution in a length-n likelihood when
$n/B$ could be unbounded. The strict loss still follows at
$\pi_*$. Thus (2) of CLOCKS has uniform constants, giving (5)
uniformly.

Put $F_{p,n}=\mathbb E_p g_{\omega,n}$. Every clock-string
weight has r-th derivative bounded by $O_r((1+n)^r)$ times
itself on the compact interval. Apply (5) to the differentiated
increments of $F_{p,n}$. This proves strong smooth dependence
on p by uniform convergence of each derivative series, with
rapid decay for $D_p-F_{p,n}$ and all those derivatives.
Finally $W_{p,k}$ is the conditional expectation of $D_p$
on k trits. This operator fixes $F_{p,\lfloor k/L\rfloor}$
and all its derivatives, and is contractive, proving (2).

## 3. Necessity, including equality

For a word of k gaps let $B_w$ be its cylinder and
$\alpha_w=3^k\prod_{g\in w}p(1-p)^{g-1}$. Then
$W_{p,k}=\sum_w\alpha_w\mathbf1_{B_w}$. Taking the v-th
powers separately gives the lower bound $B_v(p)^k$.
At $B_v(p)=1$, choose $1<u<v$. By strict convexity (3)
holds at u so $D_p$ exists and $W_{p,k}\to D_p$ in $L^u$
and almost everywhere by martingale convergence.

For each gap g put
$$
 C_g f(y)=3p(1-p)^{g-1}\mathbf1_{B_g}(y)
                           f((2^g y-1)/3).
$$
The projection recurrence $W_{p,k+1}=\sum_g C_g W_{p,k}$
passes to $L^1$ at the limit, so the corresponding identity
holds for $D_p$. Two different terms of the latter sum have
positive overlap in Haar measure. Indeed the support set
$\{C_1 D_p>0\}$ has positive measure and the set for $C_{1+h}$
is its image by $2^{-h}$. Along $h=2\cdot3^j$ this map
preserves every fixed cylinder eventually, hence the images
of the set converge to it in measure by approximation.

Write $J_k=\int W_{p,k}^v\,dm$. Since $B_v(p)=1$,
$$
 J_{k+1}-J_k=\int\left[(\sum_g C_g W_{p,k})^v
                                 -\sum_g (C_g W_{p,k})^v\right]dm .
$$
The integrand is bounded below by keeping only the two
overlapping branches in both terms. Their contribution has
strictly positive lower limit in integral by Fatou. Thus
$J_k\gg1+k$. This proves (1).

These conclusions concern Haar norms. They do not decide
the moving-address test in [SQUARE](../harmonic/SQUARE.md).

[A]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/AC.md
[F]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/FLATTENING.md
[G]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/GAPS.md
[U]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/CUTS.md
[P]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/PRESSURE.md
