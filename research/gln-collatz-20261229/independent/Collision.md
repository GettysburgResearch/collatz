# The critical second moment and the law of a trit collision

**PROPOSED, source-qualified.** Here $h_n$ is the ordinary incoming
density of [Ternary](Ternary.md) with **real** values. The only
analytic estimate imported is the full-interval case of
[PR 246, Transfer (4)](https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/TRANSFER.md),
which has a proposed internal Fourier proof in [Towers](https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/TOWERS.md).
We spell out the estimate below. For the record decomposition compare
[PR 264, Trit](https://github.com/GettysburgResearch/collatz/blob/bd700a4590ac5459c702c9c3e4fbab1235836bed/research/escape-dec29/Trit.md).
For a closely related moment argument see
[PR 244, Pressure](https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/dual/PRESSURE.md),
on the tilted law. [Rényi](https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/audit/RENYI.md)
addresses exponential rates for general gaps. Here the critical
exponential rate of the ordinary second moment is one, leaving its
growth in n and the distribution of the collisions undetermined by
that rate.

**Priority.** The scalar limits in (1) already appear in
[PR 237, Tail §7](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/TAIL.md).
The constant there is written $4K/3$ for the geometric row.
[PR 237, Poles](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/POLES.md)
gives the square-weighted limit on growing trit projections.
We give an alternative proof using single record layers and
keep the entire address via the mixture in (2).

## 1. Results

Use probability Haar measure $m$ on $\mathbb Z_3$ and iid positive
gaps of law $p(g)=2^{-g}$. Put $A_i=\sum_{j\le i}G_j$ and
$$
 Z_n=\sum_{i=1}^n 3^{i-1}2^{-A_i},\qquad
 h_n(y)=3^n\Pr(Z_n\equiv y\bmod 3^n),\qquad h_0=1.
$$
Take $h$ to be the almost everywhere limit of the martingale $h_n$.
The results are
$$
 \begin{split}
 \int h_n^2\,dm&= cn+o(n),\\
 \int(h_{n+1}-h_n)^2\,dm &\longrightarrow c,\\
 c&=2\sum_{r\ge1}4^{-r}\int h(x)h(4^r x+(4^r-1)/3)\,dm(x)
                      \in(0,\infty).
 \end{split}                                                     \tag{1}
$$
In particular the ordinary law of $Z_n$ has collision probability
$(c+o(1))n3^{-n}$.

There is a stronger distributional statement. For
$F_g(x)=(3x+1)/2^g$, define the law-update operator $Q$ on measures
by pushing through $F_g$ with probabilities $3\cdot4^{-g}$. Define
$$
 P f(y)=\sum_{g:\ 2^g y\equiv1\bmod3}
               3\cdot2^{-g} f((2^g y-1)/3).
$$
On nonnegative functions let $G(f)$ be the sum of cross terms in
$(P f)^2$, including both orders. Then $G(h)$ is integrable of
mass c, and
$$
 \boxed{\quad
 \left\|\frac{h_n^2\,dm}{\int h_n^2\,dm}
       -\frac1n\sum_{j=0}^{n-1} Q^j\left(\frac{G(h)}c\,dm\right)
 \right\|_{\rm TV}\longrightarrow0 .\quad}                      \tag{2}
$$
Thus one may sample the collided trit row, with Haar lifts above
depth n, by a uniform choice of a length $j<n$, a terminal draw of
density $G(h)/c$ and j independent gaps of the **quarter law**.
The approximation holds in total variation on the entire address.
The common prefixes of the two gap paths account for this choice
of length. At any depth $k=o(n)$ the projected distribution tends
in total variation to the first k trits of the quarter law itself.
Indeed the first k maps determine the residue whenever $j\ge k$.

These statements do not rule out any exceptional positive trajectory.
At the end we quantify a loss when measuring a moving ordinary point.

## 2. Barrier input and operators

The operator P gives $h_{n+1}=P h_n$. For $\sigma=7/4$ let
$$
 H_j(y)=3^j\Pr(Z_j\equiv y\bmod3^j,\quad
                         A_i\ge\sigma i\ (1\le i\le j)),\qquad
 J_j=H_j-H_{j-1},\quad H_{-1}=0.
$$
The imported estimate is $\sum_{j\ge0}\|J_j\|_\infty<\infty$,
obtained by summing Transfer (4) in the total clock and then in j.
Thus $H_j$ are uniformly bounded and tend uniformly to a continuous
function $H_*$, with $H_0=1$. For $j\ge1$ they vanish off the units.
There is $b>0$ such that $H_j\ge b$ on units for every j.
Here are details of the lower bound. The integral of $H_*$ is positive
because the walk $A_i-\sigma i$ has positive drift. Its infimum is
finite almost surely, so an independent initial gap can with positive
probability cover the whole negative part of a fresh walk. Continuity
gives a fixed cylinder of depth l on which $H_*$ is bounded below by
a positive constant. From any unit y a gap $g\ge2$ can land
$(2^g y-1)/3$ on that cylinder, with g bounded in terms of l alone.
This follows since 2 generates the units modulo $3^{l+1}$.
Use this gap and then the fresh barrier, passing to the limit.
For each remaining finite j the same argument with an arbitrary sequence
of j gaps at least two in a suitable trit row gives positivity. More
explicitly, at every unit one of $g=2,\ldots,7$ can be taken to a
unit. Taking a minimum over finitely many j gives b.

For the rest of the proof a word $w=(g_1,\ldots,g_d)$ is in
**forward** order, from x to y. Put $B_i=g_1+\cdots+g_i$ with $B_0=0$,
$$
 R_w=\frac13\sum_{i=0}^{d-1}2^{B_i}3^{-i},\qquad
 y=3^d 2^{-B_d}(x+R_w),\qquad
 x_w(y)=\frac{2^{B_d} y-3^d R_w}{3^d}.
$$
The word has one legal class $E_w$ of endpoints modulo $3^d$ given
by $x_w(y)\in\mathbb Z_3$. Inverting the gaps in reverse order
shows that this condition is also sufficient at every intermediate
stage. Call w a record if $B_i<\sigma i$ for all $1\le i\le d$.
Define
$$
 L_d f(y)=\sum_{w\ \rm record}3^d2^{-B_d}
                \mathbf1_{E_w}(y) f(x_w(y)),\qquad
 l_d=L_d1,\qquad l'_d=L_d\mathbf1_{\mathbb Z_3^\times}.
$$
Only legal terms are evaluated. The empty word gives $L_0 f=f$.
Cutting the inverse walk $A_i-\sigma i$ at its first minimum on
$0\le i\le n$ gives
$$
 h_n=\sum_{d=0}^n L_d H_{n-d},\qquad
 h_n-h_{n-1}=\sum_{d=0}^n L_d J_{n-d}\quad(n\ge1).               \tag{3}
$$
Indeed reversing the portion up to the first minimum gives the strict
record condition. The portion beyond the cut obeys the weak barrier.
Also $l_d$ is measurable at depth d, $l'_d$ at depth $d+1$, and
$$
 \mathbb E_m[l'_d\mid y\bmod3^d]=\tfrac23 l_d,\qquad
 \int l_d\,dm=\Pr_p(w\text{ record})\ll e^{-a d}                 \tag{4}
$$
for some $a>0$. The last estimate is an exponential lower-tail
bound for $B_d$ at mean $2d$.

## 3. Why a single record layer is bounded in the critical norm

We give the bound
$$
           \|l_d\|_2\ll1,\qquad
           \|P l_d-l_{d+1}\|_2\ll e^{-a' d}                     \tag{5}
$$
with $a'>0$. The second estimate concerns precisely the words
which are records through d and fail upon the next forward gap.

For any set W of words of length D write $f_W$ for its trit density
with the usual weights $3^D 2^{-B_D}$. For each $\eta>0$,
$$
 \|f_W\|_2^2\ll_\eta
   \mathbb E_{\pi} [\mathbf1_W(1+R_w)^{1+\eta}],
         \qquad \pi(g)=3\cdot4^{-g}.                            \tag{6}
$$
Indeed group the words according to $U\le1+R_w<2U$ for dyadic
$U\ge1$. At a fixed target and total clock, $3^D R_w$ is a
specified residue modulo $3^D$ in an interval of length at most
$2U3^D$. There are at most $3U$ candidates and they distinguish
words at that clock. To see the last assertion, expand
$3^D R_w=\sum_{i<D}3^{D-1-i}2^{B_i}$. At the first differing exponent
the coefficient is odd and the lower terms agree. The total specifies
the final gap. Sort the weights at this endpoint in decreasing order.
Each weight at position $i+3U$ is at most half that at position i,
so the sum is at most twice the sum of the first $3U$ weights.
The square of that last sum is bounded by $3U$ times the sum of
all squared weights. Integrate over y, remembering
$m(E_w)=3^{-D}$. This proves the estimate for one group with factor
$O(U)$ on its quarter mass. Sum the norms by the triangle inequality
and apply Cauchy–Schwarz with the summable weights $U^{-\eta}$.

Under the quarter law one has
$\pi(g)2^g/3=p(g)$. Consequently for all sufficiently small $\eta>0$
and $i\ge1$,
$$
 \mathbb E_{\pi}\left[
   (2^{B_i}3^{-i})^{1+2\eta}\mathbf1_{B_i<\sigma i}\right]
 \le (2^\sigma/3)^{2\eta i}\Pr_p(B_i<\sigma i)
 \ll e^{-a i/2}.
$$
By the triangle inequality in $L^{1+2\eta}(\pi)$,
$1+R_w$ has uniformly bounded $(1+2\eta)$-moment on the event
of being a record through $D-1$. This event is sufficient since
$R_w$ omits $B_D$. This proves the first part of (5) by (6).
Failure at the last gap implies $B_D\ge\sigma D$,
an exponentially rare event under $\pi$ of mean gap $4/3$.
Hölder's inequality with the extra moment just proved and (6)
give the second part of (5).

## 4. The collision coefficient

For nonnegative f and g use the symmetric bilinear expression
$$
 C(f,g)=\sum_{r\ge1}4^{-r}\int
        [f(x)g(4^r x+\phi_r)+g(x)f(4^r x+\phi_r)]\,dm(x),
                  \qquad \phi_r=(4^r-1)/3 .
$$
It is bounded by $(2/3)\|f\|_2\|g\|_2$ for square-integrable
arguments, since the affine maps preserve m. Direct expansion gives
$$
 \|P f\|_2^2=\|f\|_2^2+C(f,f),\qquad \int G(f)\,dm=C(f,f).      \tag{7}
$$
Indeed two gaps at the same endpoint have equal parity. If they
are $g,g+2r$ the two inputs are $x,4^r x+\phi_r$ and
$9\cdot2^{-2g-2r}m(E_g)=3\cdot4^{-g-r}$. Summation over g gives
the coefficient $4^{-r}$, and the case $r=0$ gives the diagonal.

By (3), (5) and summability of the barrier increments,
$\|h_{n+1}-h_n\|_2\ll1$. The martingale property and (7) imply
$$
          C(h_n,h_n)=\|h_{n+1}-h_n\|_2^2\ll1.                   \tag{8}
$$
Also (5), (7) and telescoping give
$\sum_n C(l_n,l_n)<\infty$. In fact $\|P l_n\|_2^2$ differs from
$\|l_{n+1}\|_2^2$ by an exponentially small amount.

Let $D=\sum_{d\ge0}l'_d$. This is integrable by (4). Since
$h_n\ge b\sum_{d<n}l'_d$, monotone convergence in (8) gives
$C(D,D)<\infty$. Put $u_n=h_n-l_n$. By (3), $0\le u_n\le C_0 D$
with $C_0$ independent of n. Uniform convergence of the barrier
and the finite majorant D almost everywhere show
$u_n\to\sum_{d\ge0} L_d H_*=h$ almost everywhere and in $L^1$.
Here $l_n\to0$ almost everywhere and in $L^1$ by (4). Thus
$C(u_n,u_n)\to C(h,h)$ by dominated convergence. The terminal
layer also obeys
$$
 C(l_n,u_n)\le C_0 C\left(l_n,\sum_{d<n}l'_d\right)
            =\tfrac32 C_0 C\left(l'_n,\sum_{d<n}l'_d\right)
             \longrightarrow0 .
$$
The equality uses (4) because all the other factors already depend
only on depth n. For the term with $l_n$ at the affine argument,
change variables by the invertible affine map. The last limit follows
from $C(D,D)<\infty$. Together with $C(l_n,l_n)\to0$ this proves
$C(h_n,h_n)\to C(h,h)$. The limit is positive since h is bounded
below on units and $x\equiv1\bmod3$ implies $4x+1\equiv2\bmod3$.
This proves (1).

## 5. A law on the entire address

The argument also proves $G(h_n)\to G(h)$ in $L^1$. For $G(u_n)$
use the same domination, since $G(D)$ is integrable, and pointwise
convergence on the countably many inverse branches. The other
nonnegative cross terms have integrals tending to zero by §4.
Separating identical first gaps in the square gives
$$
      h_{n+1}^2\,dm=Q(h_n^2\,dm)+G(h_n)\,dm .
$$
Iteration and the total-variation contraction of Q give
$$
 \left\|h_n^2\,dm-\sum_{j<n}Q^j(G(h)\,dm)\right\|_{\rm TV}
         \le 1+\sum_{r<n}\|G(h_r)-G(h)\|_1=o(n),
$$
which proves (2) by (1).

## 6. What the squared mass sees on an actual trajectory

For positive odd $x$ put $Sx=(3x+1)/2^{g(x)}$, $g(x)=v_2(3x+1)$,
$y_n=S^n x$, and let $B_n$ be the total divisions on this path.
The diagonal contribution to $h_n^2\,dm$ of this **one** gap
word has mass $3^n4^{-B_n}$. The collided-row probability after
normalization is at least this much divided by $cn+o(n)$, but
$3^n4^{-B_n}\le(3/4)^n$ even on a path with no extra even steps.
A full trit cylinder, including all other paths landing there, can
also be invisible to (2). Indeed §3 applied to the record layers
and (3) already give a uniform second-moment bound for each layer,
while a mass needed just to force $h_n(y_n)\asymp y_n$ is
$\asymp y_n^2/3^n\ll_x (3/4)^n$ by the elementary all-ones bound.
Thus an error $o(1)$ in total variation or an exact mean asymptotic
cannot by itself establish the required pointwise upper estimate.

[Finite replay](collision_check.py) checks the diagonal mass, cross
integral, lift averages and square increments exactly through depth
four and in floating point through depth ten. [Tail](Tail.md) gives
the corresponding high-level sets and the moving-depth transition.
