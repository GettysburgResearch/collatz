# Rapid decay in the presence of real curvature

**PROPOSED written theorem.** The only analytic input for §§1–3
is the localized modulus-three estimate [LP][LP] with its cited
inputs. In §4 we use in addition the [ordinary record decomposition][M].
The estimate applies in particular to the angular measures of
[Phase](PHASE.md), without any hypothesis on the number of escapes.

For comparison, [PR 237, Fourier][F] gives the inverse square root
of the log frequency for smooth phases with nonvanishing first
derivative, including **linear phases**. Here we obtain every inverse
power of the log frequency when the **second derivative** is bounded
away from zero. The finite estimate at the comparison scale saves a
power of the frequency. The rate in [LP][LP] limits what this
argument yields in the infinite measure.

## 1. An elementary finite estimate

Write $e(u)=\exp(2\pi i u)$, $T(2x)=x$, $T(2x+1)=3x+2$,
$Q_j(x)$ for the number of odd departures in the first $j$ steps,
$a=\log 2$, $b=\log 3$, $\nu=a-b/2$. Let $X$ be large,
$m=\lfloor(\log_2 X)/3\rfloor$, and let $I$ be any interval of
positive integers of length at most $CX$. Suppose that $G$ is any
function bounded by one of the pair $(Q_m(x),T^m x)$, and $\omega$
is real and twice continuously differentiable on the corresponding
real interval, with
$$
         X^{-1-1/500}\le|\omega''|\le C/X .
$$
Then for every real $\xi$,
$$
 \boxed{\displaystyle
   X^{-1}\left|\sum_{x\in I}
                 G(Q_m(x),T^m x)\,e(\omega(x)+\xi x)\right|
              \ll_C X^{-1/500}.}                                  \tag{1}
$$
A multiplier with bounded supremum and variation is allowed at
the cost of their sum, by partial summation.

In fact take $W=2^m$ and use complete blocks $x=jW+d$,
$0\le d<W$, losing $O(W)$ terms. On all the blocks use the **same**
partition into labels $\ell=(Q_m(d),T^m d)$, extending $T$ at zero.
The pair at $x$ is $(Q_m(d),3^{Q_m(d)}j+T^m d)$.
There are $O(W^{0.98})$ labels. Indeed the parity vectors of
length $m$ form a bijection on the $W$ inputs by the two affine
lifts. Those with more than $0.6m$ ones number at most
$2^{m H_2(0.6)}$ by the binomial bound with binary entropy in bits.
For grade $q\le0.6m$ we have $T^m d<3^q$. To see this apply the
same affine lift to $d-W$, since negative integers map to negative
integers. Both $H_2(0.6)$ and $0.6\log_2 3$ are less than $0.98$.

Put $S_\ell(v)=\sum_{d\in\ell}e(vd)$ and
$E(v)=\sum_\ell |S_\ell(v)|^2$. Orthogonality gives
$\int_0^1 E=W$, and $\int_0^1|E'|\ll W^2$ by Cauchy–Schwarz and
$\sum_\ell\int_0^1|S_\ell'|^2\ll W^3$. Set $v_j=\xi+\omega'(jW)$.
Before reduction modulo one these frequencies lie in an interval
of bounded length and have gaps at least
$\rho=W X^{-1-1/500}$, by the sign and size of $\omega''$.
Integrate $E$ over the disjoint intervals $[v_j,v_j+\rho)$
and bound the differences by its variation there. Thus
$$
                \sum_j E(v_j)\ll_C \rho^{-1} W+ W^2 .
$$
Taylor expansion costs $O_C(W^2/X)$ in the normalized sum.
After linearization bound the absolute block sum by
$\sum_\ell|S_\ell(v_j)|$. Cauchy–Schwarz gives the resulting
normalized bound
$$
     \ll_C X^{-1}\left((X/W) W^{0.98}
                            (X^{1+1/500}+W^2)\right)^{1/2}
          \ll_C X^{-1/500}.
$$
This proves (1). The saving uses the compression of many binary
inputs into one exact label and the sweep of the derivative
across the blocks.

## 2. The harmonic escape phases

For the measures $\Xi_C$ of [Phase §1](PHASE.md) on the circle of
length $b$, write $\widehat\Xi_C(k)=\int e(ku/b)\,d\Xi_C(u)$.
Then for every $A>0$
$$
 \boxed{\displaystyle
        \sum_{C\ {\rm escaping}}|\widehat\Xi_C(k)|
                  \ll_A (\log(2+|k|))^{-A} .}                     \tag{2}
$$
In fact for each component choose any complex $\lambda_C$ of
modulus at most one and put
$$
 t=2\pi k/b,\qquad
 f(x)=\lambda_C\exp(ita d(x))\quad(x\in C\text{ escaping}),
     \qquad f(x)=0\quad\text{otherwise}.
