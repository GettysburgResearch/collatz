# Interruptions of exact transport on a moving companion

**Proposed written theorem, using Evertse–Ferretti.** For any track of
positive integers with
$$
          2^{a_i} y_{i+1}=3y_i+\delta_i,\qquad
          a_i\ge1,\qquad \delta_i\in\{0,1,2\},                     \tag{1}
$$
there are at least $c\log N\log\log N$ indices $i<N$ with
$\delta_i\ne0$, once $N$ is sufficiently large in terms of $y_0$.
This includes finite tracks through date $N$. Both signs of an
arbitrary smaller integer companion yield such tracks. The result
does not force a positive proportion of interruptions.

The more useful form below makes the *same* geometric windows work
for all eligible tracks, including ones selected after seeing the
window. It allows large nonnegative perturbations, charging their
sizes and their prime factors outside two and three separately.

## 1. A uniform bound on sparse windows

Consider any finite list of positive integers $y_i$, $0\le i\le t$,
satisfying
$$
  2^{a_i}y_{i+1}=3^{b_i}y_i+\delta_i,\quad
  a_i\ge1,\quad b_i\ge0,\quad \delta_i\ge0
$$
with integer data. Put $A_i=\sum_{j<i}a_j$, $B_i=\sum_{j<i}b_j$,
$n=A_t\ge1$, $B=B_t$ and $k=\#\{i:\delta_i>0\}$. Let
$D_i=\max(1,\delta_i)$ and $R(d)=d/(2^{v_2(d)}3^{v_3(d)})$ for
positive integers $d$. Require
$$
 \begin{aligned}
 B&\le2n,\\
 \log_2 y_0+\sum_i\log_2 D_i&\le2n,\\
 \log_2(y_0/3^{v_3(y_0)})+\sum_i\log_2 R(D_i)&\le n/2 .
 \end{aligned}                                                       \tag{2}
$$
For each integer $m\ge0$, let $\mathcal D_m$ be the set of
$\lfloor\log_2 n\rfloor$ over **all** such data with $k\le m$.
Then
$$
                    |\mathcal D_m|\le \exp(100(m+1)).             \tag{3}
$$
The bound is explicit. The locations of the exceptional bins need
not be effective.

### The product over three places

Form $d=k+1$ integers, the root followed by the entries with
$\delta_i>0$ in increasing order of $i$,
$$
       X_0=3^B y_0,\qquad
       U_i=2^{A_i}3^{B-B_{i+1}}\delta_i.
$$
Their sum is $2^n y_t$. Use coordinate forms at infinity and three.
At two replace the root form by the sum of all coordinates. For the
unnormalized vector the product of all $3d$ absolute values is
$$
        R(X_0)\prod_{\delta_i>0}R(U_i)
                  \frac{|2^n y_t|_2}{|X_0|_2}
        \ \le\  2^{-n}\frac{y_0}{3^{v_3(y_0)}}\prod_i R(D_i)
        \ \le\ 2^{-n/2}.                                          \tag{4}
$$
Here $|p|_p=1/p$. In dimension one the primitive vector would be 1,
incompatible with (4). In general divide by the common gcd $g$ to
obtain a primitive positive vector $x$. This divides the product by
$R(g)^d\ge1$.

Write $H=\max_j x_j$. The product for $x$ is at least
$|\sum x_j|_2\ge1/(dH)$ by the same calculation. Also each
original coordinate is at most $2^{n+2n\log_2 3+2n}$. Thus for
$n\ge32$, using $d\le n+1$,
$$
                         2^{n/4}\le H\le2^{7n}.                  \tag{5}
$$
At each place $v\in\{\infty,2,3\}$ write
$$
     e_{jv}=-\log_H\left(|L_j^{(v)}(x)|_v/\|x\|_v\right)
$$
using the local maximum norm. The array is nonnegative and its
total is at least $d+1/14$ by (4)–(5). Every entry is at most 2,
since the two-adic sum form is a positive integer at most $dH$,
and the other forms give positive integers at most $H$.

### An exponential count of exponent arrays

For each place the sum of the absolute successive differences
**after** the root is at most 40. Indeed before division by
$\log_2 H$ the variation at infinity is bounded by
$$
                   n+B\log_2 3+2\sum_i\log_2 D_i\le9n .
$$
The common gcd and local norm disappear on differencing. The two
monotone prefix clocks give the first two terms. For the finite
places the same majorant applies, using $v_p(D_i)\log_2 p\le
\log_2 D_i$. Now apply (5).

Put $M=256d$ and round each $M e_{jv}$ down. At each place there
are at most
$$
               (2M+1)^2\,2^d\binom{40M+2d}{d}
