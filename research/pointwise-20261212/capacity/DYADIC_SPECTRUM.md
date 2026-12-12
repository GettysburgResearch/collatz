# Almost every displacement frequency is dyadic Liouville

**Proposed written theorem, source-qualified.** Use the measure
$\nu$ of [DISPLACEMENT_SPECTRUM](DISPLACEMENT_SPECTRUM.md).
In particular, with natural logarithms and Haar binary x,
$$
 \begin{split}
 H(h)&=\lim_{l\to\infty}\mathbb E|Q_l(x+h)-Q_l(x)|
       =\int (1-\cos(2\pi ht))\,d\nu(t),\\
 \xi(dt)&=(1-\cos(2\pi t))\,\nu(dt),\\
 \lambda&=\log 2-\tfrac12\log3,\qquad
 \mu=\lambda/\log 2,\qquad c=1/\sqrt{\pi\lambda}.
 \end{split}
$$
Here $Q_l$ counts the odd departures through l steps of the shortcut
$T(2z)=z$, $T(2z+1)=3z+2$. The measures are even on the circle.
$\nu$ is locally finite off zero and $\xi$ finite on the whole circle.

For integers $0<d<n$ let $A_{d,n}$ be the event that the binary digits
of t in positions $d+1,\ldots,n$ are all zero or all one. For some
absolute $\rho_0>0$, whenever $n\to\infty$ and
$d/n\to\rho\in(0,\rho_0)$,
$$
 \boxed{\quad
  \int_{A_{d,n}} f\,d\xi\ \longrightarrow
      \frac{2}{\pi}\arcsin\!\sqrt{\mu\rho}\,\int f\,d\xi
                    \qquad(f\in L^1(\xi)).
  \quad}                                                         \tag{1}
$$
The same formula holds with $\nu$ and $f\in L^1(\nu)$.
It only describes the indicated small-parameter range. Section 4
allows moving tests proportional to $1-\cos(2\pi ht)$ with
$\log(2+|h|)=o(n)$ and gives a formula using the launch dates
for exponentially large displacements.

In particular both measures are **continuous singular**, carried by
the set of irrational t such that for every $B>0$
$$
           \|2^d t\|\le 2^{-Bd}
                      \quad\text{for infinitely many integers d}. \tag{2}
$$
This set of dyadic Liouville numbers has Hausdorff dimension zero.
The finite measure $\xi$ is not Rajchman, even after restriction to
any positive-mass measurable set. The small-scale result (1) is
consistent with smooth behavior on the much coarser radial tests
in DISPLACEMENT_SPECTRUM.

The main mechanism is an asymptotic **Gaussian covariance** for
differences of interval means in adjacent grades. The norm of one
difference is given by the half-integer mass law. At an earlier date
one sees a binomial average of many differences, and the norms of
these averages determine all inner products in the limit. A killed walk
entrance calculation then gives the factor in (1).

We use DISPLACEMENT_SPECTRUM §§1–3 and its named inputs including
[SPECTRUM](SPECTRUM.md) and
[PR 225, local progression law (1)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md).
The rate improvement in DISPLACEMENT_SPECTRUM §7 is unnecessary.
We also use the uniform single-excursion law of
[LAUNCHES §§1–2](LAUNCHES.md), based on PR 231 CLOCK.
The moving-displacement simplification uses LAUNCHES §3 as well.

## 1. A finite projection

Write $N=2^n$, $R=\log N$, and
$$
 D_W(t)=W^{-1}\sum_{0\le j<W}\exp(2\pi i j t),
 \qquad G_{d,n}(t)=|D_{2^{n-d}}(2^d t)|^2 .
$$

We first prove (1) with $1_{A_{d,n}}$ replaced by $G_{d,n}$.
For this it is enough to prove for each fixed integer h
$$
 \int G_{d,n}(t)(1-\cos(2\pi ht))\,d\nu(t)
           \longrightarrow \frac2\pi\arcsin\!\sqrt{\mu\rho}\ H(h).
                                                                    \tag{3}
$$
Indeed the second differences in h divided by two give the Fourier
coefficients of $G_{d,n}\xi$. Evenness, trigonometric approximation
and $0\le G_{d,n}\le1$ give convergence against $L^1(\xi)$.

Use a finite date l much larger than n, sending l to infinity first
or choosing it sufficiently large at each n as specified below.
Put $F_l(y)_r=1_{Q_l(y)\ge r}$ for $1\le r\le l$. Use vectors with
the squared norm
$$
                \|V\|^2=\mathbb E_x\sum_{r=1}^l |V(x)_r|^2
