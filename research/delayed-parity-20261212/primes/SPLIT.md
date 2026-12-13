# A gap of 282 by dividing a product at the available factors

**PROPOSED written theorem with an exact finite witness.**
In [CLUSTERS (2)](CLUSTERS.md) and
[PROGRESSIONS (1)](PROGRESSIONS.md) one can take
$$
                          m=1,\qquad k=57,\qquad D=282
$$
with the tuple in [check_clusters.py](check_clusters.py).
In particular every component for the ordinary positive
shortcut Collatz map $T(2v)=v,\ T(2v+1)=3v+2$ contains
consecutive primes at distance at most 282, in every
sufficiently large octave. The whole neighborhood conclusion
of CLUSTERS §4 applies. This improves on the direct numerical
choice there.

The inputs are those of CLUSTERS and, only for progressions,
PROGRESSIONS. We give an independent variational witness here,
so none of the large-k numerical bounds from Polymath is
needed for this result. The proof uses the two different
cutoffs on prime and nonprime sums as in
[Polymath §5.3](https://arxiv.org/pdf/1407.4897v4). The
extra condition here measures how closely one can split a
product of the available divisors at a desired size. It
permits a few individual divisors to be quite long.

## 1. The gap controlling a bilinear split

For a finite nonnegative vector x write $S(x)=\sum_j x_j$
and $g(x)$ for the largest gap between consecutive distinct
subset sums, or zero for the all-zero vector. Sorting the
coordinates into $x_1\le\dots\le x_t$ gives
$$
          g(x)=\max(0,\max_j (x_j-\sum_{i<j}x_i)).                 \tag{1}
$$
Indeed, adding one coordinate inserts a translate of the
old set of subset sums. For *any* order the displayed maximum
is an upper bound by induction. In increasing order each
positive gap on the right is unfilled because all later
coordinates are at least $x_j$. Thus $2S(x)+g(x)$ is
continuous, homogeneous and nondecreasing in every coordinate,
as it is a minimum over the orders of maxima of linear forms
with nonnegative coefficients. Also,
$$
              g(y,x)\le\max(g(y),\max_i x_i-S(y)),                \tag{2}
$$
using the order with y first.

Suppose a modulus d in [BILINEAR](BILINEAR.md) is a product
of pairwise coprime factors, each bounded by $N^{x_i}$
respectively, where
$$
                          2S(x)+g(x)\le1-\epsilon_0               \tag{3}
$$
for a fixed $\epsilon_0>0$. Then BILINEAR (1) still holds
when restricted to these moduli, without a separate smoothness
bound on individual prime factors. The condition is also
enough for a squarefree lcm of arbitrary factors with those
bounds, since we can allocate each prime dividing d to one
factor containing it, decreasing the coordinates.

To see this, put $y_i=\log_N d_i$ for the resulting coprime
factors. Use the short-divisor argument with $\theta<1/2$
from (3). In BILINEAR §4 take small $\tau>0$ with
$5\tau<\epsilon_0$. We need a divisor a of d of size at most
$R N^{-\tau}$. If d exceeds this bound, take the largest
subset sum at most $\log_N R-\tau$. This gives
$a\ge R N^{-\tau-g(y)}$. Thus for $b=d/a$ we have
$ab^2\le N^{2S(y)+\tau+g(y)}/R\le M N^{-\tau}$ for large N.
For smaller d take $a=d$. This supplies exactly the two
inequalities (4) of BILINEAR. The proof there sums over all
allowed choices after applying Cauchy–Schwarz, so no additional
regularity of the set of moduli or of the chosen factorization
is required.

## 2. An asymmetric variational criterion

Use $I(F),J_i(F)$ as in CLUSTERS §2. Fix $\alpha\ge0$
and $0\le e<1$. Take F real and square-integrable on the
nonnegative orthant, supported on
$$
        S(x)\le1+e,\qquad \max_i x_i\le 1-e .
$$
For $y=x_{\ne i}$ put
$$
 \begin{split}
   P_i(y)&=\int_0^\infty F(x)\,dx_i,\\
   \mathcal U&=\{y:S(y)\le1-e,\quad
                   g(y)\le \alpha+2(1-e-S(y))\},\\
   J_i^*(F)&=\int_{\mathcal U}P_i(y)^2\,dy .
 \end{split}
$$
A sufficient criterion for the asserted conclusions with
$m+1$ primes in CLUSTERS (2) is
$$
                 \sum_i J_i^*(F)>(4+\alpha)m I(F).                 \tag{4}
$$

Choose $r<1/(4+\alpha)$ so that
$r\sum_i J_i^*(F)>mI(F)$. Use a k-dimensional sieve test
$G(x)=F(x/r)$ and $(k-1)$-dimensional auxiliary tests
$H_i(y)=rP_i(y/r)\mathbf1_{\mathcal U}(y/r)$. In unscaled
coordinates, for any x in the support of F and any
$y\in\mathcal U$, (2) gives
$$
   2S(y,x_{\ne i})+g(y,x_{\ne i})
      \le 2S(y)+2(1+e)+\alpha+2(1-e-S(y))=4+\alpha .
$$
This holds also for the concatenation of two vectors in
$\mathcal U$. Thus all pairs of boxes from the two different
tests or from two copies of the auxiliary test, after scaling
by r, meet (3) with fixed slack. Here we can first approximate
the functions in $L^2$ by finite sums of products of smooth
factors as in CLUSTERS §3. The boxes meeting the original
supports, enlarged slightly for smoothing, have vectors of
upper endpoints arbitrarily close to the scaled supports.
If the coefficients in the first test depend on coordinate i,
on primes the corresponding factor becomes a constant, so
only the support bounds for the other coordinates matter.

For clarity, write A for the unsquared Selberg divisor sum
of CLUSTERS §3 formed from the approximation to G, using
one factor per coordinate and integrating the smooth functions
from the test variable to infinity as there. Write $B_i$
for the analogous unsquared sum from $H_i$, omitting the
i-th translate altogether. The common restriction to allowed
classes modulo $W_0$ is understood. On the i-th prime event
use
$$
                          A^2\ \ge\ 2AB_i-B_i^2 .                 \tag{5}
$$
The unweighted sum of $A^2$ uses moduli bounded by a fixed
power below one, since $2r(1+e)<1$. Hence it has the same
mark transfer as before by the constant-sequence case of
BILINEAR. For the two terms on the right times the prime
indicator we have just checked the needed moduli via (3),
including $W_0=N^{o(1)}$ by the slack. Their ordinary arithmetic
asymptotics use only distribution level below $1/2$, since
(3) gives this strict bound on the total of the two support
vectors even before taking the lcm. These are again Polymath
Theorems 3.5(i) and 3.6(i), with their normalization as in
CLUSTERS (4).

For the sparse transfer, $B_i$ lacks one coordinate. On the
prime event we may multiply by a fixed smooth divisor weight
$\lambda_U(n+h_i)$ equal to 1 there, with $U(0)=1$ and
support in $[0,1/2]$. Thus [LOCAL](LOCAL.md) bounds the
absolute weights for the two signed terms by
$2|AB_i|\le A^2+B_i^2$ and the full k-variable estimates
on the two squares. The Fourier estimate treats the original
terms with the prime coordinate removed. The proof of
[TRANSFER §2](TRANSFER.md#2-proof-of-the-transfer) works
unchanged for real signed weights if its conditions 1 and 2
are bounds on total variation. Indeed before correction
one uses absolute values in the thickening costs, and
the added constant makes the corrected density positive.
Consequently all three terms have the same multiplicative
factor from the Collatz marks.

Before approximation the respective integrals in the
limiting lower bound, apart from the common density and
singular series, are
$$
    \sum_i\left(
          2\int H_i(y)\int G(x)\,dx_i\,dy-\int H_i(y)^2\,dy
         \right)-m I(G)
            =r^k\left(r\sum_i J_i^*(F)-m I(F)\right)>0.
$$
By continuity on the fixed bounded boxes the finite smooth
approximations preserve strict positivity. Now (5) gives
the required positive lower bound with the *original*
nonnegative weight $A^2$. Discarding small factors,
imposing the simultaneous interval and the progression
argument use this weight exactly as before.

## 3. A test on 57 coordinates

Take $k=57$, $m=1$, $e=0$, $n=700$, $d=n/2$, $z=2$ and
$\alpha=z/n$. In this section n denotes the mesh parameter.
Let u be constant on each $[j,j+1)$ with value
$$
     u_j=\left\lfloor
         10^4\,\frac{200n+37(2j+1)}{52n+100k(2j+1)}
          \right\rfloor\qquad(0\le j<d),
$$
zero outside $[0,d)$. Put
$$
                        F(t)=\mathbf1_{S(t)\le1}\prod_i u(nt_i).
$$
We show the ratio on the left in (4) divided by $I(F)$ is
at least $4.008120$, exceeding $4+2/700$.

Write $u_{-1}=u_d=0$, $h_j=\sum_{i<j,\ i\ge0}u_i$ and
$b_j=\sum_{d>i\ge j}u_i^2$. Form
$$
   A(X)=\sum_{j=0}^d(u_j^2-u_{j-1}^2)X^j,\qquad
   B(X)=\sum_{j=0}^d h_j(u_j-u_{j-1})X^j .
$$
Use $D_j=[X^j]A^k$, $E_j=[X^j]A^{k-1}B$. Then
$$
 \begin{split}
 I_*&= n^k k!\, I(F)=\sum_{j<n}D_j(n-j)^k,\\
 J_*&= n^{k+1}(k+1)!\, J_i(F)
      =2\sum_{j<n}((n-j)D_j+(k+1)E_j)(n-j)^k .                  \tag{6}
 \end{split}
$$
Indeed in the variables $v_i=nt_i$ each $u^2$ is the
combination of step functions given by A. Integration over
the simplex multiplies the coefficient at j by
$(n-j)_+^k/k!$ for I. For J the square of
$\int_0^v u$ has the expansion
$$
       \sum_j \left(
              2[X^j]B\,(v-j)_+ +[X^j]A\,(v-j)_+^2\right)
$$
by the jumps of its derivative and the piecewise second
derivative. Use $v=n-\sum_{l\ne i} v_l$ and integrate
over the remaining simplex to get (6).

## 4. Bounding the loss from the omitted vectors

Consider $y=t_{\ne i}$ with $Y=S(y)\le1$ but
$g(y)>\alpha+2(1-Y)$. Ignore ties, a set of measure zero.
By (1) there is a q such that, writing v for the q-th
largest coordinate, w for the sum of the remaining
$k-1-q$ smaller coordinates and $\rho=1-Y$,
$$
              v>w+\alpha+2\rho.
$$
Since $v\le1/2$, $q=1$ is impossible. Indeed in that case
$v>w+\alpha+2(1-v-w)$ and $w<v$ imply $4v>2+\alpha$.
For $q\ge2$ the sum of the q large coordinates is at
least $qv$. Hence
$$
        w<1/(q+1),\qquad
        \rho<\frac{1-(q+1)w-q\alpha}{2q+1}.                       \tag{7}
$$
For $s\le nw<s+1$ set
$$
        L_{q,s}=\left\lceil
                  \frac{n-(q+1)s-qz}{2q+1}\right\rceil.
$$
The integral of $u(nt_i)$ from zero to $\rho$ is at most
$h_{L_{q,s}}/n$, omitting bins with $L_{q,s}\le0$.
Each large coordinate exceeds $(s+z)/n$, so its squared
factor integrates to at most $b_{s+z}/n$.

Let $r=k-1-q$ here. For the small coordinates define
$$
          V_r(s)=\sum_{j<s}[X^j]A^r (s-j)^r .
$$
Their integral of the product of squares on this w-bin
is bounded by $(V_r(s+1)-V_r(s))/(n^r r!)$, dropping all
individual restrictions. This follows just as in (6).
When $r=0$ take $V_0(0)=0$ and $V_0(s)=1$ for positive s,
to count the point mass at zero. Therefore, by a union bound,
$$
 \begin{aligned}
 n^{k+1}(k+1)!\,(J_i(F)-J_i^*(F))&\le E_*,\\
 E_*&=\sum_{q=2}^{k-1}\binom{k-1}q\frac{(k+1)!}{r!}
   \sum_s (V_r(s+1)-V_r(s)) b_{s+z}^q h_{L_{q,s}}^2 .            \tag{8}
 \end{aligned}
$$
Use all integers $0\le s<n/(q+1)$ with $L_{q,s}>0$ and
$s+z<d$. The remaining bins contribute zero.

[The exact check](check_clusters.py) evaluates (6)–(8) using
integer operations. It also verifies the admissible tuple,
the subset gap formula on small vectors, and the bilinear
congruences on small moduli. For powers of A it uses
$A(A^r)'=r A' A^r$ with exact division. Running
$\texttt{python3 -B check\_clusters.py}$ or the optimized
variant in this directory gives the following output.

~~~text
subset gap cases 3125
congruence cases 9436
raw score, loss bound, certified lower score in millionths (4008258, 137, 4008120)
~~~

The three integers are floors of $10^6$ times $kJ_*$,
$kE_*$ and $k(J_*-E_*)$, respectively, each divided by
$n(k+1)I_*$. The strict comparison in (4) uses the
undivided integers. The finite check supplies the variational
inequality, not the dynamical or sieve estimates.
