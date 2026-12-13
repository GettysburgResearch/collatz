# The transition when the second translate uses the last available bit

**PROPOSED written theorem, source-qualified.** Two independent
translates use different denominator depths. We compute every
subsequential profile of a finite landing test across the point
where the first random integer no longer covers a complete binary
period of the second shift. A failure would produce a one-sided
quadratic term. The coefficient sees both the ordinary density and
the stationary mass of failed trajectories. We have no independent
upper bound excluding this term.

## 1. A finite experiment

Write $T(x)=(3^e x+e)/2$ with e the binary parity, on positive
rationals of odd denominator. Write $Q_j(x)$ for the number of odd
departures through j shortcut steps and S for the next-odd map.
Remove all powers of two by $o(x)$. Use the finite test of
[KERNELS](KERNELS.md),
$$
                  C_n(x)=1_{\{S^n(o(x))\le 2^{n^{1/4}}\}}.
$$
Use base-two logarithms,
$$
         \gamma=\log 3,\qquad \lambda=2-\gamma,\qquad
         \mu=\lambda/2,\qquad \kappa=2/\log(10/3)-1>0 .
$$

Let $m,n\to\infty$ with $m/n\to a\in(0,1)$. Take fixed real
$s,t,v$. Put
$$
 H=\sqrt{2m},\quad M=\lfloor 2m+tH\rfloor,\quad
 j=\lfloor 2m+vH\rfloor,\quad L=\lfloor2n+s\sqrt{2n}\rfloor-j .
$$
Take independent A uniform on $1,\ldots,2^M$ and B uniform on
$1,\ldots,2^L$. The observation is
$$
       D_{m,n}(s,t,v)=\mathbb E C_n\left(
                      \frac A{3^m}+\frac{2^j B}{3^n}\right).      \tag{1}
$$
All exponents are nonnegative for large m. Write $\phi,\Phi$
for the standard normal density and cumulative distribution.

For $v\le t$ the answer is $\Phi(-s)+o(1)$, since $3^{n-m}A$
already covers a whole number of binary periods modulo $2^j$.
The interesting side is $v>t$, where A covers an exponentially
small fraction of the classes.

Let $\mathcal C$ be the countable set of ordinary components under
eventual intersection of forward trajectories. For each component
C let $p_C$ be its ordinary natural density and $\beta_C$ its
probability under the stationary odd law $\pi$ of
[TRIADIC](../sampling/TRIADIC.md). These are probability vectors.
For the first use [LOCAL](../sampling/LOCAL.md) with all periodic
sites and then combine the labels in each cycle. Its discrete
label conclusion applies to arbitrary sets of labels. For the
second law every odd integer has positive mass.

For each sequence of m one can extract a subsequence along which
the following limits hold simultaneously on all components,
locally uniformly in $u\ge0$,
$$
       R_C(u)=\lim_m\frac{2Q_{\lfloor Hu\rfloor}(y)
                                  -\lfloor Hu\rfloor}{H},
                         \qquad y\in C.                           \tag{2}
$$
Define $R_C(u)=0$ for $u<0$. These functions are 1-Lipschitz,
zero on the component of 1, and
$$
          \kappa u\le R_C(u)\le u\qquad(u\ge0,\ C\ne C_1).
                                                                    \tag{3}
$$
Indeed use interpolation, compactness and countability.
Eventually intersecting trajectories have counts differing by a
bounded amount at equal dates. Paths reaching 1 are eventually
alternating. On every other path
$1\le y(10/3)^{Q_j(y)}2^{-j}$, proving the lower bound.

**Theorem.** On any such subsequence and at all fixed parameters,
$$
\boxed{\displaystyle
 \lim D_{m,n}(s,t,v)=
  \int_{\mathbb R}\phi(w)\sum_C c_C(w)
   \Phi\left(\frac{\sqrt a\left[w-R_C(v-w-(t-w)_+/\mu)\right]-s}
                        {\sqrt{1-a}}\right)\,dw,}                 \tag{4}
$$
where $c_C(w)=\beta_C$ for $w>t$ and $c_C(w)=p_C$ for $w<t$.
All the formulas hold also if $s,t,v$ vary with finite limits,
using those limits in (4). We use the inputs of KERNELS §2,
TRIADIC §2, LOCAL §1 and [PR 237, TAO (1)][T], including
their stated dependencies.

## 2. A consequence at the boundary

Write $D(s,t,v)$ for the right side of (4). Set
$$
   K=\sqrt{a/(1-a)}\ \phi(t)
             \phi\left(\frac{\sqrt a\,t-s}{\sqrt{1-a}}\right)>0.
$$
For $h\downarrow0$,
$$
  \Phi(-s)-D(s,t,t+h)=
     K\sum_C\left(\beta_C+\frac{\lambda}{\gamma}p_C\right)
                    \int_0^h R_C(u)\,du+O_{a,s,t}(h^3).          \tag{5}
