# A harmonic sum on moving intervals with endpoints in ratio three

**PROPOSED written theorem.** This version needs no exponential
weight, complex angle or trit evaluation in the test. It
computes the density of failures in the mean and resolves
individual atoms in the fluctuations. We give a self-contained
reduction to the strict cell estimates [TAO](../harmonic/TAO.md)
and [VARIATION §2](../harmonic/VARIATION.md) with Tao's
Proposition 7.3. No exponent certificate is required.
**Convergence of the test is open.**

Use $T(2v)=v,\ T(2v+1)=3v+2$ and let $q_j(x)$ count odd inputs
among the first j departures. Set
$$
 t_n(x)=\min\operatorname{argmax}_{0\le i\le n}
                       (11i-20q_i(x)),\qquad
                 L_n(x)=2^{t_n(x)}T^{t_n(x)}x .
$$
The notation $L_n$ uses the record date, not necessarily n.
Choose **any** positive integers $h_m\to\infty$,
$n_m=\lfloor m\log_2 3\rfloor+h_m$, and compute
$$
 \boxed{\displaystyle
   S_m=\sum_{\substack{1\le x<3^{m+1}\\
                  3^m\le L_{n_m}(x)<3^{m+1}}}\frac1x.}           \tag{1}
$$

Let $d_E$ denote the logarithmic density of starts missing 1,
and $\nu=\log 2-\frac12\log 3$. Then
$$
 \begin{split}
   \lim_{M\to\infty}\frac1M\sum_{m=1}^M S_m
                     &=(\log_2 3)\nu d_E,\\
   \nu d_E\le\liminf S_m
          &\le\limsup S_m\le 2\nu d_E .
 \end{split}                                                       \tag{2}
$$
If a least failure b exists, then
$$
       \boxed{\displaystyle \limsup S_m-\liminf S_m\gg 1/b .}      \tag{3}
$$
Every sufficiently late block of a fixed length contains an
increase by at least a positive constant and a decrease by at
least a positive constant, where both constants and the block
length may depend on b. Thus **existence of the limit** in
(1) suffices for Collatz. It also suffices that the averages
of $|S_{m+1}-S_m|$ tend to zero along an unbounded subsequence.
By contrast with $[2^m,2^{m+1})$ and horizon $m+h_m$ the
corresponding harmonic sum **always converges** to $\nu d_E$.

## 1. The limiting strict weight with a harmonic source

Use the strict words, root sets $\mathcal R_j,\mathcal R$
and $A_t(y)$ of [SERIES](SERIES.md) and [RADIAL](RADIAL.md).
For $y\ge3$ set
$$
 B_t(y)=\sum_{\substack{x:\,T^tx=y\\\text{strict through }t}}
                       \frac yx .
$$
We claim $B_t(y)\to B(y)$ uniformly on these y, with
$$
    B(y)\asymp1\quad(3\nmid y),\qquad B(y)=0\quad(3\mid y).
                                                                    \tag{4}
$$
Both the uniform upper bound on $B_t$ and the correction
in this limit are useful. For a strict path to $y\ge3$
all states are above two. On each suffix of length j the
odd proportion is less than $11/20$. Hence the state j
dates earlier is at least $y e^{c j}$ with
$c=\log2-\tfrac{11}{20}\log(10/3)>0$. The product of
$1+1/(3v)$ at odd states v before arrival is therefore
between one and $\exp(C/y)$ with absolute C. In a cell
with q odd steps put $R=2^t3^{-q}$. We have
$$
       x\asymp Ry,\qquad R\ge(2/3^{11/20})^t,\qquad
       A_t(y)\le B_t(y)\le e^{C/y}A_t(y).
$$
Consequently (4) will follow from convergence and the
strict-weight estimates in VARIATION (5)–(6).

For the convergence, prepend either the even predecessor
or the odd predecessor if allowed. The latter requires
$x\equiv2\bmod3$ and final score greater than nine before
prepending. The contribution on scores at most nine that
has to be deleted is exponentially small by the small-score
estimate for the strict rows in VARIATION (5). One can use
the above comparability and $3x/(2x-1)\le3$. Replacing
$3/(2x-1)$ by $3/(2x)$ costs exponentially little as well
by the lower bound on R. Thus up to an exponentially small
error $B_{t+1}-B_t$ equals
$$
             \sum_{x\ \mathrm{in\ the\ row}}
                        \frac{y}{2x}
                         (3\mathbf1_{x\equiv2\bmod3}-1).
$$
At each grade the unweighted signed sum on **every**
subinterval of the enclosing interval of length $O(R)$
is $O_D(R(1+t)^{-D})$ for every D, by the proof of
[FLOOR (5)](../slopes/FLOOR.md). In its small-score case
use the same unsigned upper bound. In the other case use
the same short comparison pieces and one incomplete piece
at each end. The enclosing interval follows by bounding the
additive part at arrival by the geometric series on suffixes.
Now sum by parts using $x\asymp R y$ and sum over the at
most $t+1$ grades. This proves the uniform Cauchy assertion.

## 2. Exact mass in terms of failures

Following [SERIES §2](SERIES.md), each failure has one
strict path ending at a root, obtained at the first absolute
maximum of its score. Every such path represents a failure,
and distinct pairs of root and date give disjoint sets of x.
We claim
$$
           W=\sum_{y\in\mathcal R}\frac{B(y)}y=\nu d_E.             \tag{5}
