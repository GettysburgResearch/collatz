# Sums of starts sharing a first-arrival endpoint

**PROPOSED written estimates.** Use $T(2u)=u,\ T(2u+1)=3u+2$
and put
$$
   L=\log_2 X,\quad \gamma=\log_2 3,\quad
   \mu=1-\gamma/2,\quad t_*=L/\mu,\quad
                  s=\gamma\sqrt{t_*}/(2\mu)
$$
for an integer $X\ge2$. Fix $r\ge2$, take n any nonnegative
integer and use the sets and normalized measures
$$
      E_y=\{1\le x\le X:r_y(x)=n\},\qquad
      \mu_y=\frac sX\sum_{x\in E_y}\delta_{x/X}.
$$
Here $r_y$ means first visit to y, including zero.
Thus testing all r endpoints equal with this restriction
is testing agreement and no repeated state on each path
through n. Define the positive measure
$$
                  H_X=\frac1s\sum_y\mu_y^{*r}.
$$
On $0<v\le P$ for the fixed integer $P=2r$ form the
histogram
$$
                  h_X(v)=X H_X(\{\lceil vX\rceil/X\}).
$$
In particular its entry at $N/X$ counts the ordered
r-tuples with **exact** sum N in this meeting experiment,
multiplied by $s^{r-1}/X^{r-1}$.

We show that when $H_X$ converges weakly, $h_X$ converges
in $L^1(0,P)$ to the density of that weak limit. Moreover
the convergence is **uniform** if
$$
                        r\ge21,                                   \tag{1}
$$
or already if $r\ge13$ with the stronger
[FLOOR §1](../slopes/FLOOR.md) input. Both statements
use [ROW_FOURIER](ROW_FOURIER.md) and its dependencies.
[SUMS](SUMS.md) evaluates the limit. There is no uniform
convergence assertion here when $r=2$.

## 1. A bound with the scale factor retained

Work on the discrete grid of size $PX$, using frequency
representatives $-PX/2\le j<PX/2$ and
$\widehat\lambda(j)=\int e(jv/P)\,d\lambda(v)$.
Use a strict cell $A_z(t,k)$ as in ROW_FOURIER with any
fixed $1/2<\beta<\log_3 2$.
Let $\lambda$ give mass $s/X$ at $x/X$ for every
$x\in A_z(t,k)\cap[1,X]$, allowing further restriction
to any interval. Put $R=2^t3^{-k}$ and suppose $R\le C X$
for a fixed C. For $3<p<\infty$ and arbitrary $\epsilon>0$,
$$
 \boxed{\displaystyle
  \|\widehat\lambda\|_{\ell^p}
     \ll_{p,\epsilon,C,P}
       (R/X)^{1-1/p-\epsilon}.}                                 \tag{2}
$$
We use counting norms on frequencies. For $R/X$ also
bounded below by a fixed positive constant the $\ell^p$
tails tend to zero uniformly as the cutoff on $|j|$ grows.

Here are details in the general range of $R/X$. Let
$K_0=X/R$, and temporarily give each atom weight
$\sqrt{1+t}/R$ calling this measure $\sigma$. By ROW_FOURIER (1)
at $\xi=j/(P K_0)$,
$$
 |\widehat\sigma(j)|\ll_P (\log(2+|j|/K_0))^{-1/2}.
$$
Also
$$
 \sum_{|j|\le K}|\widehat\sigma(j)|^2
        \ll_{P,C} K_0\sqrt{\log(2+K/K_0)},\qquad K\ge1 .          \tag{3}
$$
For $K\le K_0$ use the total mass bound from
[MOMENTS (4)](../renewal/MOMENTS.md). For $K>K_0$ with
$K/K_0\le e^{ct}$ for the small c of MOMENTS (5),
partition $[0,1]$ into intervals of length $1/K$,
using a truncated final interval if necessary.
These correspond to intervals of length $K_0/K$
in the displacement coordinate. Hence MOMENTS (5) for
the strict finite cells bounds the sum of squared masses
by $O((K_0/K)\sqrt{\log(2+K/K_0)})$. Use the Fejér
kernel as in ROW_FOURIER §4. For larger K the discrete
Parseval bound is $O_P(K_0\sqrt{1+t})$, sufficient.

