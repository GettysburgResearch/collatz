# Local probabilities at the stationary sample

**PROPOSED written theorem.** Let $\mu$ be the law of
$\bar X$, the projection of the random stationary pair X
to $\mathcal S=(\mathbb R\times\mathbb Z_3)/\Delta(2\mathbb Z)$,
with Haar probability H on $\mathcal S$. Use
$\nu=\log2-\frac12\log3$. Let $g_{m,k}^+$ be the density
of $\mu$ after adding independent real uniform noise
in $[0,e^{-m}]$ and ternary Haar noise in $3^k\mathbb Z_3$.
Let $g_{m,k}^-$ instead use real noise in $[-e^{-m},0]$.
We allow $m=\infty$ or $k=\infty$ for no noise in the
respective coordinate, keeping at least one finite.
We specify versions in §1 to allow evaluation on $\mu$.

For any fixed number of choices of $m,k$ depending on n
with
$$
                   \min(m/\nu,2k)/n\to s\in(0,\infty),
$$
the following holds jointly, using the **same** process
at the various limiting times s,
$$
 \boxed{\displaystyle
                \frac{g_{m,k}^{\pm}(\bar X)}{2\sqrt n}
                        \ \Longrightarrow\ \mathcal R_s .}       \tag{1}
$$
Here $\mathcal R_s=|B_s|/\sqrt2$ for standard Brownian
motion in three dimensions started at zero. Thus at
the same effective time all these densities agree up
to $o_{\Pr}(\sqrt n)$, even if one uses only real
smoothing and another only ternary smoothing. All
positive mixed moments converge, and one can adjoin
X to the convergence with an independent limiting
process. In particular, when both cutoffs are finite
the probability under $\mu$ of the box at $\bar X$
with real interval $[X_{\mathbb R}-e^{-m},X_{\mathbb R}]$
and ternary ball $X_3+3^k\mathbb Z_3$, taken on the
quotient, is
$$
              e^{-m}3^{-k}\sqrt n
                             \big(\mathcal R_s+o(1)\big)
$$
in distribution after division by the deterministic
prefactor. For either smoothed density one also has
$$
    \int_{\mathcal S}(g_{m,k}^\pm)^p\,dH
          \ \sim\ (2\sqrt{sn})^{p-1}\,
                   \frac{2}{\sqrt\pi}\Gamma((p+2)/2)
                                              \qquad (p>1).       \tag{2}
$$
The inputs are [BESSEL](BESSEL.md),
[MOVING_RESIDUES](MOVING_RESIDUES.md) and
[CORNER](CORNER.md), including their dependencies.
The main point is to transfer a second-norm approximation
on Haar space to the **singular** measure being sampled.

## 1. Versions and moment bounds

For finite m and k take the density at a point x to be
the mass of the indicated closed box ending at x divided
by its Haar mass $e^{-m}3^{-k}/2$. For the minus sign
the interval begins at x instead. At $k=\infty$, use
the corresponding conditional real mass at the given
ternary coordinate. To make this precise on all lifts,
write the unprojected law on
$\mathbb R\times\mathbb Z_3$ as
$\lambda_z(dv)\,dz$ with dz ternary Haar, absorbing
the ternary marginal density into $\lambda_z$.
The ternary marginal is absolutely continuous. Indeed
adding real noise alone gives a Haar density on the
quotient by CORNER. A Haar-null ternary set and all
its integer translates still have null Haar measure,
and the ternary coordinate before projection is
unchanged by that noise. Disintegration now applies.
Then for $x=(v,z)$, $\delta=e^{-m}$, set
$$
       g_{m,\infty}^+(x)=
           \frac2\delta\sum_{j\in2\mathbb Z}
                     \lambda_{z+j}([v+j-\delta,v+j]).
$$
Use the reverse interval for the other sign. This
is a density by unfolding, and ambiguity on a
ternary null set is immaterial also under $\mu$.
For $m=\infty$ use any version of the density $G_k$
in CORNER §3 invariant under the ternary ball
translations. Again the ambiguity is null under
$\mu$, since adding just that noise gives the Haar
density $G_k$.

Set $a=\min(m/\nu,2k)$. For $1\le p<\infty$ we have
$$
                 \|g_{m,k}^{\pm}\|_{L^p(H)}
                     \ll_p(1+a)^{(p-1)/(2p)} .                   \tag{3}
$$
At $m/\nu\le2k$, discard the ternary averaging by
contraction and use CORNER §§1–2. Each suffix list
of fair mass P has first norm $O(P)$ and bounded
supremum, so costs $O_p(P^{1/p})$ in this norm.
The reverse interval is simply a translation.
The same summation after CORNER (8), with $1/p$
instead of $1/2$, gives the bound. Explicitly
$j\asymp m$ contributes a Gaussian sum over j of
order $O_p(\sqrt{1+m})$ times $O_p((1+m)^{-1/(2p)})$,
with the primitive lengths summable exponentially
and the other lengths negligible for large m.
At $2k<m/\nu$ discard the real smoothing and use
the analogous binomial sum in CORNER §3. The case
$k=0$ follows by periodizing the inverse-square
envelope for the real density used there.

## 2. Noisy evaluation

At a given limiting s choose any integer j with
$$
               j/n\to s,\qquad
               a-j\ge n^{3/4}.                                  \tag{4}
