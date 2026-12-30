# The large values of the real incoming density

**PROPOSED, source-qualified via [Collision](Collision.md).**
We retain all notation there. In particular $m$ is Haar probability
on the trit addresses, $h_n$ the ordinary real incoming density at
depth n, $h$ its $L^1$ limit, and $c>0$ the limit of the mean square
increments. These tail probabilities use $m$ on the **argument**.
They concern no particular choice of a representative of a cylinder.

**Priority.** The first line of (1) already appears in
[PR 237, Tail §8](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/TAIL.md)
by a related renewal argument on raw bits.
[PR 237, Poles](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/POLES.md)
gives the trit projection transition for the infinite-depth tail.
Here the main comparison (4) retains the full address and couples the
**finite-depth** high set to the infinite one, yielding the second
line of (1) and the marked transition (7).

## 1. The power law, its transition and its address distribution

Let $G$ have probabilities $\pi(g)=3\cdot4^{-g}$ for $g\ge1$. Set
$$
 Z=\log3-G\log2,\quad
 \nu=\mathbb E Z=\log3-\tfrac43\log2>0,\quad
 s=\sqrt{\operatorname{Var}(Z)}=\tfrac23\log2,\quad
 a=\frac{c}{2\nu}.
$$
Here $Z$ denotes one real log multiplier. Let $S_j$ be the sum of
j independent copies with $S_0=0$. With $\Phi$ the standard normal
distribution function we obtain
$$
 \begin{aligned}
     X^2 m(h>X)&\longrightarrow a,\\
     X^2 m(h_n>X)&=a\,\Phi\left(\frac{n\nu-\log X}{s\sqrt n}\right)+o(1).
 \end{aligned}                                                     \tag{1}
$$
The second formula holds for every simultaneous $X\to\infty$,
$n\to\infty$ with **absolute** error $o(1)$. It need not resolve
the relative error far above the transition.

Write $\mu_{\pi,k}$ for the law modulo $3^k$ obtained by applying
$F_{G_1}\circ\cdots\circ F_{G_k}$ to 0 with the quarter gaps above.
For any $\epsilon>0$ and $0\le k\le(1-\epsilon)\log(X)/\nu$,
the unnormalized measure $X^2\mathbf1_{h>X}m$ projected modulo
$3^k$ tends in total variation to $a\mu_{\pi,k}$. There is also a
full-address statement in §5. At finite n formula (7) couples the first k trits to the total log
multiplier, including through the transition. For $k=o(n)$ one
can replace a by the normal expression in the second line of (1).

## 2. The renewal step on the line

Use $U=\sum_{j\ge0}\mathcal L(S_j)$. We need
$$
 \sup_t U([t,t+1])<\infty,\qquad
 (U*f)(t)\longrightarrow\nu^{-1}\int f
                                  \quad (t\to+\infty)             \tag{2}
$$
for continuous f with finite $\sum_{b\in\mathbb Z}
\sup_{b\le u\le b+1}|f(u)|$. Here $U*f(t)=\sum_j\mathbb E f(t-S_j)$.

For completeness these facts follow by Fourier comparison. First
take f Schwartz with smooth compactly supported Fourier transform.
Use the transform $\widehat p(\xi)=\mathbb E e^{-i\xi Z}$ and compare
with the exponential law of mean $\nu$ having transform
$\widehat p_0=(1+i\nu\xi)^{-1}$. For $0<r<1$ the difference of their
renewals weighted by $r^j$ has transform
$$
 \frac{1}{1-r\widehat p}-\frac{1}{1-r\widehat p_0}.
$$
This is bounded uniformly on compact sets. Near zero the numerator
after combining fractions is $O(\xi^2)$ since the means agree and
the laws have finite second moments. Each denominator has modulus
$\gg1-r+|\xi|$ there, by its real and imaginary parts. Away from
zero on a compact set $\widehat p\ne1$ since this equality would
force both $\xi\log2$ and $\xi\log3$ into $2\pi\mathbb Z$.
Multiply by $\widehat f$ and pass to $r\uparrow1$ by dominated
convergence. Pointwise convergence of the renewal sums for f follows
from rapid decrease and the exponentially small probability
$\Pr(S_j<\nu j/2)$, by a small negative exponential tilt. The
inverse transform of the limiting integrable difference tends to zero
at infinity. The exponential renewal is exactly a mass at zero plus
density $1/\nu$ on the positive half-line by summing the gamma
densities. This proves the desired limit and boundedness for this
class of tests.

