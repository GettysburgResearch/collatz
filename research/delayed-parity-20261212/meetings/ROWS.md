# A uniform first-visit bound and the local clock on an escape

**PROPOSED written theorem.** Take $T(2u)=u,\ T(2u+1)=3u+2$
on the positive integers. Let $x$ be uniform on $1,\ldots,X$,
with $X\ge2$ an integer. Write
$$
 \gamma=\log_2 3,\quad \alpha=1/\gamma,\quad
 \mu=1-\gamma/2,\quad \nu=\mu\log2,\quad L=\log_2 X,\qquad
 t_*=L/\mu,\qquad s_*=\gamma\sqrt{t_*}/(2\mu),
$$
using natural logs without subscripts. Let $\phi$ be the
standard normal density. At a positive integer target y let
$r_y(x)$ be the first date at y, including zero and using
$\infty$ for no visit. Define $m_y=\min\{x:r_y(x)<\infty\}$.
Uniformly over **all** positive targets and dates, for every
$A>0$,
$$
 \boxed{\displaystyle
    \Pr(r_y(x)=n)\ll_A
           \frac{(1+\log m_y)^{-A}}{s_*}\qquad(n\ge0).}          \tag{1}
$$
In particular there is no factor for the length of a cycle, or
for the length of the segment from $m_y$ to y.

Each escaping component C has least member $m_C$. Put
$z_j=T^j m_C$ there. For $x\in C$ define the **signed**
clock $\tau(x)=t-j$ when $T^t x=z_j$. This is consistent
since $z_j$ never repeats, and $\tau(Tx)=\tau(x)-1$.
Take the probability measure $\mu_C$ on the circle and
the corrected height H of [UNWEIGHTED §2](../local/UNWEIGHTED.md).
Write
$$
 \begin{split}
 B(v)&=\tfrac32(\log3)3^{v-\lceil v\rceil},\\
 W_C(u)&= d_C\int B(u+\log_3 H(m_C)+v)\,d\mu_C(v).
 \end{split}
$$
Here $d_C$ is the ordinary density of C. These are continuous
profiles $W_C$ of mean $d_C$, and
$(\log3)d_C/2\le W_C\le3(\log3)d_C/2$.
We obtain an actual local limit in this integer clock,
$$
 \boxed{\displaystyle
 \sum_{C\ {\rm escaping}}\sup_{j\in\mathbb Z}
 \left|s_*\Pr(x\in C,\tau(x)=j)
     -\phi\left(\frac{j-t_*}{s_*}\right)
               W_C(\alpha j-\log_3 X)\right|\longrightarrow0.}  \tag{2}
$$
The sum-norm approximation without the factor $s_*$ follows
as well, see §4. The local bound and profile yield a second
scale for independent meetings.

The signed trit input is [TAO (1)](../harmonic/TAO.md)
using Tao's Proposition 7.3. We also use
[CORRECTION](../bit/CORRECTION.md) for the identification,
continuity and bounds of $W_C$. The ordinary component
densities and countable additivity are as in
[MEET](../trace/MEET.md) or [WEYL](../trace/WEYL.md) and
[TERMINALS §5](../local/TERMINALS.md).
Our starting point is the transport in [SAMPLING](../local/SAMPLING.md).
A uniform sum-norm error $o(1)$ alone does not suffice after
scaling by $s_*$. The key estimate here takes a **separate
cutoff at every clock value** before summing.

## 1. Arbitrary cutoffs at the labels

We consider two label families $\mathcal F$ on positive
integer z, using indicator functions $f_\ell(z)$.
In the first, for one target y, label by $r_y(z)$ and
drop misses. In the second label by $(C,\tau(z))$ on
escaping components and drop all other starts.
For $I_i=[2^i,2^{i+1})$ and
$D(z)=3\mathbf1_{z\equiv2\bmod3}-1$,
$$
 \begin{split}
  \#\{\ell\text{ represented on }I_i\}
                        &\ll 2^{(1-\epsilon)i},\\
  \sum_{\ell\in\mathcal F}\sup_u
    \left|\sum_{\substack{z\in I_i\\z\le u}}D(z)f_\ell(z)\right|
                        &\ll_A 2^i(1+i)^{-A}                     \tag{3}
 \end{split}
$$
with an absolute $\epsilon>0$, uniformly also in y.

