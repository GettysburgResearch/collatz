# The second meeting scale for starts adding to one integer

**PROPOSED written theorem.** Use $T(2u)=u,\ T(2u+1)=3u+2$.
Fix $r\ge2$. For $N\ge r$ sample an ordered composition
$$
                     x_1+\cdots+x_r=N,\quad x_i\ge1
$$
uniformly. For $r=2$ these inputs are $x,N-x$ with x
uniform on $1,\ldots,N-1$. Put
$$
  \gamma=\log_2 3,\quad \mu=1-\gamma/2,\quad
  t_N=\log_2 N/\mu,\quad s_N=\gamma\sqrt{t_N}/(2\mu),
                    \quad n_N=\lfloor t_N\rfloor.
$$
Let $J_N$ be $s_N^{r-1}$ times the probability that at
$n_N$ the r paths have a common endpoint, with each
path simple through that date. It is enough to check
that the common endpoint is a first visit on every path.

For each escaping component C use the atomless measure
$\omega_C=\sigma_C/\nu$ on $[c_*,1]$ of
[CORRECTION](../bit/CORRECTION.md), of mass $d_C$.
Write $\phi$ for the standard normal density. Put
$$
 \begin{split}
  D_r^+&=(r-1)!(\log3)^{r-1}
   \sum_{C\ {\rm escaping}}\int
       \sum_{k_2,\ldots,k_r\in\mathbb Z}
       \frac{\prod_i (3^{k_i}v_i)}
            {(\sum_i 3^{k_i}v_i)^r}
                          \prod_i d\omega_C(v_i),\qquad k_1=0,\\
  I_r&=\int_{-\infty}^0\phi(w)^r\,dw .
 \end{split}                                                       \tag{1}
$$
Then
$$
 \boxed{\displaystyle
    \lim_{X\to\infty}\frac1X\sum_{r\le N\le X}
                   |J_N-I_r D_r^+|=0 .}                            \tag{2}
$$
For $r\ge21$, and already for $r\ge13$ with the additional
[FLOOR](../slopes/FLOOR.md) input, we have
$$
                 \boxed{J_N\longrightarrow I_rD_r^+.}             \tag{3}
$$
The inputs for the general theorem are [POWER](POWER.md)
with its dependencies and the independent-start limit
[SECOND](SECOND.md). The proof uses an estimate on each
finite inverse clock row. Weak convergence on the two
input coordinates would give only signed averages over N.

For two starts the constant in (2) is
$$
 \frac{\log3}{4\sqrt\pi}
   \sum_{C\ {\rm escaping}}\iint
       \sum_{k\in\mathbb Z}
            \frac{3^k v w}{(v+3^k w)^2}\,d\omega_C(v)d\omega_C(w).
                                                                    \tag{4}
$$
In every case the constant is comparable to
$\sum_{C\ {\rm escaping}} d_C^r$ for fixed r.
For the lower bound take all $k_i=0$. For the upper,
each summand of the kernel is
$O_r(3^{-\sum_i(m-k_i)})$ with $m=\max k_i\ge0$.
For fixed m first sum over the nonnegative differences
for $i\ge2$ and use $k_1=0$ to sum the factor $3^{-m}$.

### A test with no path monitoring

Instead let $J'_N$ use just the event
$$
           T^{n_N}x_1=\cdots=T^{n_N}x_r\ge3 .
$$
If there is no extra cycle, (2) and (3) hold also for
$J'_N$. Thus in this case the statistic tends to zero
under Collatz, and to a finite positive constant under
any escape, with convergence in the respective senses.
If there is an extra cycle then $J'_N\to+\infty$,
using also [AFFINE](AFFINE.md). In particular for
the one-input pair $x,N-x$ a vanishing lower limit of
the **averages** of $J'_N$ over $2\le N\le X$ would suffice
for positive Collatz. For r in (3) even a vanishing
subsequence of $J'_N$ itself suffices. These estimates
remain open. For $r=2$ no conclusion on a single
exceptional sequence of sums N follows from (2).

## 1. The weak limit before imposing the integer sum

Use X integral as a common bound for the inputs. Put
$s=s_X$ and first take one date n satisfying
$(n-t_X)/s\to u$ finite or $+\infty$. Write
$I_r(u)=\int_{-\infty}^{u}\phi(w)^r\,dw$.
Consider on $[0,1]^r$ the measure assigning weight
$s^{r-1}/X^r$ to each $(x_1/X,\ldots,x_r/X)$
with $1\le x_i\le X$ which has a common endpoint
at n, with each path simple. Its pushforward by
addition is $H_X$ of POWER.

For $0<a_i\le1$, the mass of the rectangle
$\prod_i[0,a_i]$ tends to
$$
 I_r(u)\sum_{C\ {\rm escaping}}
                \int_0^1\prod_i a_i W_C(v-\log_3 a_i)\,dv         \tag{5}