Choose in the class a nonnegative function bounded below on $[-1,1]$,
for instance the squared modulus of a suitably rescaled function
nonzero at zero. This proves the unit-interval bound. The approximation
to finish (2) may be made in the displayed sum of suprema. Truncate
continuously to a compact interval, convolve with a nonnegative
Schwartz approximate identity with smooth compact Fourier support,
and use uniform continuity near the interval and rapid decrease
outside it. The unit-interval bound controls the approximation error
uniformly in t.

## 3. The defect of adding incoming branches

For nonnegative f put
$$
 M_f(t)=e^{2t}\mathbf1_{f>e^t}\,m,\qquad R_f(t)=M_f(t)(\mathbb Z_3).
$$
For a family of finite measures N indexed by t, define
$$
 (\mathcal T N)(t)=\sum_g \pi(g)(F_g)_*N(t-Z_g),\qquad
                 Z_g=\log3-g\log2.
$$
This is the action obtained by taking threshold sets separately in
each incoming branch. Indeed $m(F_g E)=m(E)/3$ and
$e^{2 Z_g}/3=\pi(g)$. Define
$$
        \Gamma_f(t)=M_{P f}(t)-(\mathcal T M_f)(t).
$$
The following bounds include signed defects. Write $b_i$ for the
individual nonnegative terms of $P f$ at a point y, with total B.
At threshold $u=e^t$ the indicator difference in the density of the
defect, before the factor $e^{2t}$, is
$$
      \mathbf1_{B>u}-\sum_i\mathbf1_{b_i>u}.
$$
Let $b_I$ be a largest term. Integrating in t with weight $e^{2t}$
gives $(B^2-\sum_i b_i^2)/2=G(f)(y)/2$. The absolute integral is
$(B^2-b_I^2+\sum_{i\ne I}b_i^2)/2\le G(f)(y)$ since
$\sum_{i\ne I}b_i^2\le b_I(B-b_I)$. Consequently
$$
 \int_{\mathbb R}\|\Gamma_f(t)\|_{\rm TV}\,dt\le\int G(f)\,dm,
 \quad
 \int_{\mathbb R}\Gamma_f(t)(\mathbb Z_3)\,dt=\tfrac12\int G(f)\,dm .
                                                                    \tag{3}
$$
We use total variation norm equal to total absolute mass.

A useful uniform version applies to all $0\le f\le D_0$ where
$P D_0$ is finite almost everywhere and $G(D_0)$ is integrable.
For any fixed $\delta>0$ the functions
$$
             \int_t^{t+\delta}\|\Gamma_f(u)\|_{\rm TV}\,du
$$
are bounded by one envelope E with summable unit-interval suprema.
To prove this take $B_i$ to be the terms for $D_0$, $B_*=\sum B_i$,
and choose I for the largest $B_i$. The part comparing the sum
for f to its I-th term is supported on an interval of ordinary
thresholds of length at most $B_*-B_I$. The other terms can each
cost at most their entire interval. On $b\le t<b+1$ the resulting
bound before integration over y is
$$
  e^{b+1+\delta}(B_*-B_I)\mathbf1_{e^b<B_*}
      + e^{2(b+1+\delta)}\sum_{i\ne I}\mathbf1_{e^b<B_i}.
$$
Summing in integer b costs
$O_\delta(B_*(B_*-B_I)+\sum_{i\ne I}B_i^2)=O_\delta(G(D_0))$.
Integrate to obtain E.

From (3)–(5) of Collision and interpolation between $L^1$ and $L^2$
for each layer one has $h\in L^v$ for every $1<v<2$. Also
$P h=h$ almost everywhere by $L^1$ continuity of P. For $q=2-v$,
$R_h(t)\ll_v e^{qt}$, while $\mathbb E e^{-q Z}<1$ by strict
concavity from $\mathbb E e^{-Z}=1$. Thus the remainder of iterating
$M_h=\mathcal T M_h+\Gamma_h$ tends to zero at each t in total
variation. Integrating over a fixed interval $[t,t+\delta]$ is
legitimate by the same bound. Writing
$g(t)=\Gamma_h(t)(\mathbb Z_3)$, the integrated scalar renewal gives
$$
 \int_t^{t+\delta}R_h(u)\,du
   =\left(U*\int_0^\delta g(\cdot+r)\,dr\right)(t)
   \longrightarrow \delta c/(2\nu)
$$
by (2)–(3). The smoothed integrand is continuous with summable
unit-interval suprema by $g\in L^1$. Use monotonicity of
$e^{-2t}R_h(t)$ on the forward and backward intervals of length
$\delta$, then let $\delta\downarrow0$. This proves the first
limit in (1), hence also boundedness of $R_h$ on the whole line.