$$
possible integer lists. Record the root, the first nonroot and the
signed differences of the rest. The sum of absolute rounded
differences is at most $40M+d$, so stars and bars suffices.
Allowing all three places gives at most $\exp(60d)$ lists for
$d\ge2$, by $\binom{a}{d}\le(ea/d)^d$.

Divide by $M$. The rounded array still has total at least
$d+1/14-3/256>d+1/32$. Scale it down by a common factor to have
total exactly $d+1/32$. The negatives of these entries give fixed
nonpositive exponents of sum $-d-1/32$ meeting the inequalities
(1.2) of [Evertse–Ferretti][EF]. All forms are coordinate or sum
forms and are linearly independent at each place, as required by
their (1.6).

### Exceptional heights

Apply [Evertse–Ferretti, Corollary 1.3, pp. 516–517][EF] over
$\mathbb Q$, $\varepsilon=1/32$, for each exponent list. The
exceptional subspace is proper and is defined by vanishing subsums,
by (1.7) and the paragraph after the corollary. Our vector has
strictly positive entries, so does not belong to it. The remaining
options are $H<d^{32d}$ and at most
$$
         10^6\,4^d d^{12}32^2\log(192d) \le e^{20d}
$$
intervals $[H_j,H_j^{\omega})$ with $\omega=64d\log(6d)$.
The logarithms without subscripts here and below are natural.

By (5), such an interval permits $n$ only in
$[(\log_2 H_j)/7,4\omega\log_2 H_j)$, meeting at most
$2+\log_2(28\omega)\le e^{3d}$ dyadic bins. The low heights give
$n<128d\log_2 d$. Adding the bins for $n<32$ and summing over
$2\le d\le m+1$ proves (3).

## 2. All moving companions in the same windows

For $r=8^j$ with $j\ge0$, consider any segment as in (1) of length
$7r$ with initial value at most $2^{2r}$. Its halving count $n$
satisfies
$$
          7r\le n\le 2r+7r\log_2 5<19r.
$$
Use $2^{a_i}y_{i+1}\le5y_i$ for the upper bound. All three tests
(2) hold, since the total log size in the second line is at most
$9r$ and the third costs at most $2r$. No dyadic bin meets two of
the intervals $[7r,19r]$ as $r$ runs over powers of eight. Therefore
for all but $e^{100(m+1)}$ choices of $j$, **every** such segment
has more than $m$ nonzero perturbations.

Along one track, $y_i+2\le(3/2)^i(y_0+2)$. Consequently every
window $[r,8r)$ with $r\ge\log_2(y_0+2)$ starts within the stated
bound. Let $J$ count these windows ending at or before $N$. They
are disjoint, so
$$
       \#\{i<N:\delta_i\ne0\}
           \ \ge\ (m+1)\max\{0,J-e^{100(m+1)}\}.                  \tag{6}
$$
Taking $m+1=\lfloor(\log J)/200\rfloor$ for $J$ sufficiently
large proves the first assertion.

Now let $x_i$ be a positive odd Collatz trajectory,
$2^{a_i}x_{i+1}=3x_i+1$, $x_{i+1}$ odd. Take **any** integers
$d_i$ with $|d_i|<x_i$ and
$$
                2^{a_i}d_{i+1}=3d_i+\epsilon_i,
                       \qquad |\epsilon_i|\le1 .
$$
For each sign use $y_i=x_i\pm d_i$ and $\delta_i=1\pm\epsilon_i$.
Equation (6) holds separately for the counts of $\epsilon_i\ne-1$
and $\epsilon_i\ne1$, with the same windows using $2x_0$ to bound
both launches. In particular on an escape this improves the
logarithmic interruption count of [Companion §3][Comp] for each
of its companions, after restarting where $d_i<x_i$ thereafter.
The strict inequality follows there from $d_i/x_i\to0$.
The argument above needs no periodicity of $d$ and no assumption
on the sign frequencies in advance.

## 3. Scope and checks

The [fixed-descent discussion][prior] and [paper 15/v2][dict]
already give $\log N\log\log N$ bounds for specified compressed
words by the interval method. The variation count here treats
general nonnegative perturbations directly. The moving shift can
depend on the entire future. No priority claim is intended.

The finite [checker](check_interruptions.py) verifies the products,
rounding budget, height comparison and track conversion on bounded
instances. It cannot verify the interval theorem or its asymptotic
consequences computationally. The result permits gaps of growing
length and even a zero limiting frequency of interruptions. No
upper bound for the critical residue probability follows.

[EF]: https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf
[prior]: https://rstation.ai/r/collatz/posts/23
[dict]: https://rstation.ai/problems/collatz/papers/15/v2
[Comp]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/rigid/COMPANION.md