$$
where x is uniform modulo $2^l$. For applications on integer intervals
we can use a period of positive representatives starting so far to
the right that all translated sources are positive. We may start
at a multiple of $2^l$.

For $u\bmod 2^d$ let $C_{u,h}$ be the mean vector of
$F_l(x+i+h)$ over $0\le i<N$ with $x+i\equiv u\bmod 2^d$.
All these means are functions of x. Then
$$
  2^{-d}\sum_{u\bmod2^d}\|C_{u,h}-C_{u,0}\|^2
     = \int G_{d,n}(t)(1-\cos(2\pi ht))\,d\nu_l(t),                  \tag{4}
$$
where $\nu_l$ is the finite spectral measure of
DISPLACEMENT_SPECTRUM §1. In the average at each x simply reindex
the classes by $i\bmod2^d$. For each such index, Fourier expansion
in x gives (4), with the arithmetic progression average giving
$G_{d,n}$. The right side converges to that in (3) at fixed n and d
by the weighted weak convergence there.

## 2. A common array of interval means

Take a small absolute $b_*>0$ and use nodes $0\le k\le b_* R$,
$0\le q\le k$. We give all approximation errors below for one fixed
large power of R, choosing $b_*$ small enough once. Define
$$
   z_{k,q}=3^q\lfloor x/2^k\rfloor,\quad
   W_{k,q}=3^q 2^{-k} N,\quad L_{k,q}=\log W_{k,q}.
$$
Use $b_*$ so small that $R/2<L_{k,q}<2R$, the widths are even
integers, and all odd moduli up to $3^{k+1}$ are in the range of
PR 225 (1) with exponent 30 on intervals of these widths or their
halves. Let
$$
 V_{k,q}(x)_r=
       \frac1{W_{k,q}}\sum_{0\le i<W_{k,q}}
                 1_{q+Q_{l-k}(z_{k,q}+i)\ge r}.
$$
For k strictly below the maximum allowed integer date define
$$
                    B_{k,q}=V_{k+1,q+1}-V_{k+1,q}.
$$
Uniformly in the nodes at which each formula is defined,
$$
 \begin{split}
 \|C_{u,h}-V_{d,Q_d(u+h)}\| &\ll_h R^{-10}
                          \qquad(d\le b_*R),\\
 \|V_{k,q}-\tfrac12(V_{k+1,q}+V_{k+1,q+1})\| &\ll R^{-10},\\
 \|B_{k,q}\|^2 &=(c\lambda+o(1))/\sqrt{L_{k,q}} .
 \end{split}                                                       \tag{5}
$$

Here are details on the uniformity, including summation over all l
thresholds. For the first line take $q=Q_d(u+h)$. In that input
class the first d parities are fixed. The state after d steps runs
through a progression of step $3^q$ with $2^{n-d}$ terms. Its first
term differs from $z_{d,q}$ by $O_h(3^q+(3/2)^d)$, depending
only on the low d digits of x. Indeed on one prefix the state is
$3^q$ times the quotient by $2^d$ plus the image of the remainder,
which is $O(3^q+(3/2)^d)$ by the affine formula. Apply PR 225 (1)
to this class in the full interval of width $W_{d,q}$ starting
at that term. Moving the full interval back to $z_{d,q}$ costs
exponentially little. Thus the error at each threshold is
$O_h(R^{-30})$ for l sufficiently large.

For the sum over r center both averages at the threshold vector of
$q+Q_{l-d}(z_{d,q})$. Given the low d bits of x, $z_{d,q}$ is uniform
modulo $2^{l-d}$ by oddness of the multiplier. Every offset from it
in the two averages is fixed given those bits and of size at most
$O_h(e^{2R})$. Hence the expected sum of absolute errors is
$O_h(\sqrt R)$ by the uniform finite-time displacement bound of
SPECTRUM §1. Multiplying by the preceding supremum error proves
the first line, without any factor l.

For the second line split the input of $V_{k,q}$ by parity.
The even child is a full interval of width $W_{k,q}/2$.
The odd child is one class modulo three in width $3 W_{k,q}/2$.
The first terms differ from the proposed child origins by
$O(3^{q+1})$ depending on the low $k+1$ bits. The same comparison
and centering argument works for each child separately.