## 4. A finite-depth comparison in total variation

The result we will use, for all simultaneous $n,t\to\infty$, is
$$
 \left\| M_{h_n}(t)+\mathcal T^n M_h(t)-M_h(t)\right\|_{\rm TV}
                                            \longrightarrow0 .     \tag{4}
$$
Recall from Collision that $u_n=h_n-l_n\le C_0 D$, $u_n\to h$
almost everywhere, $D=\sum l'_d$, and $G(D)$ is integrable.
Write $e_n=P l_{n-1}-l_n\ge0$ for $n\ge1$. Thus
$$
          u_n=P u_{n-1}+e_n,\quad l_n=P l_{n-1}-e_n,\quad
                 \|e_n\|_2\ll e^{-c_1 n}
$$
with $c_1>0$. All these are nonnegative functions. Use the notation
$\overline N(t)=\int_t^{t+\delta}N(u)\,du$ for a fixed $\delta>0$.

First we prove the smoothed version for $u_n$, uniformly over t.
In the recurrence for $M_{u_n}$ the replacement of $P u_{n-1}$
by $u_n$ costs an error family $A_n$ with
$$
 \sum_n\int\|A_n(t)\|_{\rm TV}\,dt<\infty,
$$
since the integral is half the difference of the squared norms,
bounded by $O((1+\sqrt n)\|e_n\|_2)$ by Collision (1).
Such families, after smoothing and propagation from date r to n
by $\mathcal T^{n-r}$, have a sum tending uniformly to zero.
Indeed the large-r tail costs at most the tail of the displayed
sum. For each fixed r the smoothed norm has summable unit-interval
suprema and $\sup_v\Pr(S_j\in[v,v+1])\to0$ by the central limit
theorem with continuous limiting distribution.

The remaining errors in the smoothed comparison are the propagations
$$
 \sum_{r=1}^n\mathcal T^{n-r}
                 (\overline\Gamma_{u_{r-1}}-\overline\Gamma_h).
$$
On every compact t-interval the norms of the summands before
propagation tend uniformly to zero as $r\to\infty$. For this,
$u_{r-1}\to h$ and $P u_{r-1}\to P h$ almost everywhere, by the
majorant $C_0D$. At almost every threshold the indicator functions
converge, since the exceptional thresholds at atoms are countable.
The sum of branch indicators can be dominated on the interval by
a constant times $P D$, which is integrable. Integrate over a
slightly larger compact interval. Moreover the bound by E of §3
applies uniformly with $D_0=C_0D$. Hence the sum over integer b of
the suprema on $[b,b+1]$ and over $r\ge R$ of the smoothed errors
tends to zero as $R\to\infty$. The unit-interval bound in (2)
controls the propagated sum for these r. Each of the remaining
finitely many r is again negligible by the central limit theorem.
Since $u_0=0$, comparing the two iterated recursions gives
$$
 \sup_t\left\|\overline M_{u_n}(t)+
       \mathcal T^n\overline M_h(t)-\overline M_h(t)\right\|_{\rm TV}
                                                       \to0.       \tag{5}
$$

For $l_n$ the same errors from $e_n$ are summable. The defects
themselves have summable integrated norms by (3) and
$\sum_n C(l_n,l_n)<\infty$ of Collision §4. The initial term
$M_{l_0}$ also has finite integrated norm. Thus
$\sup_t\|\overline M_{l_n}(t)\|_{\rm TV}\to0$ by the argument for
$A_n$. Using the preceding interval of length $\delta$ and monotonicity
of the unscaled threshold shows $\sup_t R_{l_n}(t)\to0$.

To remove smoothing in (5) apply it to the positive measure family
$N_n=M_{u_n}+\mathcal T^n M_h$. Both $e^{-2t}N_n(t)$ and
$e^{-2t}M_h(t)$ decrease in measure order. The backward and
forward averages of $N_n$ bound $N_n(t)$ respectively from above
and below after factors $e^{2\delta}$ and $e^{-2\delta}$. By (5)
we can replace those averages by the corresponding $M_h$ averages
at a total variation cost $o(1)$ for fixed $\delta$. The resulting
upper and lower bounds also enclose $M_h(t)$ and their total masses
differ by $O(\delta)+o(1)$ as $t\to\infty$, by (1) for h.
This proves (4) with $u_n$. Finally for any $0<\eta<1$,
$$
 M_{u_n}(t)\le M_{h_n}(t)\le
 (1-\eta)^{-2} M_{u_n}(t+\log(1-\eta))+
                     \eta^{-2} M_{l_n}(t+\log\eta).