$$
Here $d(x)$ is the terminal date offset, so $f(Tx)=e^{ita}f(x)$.
The test $g(x)=x^{it}f(x)$ has
$$
             |g(Tx)-g(x)|\le |t|/(3x)
$$
because $e^{itb}=1$. Also $f(x)$ is a function of $T^m x$ at
every fixed date $m$.

We show that the mean of $g$ on $[Y,2Y)$ is
$O_A((\log |t|)^{-A})$, uniformly for
$Y\ge Y_0=|t|^{1+1/2000}$ and large $|t|$.
While $Y>Y_0$, compare it with the equal-weight average of the
means at scales $Y/2,3Y/2$. Splitting into even and odd and using
$g(Tx)$ costs $O((1+|t|)/Y)$ with integer rounding. The odd
branch uses the class $2\bmod3$. To remove this class, take
$h=\lfloor(\log Y)/10000\rfloor$ and replace $g(z)$ on its
interval by $g(T^h z)$ at cost $O(|t|2^h/Y)$, since
$T^j z\ge 2^{-j}z$. Compare the means on consecutive complete
intervals of length $2^{4h}$ by [LP, equation (1)][LP]. At date
$h$ it gives a total variation error $O_B((1+\log Y)^{-B})$
for every $B$, uniformly in the interval. The last piece costs
$O(2^{4h}/Y)$, and counting each class introduces a relative
$O(2^{-4h})$ rounding error. The step therefore costs
$O_B((1+\log Y)^{-B})$ in all.

Iterate until the first scale at most $Y_0$. Its logarithm follows
the fair walk with increments $-a,b-a$ of negative mean $-\nu$.
The expected visits to every unit strip are bounded absolutely.
Indeed after the first visit, a revisit $j$ steps later requires
a sum of increments at least $-1$, exponentially unlikely for
large $j$ by the binomial tail. Thus the accumulated cost is
$O_B((\log |t|)^{1-B})$ for $B>1$.
On the stopping scale $X\in[Y_0/2,Y_0]$ apply (1) with
$\omega(x)=(t/2\pi)\log x$. Its second derivative has the stated
bounds for all sufficiently large $|t|$. This proves the mean
bound, also on every partial stopping octave by (1).

For the harmonic weight one may carry $1/x$ from the start.
Equivalently apply the same comparison to
$\sum_{Y\le x<2Y}g(x)/x$ with no other normalization. After
$z=Tx$ the weights are $1/(2z)$ on the even branch and
$3/(2z-1)$ on the odd branch, the latter replaceable by
$3/(2z)$ at total cost $O(1/Y)$. The short-block comparisons
allow $1/z$ by freezing it on each block. At the stopping scale
use partial summation in (1). Sum the harmonic estimates on the
complete octaves of $[e^D,e^{2D})$, bounding an incomplete octave
trivially, and divide by $D$. In the limit first take finitely
many $\lambda_C$ nonzero, then use arbitrary phases and finite
subsets. This gives (2).

Consequently every nonzero component measure, singular by
[Lag §2](LAG.md), is Rajchman with this quantitative bound.
In particular the convolution $W_C$ of [Phase](PHASE.md) has
an absolutely convergent Fourier series, since its other factor
has bounded variation. The sum over $C$ of the uniform errors of
the degree-$K$ truncations is $O_A((\log(2+K))^{-A})$ for every A.
Here the formula defining $W_C$ is continuous at every point,
as $\Xi_C$ has no atoms by Wiener's theorem, or directly by the
Fejér kernel and (2).

## 3. Uniform strict laws

Here a second form of (1) works with no global mark. For any
fixed $11/20\le\beta<a/b$ and target $z\ge1$, call a $t$-step
path from $x$ to $z$ strict if $\beta i-Q_i(x)<\beta t-Q_t(x)$
at every $i<t$. At grade $q=Q_t(x)$ put
$$
 Y=2^t3^{-q},\quad h=\log Y,\quad
 B=z-x/Y,\quad \gamma=a-\beta b>0.
$$
Strictness means every nonempty suffix has odd fraction below
$\beta$. Thus $h\ge\gamma t$ and
$0\le B\le C_\beta=1/(2(1-e^{-\gamma}))$ by summing the additive
halves with the multipliers of the shorter suffixes. Define
$$
   M_{t,q}(w)=Y^{-1}\sum_{x\text{ in this cell}} w(B),
       \qquad
   \Lambda_z(w)=\lim_{t\to\infty}\sum_q M_{t,q}(w).
$$
Use the empty path at $t=0$. This is the notation of
[Moments §1][M]. Here $\Lambda_z$ denotes a **measure**.
We recall the estimates needed for the limit below.