Indeed use $h=\lfloor i/4\rfloor$. Except for fewer than $2^h$
starts hitting y strictly before h in the first family, the
label is readable from $T^h z$ alone, adding h on the clock.
In the second family there is no exception. The binary period
on this octave gives fair bits through h, so all but
$O(2^i\exp(-c i))$ values have odd count at most $0.55h$
by the binomial tail. The endpoints of the latter words are
bounded by $2^{i+1-h}3^{0.55h}+(3/2)^h$ by the affine formula.
Since $0.55\gamma<1$, this proves the first line.

For the second line first use any subinterval of length
$H\ge 2^{\epsilon i/2}$ in $I_i$. With the labels read
from $T^h z$, the **sum** of absolute values at this common
subinterval is $O_A(H(1+i)^{-A})$, by [TAO (1)](../harmonic/TAO.md)
with signs chosen per label. Indeed $h\ge\lfloor(\log_2 H)/4\rfloor$.
Decompose each chosen prefix into its maximal aligned dyadic
subintervals down to length $2^{\lceil\epsilon i/2\rceil}$.
At each length even the sum over **all** dyadic intervals
at that length, charging all labels on each, costs
$O_A(2^i(1+i)^{-A})$. Increase A to sum over lengths.
A remaining piece per label costs $O(2^{\epsilon i/2})$,
so the first bound suffices. For the endpoint-read labels
the same cardinality bound applies by the same proof.
The exceptional starts for first visits cost $O(2^h)$
in the whole estimate by counting each changed label on
a given start at most once on each side.

## 2. The signed expansion in an initial interval

For a real width $Y>0$ define
$$
 A_\ell(Y)=\frac1Y\sum_{1\le z\le Y} f_\ell(z),\qquad
 R_{\ell,i}(Y)=\frac1{3Y}\sum_{z\in I_i} f_\ell(z)
       \big(3\mathbf1_{z\equiv2\ (3),\,2z-1\le3Y}
                          -\mathbf1_{2z\le3Y}\big).
$$
Write $R_\ell=\sum_i R_{\ell,i}$. In the first family set
negative labels to zero. In the second any shift $\ell-h$
means decreasing just the integer clock. From (3),
$$
  \sum_\ell \sup_{Y>0}|3Y R_{\ell,i}(Y)|
                \ll_A 2^i(1+i)^{-A}.                             \tag{4}
$$
The extra half-step at the upper boundary can add at most
three per represented label, absorbed by (3).

For the signed clocks, splitting by parity gives
$$
 A_\ell(Y)=\tfrac12 A_{\ell-1}(Y/2)
          +\tfrac12 A_{\ell-1}(3Y/2)+R_{\ell-1}(Y).
$$
For the first-visit labels $n\ge0$, add on the right the term
$$
    \frac{\mathbf1_{Y\ge y}}{Y}
          (\mathbf1_{n=0}-\mathbf1_{n=p_y}),
$$
where $p_y$ is the first positive return time from y to y
or infinity. Indeed the term at $x=y$ is the only discrepancy
with counting a first visit from $Tx$.

Use independent fair bits to define
$Y_k=X3^{Q_k}2^{-k}$, with $Q_k$ their count of ones through
k steps. Put $K_k(y)=\mathbb E[\mathbf1_{Y_k\ge y}/Y_k]$
for $k\ge0$, zero for negative or nonfinite k. Iteration gives
$$
 \begin{split}
 A_\ell(X)&=\sum_{k\ge0}\sum_{i\ge0}
                    \mathbb E R_{\ell-k-1,i}(Y_k)
                        &&\text{(signed clocks)},\\
 A_n(X)&=K_n(y)-K_{n-p_y}(y)
             +\sum_{k\ge0}\sum_{i\ge0}
                    \mathbb E R_{n-k-1,i}(Y_k)
                        &&\text{(first visits)} .                \tag{5}
 \end{split}
$$
For the first line $Y_k\to0$ almost surely by the strong law,
so a final $A_{\ell-k}(Y_k)$ has expectation tending to zero.

Here is a uniform summability check and the gain in local size.
When $R_{\ell,i}$ is nonzero we have $Y\ge 2^i/3$.
For $k\ge L/2$ the maximum binomial point probability and
geometric summation over the successive widths give
$$
 \mathbb E\frac{\mathbf1_{Y_k\ge 2^i/3}}{Y_k}
                               \ll 2^{-i} L^{-1/2}.
$$
For $k<L/2$ the bound $Y_k\ge2^{L/2}$ suffices if $i<L/4$.
For $i\ge L/4$ an extra factor $\sqrt L$ in this estimate
is absorbed in (4) by increasing A, using the trivial
$3\cdot 2^{-i}$. Thus on the first-visit side
$$
 \sup_n\sum_{k\ge0}\mathbb E |R_{n-k-1,i}(Y_k)|
                        \ll_A L^{-1/2}(1+i)^{-A}.                \tag{6}