$$
The error is uniform over all extracted profiles. Indeed without
the R term the integral of the Gaussian distribution function
is $\Phi(-s)$ by independent Gaussian addition. For $w>t$
the changed term is supported on $t<w<t+h$ with argument
$u=t+h-w$. For $w<t$ it is supported on
$t-h\mu/(1-\mu)<w<t$ with
$u=h-(t-w)(1-\mu)/\mu$. Taylor expansion on these intervals
and $0\le R_C(u)\le h$ prove (5), since
$\mu/(1-\mu)=\lambda/\gamma$.

If $v\le t$, the argument of R in (4) is nonpositive everywhere.
If any start fails, let $p,\beta$ denote the total failure
probabilities under the two laws. Then $\beta>0$, and the
left side of (5) divided by $h^2$ has lower limit at least
$$
                 \frac{\kappa K}2
                         (\beta+\lambda p/\gamma)>0 .             \tag{6}
$$
The same holds taking the lower limit over $m,n$ **first**,
for any given sequence with the stated ratio. This follows by
extracting profiles on a subsequence realizing that inner lower
limit, and uniformity of (5). In particular twice differentiability
in v at just one boundary point of one limiting profile would
settle the conjecture. More directly, for any fixed $v>t$ even
a subsequence attaining $\Phi(-s)$ in (1) would suffice.
For a finite cycle with fraction r of odd departures on one
shortcut period the contribution in (2) is exactly
$R_C(u)=(2r-1)u$ on $u\ge0$. No rate for a possible escape is
used in (5) or (6).

## 3. Continuing the first grid past the integer boundary

Here is the main distributional calculation. Put $X=A/3^m$.
On the subsequence of (2),
$$
  \frac{2Q_j(X)-j}{H}
     \ \Longrightarrow\ -W+R_C\big(v-W-(t-W)_+/\mu\big),           \tag{7}
$$
where W is standard normal and given W the label C is drawn
with probabilities $c_C(W)$. The trit depth can run out before
j. Continuing the shortcut count beyond that date is essential.

For the proof start more generally with a uniform grid
$x=b/3^d$ in $(0,Y]$, allowing depth zero. Propagate expectations
of an arbitrary terminal test $g(Q_r(x))$, $|g|\le1$, for
$r\ge1$. At each step one may use the two branches with
probability $1/2$ each, recording the new odd count, decreasing
the time by one and replacing $(d,Y)$ by
$$
 (d,Y/2),\qquad ((d-1)_+,3Y/2)