$$
The scalar mass of $M_{u_n}(t)$ has the second asymptotic of (1)
since $R_h(t)\to a$ and
$$
 \mathbb E R_h(t-S_n)=a\,\Pr(S_n<t)+o(1)
$$
uniformly in t. Indeed $R_h$ tends to zero at minus infinity,
is bounded, and $S_n$ puts vanishing mass on every translated
fixed-length interval. The normal approximation is uniform by
continuity of the limit. A fixed shift of t does not change the
asymptotic. Thus the two bounding measures differ in mass by at most
$O(\eta)+o(1)$ in the stated simultaneous limit. Let $\eta\downarrow0$
to finish (4) and (1).

## 5. Which addresses carry the large values

For $0\le k\le(1-\epsilon)t/\nu$ we have the full-address estimate
$$
          \|M_h(t)-\mathcal T^k M_h(t)\|_{\rm TV}\to0
                                               \quad (t\to\infty).
                                                                    \tag{6}
$$
Indeed after smoothing the left side is bounded by
$\sum_{j<k}\mathbb E E(t-S_j)$ with the envelope of §3.
For $S_j\le (1-\epsilon/2)t$ use the tail of its unit-interval
suprema and (2). The remaining terms are exponentially small in t
by a small positive tilt, uniformly summed over $j<k$. Hence the
smoothed difference tends to zero. Use the same two monotone bounds
as for (5), since $\mathbb E R_h(t-S_k)\to a$ in this range.
Projection modulo $3^k$ of $\mathcal T^k M_h(t)$ gives the law
of the first k maps with weights $R_h(t-S_k)$, differing in total
variation by $o(1)$ from $a\mu_{\pi,k}$.

For the finite-n projection one must take account of a correlation.
For $k\le\min(n,(1-\epsilon)t/\nu)$, (4) and (6) give instead
$$
 \boxed{\quad
 (M_{h_n}(t)\bmod 3^k)
  = a\,\mathbb E\!\left[
        \mathbf1_{S_n\ge t}\,
        \delta_{F_{G_1}\circ\cdots\circ F_{G_k}(0)\bmod3^k}
        \right]+o_{\rm TV}(1).
 \quad}                                                         \tag{7}
$$
Here the k gaps are the first k of the **same** n gaps producing
$S_n$. Indeed $R_h(t-S_n)$ differs in mean absolute value from
$a\mathbf1_{S_n<t}$ by $o(1)$ by the preceding concentration argument.
When $k=o(n)$, the indicator may be replaced by its normal probability
in total variation. Condition on the first k gaps and apply the
uniform central limit theorem to the remaining $n-k$, using
$S_k-k\nu=o_{\Pr}(\sqrt n)$. For $k$ proportional to n this last
decoupling is not justified.

## 6. The scale still missing

For an escaping positive odd path from x let $y_j=S^j x$ in the
notation of Collision §6, and let $B_j$ be its actual gap total.
Its contribution to the incoming density at addresses equal to
$y_j$ modulo $3^{j+1}$ is at least $b3^j2^{-B_j}$ whenever x is
a unit. Indeed the inverse through that prefix lands on a unit,
where the full tail density is bounded below by b. This is an
almost everywhere statement on the cylinder. For a nonunit one
can move the start one step forward. The *entire cylinder* at a
threshold comparable to this contribution has scaled Haar mass
of order $3^j4^{-B_j}\le(3/4)^j$, precisely comparable to the
quarter probability of the one indicated word. Vanishing absolute
error in (6) or (7) cannot decide how that cylinder is occupied.
Neither formula supplies the uniform relative estimate along a
single word that would be needed for this approach to escape.

## 7. One-sided comparison of the two high sets

A consequence of the full measure comparison (4), for all
simultaneous $n,X\to\infty$, is
$$
 \begin{aligned}
  X^2 m(h_n>X,\ h\le X)&=o(1),\\
  X^2 m(h>X,\ h_n\le X)&=
   a\Phi\left(\frac{\log X-n\nu}{s\sqrt n}\right)+o(1).
 \end{aligned}
$$
For the first line restrict (4) to the event on the left. Both
remaining measures are positive there. The other line follows
by subtracting the two marginal probabilities in (1).
This comparison uses **the same address** for both densities.
In particular the norm of the difference in (4) would give more
information than a comparison of the two tail probabilities alone.