$$
Indeed for fixed n each label is used at most once as k varies.
On the signed-clock side the same bound holds even with
$\sum_C\sup_j$ in place of $\sup_n$, since (4) sums over both
coordinates. The initial and return terms in (5) are
$O_A(L^{-1/2}(1+\log y)^{-A})$ by the same width estimates.
In the second line of (5) an octave with $2^{i+1}\le m_y$
is empty of all relevant labels. This proves (1).

## 3. The profile of the signed clock

We keep finitely many octaves in the first line of (5).
For $z$ on one of them in an escaping component C,
the relevant date is $k=j-\tau(z)-1$. For fixed $a>0$
and $k\ge0$, put $v_k=\alpha k-\log_3 X+\log_3 a$.
The uniform binomial local limit gives
$$
 s_*\mathbb E\left[\frac a{Y_k}\mathbf1_{Y_k\ge a}\right]
   =\nu^{-1}\phi((k-t_*)/s_*)B(v_k)+o_a(1) .                    \tag{7}
$$
In fact the expectation is
$\sum_{q\ge\lceil v_k\rceil}\Pr(Q_k=q)\,3^{v_k-q}$.
For bounded $|k-t_*|/s_*$ and $q-\lceil v_k\rceil$ bounded
the standardized argument $(2q-k)/\sqrt k$ differs from
$(k-t_*)/s_*$ by $o(1)$. Stirling's formula gives the local
factor $2\phi/\sqrt k$, and the geometric sum contributes
$(3/2)3^{v_k-\lceil v_k\rceil}$. The constant in (7) follows
since $2s_*/\sqrt{t_*}=\gamma/\mu=(\log3)/\nu$.
The geometric tail is uniform by the binomial maximum for
$k\ge L/2$, and each bounded shift of the lower grade then
has vanishing scaled mass if $|k-t_*|/s_*\to\infty$ by the
Gaussian upper bound on binomial point masses. For $k<L/2$
use $Y_k\ge 2^{L/2}$ directly. Negative k can be assigned
zero expectation in (7) since the right side is negligible.

Apply (7) to $a=(2z-1)/3$ and $2z/3$ in $R$. Changing the
normal argument k to j costs $o_z(1)$, but **preserve** the
exact k in $v_k$. With $u=\alpha j-\log_3 X$ the contribution,
after taking out $\phi((j-t_*)/s_*)/\nu$, is
$$
 \frac{3\mathbf1_{z\equiv2\ (3)}}{2z-1}
       B(u-\alpha\tau(z)+\log_3(z-1/2))
 -\frac1{2z}B(u-\alpha\tau(z)+\log_3 z).
$$
By the height identity in [CORRECTION](../bit/CORRECTION.md),
$H(Tx)=3^{x\bmod2}H(x)/2$, and $V(x)=x/H(x)$.
Hence $-\alpha\tau(z)+\log_3 z=\log_3 H(m_C)+\log_3 V(z)$
modulo one. The other term uses $(1-1/(2z))V(z)$.
The signed sums therefore converge, uniformly over u and
summably over C, to $\nu W_C(u)$ by CORRECTION (1) and
partial summation in the correction coordinate. To make
this last step explicit, all coordinates are in a fixed
compact subinterval of $(0,\infty)$, and B of their translated
log has uniformly bounded variation. One-sided values at jumps
are admissible by the uniform distribution-function bound,
using left limits as needed. Remove the octave cutoff in (5)
by (6). This proves (2).

## 4. Removing the restriction to a compact clock window

For each fixed escaping C, uniform equidistribution of
$\alpha j$ modulo one against continuous $W_C$ on long integer
intervals gives, at fixed $D>0$,
$$
 \sum_{|j-t_*|\le Ds_*}\Pr(x\in C,\tau(x)=j)
                   \longrightarrow d_C\int_{-D}^D\phi(s)\,ds .
$$
Indeed use (2) and Riemann approximation by fixed small bins
of the scaled variable. Since the total probabilities for C
converge to $d_C$, this proves tightness after scaling for
each C, with no assumption on the speed of its escaping path.
The sum over a complement of a fixed finite set of components
can be made arbitrarily small in the limit by countable additivity.
The approximating Gaussian profiles have the same property
since $W_C\ll d_C$. Thus the approximation (2) divided by
$s_*$ also holds in sum norm over both $(C,j)$.