For $C$ fixed take $\|g\|_{C^1},\|\psi'\|_\infty,
\|\psi''\|_\infty\le C$ on $[0,C_\beta]$, with $\psi$ real
and twice continuously differentiable. For $R\ge2$, assume
$\inf|\psi''|\ge R^{-1/2000}$. Then for every $A$,
$$
  \boxed{\displaystyle
       \sup_{z\ge1}|\Lambda_z(g e(R\psi))|
                      \ll_{A,C,\beta}(\log R)^{-A}.}               \tag{3}
$$
This allows the phase and amplitude to depend on $z$ and $R$,
and a stationary point of $\psi$ is permitted.

For clarity we supply the scalar estimates. Let $F_{t,q}(x)$
be the indicator of the cell, and set
$d_3(x)=3\mathbf1_{x\equiv2\bmod3}-1$.
The mass $M_{t,q}(1)$ is $O_\beta(1)$ by counting integers
in the interval of length $C_\beta Y$. It is exponentially
small if $\beta t-q\le c t$ for sufficiently small fixed $c$.
Indeed choose a small $\rho>0$ with $\rho a<\gamma/2$, put
$r=\lfloor\rho t\rfloor$, and then take $c$ small. Strictness
forces $Q_r(x)>\beta r-ct>(1/2+c')r$ for some $c'>0$ at
large $t$. Count by the parity bijection on complete periods
of $2^r$, with the incomplete period costing $O(2^r/Y)$.

Otherwise, for $l=\lfloor c_0t\rfloor$ with $c_0$ sufficiently
small, the cell is a function of $(Q_l,T^l)$ alone. All the
earlier inequalities hold automatically by $\beta l<ct$. On
intervals of length $2^{4l}$ the signed sum of $d_3 F_{t,q}$
divided by the length is $O_D((1+t)^{-D})$ for every $D$
by [LP][LP], including the negligible rounding term. Choose
$4c_0a<\gamma/2$. The enclosing interval therefore gives
$$
         Y^{-1}\left|\sum_x d_3(x) F_{t,q}(x)\right|
                     \ll_{D,\beta}(1+t)^{-D} .
$$
For a fixed Lipschitz test $w$ the same estimate holds with
constant depending on its Lipschitz norm, by freezing it on
each comparison interval and using $2^{4l}/Y\ll e^{-\gamma t/2}$.

Prepending a step gives a recurrence
$$
     M_{t+1,q}(w)=\tfrac12(M_{t,q}(w)+M_{t,q-1}(w))+E_{t,q}(w).
                                                                    \tag{4}
$$
Use zero extension off the range of grades. The even predecessor
is $2x$, with weight multiplier $1/2$. The odd predecessor
$(2x-1)/3$ is available exactly in class two, with multiplier
$3/2$ and change $+1/(2Y)$ in $B$. This gives the signed sum
above with factor $1/2$, and a shift error $O_w(1/Y)$.
Invalid new grades use only old grades of small score, so can
be discarded with exponentially small error. Thus
$E_{t,q}(w)\ll_{D,w,\beta}(1+t)^{-D}$. This proves existence of
the limit and its bounded mass by summing (4). Use positivity
and approximation for continuous tests.

It also shows that for fixed $\epsilon>0$ the total mass at
$|q-t/2|>\epsilon t$ is $O_{\epsilon,D,\beta}((1+t)^{-D})$.
Iterate (4) at $w=1$. Each input at row $j$ is shifted by a
fair binomial of length $t-j$. Inputs from $j\le\epsilon t$
have an exponential tail at the stated deviation by the binomial
bound, and the later inputs have rapidly decreasing total cost.

Now set $w=g e(R\psi)$ and $H=(1+1/2000)\log R$. Fix
$\epsilon$ sufficiently small in terms of $\beta$. Whenever
$|h-H|\le1$ and $|q-t/2|\le\epsilon t$, apply (1) at $X=Y$.
Indeed the cell is readable at $m=\lfloor(\log_2 Y)/3\rfloor$
since $\beta m<\beta t-q$ for the stated range of $\beta$.
Here $h/t=\nu+O(\epsilon)$ and $\nu/(3a)<0.07$.
For $\omega(x)=R\psi(z-x/Y)$ we have
$R^{1-1/2000}/Y^2\le|\omega''|\le CR/Y^2$, within the bounds of
(1) when $|h-H|\le1$ and $R$ is large. Thus
$$
                   |M_{t,q}(w)|\ll_{C,\beta}Y^{-1/500}            \tag{5}
$$
on these central cells.

On all central old cells $h\ge H-1$, the **errors** in (4)
still have the uniform bound $O_{C,D,\beta}((1+t)^{-D})$.
In fact take $c_0$ in the comparison small enough that
$R\,2^{4l}/Y$ decreases exponentially in $t$ throughout the
range, using $h\ge\gamma t$ and $\log R\le(h+1)/(1+1/2000)$.
This treats the oscillation in the frozen intervals and the
half-shift error alike. On noncentral cells use the total
mass bound from (4) at $w=1$.

Finally sum (4) only over the **new** cells of $h\ge H$ and
subtract the previous sum on this side. The only old cells where
the two binomial children give a boundary error have $|h-H|\le1$,
since each increment has absolute value below one. Use (5) and
the noncentral bound there. All involved old cells have
$t\ge(H-1)/a$, with at most $t+1$ grades. The sum of all errors
from the initial empty side to the full row limit is
$O_{A,C,\beta}((\log R)^{-A})$. This proves (3).

## 4. Correction variables and convolution

Use the measures of [Moments][M]. For a nonperiodic target $y$,
$\sigma_y$ is the limiting measure of
$$
          U=\prod_{v\ {\rm odd\ departure}}\frac{3v}{3v+1}
$$
over starts reaching $y$, using departures up to that visit and
weights $\nu/(x\log X)$ on starts $x\le X$. For an escaping
component $C'$ use the same weights and the full infinite product
on starts in it, giving $\sigma_{C'}$. By [Moments][M] all these
products lie in a common $[c_*,1]$ with $c_*>0$.

Take $g,\phi$ on this interval with
$\|g\|_{C^1},\|\phi'\|_\infty,\|\phi''\|_\infty\le C$ and
$\inf|\phi''|\ge c>0$ with continuous second derivative.
Then for $R\ge2$ and every $A>0$
$$
 \boxed{\displaystyle
      \sup_{y\ {\rm nonperiodic}} |\sigma_y(g e(R\phi))|
         +\sum_{C'}\sup_{g,\phi}
                       |\sigma_{C'}(g e(R\phi))|
                    \ll_{A,C,c}(\log R)^{-A}.}                    \tag{6}
$$
Indeed apply [Moments, §2, (7)][M] with a fixed $\beta$ close
enough to $a/b$. There the decomposition over strict roots $z$
has a summand for $g e(R\phi)$ equal to
$$
     \frac1z\int \frac{g(v_z u)}u e(R\phi(v_z u))\,d\Lambda_z(B),
               \qquad u=1-B/z,\qquad c_*\le v_z\le1.
$$
On the support $u,v_z u\ge c_*$. The sum of $1/z$ over $z>Z$
is $O(Z^{-\eta})$ for a fixed $\eta>0$, uniformly for a single
target and simultaneously over all escapes. This is exactly the
dyadic root count of that section. For $z\le R^{1/10000}$,
extend $\phi$ below $c_*$ by its quadratic Taylor polynomial at
$c_*$ and use a smooth cutoff for the denominator, extending
$g$ with bounded $C^1$ norm. The phase in $B$ has curvature
at least $c c_*^2/z^2$, sufficient for (3) for large $R$,
and uniformly bounded first and second derivatives. For larger
$z$ use the mass bound. This proves (6) including the logarithm
of $U$ as phase.

For a single strict law $\Lambda_z$ and a fixed shape $\psi$
with $c\le|\psi'|,|\psi''|\le C$ on $[0,C_\beta]$, let $\mu$
denote the image of $g\Lambda_z$ under $\psi$, with $g$ as in
(3). We also obtain, for every $p>2$ and $D>0$,
$$
         \int_{\mathbb R}|\widehat\mu(s)|^p
                      (1+\log(2+|s|))^D\,ds\ll_{p,D,c,C,\beta}1. \tag{7}
$$
Indeed the infinity-norm bound of [Moments, (5)][M] gives
$\sup_x|\mu|([x,x+r])\ll r\log(2/r)$ on $0<r\le1$, where
$|\mu|$ is total variation. Hence
$\int_{-K}^K|\widehat\mu|^2\ll\log(2+K)$ for $K\ge1$ by a
Gaussian majorant and grouping the distance in multiples of $1/K$.
On the intervals $2^j\le|s|\le2^{j+1}$ apply (3) with arbitrarily
large exponent to the remaining $p-2$ powers of the transform.
Summation gives (7). Thus two such laws convolve to an $L^2$
density and three to a continuous bounded density, with arbitrary
logarithmic weights on the corresponding Fourier estimates.
Here (7) and this last conclusion concern strict laws, before
summing over the roots in (6).

Neither the rapid log decay nor the convolution assertions
imply vanishing of an escape mass. In particular singularity in
[Lag](LAG.md) is compatible with (2).

[LP]: https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md
[M]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/MOMENTS.md
[F]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/FOURIER.md