$$
We may always use a single such j for any finite number
of choices with the same s, including fixed multiplicative
changes to nonzero real widths. Let
$f_j=2\sum_{h\in2\mathbb Z}H_j(\cdot+h)$ be the
bounded-seed density on $\mathcal S$.
For any of these densities g,
$$
                          \|g-f_j\|_2=o(n^{1/4}).                 \tag{5}
$$
Indeed compare both with the stationary Fourier
projection on $|u|\le e^m$, $d(u)\le k$. For $f_j$ use
MOVING_RESIDUES (5). For g use CORNER (1) and the
real box multiplier $\Psi(\pm e^{-m}u)$ of APERTURE.
It tends uniformly to one inside
$|u|\le e^{(1-\epsilon)m}$ when m tends to infinity.
The squared mass through this inner real cutoff is
at least a limiting fraction $\sqrt{1-\epsilon}$
of the full window mass. The annulus through
$e^{(1+\epsilon)m}$ is similarly negligible in relative
norm as $\epsilon\downarrow0$, and the real tail beyond
is exponentially small in m by the multiplier bound
and the unrestricted real-window estimate on unit log
intervals. For $m=\infty$ g is that projection exactly.

Let $\bar X'$ be $\bar X$ with noise as in the statement,
with density $g'$ chosen at the same limiting time s
and satisfying (4). The real noise may use either sign.
We claim
$$
       \mathbb E\,|g(\bar X')-2H_j(X)|=o(\sqrt n).                \tag{6}
$$
By (3), (5) and Cauchy–Schwarz on H it suffices to
show this with $f_j$ in place of g. We first prove
$$
       \mathbb E(2H_j(X)-f_j(\bar X'))_+=o(\sqrt n).              \tag{7}
$$

Use the representation of BESSEL §1 at this single j.
Write $Y=X^{(j)}$ and I for the actual grade of the
j bits. At cost $o_K(\sqrt n)$ in expected number of
representations as $K\to\infty$ we may restrict to
$|d|\le K\sqrt n$ by the two marginal binomial tails
as in BESSEL (2). Also require $|I-j/2|\le K\sqrt n$.
The additional cost is $O((K\sqrt n+1)e^{-cK^2})$ by
the binomial tail and counting the retained d.
Each remaining word of grade $q=I-d$ has seed
$Y_d\in D$. The ternary coordinate of its inverse
remains integral after perturbation, since the noise
depth is at least $(j+n^{3/4})/2>q$ for large n at
fixed K. Its real seed coordinate moves by at most
$$
          2^j3^{-q}\exp(-\nu(j+n^{3/4}))
                          \le \exp(-\nu n^{3/4}/2) .
$$
If the corresponding noise is absent there is no
movement in that coordinate.

With probability $1-o(1)$ at fixed K, every candidate
$Y_d$ in this range is farther from the real boundary
than this bound. For $d\ge0$ its real part is the
fractional part of $3^dY_{\mathbb R}$. The density of
that fractional part is uniformly bounded by periodizing
the real density $O((1+v)^{-2})$ on $v>0$ from
[PR 229, DENSITY](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md).
For $d<0$ the distance to an integer is at least
$3^d$ times the distance of $Y_{\mathbb R}$ to an
integer. Both estimates give the assertion by a union
bound over $O_K(\sqrt n)$ choices. Thus the retained
words persist, and after projection each still
contributes two to $f_j$ at the perturbed point.
Letting K grow proves (7).

For the other direction compare expectations. By
Cauchy–Schwarz, (5), and MOVING_RESIDUES (3),
$$
        \mathbb E f_j(\bar X')
           =\int f_j g'\,dH
           =4\sqrt{j/\pi}+o(\sqrt n).
$$
By BESSEL (1) this is also $\mathbb E\,2H_j(X)+o(\sqrt n)$.
Thus (7) gives the first-norm estimate in both
directions and proves (6). In particular, taking
$g'=g$ and sampling the noises at every indicated
scale gives the joint convergence for the noisy
values directly from BESSEL. By (3) and Hölder their
normalized moments of every fixed positive order
are bounded, also for different g and $g'$ in (6).
This proves the moment convergence for these values
and (2) by evaluation under density g.

## 3. Removing the noise at the center

For $\delta=e^{-m}>0$ fix $0<\eta<1/2$ and let U be
uniform on $[0,\eta\delta]$ independently. Add also
independent ternary noise Z at the indicated depth k,
using zero when k is infinite. With $\delta_\pm=(1\pm\eta)\delta$
we have the sandwich, writing $g[\delta]$ for the
plus density at real width $\delta$ and this depth,
$$
 (1-\eta)g[\delta_-] (\bar X+(-U,Z))
        \ \le\ g[\delta] (\bar X)\
        \le\ (1+\eta)g[\delta_+] (\bar X+(U,Z)).
$$
This follows by inclusion of real intervals and
translation invariance of the trit balls. The reversed
sign uses the same argument reflected. Apply (6)
to both ends with j chosen commonly, then let
$\eta\downarrow0$. For $\delta=0$ the ternary noise
alone leaves the observed density unchanged, so (6)
already applies. Thus
$$
              \mathbb E\,|g_{m,k}^{\pm}(\bar X)-2H_j(X)|
                           =o(\sqrt n)
$$
with j chosen with enough room for the fixed changes
of width, for instance below the minimum effective
length at this s by $2n^{3/4}$. Using the upper
sandwich with fixed $\eta$ also bounds all normalized
moments by (3) and Hölder. These estimates prove (1)
and all the stated moment conclusions.