For $2^l\le\log(2+|j|/K_0)<2^{l+1}$ with $l\ge0$ use
(3) on two powers and the supremum on the others.
The cost is $O_p(K_0 2^{(3-p)l/2})$. Thus
$\|\widehat\sigma\|_p\ll K_0^{1/p}$ with uniform
tails for bounded $K_0$. Returning to $\lambda$ gives
$$
   \|\widehat\lambda\|_p
       \ll\sqrt{L/(1+t)}\,(R/X)^{1-1/p}.
$$
Use $L=\log_2 K_0+\log_2 R\le\log_2 K_0+t$ to obtain (2).

## 2. Decomposition at the first score maximum

For a path through its first hit y at n cut at the first
maximum of $\beta j-Q_j(x)$, including the initial score
zero. Denote the state at this cut by z. As in
[BARRIERS §1](BARRIERS.md), the first piece is strict
and on the second piece $Q_j(z)\ge\beta j$ through its
end. Say $z\leadsto y$ for this last property through
the first visit to y. Then the first duration is
$t=n-r_y(z)$ and its scale R satisfies
$$
                 R\le X/(c_*z)
$$
since this path is simple and
$x=U z R$ for a product correction $U\ge c_*>0$.
Thus $\mu_y$ is majorized by the positive sum of §1
measures for
$$
    z\leadsto y,\qquad
    t=n-r_y(z)\ge0,\qquad
    0\le k\le t,\quad R=2^t3^{-k}\le X/(c_*z).                    \tag{4}
$$
For nonperiodic y this is equality. Every such concatenation
visits y at n and cannot have visited y earlier. Strictness
and the suffix inequalities identify the first maximum
uniquely. For periodic y we use the majorant only inside
positive counts, since an earlier visit may then occur.

For each dyadic Z,
$$
      \sup_y\#\{Z\le z<2Z:z\leadsto y\}\ll Z^{1-\eta}.             \tag{5}
$$
One may take $\eta=0.05$ with an elementary choice of
$\beta<\log_3 2$ sufficiently close to $\log_3 2$.
Indeed, for $r_y(z)\ge\log_2 Z$ use the binomial tail
at $\log_2 Z$ with $1-H_2(\beta)>0.05$ in binary entropy.
Here $1-H_2(\log_3 2)>0.05$ as checked in
[GAP §2](../local/GAP.md). For shorter paths the
affine formula gives at duration j with q ones
$$
      0\le 2^j3^{-q}y-z
                       \ll_\beta (2/3^\beta)^j.
$$
In fact sum the contributions $2^i3^{-Q_{i+1}(z)}$
of odd departures before j. Choose $\beta$ so the
bound here is $O(Z^{1/4})$, and sum over the
$O((1+\log Z)^2)$ possible pairs. Alternatively take
$\eta=0.08873$ with $\beta$ as in FLOOR §§1,4.
Its estimate covers even a moving y.

For the first option with (1) we will actually choose
$\eta$ **strictly between** $0.05$ and
$1-H_2(\log_3 2)$, making the same small adjustment of
$\beta$. Two useful consequences of (2), (4), (5) are
as follows.