$$
in the notation of [ROWS](ROWS.md).
Here is the extension of SECOND (2) to these widths.
Use independent arms bounded by $X_i=\lfloor a_i X\rfloor$,
multiplying the resulting probability by
$s^{r-1}\prod_i(X_i/X)$. Each width has clock scale
$s_i/s\to1$ and center $t_{X_i}-t_X=O(1)$.
The bounds discarding all but finitely many escaping
rays in SECOND §1 hold unchanged, and on each retained
ray the signed-clock replacements there hold for each
width separately. For arm i at ray index j the resulting
mass is
$$
 s_i^{-1}\phi((n-j-t_{X_i})/s_i)
              W_C(\alpha(n-j)-\log_3 X_i),
            \qquad\alpha=\log_3 2 .
$$
Use the common center and scale in the Gaussian and
replace $\log_3 X_i$ by $\log_3 X+\log_3 a_i$, at
$o(1)$ sum-norm cost by Gaussian scaling and continuity
of the profile. The other factors have size $O(1/s)$.
Then apply the same rotation averaging as in SECOND.
This proves (5). Its right side is continuous in the
positive widths and extends continuously by zero at
a vanishing width, since $W_C\ll d_C$.
It thus determines the weak limit, also identified
directly in §2.

## 2. Integrating the common phase

For each C, absorb the constant $\log_3 H(m_C)$
in ROWS into the circle integration variable v in (5).
For a single coefficient and $a>0$, writing
$B(t)=\tfrac32(\log3)3^{t-\lceil t\rceil}$, use
$$
 a\,B(v+\log_3 z-\log_3 a)
    =(\log3)\sum_{\substack{j\in\mathbb Z\\ 3^{v+j}z\le a}}
                                                       3^{v+j}z .
$$
Thus the rectangle formula is the mixture over v of
product measures, each individual arm assigning the
weights $(\log3)3^{v+j_i}v_i$ at points $3^{v+j_i}v_i$
in $(0,1]$, integrated over $d\omega_C(v_i)$. Include
the overall factor $I_r(u)$ and sum over C.
All weights are nonnegative, permitting arbitrary
orders of summation and integration.

On the region where the sum of the real coordinates
is at most one, each individual upper bound of one is
automatic. Use $k_i=j_i-j_1$, $k_1=0$. Summing over
$j_1$ and integrating v on the circle now gives Lebesgue
measure in $w=v+j_1$ on the real line. The sum coordinate
is $b=3^w\sum_i3^{k_i}v_i$, so $dw=db/(b\log3)$.
The product of the weights times dw is
$$
  (\log3)^{r-1} b^{r-1}
             \frac{\prod_i(3^{k_i}v_i)}
                          {(\sum_i3^{k_i}v_i)^r}\,db .
$$
There are no atoms at the endpoints. This gives on
$0<b\le1$ the limiting density of $H_X$,
$$
                    I_r(u)D_r^+\frac{b^{r-1}}{(r-1)!}.           \tag{6}
$$

## 3. Returning to the exact sum

Apply POWER to $H_X$ with this weak limit. For
$X/2<N\le X$ the histogram at $N/X$ is
$s^{r-1}/X^{r-1}$ times the number of ordered
compositions with the stated simple meeting at n.
The total number of compositions is
$\binom{N-1}{r-1}\sim N^{r-1}/(r-1)!$ uniformly on
the interval. Also $s_N/s\to1$ uniformly there.
By (6), after this renormalization the probabilities
scaled by $s_N^{r-1}$ converge to $I_r(u)D_r^+$
in mean absolute error over those integers, and uniformly
under (3)'s hypotheses. Indeed (6) is continuous on
$[1/2,1]$ and varies by $O_r(1/X)$ over each bin.

For $n_N=\lfloor t_N\rfloor$ the date differs from
$\lfloor t_X\rfloor$ by one of boundedly many integers
for this whole interval. Apply the comparison to each
choice, all having $u=0$. This proves the assertions
over the upper half of each interval. Dyadic summation,
discarding any bounded initial range at negligible cost,
gives (2) on the entire interval and (3) in the indicated
ranges. The same proof works at $n_N=\lfloor t_N+u s_N\rfloor$
for any fixed u, giving $I_r(u)$ in place of $I_r$,
and at $n_N=\lceil5\log_2 N\rceil$ with $u=+\infty$.

The simple test may omit any fixed finite list of
endpoints. Each costs $O(1/s)$ in mass of $H_X$ by
[ROWS (1)](ROWS.md) and also uniformly $O(1/s)$ in
the histogram under (3) by POWER §4, keeping one
actual factor and bounding the rest by their majorants.
If no extra cycle exists, omitting one and two gives
exactly the event defining $J'_N$.

Finally suppose an extra cycle exists and fix a point z on
it. A single arm from $1,\dots,\lfloor N/(2r)\rfloor$
has probability bounded below of occupying z at $n_N$
by AFFINE §1 and positivity of the component density.
Choose the first $r-2$ arms in this range and require
these visits. Their remaining sum for the last two arms
is between $N/2$ and N. For each such sum, the conditional
probability of both occupying z under the uniform
two-part composition is bounded below, by the opposite
slopes in AFFINE §1, testing both arrival phases. These
bounds are uniform by the same fixed-ratio normalization
and the subsequence criterion. There are thus
$\gg N^{r-1}$ successful compositions, also for $r=2$
when the first list is empty. This proves the asserted
divergence.