Finally the difference of the two true child means, odd minus even,
is up to sign twice the mean with alternating signs on the parent
interval. The origin of that interval is uniform modulo $2^{l-k}$.
By Fourier expansion its squared norm, with the factor two included,
is
$$
             2\int |D_{W_{k,q}}(t-1/2)|^2\,d\nu_{l-k}(t).
$$
Only thresholds with $1\le r-q\le l-k$ contribute and all of those
are present. The kernel vanishes at zero since the width is even,
so the integral converges at fixed n to the corresponding one for
$\nu$. We choose l at each n large enough for all these finitely
many limits and (4) to have error $\le R^{-20}$, as well as for all
uses of PR 225. This convention will remain in effect.

For $L=\log W$ the last integral including its factor two is
$(c\lambda+o(1))/\sqrt L$ by DISPLACEMENT_SPECTRUM (9).
Indeed on $\|t-1/2\|\le e^{-L-\sqrt L}$ the kernel tends uniformly
to one. Up to $e^{-L+\sqrt L}$ the excess mass is $o(L^{-1/2})$
by the same tail asymptotic. Outside, use geometric summation.
Near zero the kernel is $O(\min(W^{-2},\|t\|^2))$, whose integral
is negligible by the radial cumulative bound. Elsewhere the mass
is finite and the kernel $O(e^{-2\sqrt L})$. Replacing the true
child means by those in (5) proves the last line.

## 3. Recovering the inner products from the diagonal

Suppose $k/R\to\delta\in(0,b_*)$, $q/R\to\theta\in(0,\delta)$
and put
$$
        s=1-\delta\log2+\theta\log3=\lim L_{k,q}/R.
$$
For integers $u,v$ with $u/\sqrt R\to x_0$, $v/\sqrt R\to y_0$
we claim
$$
 \boxed{\quad
   \sqrt R\,\langle B_{k,q+u},B_{k,q+v}\rangle
          \longrightarrow
    \frac{c\lambda}{\sqrt s}
             \exp\!\left(-\frac{\lambda(x_0-y_0)^2}{s}\right).
 \quad}                                                          \tag{6}
$$

To prove it, normalize the vectors to $Z_{k,q}=R^{1/4}B_{k,q}$.
They have uniformly bounded norm. Subtracting the second line
of (5) at adjacent nodes and iterating gives
$$
 Z_{k,q}=\mathbb E Z_{k+m,q+J_m}+O_{\|\cdot\|}(R^{-8}),\qquad
             J_m\sim\operatorname{Bin}(m,1/2),                    \tag{7}
$$
whenever the later row exists. With $m$ a small fixed positive
fraction of R, the sum norm between a binomial and its unit shift
is $O(R^{-1/2})$. Thus on row k the Z vectors at adjacent grades
are within $O(R^{-1/2})$ of each other. Regard their Gram matrix
as a kernel at points $(u/\sqrt R,v/\sqrt R)$ centered at q.
By interpolation and subsequences it has a locally uniform limit K
on $\mathbb R^2$ which is bounded, continuous and symmetric.

For any fixed $0<t<2\min(\theta,\delta-\theta)$ apply (7) forward
from row $k-m$, $m=\lfloor tR\rfloor$, at grade
$q-\lfloor m/2\rfloor+\lfloor z\sqrt R\rfloor$ for any fixed real z.
Its logarithmic width divided by R tends to $s+\lambda t$.
Squaring (7), using two independent binomials, gives by (5)
and the central limit theorem
$$
  \mathbb E K(z+U,z+V)=\frac{c\lambda}{\sqrt{s+\lambda t}},
                   \qquad U,V\ \text{independent }N(0,t/4).      \tag{8}
$$
Boundedness of the kernels permits truncation to compact sets first.

The candidate on the right side of (6) satisfies (8) by Gaussian
integration. Let J denote the difference between K and that
candidate. For fixed t, $(U+V)/2$ and $U-V$ are independent normals
of variances $t/8$ and $t/2$. Therefore the bounded continuous
function
$$
       w\longmapsto
       \int_{\mathbb R} J(w+r/2,w-r/2)e^{-r^2/t}\,dr
$$
has identically zero convolution with a Gaussian, and vanishes.
Indeed after multiplying out the Gaussian kernel this is uniqueness
of the bilateral Laplace transform of a function with Gaussian
decay, by analytic continuation and Fourier uniqueness.
Now for each w use symmetry in r and substitute $v=r^2$.
The Laplace transform of
$v^{-1/2}J(w+\sqrt v/2,w-\sqrt v/2)$ on $v>0$ vanishes for
all sufficiently large positive arguments. By the same uniqueness
applied after exponential damping, J is zero by continuity.
This proves (6), including sequential uniformity under the
displayed hypotheses.