* The masses $\|\mu_y\|$ are bounded uniformly, and the
  parts of the positive majorants with $z>Z$ or $R/X<\epsilon$
  have masses tending to zero uniformly as $Z\to\infty$
  and $\epsilon\downarrow0$. Indeed for a fixed z sum
  the mass bound $O(\sqrt{L/(1+t)}\,R/X)$ of §1
  geometrically over the possible R in (4), absorbing
  a factor $(X/R)^{\epsilon'}$ for small $\epsilon'>0$.
  The result $O(z^{-1+\epsilon'})$ sums by (5).
  For bounded z the sum over $R/X<\epsilon$ then tends
  uniformly to zero as well.
* For any fixed $p>3$ with $1/p<\eta$ the transforms
  of the majorants have uniformly bounded $\ell^p$ norm
  and uniformly small tails as $|j|\to\infty$.
  Apply (2) in exactly the same argument with
  $\epsilon'>0$ small enough that $1/p+\epsilon'<\eta$.
  After bounding z and bounding $R/X$ below only
  boundedly many terms remain per y, each with the
  uniform tail of §1.

## 3. Compactness at an exact sum

We repeatedly use $\sum_y\|\mu_y\|\le s$, since the
underlying first-visit sets at a fixed date are disjoint.
In the $L^1$ claim one can discard periodic y at negligible
cost. Indeed those with least ancestor above Z have
uniformly small masses by §2, since every z in (4)
is an ancestor. Only finitely many periodic y remain,
each costing $O(1/s)$ in total mass of $H_X$.

For nonperiodic y truncate (4) to bounded z and $R/X$
bounded below by a fixed positive constant. The cost in
$L^1$ tends uniformly to zero with this truncation by §2.
In the convolution replace a single factor at a time and
bound its discarded part by its uniform mass bound, using
one other factor in summed mass over y. Truncate also
to $|t-t_*|\le D s$ for large D, once the bound on z
is fixed. On each arm the sum over y of the discarded
masses divided by s is at most
$$
      \sum_{z\ {\rm retained}}
           \Pr_X(r_z<\infty,\ |r_z-t_*|>Ds).
$$
Indeed the path whose contribution is discarded has
its first visit to z at that date. This is small for
large D in upper limit by [LANDINGS §1](LANDINGS.md)
at the finitely many individual targets. Bound the
other factors by their uniform masses.

For these fixed truncations there are $O(s)$ possible
y, since each z and t gives one y. There are boundedly
many terms in (4) per y. Each histogram of r-fold
convolutions of retained cell measures is drawn from
a relatively compact family in $L^2(0,P)$, by the
argument of ROW_FOURIER §5. For the uniform Fourier
square tail of the product use Hölder on the first
two factors at exponent four with §1 and bound
the others in supremum norm. Hence the sums multiplied
by $1/s$ are also relatively compact. Explicitly take
a finite net for the individual histograms and replace
each term by its nearest net element. The sum of the
absolute coefficients is bounded, and the resulting
sums lie in a bounded set of a finite dimensional space.
The approximations above therefore prove relative
compactness in $L^1$ for the full histograms. The
histograms have the same weak limits as $H_X$ since
bin width tends to zero and total mass is bounded.
This proves the first assertion.

## 4. Uniform convergence with enough summands

Suppose $p=r-1>3$ and $1/p<\eta$, which gives precisely
the sufficient ranges stated above. The periodic y
contribute uniformly $o(1)$ to the histograms.
For those with least ancestor above Z, keep one
actual factor $\mu_y$ and replace all other factors
by their positive majorants. By Fourier inversion
and Hölder their contribution to any histogram value
is bounded by
$$
    \frac{1}{P s}\sum_y \|\mu_y\|
                        \|\widehat{\text{majorant}}_y\|_p^p ,
$$
which is uniformly small for large Z by §2.
For the remaining finitely many y this bound is $O_Z(1/s)$.

For the nonperiodic part the actual measures have the
uniform Fourier tails of §2, by equality in (4).
Thus the contribution to Fourier inversion from
$|j|>J$ has absolute value bounded by
$$
          \frac1{P s}\sum_y\|\mu_y\|
                    \sum_{|j|>J}|\widehat\mu_y(j)|^{r-1},
$$
tending uniformly to zero as J grows. For each fixed
frequency the coefficient of this part of $H_X$ converges
by the weak convergence hypothesis and the negligible
periodic part. Consequently the finite Fourier sums
converge uniformly at grid points up to an arbitrarily
small error, and the limiting Fourier series is absolutely
convergent by the same tail bound. Uniform continuity
of its limit then extends convergence from grid points
to the whole histogram. This proves the uniform claim.
