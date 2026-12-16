# First meetings with a random additive displacement

**PROPOSED, conditional on [Meeting](../dual/MEETING.md), including its growing-cutoff extension, and the high-interval estimate of [Diffusion §2](../dual/DIFFUSION.md).** We apply the smoothing idea of [Arcsine](ARCSINE.md) in the **physical** variable. The number of bits spent by smoothing is the logarithm of the number of ordinary launches in the window. This differs from the number of bits between the source and the stopping height.

The moving-offset pair estimates and synchronization clocks in [David Leen](https://doi.org/10.5281/zenodo.23268753), as discussed in [Weaver 13](https://rstation.ai/problems/collatz/papers/13), are related background. [Lean Assurance Lab 355, C1356–C1357](https://rstation.ai/problems/collatz/papers/355) treats comparable-height clocks and fixed eventual Boolean labels. Our observable is intersection of two lists of ordinary integers cut off at a height that tends to infinity. The displacement in one of the launches is averaged over a growing interval. We make no priority claim.

## 1. Statement

Write $d=2-\log_2 3$. Let $B\to\infty$ and $R\to\infty$, $X=B2^R$. Let $H\ge1$ be an integer with $H\le C X$ for fixed C. Take
$$
   \lambda=3^M2^{-\nu},\quad M,\nu\in\mathbb Z,\quad
   |\log_2\lambda|\le C,\qquad
   \frac{2M-\nu}{\sqrt R}\to s\in\mathbb R,\qquad
   \left(1-\frac{\log_2 H}{R}\right)_+\to a\in[0,1].
$$
Let x be uniform on the integers of $[c_1X,c_2X)$, $0<c_1<c_2$ fixed, and D independently uniform on $0,\ldots,H-1$. Start the two shortcut orbits at
$$
                            x,\qquad \lfloor\lambda x\rfloor+D .
$$
Each list ends just before its first state at most B. If there is no such state keep the whole list. Write $\mathcal I_B$ for a common integer in these lists. Then
$$
         \boxed{\quad \Pr(\mathcal I_B)\longrightarrow\Psi_a(s),\quad}       \tag{1}
$$
where for a standard normal Z,
$$
 \Psi_0(s)=0,\qquad
 \Psi_a(s)=\mathbb E\operatorname{erfc}\!
       \left(\sqrt{\frac d{8a}}\left|s+2\sqrt{\frac{1-a}d}\,Z\right|\right)
                                              \quad (0<a\le1).
$$
The same limit holds for equality of the first states at most B, requiring both to exist. It holds as well if both starts receive independent uniform displacements of length H.

In particular with $\lambda=1$, $H=\lfloor X^\beta\rfloor$, $B=X^\gamma$, $0<\beta,\gamma<1$, it is
$$
   \boxed{\qquad
     \frac2\pi\arcsin\sqrt{\left(1-\frac{\beta}{1-\gamma}\right)_+}.
                      \qquad}                                                 \tag{2}
$$
For $\beta+\gamma\ge1$ the limit is zero. A limit of zero for a meeting **above** B says nothing against a common subsequent trajectory lower down.

We record the exact smoothing consequence. For each possible first state $y\le B$ and an extra symbol for nonarrival take a distinct orthonormal vector $e_y$. Write $\Phi(w)=e_{L_B(\lfloor w\rfloor)}$, with $L_B$ the first arrival symbol, and
$$
         A_H\Phi(w)=H^{-1}\int_0^H\Phi(w+z)\,dz .
$$
Then for normalized **real** x in $[c_1 X,c_2 X)$,
$$
       \boxed{\quad \mathbb E_x\|A_H\Phi(x)\|^2
                  \longrightarrow\Psi_a(0)=\frac2\pi\arcsin\sqrt a.\quad}    \tag{3}
$$
The same statement holds with symmetric averaging over $[-H,H]$ when $H=o(X)$, since the starting interval translates by H and the width doubles. In (3) one may use any real $H\ge1$, with the same restriction $H\le C X$. Uniformity for $1\le H\le 2^R$ with the continuous profile evaluated at $a=1-(\log_2 H)/R$ follows by taking subsequences. The brackets defining $\mathcal I_B$ use actual integers, without a requirement on the two dates.

## 2. The terminal label

Use a sign assignment as in Meeting. Independently assign each possible symbol a fair sign and let $g(w)$ be the sign of $L_B(\lfloor w\rfloor)$. Each assignment has absolute value one and is invariant at every integer above B. Write $\mathbb E_\pm$ for the sign average. We have
$$
    \mathbb E_\pm g(w)g(w')=\langle\Phi(w),\Phi(w')\rangle .
$$
This identity also holds with either argument averaged over a window, using the corresponding averaged vector. All single-coordinate errors below are uniform over the signs. Nonarrival at a uniform integer in a fixed-factor interval about X has probability $o(1)$ by Meeting. The same applies to each displaced marginal here, since its mass per integer is $O(1/X)$ and it remains in such an interval.

We will use the following version of the equal-arrival conclusion of Meeting. At $X'=B2^r$, $r\to\infty$, let $\lambda'=3^{M'}2^{-\nu'}$ have bounded log ratio and $u'=2M'-\nu'=O(\sqrt r)$, with integer $M',\nu'$. Uniformly for such ratios and normalized real y on $[c_1X',c_2X')$,
$$
       \mathbb E_{y,\pm}g(y)g(\lambda' y)
           =\operatorname{erfc}\left(|u'|\sqrt{d/(8r)}\right)+o(1).           \tag{4}
$$
For clarity, $M'=(u'-\log_2\lambda')/d=O(\sqrt r)$. Passing between $\lfloor\lambda'\lfloor y\rfloor\rfloor$ and $\lfloor\lambda'y\rfloor$ costs $O(r^{-1/2})$ in integrated label values by the pair bound for bounded shifts at deadline $\lfloor r/4\rfloor$. The launch is high enough that all states up to this date exceed B. The same estimate works with any additional bounded shift of either argument. To pass from the octave to a fixed-factor interval, set $y=X'2^t$ and wrap t and $t+u'$ modulo d. The physical log arguments change by bounded integer multiples of d on a bounded number of pieces. Each such change costs $O(r^{-1/2})$ by Diffusion §4. By the unit rotation estimate there the wrapped product is almost invariant in $L^1$ under $t\mapsto t+1$. Hence any fixed compactly supported density in t gives the same answer up to $o(1)$ as normalized circle measure, by the Fourier argument of Arcsine §2. This applies in particular to both physical samplings under comparison. It also justifies (4) for a larger fixed interval used to dominate nonnegative errors.

## 3. Smoothing down to a remaining rank

Suppose $0<a<1$ first. Put
$$
        n=\left\lfloor\frac{\log_2 H-R^{3/4}}d\right\rfloor,
        \qquad r=R-dn\sim aR.
$$
For a sum $V_n$ of n independent positive geometric letters with probabilities $2^{-k}$, $k\ge1$, put $v=V_n-2n$ and $G_v=2^{-dn-v}$. For $|w|\le C' H$ with any fixed $C'$ and $\sigma=1$ or $\lambda$ we have
$$
  A_H g(\sigma x+w)=\mathbb E_v g(G_v\sigma x)+o(1)
                                  \qquad\text{in }L^1(dx/X).                 \tag{5}
$$
Here x runs over the fixed-factor interval and the error in norm is uniform over w.

Indeed the ordinary interval equation of Diffusion §2 replaces the average on an interval by the ideal average on the two intervals obtained by multiplying it by $1/2$ and $3/2$. Iterate to the n-th odd departure, using independent fair shortcut parities. The date of this departure has law $V_n$. With error smaller than every inverse power of R all centered partial sums of its geometric gaps are at most $\sqrt R\log R$ in absolute value. At those dates the log widths remain at least $R^{3/4}-O(\sqrt R\log R)$, and the log distances above B are at least $r-O(\sqrt R\log R)$. Between successive odd departures the additional loss before a possible last increase is bounded by a constant relative to the next departure's log scale. One may stop the replacement at the first invalid width or height, or after $4n$ dates, charging the negligible probability of doing so. The interval equation therefore gives the ideal mean of $A_{G_v H}g(G_v(\sigma x+w))$ with uniform $o(1)$ error.

On the retained clocks $G_v H\le 2^{2R^{3/4}}$. For each fixed v and displacement $|w'|\le(C'+1)H$, the integral cost of replacing $g(G_v(\sigma x+w'))$ by $g(G_v\sigma x)$ is $O(R^{-1/8})$. For this apply the pair estimate at deadline $\lfloor r/4\rfloor$ to the at most two possible integer floor displacements. The scaled shell is at rank $\log_2 B+r+O(\sqrt R\log R)$ and covers many binary periods. All tested states stay above B. Average this estimate over the window to prove (5).

A further reduction, also uniform for retained v, is
$$
          g(G_v\sigma x)=g(2^{-dn+[-v]_d}\sigma x)+o(1)
                                      \qquad\text{in }L^1(dx/X).             \tag{6}
$$
The log change is an integer multiple $dj$ of d with $|j|=O(1+|v|)$. Use [Arcsine (4)](ARCSINE.md) with available rank r, at cost $O(\sqrt{(1+|j|)/r})$. The affine registration in that proof uses $2|j|+\lfloor r/4\rfloor$ steps at most. This still leaves all tested paths above B, and the longer physical shell only improves the error in using full binary periods.

For real x compare the two averages
$$
           \mathbb E_x g(x) A_H g(\lambda x),\qquad
           \mathbb E_x A_H g(x) A_H g(\lambda x).
$$
They differ by $o(1)$ uniformly in the sign assignment. Indeed translate x back by the averaging displacement in the second expression. Moving the ends costs $O(H/X)=o(1)$, and (5) changes $A_H g(\lambda x-\lambda z)$ to $A_H g(\lambda x)$ at cost $o(1)$ for each $0\le z\le H$. This comparison is why smoothing both arguments is permitted for just **one** random displacement.

Use (5)–(6) with independent clocks $v,v'$ in the product of averages. After rescaling the first argument to y, we have
$$
   X'=B2^{r+[-v]_d},\qquad
   \lambda'=\lambda 2^{[-v']_d-[-v]_d},\qquad
   u'=2M'-\nu'=2M-\nu+v-v'.
$$
The representation $\lambda'=3^{M'}2^{-\nu'}$ follows since the two wrap corrections are multiples of d. The last integer identity follows from $\log_2\lambda'=u'-dM'$. For every fixed K restrict $|u'|\le K\sqrt R$ and apply (4) at available rank $r+[-v]_d$. The omitted probability tends uniformly to zero as K increases by the variance bound. The central limit theorem gives
$$
             u'/\sqrt R\ \Longrightarrow\ s+2\sqrt{(1-a)/d}\,Z .
$$
This proves the limit $\Psi_a(s)$ for the two integrals after sign averaging. In particular it proves (3) in this range. At $s=0$ the expression equals $\Pr(|Z'|>\sqrt{(1-a)/a}\,|Z|)$ for independent standard normals, giving the stated angle formula.

## 4. The edges of the range and the integer test

For $a=1$ the physical windows have length $2^{o(R)}$. The ordinary pair estimate at deadline $\lfloor R/4\rfloor$ removes either displacement at $o(1)$ cost for uniform real x. It does so also at integer x, including the second start, since each integer in a comparable shell has at most a bounded number of preimages under $x\mapsto\lfloor\lambda x\rfloor$. Thus (4) or Meeting applies here, including bounded H.

For $a=0$ choose fixed $0<\epsilon<1/2$ and split the wide window into intervals of length $J=2^{(1-\epsilon)R}$, ignoring a negligible relative remainder since $H/J\to\infty$. By Jensen,
$$
             \mathbb E_{x,\pm}|A_H g(\lambda x)|^2
                       \ll_{C,c_1,c_2} \Psi_\epsilon(0)+o(1).
$$
For each smaller interval use (3), already proved at width J, enlarging the interval of the translated $\lambda x$ to a single fixed-factor shell about X and retaining its original normalization. This is possible because $H\le CX$ and the integrand is nonnegative. The same bound holds with $\lambda=1$. Let $\epsilon$ decrease to zero. By Cauchy–Schwarz either integral in §3 tends to zero after sign averaging, proving (3) also at this endpoint.

When $H\to\infty$, replacing uniform real x by its floor in either window average, including after multiplication by $\lambda$, costs $O_C(1/H)$ by moving the endpoints. Integer-length physical averages from integer starting points are exact averages over the H integer displacements. With incomplete source cells of cost $O(1/X)$ this proves the equal-arrival assertion, including two independent displacements when used. The extra sign for nonarrival is negligible as noted in §2.

An intersection above B implies equal first arrivals at or below B whenever both exist. Equality of first arrivals at or below $2B$ implies a common state strictly above B, since the predecessor before each such arrival exceeds $2B$ and a shortcut loses at most a factor two. Increasing B to $2B$ changes R by one and leaves the limits of all parameters unchanged. These two bounds prove (1).

The argument uses a random interval displacement. It gives no test of a prescribed small exceptional launch and makes no claim that two arbitrary positive trajectories meet.