For use on row d let $d/R\to\delta\in(0,b_*)$ and now put
$s=1-\lambda\delta$. For $p,q\in[0,d]$ integral define
$$
 \mathcal D(p,q)=\|V_{d,p}-V_{d,q}\|^2,\quad
 F(z)=\frac{c\lambda\delta}{\sqrt s}
      \int_0^z\int_0^z e^{-\lambda\delta(u-v)^2/s}\,du\,dv
                  \qquad (z\ge0).
$$
We obtain
$$
 \begin{split}
 \mathcal D(p,q)&\ll R^{-1/2}|p-q|^2,\\
 \mathcal D(p,q)/\sqrt R&=F(|p-q|/\sqrt d)+o(1)
 \end{split}                                                       \tag{9}
$$
with the first line uniform throughout, the second uniform for
$|q-d/2|\le R^{2/3}$ and $|p-q|\le K_0\sqrt d$ at any fixed
$K_0$. Indeed by (5) and the definition of B,
$$
 V_{d,q+1}-V_{d,q}=(B_{d,q}+B_{d,q+1})/2+O_{\|\cdot\|}(R^{-10}).
$$
The two B vectors differ by
$O_{\|\cdot\|}(R^{-3/4})$ by (7). Use the norm bound for the
first line and sum the inner products in (6) as a double Riemann
sum for the second.

## 4. A spectral formula in terms of launch dates

As in [LAUNCHES](LAUNCHES.md) put
$$
 D_j=Q_j(x+h)-Q_j(x),\qquad a_j(h)=\Pr(D_j=0,D_{j+1}\ne0),
 \qquad H(h)=\sum_{j\ge0}a_j(h).
$$
Take $0<\rho<\rho_0=b_*\log 2$ and
$d/n\to\rho$, so $d/R\to\delta=\rho/\log 2$.
The following formula applies to both the mask $G_{d,n}$ and
the indicator $1_{A_{d,n}}$. For any fixed $0<\eta<1$ and all
integers $0<|h|\le 2^{(1-\eta)n}$,
$$
 \boxed{\quad
 \int_{A_{d,n}} (1-\cos(2\pi ht))\,d\nu(t)=
    \frac2\pi\sum_{i<d} a_i(h)
        \arctan\sqrt{\frac{\mu(d-i)}{n-\mu d}}+o(H(h)).
 \quad}                                                          \tag{10}
$$
The error is relative to the total launch mass H, even if the main
sum sees only a small part of it. In particular when
$\log(2+|h|)=o(n)$ the main sum with prefactor is
$(2\arcsin\sqrt{\mu\rho}/\pi+o(1))H(h)$.
Indeed the fraction of launch mass after any $\epsilon n$ tends
to zero by LAUNCHES (6), and $\arctan\sqrt{v/(1-v)}=\arcsin\sqrt v$
for $0\le v<1$.

We first prove (10) with the mask. In (4) replace the two class
means by the first line of (5). This remains valid for these
larger h, with implied constants allowed to depend on $\eta$.
In the proof of (5) the extra term in the first state displacement
is at most $3^q(|h|2^{-d}+1)$ by the prefix formula.
Relative to the width $3^q2^{-d}N$ this is exponentially small,
and all offsets still have logarithm $O(R)$. The change in (4)
is $o(H(h))$ since the old squared norm is at most $H(h)$
and $H(h)\ge1$. The new squared norm is
$$
        \mathbb E\,\mathcal D\big(Q_d(x+h),Q_d(x)\big)
$$
where x here just samples a uniform residue modulo $2^d$.

We claim that this equals
$$
         \sqrt R\,\mathbb E F(|D_d|/\sqrt d)+o(H(h)).               \tag{11}
$$
In fact, the second estimate of (9) has error
$o(|p-q|^2/d)$ with zero error at $p=q$. Each inner product in
its double sum is estimated to $o(R^{-1/2})$ uniformly.
One may integrate the Gaussian on the corresponding unit square
instead of evaluating it at a corner, since its scaled arguments
change by $O(R^{-1/2})$. This proves the stated refinement,
including the factors $d/R\to\delta$. By LAUNCHES (4) we have
$$
       \mathbb E D_d^2\ll H(h)\sqrt d,\qquad
       \mathbb E D_d^4\ll H(h)d^{3/2}.