$$
respectively. For $Y\ge4$ the one-step error is
$O_A((1+\log Y)^{-A})$ for every fixed A. At positive depth
this is the full-numerator recursion of KERNELS §2, with
rounding cost $O(1/Y)$. At depth zero the odd branch ranges
over positive integers congruent to 2 modulo three, up to
$3Y/2+O(1)$. Removing this restriction for the remaining
$r-1$ steps uses TAO (1) if $r-1\ge\lfloor(\log H')/4\rfloor$,
where $H'=\lfloor 3Y/2\rfloor$ is the integer interval size.
For fewer steps the count is determined modulo $2^{r-1}$,
so complete periods modulo $3\cdot2^{r-1}$ give error
$O(2^{r-1}/Y)$. The estimate is uniform also after conditioning
on any accumulated auxiliary count, by using the translated
terminal test. There is no assertion of approximation for the
whole chronological word.

Take a fixed large number B' and stop this recursion at date j
or just when the physical log width first drops to $B'$ or
below. In the auxiliary fair walk write $q_l$ for the number of
ones in l bits, $Z_l=l-\gamma q_l$ and
$$
       W_0=M-\gamma m,\qquad
       \tau=\inf\{l:Z_l\ge W_0-B'\}.
$$
The expected error accumulated through the stop is
$O_A((B')^{1-A})$ for $A>1$. In fact the walk $Z_l$ has
positive drift $\mu$ and bounded increments. For every interval
of length one its expected total number of visits is bounded
by an absolute constant. From the first visit, a return after
r steps requires the increment sum to be at most one and its
probability is bounded by a summable exponential majorant.
Sum the one-step errors by unit strips of $W_0-Z_l$.
The terminal sample, when $\tau<j$, is a fresh uniform grid
of depth $b=(m-q_\tau)_+$, width
$Y'=2^{W_0-Z_\tau}\in(2^{B'-1},2^{B'}]$.

Write $W_m=(2m-2q_{2m})/H$, so $W_m\Rightarrow W$.
On any fixed window $|l-2m|\le CH$,
$$
         2q_l-l=-H W_m+o_{\Pr}(H)
$$
uniformly, by the centered maximal inequality in both
directions. Since $Z_l=\mu l-\gamma(2q_l-l)/2$,
$$
     (\tau-2m)/H=z(W_m)+o_{\Pr}(1),\qquad
           z(w)=w+(t-w)/\mu .                                    \tag{8}
$$
To localize the hitting date first use the same maximal
inequality up to $3m$ with threshold a large constant times H.
This gives $\tau=2m+O_{\Pr}(H)$, and the crossing overshoot
is at most one. In particular
$$
               b/H=(W_m-t)_+/(2\mu)+o_{\Pr}(1).
$$

If $\tau\ge j$ there is only the fair contribution $-W_m$
to (7). At $\tau<j$ and $W_m<t$ bounded away from equality,
$b=0$ except for vanishing probability. The terminal sample is
an integer bounded in terms of $B'$. Its continuation for
$j-\tau$ steps gives exactly the correction in (2) with
argument $(v-z(W_m))_+$ up to an error tending to zero,
on each bounded range of $W_m$. This holds simultaneously
for all those finitely many possible integers. As $B'$ grows,
the component distribution tends to $(p_C)_C$ in total
variation uniformly in the indicated range of $Y'$, by LOCAL.
Here pointwise convergence of probability vectors on a
countable set to a probability vector suffices.

If $\tau<j$ and $W_m>t$ bounded away from equality,
$b\asymp H$ on each bounded range apart from negligible
errors. The grid at the stop takes $2b+o_{\Pr}(H)$ more steps
to reach its nominal b-th next-odd endpoint. Up to that time
its centered count over every initial segment is $o_{\Pr}(H)$.
The endpoint has limiting law $\pi$ uniformly over $Y'$ for
fixed $B'$. To see the last assertion, truncate the initial
number of halvings at a fixed bound, with a geometric tail
error by counting multiples of powers of two. For each
retained value the odd grid in a bounded interval has the
compact landing law in KERNELS. Uniformity over the interval
lengths here follows by a finite mesh and counting the
omitted ends. These same odd grids are dominated, with a
constant depending only on the cutoffs, by the stationary
grid $\mu_b$ of TRIADIC §2, by the lower real density bound
on bounded intervals. At gap count $i\le b$ the time of the
first i gaps is the difference between the full b-gap time
and the time of the last $b-i$ gaps. By stationarity and
TRIADIC (5) both times have centered fourth moments
$O(b^2)$, including zero-length cases. A union bound over
$i\le b$ gives the maximal clock estimate at scale H since
$b^3/H^4=o(1)$. Inversion gives the stated count estimate
also between gap dates. Remove the cutoff on initial
halvings afterwards.

Thus on this branch the odd integer is available at scaled
date
$$
               z(W_m)+2b/H=W_m+o_{\Pr}(1)
$$
relative to $2m$. Its correction from (2) uses argument
$(v-W_m)_+$. First truncate the odd endpoint to a finite
set using convergence to $\pi$, so the profile convergence
is uniform there. In the case $\tau\ge j$ considered earlier
both applicable corrections vanish up to $o_{\Pr}(1)$ since
the scaled arrival date is at least $z(W_m)+o_{\Pr}(1)$.
All these arguments are under the auxiliary recursion stopped
at $j\wedge\tau$, which uses a terminal count test only.
The preceding estimates apply to the fresh grid after the
stop. We do not use a coupling of full paths across the
one-step approximations. Let the exceptional neighborhoods
of $W=t$ and large $|W|$ shrink in probability and then
let $B'$ increase. This proves (7) by bounded continuous
tests.

## 4. Releasing the second translate

The first j shortcut steps of (1) agree in parity with X.
Write $q=Q_j(X)$. By (7) we have $q=m+O_{\Pr}(H)$, so
$q<n$ with probability tending to one. At date j the state is
$$
                       T^j X+B/3^{n-q}.                            \tag{9}
$$
The additive term has denominator dividing $3^{n-q}$.
We claim $\log^+ T^j X=o_{\Pr}(m)$, where $\log^+$ takes
the positive part. Indeed for each fixed $0<c<2$ the same
recursion as in §3 through $\lfloor cm\rfloor$ stops at
that date with probability tending to one in the fair walk.
Send $B'$ to infinity after m. The actual centered count at
that date divided by m tends to zero in probability. With
(7) and a fixed fine mesh, the bounded count increments give
$$
                \max_{0\le l\le j}|2Q_l(X)-l|=o_{\Pr}(m).
$$
In the affine expansion through j, each suffix slope is
therefore at most $2^{-\mu(j-l)+o_{\Pr}(m)}$ uniformly over
starting dates l. The initial term multiplies
$X\le 2^{\lambda m+O(H)}$ by $2^{-\mu j+o_{\Pr}(m)}$,
and there are at most j other terms of size at most
$2^{o_{\Pr}(m)}$. This proves the claim.

Condition on X. The unshifted interval in (9) has physical
log width
$$
                  L-\gamma(n-q)=\lambda(n-m)+O_{\Pr}(H).
$$
Hence the additive term in (9) costs $o(1)$ in expected total
variation by translation of a uniform integer interval. The
test now uses $n-q$ nominal odd gaps and cutoff $2^{n^{1/4}}$.
Apply the full-grid formula of KERNELS §2 at depth $n-q$.
Its proof allows any comparable n in that cutoff, since the
diverging cutoff is below $2^{(n-q)^{1/3}}$ for large n.
The conditional probability is consequently
$$
           \Phi\left(-\frac{L-2(n-q)}{\sqrt{2(n-q)}}\right)+o(1)
$$
in mean, by restriction to a bounded normalized window and
uniformity there by subsequences. The numerator is
$s\sqrt{2n}+2q-j+O(1)$. Formula (7) gives (4).

[T]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/TAO.md