$$
First fix one root y. In the strict row at date t,
all but $o(1)$ of the $B_t$ weight has
$|q-t/2|<\epsilon t$ for each fixed $\epsilon>0$.
Indeed the strict weights by grade are the fair binomial
row plus its convolutions with a summable array of errors
by VARIATION (5). Truncate these errors to finitely many
dates and apply the binomial tail, then let the truncation
grow. Comparability of individual weights gives the assertion
also for $B_t$. Therefore outside this error
$$
   |\log(x/y)-\nu t|\le\epsilon t\log3+O(1).
$$
Summing the harmonic weights up to $x\le X$ and dividing
by $\log X$, dates beyond $O(\log X)$ cannot matter
by the suffix bound. For the main weights, the effective
time cutoff lies between
$(\log X+O_y(1))/(\nu+\epsilon\log3)$ and
$(\log X+O_y(1))/(\nu-\epsilon\log3)$.
By Cesàro convergence and then $\epsilon\downarrow0$,
this root contributes exactly $B(y)/(\nu y)$ in the limit.
The normalized sum is dominated by $C/y$ uniformly over
the roots, since $B_t\ll1$ and $t\le c^{-1}\log X$.
The roots have summable reciprocals by SERIES §2.
This proves existence of the logarithmic density and (5).
If one uses ordinary densities as in [APPLICATIONS](../slopes/APPLICATIONS.md),
the density there is the same.

## 3. A discrete law in total variation

Write $\{v\}$ for fractional part. On the circle of length
one put
$$
       \mu_*=\sum_{y\in\mathcal R}
                   \frac{B(y)}{y}\,\delta_{\{\log_2 y\}} .
$$
For any real $M\to\infty$ and integers
$n-\lfloor\log_2 M\rfloor\to\infty$,
$$
 \boxed{\displaystyle
    \sum_{M\le L_n(x)<2M}\frac1x\,
                   \delta_{\{\log_2 L_n(x)\}}
                    \ \longrightarrow\ \mu_*
                              \quad\text{in total variation}.}    \tag{6}
$$
No orbit can contribute twice in this sum. For a
fixed y there is at most one integer $t\ge0$ with
$M\le 2^t y<2M$. At this t, the full harmonic contribution
is exactly
$$
             \mathbf1_{\{y\in\mathcal R_{n-t}\}}\frac{B_t(y)}y .
                                                                    \tag{7}
$$
Indeed the prefix must be strict and the remaining part
must have nonpositive prefix scores. Here $t\le n$ for all
large M, with $n-t\ge2$ so that $y=1,2$ are excluded.
The fractional coordinate in (7) equals $\{\log_2 y\}$
without error. For each fixed y we eventually have such a
t and $t,n-t\to\infty$, proving pointwise convergence of
these masses.

For uniform summability take $2^j\le y<2^{j+1}$. There are
at most two t values in this range and $n-t\ge j$ for
large M. By RADIAL (3) the total contribution from this
range is at most $O(2^{-0.007 j})$. This proves (6).
In particular the formula applies to any shrinking or
moving subset of the circle, with absolute error $o(1)$.

## 4. Moving by a factor of three

Put $\theta=\log_2 3-1$. Split $[M,3M)$ into
$[M,2M)$ and a portion of $[2M,4M)$. Applying (6) twice
with $M=3^m$ gives
$$
     S_m=W+g(\{m\theta\})+o(1),\qquad
        g(a)=\mu_*([a,a+\theta))                                   \tag{8}
$$
with wraparound. The initial bound on x in (1) discards
nothing since $L_n(x)\ge x$. The total mass is W,
and g is a uniform limit of finite sums of interval
indicators since the atom masses are summable. Its integral
is $\theta W$. Uniform distribution of the irrational
rotation proves (2).

Crucially no two atoms differ by $\theta$ modulo one.
Otherwise two odd integers prime to three would have
ratio $3\cdot2^j$ for an integer j, impossible. Therefore
every unit root y gives a downward jump of full size
$B(y)/y$ at $\{\log_2 y\}$ in g. Even a dense set of
smaller atoms cannot cancel this jump, by finite
approximation in the uniform norm. A least failure b is
odd. Take $Tb=(3b+1)/2$ and cut its path at its first
absolute maximum. The resulting root y is a ternary unit
and $y\le Tb$ by the suffix estimate. Thus one jump is
$\gg1/b$ by (4). Irrational rotation approaches it from
both sides, proving (3).

The function $g(a+\theta)-g(a)$ is Riemann integrable of
mean zero. It cannot vanish almost everywhere under a failure.
Otherwise ergodicity of the rotation would make g essentially
constant, contradicted by the jump and its two different
one-sided limits. It therefore has continuity points of both
signs and intervals on which these signs hold with a margin.
Each is visited with bounded gaps, proving the assertions on
increases and decreases. Finally replacing the ratio three
by two retains solely the first term of (8). This proves the
last contrast in the statement.

[Finite checks](check_sharp.py) compare forward and inverse
harmonic weights at every retained time, grade and endpoint
for the tested finite ranges. [Changing the coefficient of
the odd count](DETUNE.md) locates the scale at which this
particular obstruction disappears.