$$
Thus the refined error costs $o(H(h))$ in (11).
The discarded region $|Q_d(x)-d/2|>R^{2/3}$ has exponentially
small probability in $R^{1/3}$ by the binomial law.
For $|D_d|>K_0\sqrt d$ use the first line of (9), $F(z)\ll z^2$
and the fourth moment bound to get total cost
$O(H(h)/K_0^2)$. Send $K_0$ to infinity afterwards.

Apply LAUNCHES (5) to (11). With $s=1-\lambda\delta$ and
$a=\lambda\delta/s$, the coefficient of $a_i(h)$ at
$v=1-i/d$ is, up to a uniform $o(1)$,
$$
 \frac{4c\lambda\sqrt{\delta v}}{\sqrt{\pi s}}
       \int_0^\infty z e^{-z^2}
            \left(2\int_0^z(z-w)e^{-a v w^2}\,dw\right)\,dz .
$$
The integral equals
$$
    \int_0^\infty e^{-a v w^2}\int_w^\infty e^{-z^2}\,dz\,dw
       =\frac{1}{2\sqrt{a v}}\arctan\sqrt{a v}.
$$
Here exchange the integrals and integrate by parts in z, then use
polar coordinates in $(z,\sqrt{a v}\,w)$. The full coefficient
is $2\arctan(\sqrt{a v})/\pi$, giving the claimed sum in (10)
by uniform continuity as $d/n\to\rho$. This proves the mask
version, hence also (3).

Off dyadic rationals, $A_{d,n}$ is exactly
$\|2^d t\|\le 2^{-(n-d)}$. Dyadics have zero mass by
DISPLACEMENT_SPECTRUM §3. Take $j=\lfloor\sqrt n\rfloor$.
On this event $G_{d,n-j}=1+O(4^{-j})$ by the small-angle bound.
Off it $G_{d,n+j}=O(4^{-j})$ by geometric summation. Both masks
satisfy the same asymptotic formula (10), decreasing $\eta$ slightly
and using uniform continuity for the small parameter change. The
measure $(1-\cos(2\pi ht))\nu$ has mass $H(h)$, so squeezing proves
(10). The same squeezing on fixed nonnegative $L^1(\xi)$ tests
gives (1) by §1. Dividing tests by $1-\cos(2\pi t)$ where
appropriate gives the version for $\nu$.

## 5. Consequences for individual frequencies

Testing the singleton of any purported atom in (1) would give a
convergent sequence of zeros and ones with a limit strictly between
them. Hence the measures have no atoms. For each fixed allowed
$\rho$ set $d=\lfloor\rho n\rfloor$ and test the complement of
$\limsup_n A_{d,n}$. By dominated convergence the left side of
(1) tends to zero, so that limsup has full measure. Taking a
countable sequence $\rho\downarrow0$ proves (2). For any $p>0$
choose $B$ with $p(B+1)>1$. The sum of p-powers of diameters of
the $2^d$ balls of radius $2^{-(B+1)d}$, summed over all d, is
finite. Their limsup has zero Hausdorff p-measure. This proves
the dimension claim.

Finally let $\zeta$ be $\xi$ restricted to any positive-mass set.
If its Fourier coefficients tend to zero at infinity, integration
of $G_{d,n}$ against $\zeta$ tends to zero. Indeed the constant
Fourier coefficient of the mask is $2^{-(n-d)}$ and all other
coefficients are nonnegative, sum to at most one, and occur at
multiples of $2^d$. This contradicts (3) and the resulting mask
limit against $L^1(\xi)$ tests. In particular the conclusion
concerns the finite measure whose Fourier coefficients are
$$
              \widehat\xi(h)=
                 \tfrac12(H(h+1)+H(h-1)-2H(h)).
$$

The launch formula measures a prescribed dyadic approximation
at an exponential resolution. Neither a sharp uniform lower bound
for H nor a claim about an isolated ordinary orbit follows here.

[DyadicSpectrum.lean](DyadicSpectrum.lean) checks the finite
projection formula in its second-difference form with arbitrary
weights and offsets on a finite group. It also proves the exact
discrete analogue of diagonal recovery. For arrays satisfying the
two-child averaging identity, all scalar products within a row
are determined by the squared norms through that row. The asymptotic
passage and all probabilistic estimates here remain written.
