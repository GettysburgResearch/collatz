# The ordinary forward orbit series has a natural boundary if the orbit escapes

**Explore · PROPOSED, unconditional.** This concerns the actual
forward iterate as a coefficient, with no averaging or random prime.
It uses none of the arithmetic tensor curve claims. It came from
trying to apply the method of comparing a spectral gap against an
arithmetic determinant. The two ingredients that allow irregular
growth are selecting a peak **among defects** and obtaining a
logarithmic lower bound on the coefficients of its two-sided limit.

## 1. Statement and context

Use $T(2u)=u,\ T(2u+1)=3u+2$ and a positive ordinary start $x$.
Put $x_n=T^n(x)$, $e_n=x_n\bmod 2$ and $Q_n=\sum_{i<n}e_i$.

**B1.** Exactly one of the following holds.

* The orbit is eventually periodic. Then $H_x(z)=\sum_{n\ge0}x_nz^n$
  is rational, with poles among roots of unity.
* The orbit tends to infinity. Then the circle
  $|z|=2\cdot3^{-p}$, $p=\limsup_n Q_n/n$, is a natural boundary
  of $H_x$. There is no analytic continuation through **any** point
  of that circle, including when the radius is strictly less than one.

This is the forward series (7.2) in the [Bell–Lagarias preprint,
§7][bell]. That discussion raises even nonrationality in the
divergent case. Their main theorem treats inverse orbits, a different
series. We make no priority claim. For a short proof of just
nonrationality see §8. The analytic method is related to
[Breuer–Simon on right limits][bs] and the determinant method
of Pólya and Carlson. A bounded-coefficient theorem cannot be
applied directly to $x_n$, nor does the ordinary integer-coefficient
radius-one theorem cover a smaller radius.

Here is the more general assertion we prove.

**B2.** Let $e_n$ be **any** infinite binary word, put
$Q_n=\sum_{i<n} e_i$, $p=\limsup Q_n/n$ and let $A_n$ be positive
with $A_n\to A\in(0,\infty)$. If the word is not eventually
periodic, the unit circle is a natural boundary for
$$
       F(z)=\sum_{n\ge0} b_n z^n,\qquad b_n=A_n3^{Q_n-pn}.         \tag{1}
$$
The radius is one by definition of $p$. No convergence of $Q_n/n$
is required.

To derive B1, a nonrepeating orbit tends to infinity and
$$
       x_n=2^{-n}3^{Q_n}x\prod_{i<n,\ e_i=1}(1+1/(3x_i)).
$$
Its reciprocal sum is finite by the short counting argument
of [Dilation §3](Dilation.md). Indeed for the starts in $[X,2X)$
follow $\lfloor(\log_2 X)/2\rfloor$ shortcut steps. An exponentially
small proportion in this length exceed $.55$ odd density by
parity lifting and the binomial tail bound. The other endpoints
have size $O(X^{1-c})$ since $3^{.55}<2$ and all intermediate
states are at least $\sqrt X$. Along a nonrepeating path the
endpoints are distinct, giving a power saving in the number of
visits to each dyadic band. Thus the product times $x$ tends to
a positive finite limit. An eventually periodic parity word would
force a repeated state, since the entire future word determines
the current integer modulo every power of two by parity lifting.
Apply B2 to $H_x(2\cdot3^{-p}z)$.

## 2. The spectral gap obtained at a moving maximum

Suppose (1) continues through an open arc. Choose a smaller open
arc $I$ with closure in that arc. For a bounded two-sided sequence
$c=(c_j)_{j\in\mathbb Z}$ say it has a gap on $I$ if the periodic
distribution $\sum_j c_j e^{ij\theta}$ vanishes there. We identify
arcs and their angles. In particular the distribution acts on a
smooth function by the absolutely convergent paired Fourier sum,
bounded by a constant times the $C^2$ norm by two integrations by
parts. Integrals over the circle use normalized measure.

Take any sequence of integers $N\to\infty$ and $n=n(N)$ with
$$
 n/N\to1,\qquad \log b_n=o(N),\qquad
 b_l\le C b_n\exp\left(\frac{(l-N)^2-(n-N)^2}{N}\right)
                       \quad(l\ge0) .                            \tag{2}
$$
The constant $C$ is fixed. After passing to a subsequence with
the word at $n$ converging on every fixed two-sided interval, set
$$
       c_j=\lim b_{n+j}/b_n=3^{q_j-pj},\qquad q_0=0,\qquad
                        q_{j+1}-q_j\in\{0,1\}.                   \tag{3}
$$
Then $c$ is bounded, $c_0=1$, and it has a gap on $I$.

To verify the last assertion let $\sigma=2(n-N)/N$ and use
$$
       V_N(\theta)=\sum_{j\ge-n}\frac{b_{n+j}}{b_n}
                      e^{-\sigma j-2j^2/N}e^{ij\theta}.
$$
The coefficients are bounded by $C e^{-j^2/N}$ by (2), so
$V_N$ tends to the indicated distribution. On every closed
subarc of $I$ it tends to zero exponentially. Indeed put
$K_N(u)=\sum_{j\in\mathbb Z}e^{-2j^2/N}u^j$, holomorphic for
$u\ne0$. Cauchy's integral gives
$$
 V_N(\theta)=\frac{1}{2\pi i b_n}
       \int_{\Gamma}F(w) w^{-n}
             K_N(e^{-\sigma+i\theta}/w)\frac{dw}{w}.
$$
Use first an inner circle and then push it out on the arc of
continuation. For $w=\exp(t+i\phi)$ the Gaussian Fourier formula
bounds the kernel by
$$
       C'\sqrt N\exp\left(\frac N8
          ((t+\sigma)^2-\operatorname{dist}(\phi-\theta,2\pi\mathbb Z)^2)
                    \right).
$$
This follows by periodizing the Gaussian transform, or by its
ordinary Fourier coefficients, and summing the tails beyond the
nearest translate. Choose $t=\epsilon$ on a fixed neighborhood
of the closed subarc, $t=-\epsilon$ outside the continuation arc,
and interpolate smoothly within a compact part of that arc.
On the neighborhood the factor $e^{-nt}$ beats
$\exp(N(t+\sigma)^2/8)$ for small fixed $\epsilon>0$.
Elsewhere the angular distance has a positive lower bound,
so it beats the loss $e^{n\epsilon+N(\epsilon+|\sigma|)^2/8}$
by choosing $\epsilon$ smaller still. The contour is fixed and
$1/b_n=e^{o(N)}$. This proves the assertion.

Such a limit exists. Take $N$ along any subsequence with
$\log b_N=o(N)$ and maximize $b_l e^{-(l-N)^2/N}$ over all
$l\ge0$. Because $\log b_l\le o(l)$ as an upper bound, the
maximum occurs at $n=N+o(N)$ with $\log b_n=o(N)$. This
also works on any prescribed subset containing the selected
$N$, with the comparison initially restricted to that subset.

## 3. A gap and bounded ratios prohibit exponential dips

We show that for a bounded positive two-sided sequence with a gap
and both successive ratios and their reciprocals bounded, one has
$$
                        \log c_j=o(|j|).                         \tag{4}
$$
Here boundedness from above is enough. There is no positive
uniform lower bound assumption.

Rotate the gap to contain the point with angle $\pi$, multiplying
the sequence by a phase progression. After a possible reflection
there is a distribution $D$ supported inside $[-a,a]$, $a<\pi$,
with
$$
       f(z)=\langle D(t), e^{izt}\rangle,\qquad |f(j)|=c_j
           \quad(j\in\mathbb Z).
$$
Use a smooth cutoff equal to one near the support, still supported
in $(-\pi,\pi)$. The order-two bound above gives, for some
$\tau<\pi$,
$$
                  |f(z)|\le C(1+|z|)^2e^{\tau|\Im z|}.           \tag{5}
$$
In particular $f$ is entire and nonzero. We need
$$
                 \int_{\mathbb R}\frac{\log^-|f(x)|}{1+x^2}dx
                       <\infty,                                 \tag{6}
$$
where $\log^- u=\max(0,-\log u)$. Indeed
$f(z)e^{i\tau z}/(z+i)^3$ is bounded in the upper half-plane.
Map the disk to it with the center going to a point where $f$ is nonzero.
The mean inequality for log modulus on concentric circles bounds
the averages of the negative part since the positive part is
bounded. Fatou's lemma and the boundary change of variables give
(6), the resulting Poisson density being comparable to
$(1+x^2)^{-1}$.

Suppose $c_j\le e^{-\epsilon|j|}$ along an unbounded subsequence.
The two ratio bounds give intervals $[j-2L,j+2L]$ with
$L\asymp_\epsilon |j|$, $L\le |j|/4$, on which all integer
samples have modulus at most $e^{-\epsilon|j|/2}$. On the middle
half **all real values** of $f$ are exponentially small as
well. Here are the details of this sampling step. Fix
$0<\delta<\pi-\tau$. For a real $x$ in the middle half take
$k=\lfloor\delta L/4\rfloor$ and
$$
       g(z)= f(z)
       \left(\frac{\sin(\delta(z-x)/k)}{\delta(z-x)/k}\right)^k.
$$
For large $L$, $k>5$. Integrating $g(z)/((z-x)\sin\pi z)$
around squares with half-integral vertical sides and horizontal
sides at imaginary parts $\pm(m+1/2)$, then sending their size
to infinity, gives
$$
              f(x)=\sum_{l\in\mathbb Z}
                   g(l)\frac{\sin\pi(x-l)}{\pi(x-l)} .
$$
At integers this is direct. For other $x$, (5), the power decay
from the denominator in the added factor, and
$\tau+\delta<\pi$ make the contour integrals tend to zero.
For $|l-x|\le L$ each summand is exponentially small. Beyond
this distance use boundedness of the integer samples and
$(L/(4|l-x|))^k$, whose sum there is $O((L+1)4^{-k})$.
This proves the real interval bound. Infinitely many disjoint
such middle intervals can be chosen. Each contributes at least
a positive constant to (6), a contradiction. This proves (4).

## 4. An arithmetic determinant forces a recurrence in the limit

Let $c$ be any sequence (3) with the gap and bound of §2. In
particular (4) holds. Write
$$
                      H_m=\det(c_{u+v})_{0\le u,v<m}.
$$
There is a monic polynomial $P$ of some fixed positive degree
$d$ with $|P|<1$ on a neighborhood of the support of $D$
in §3, using the original unrotated circle coordinates for
$c_j$. To see this, rotate the support to $|\theta|\le a<\pi$
and write $y=z+z^{-1}\in[2\cos a,2]$ on it. The interval has
length $l<4$. A monic Chebyshev polynomial $T_r^*$ of degree
$r$ on this interval has norm $2(l/4)^r$ by affine rescaling.
Take $r$ large and use $z^rT_r^*(z+z^{-1})$, undoing the
rotation with a unimodular leading factor. Here the support
is for the pairing giving $c_j$ as the value on $z^j$, with
reflection if necessary.

In row $u$ of the Hankel matrix replace $z^u$ by
$P(z)^{\lfloor u/d\rfloor}z^{u\bmod d}$. The row transformation
is unit triangular. Applying the distribution to this polynomial
times $z^v$ bounds the entry by $O((m+1)^2\rho^{\lfloor u/d\rfloor})$
for some $\rho<1$. Indeed cut off smoothly in the neighborhood
above, then differentiate at most twice, increasing $\rho$ a
little if necessary. Thus
$$
                   |H_m|\le \exp(-c_*m^2+O(m\log m))             \tag{7}
$$
for some fixed $c_*>0$, by determinant expansion.

On the other hand
$$
              H_m=3^{-pm(m-1)}\det(3^{q_{u+v}})_{u,v<m}.
$$
Every term in this latter integer determinant is a power of
three with exponent at least $pm(m-1)-o(m^2)$, since
$\max_{0\le j\le2m}|q_j-pj|=o(m)$ by (4). A nonzero determinant
therefore gives $|H_m|\ge\exp(-o(m^2))$. Consequently all
sufficiently large $H_m$ vanish.

For completeness let $r$ be the largest index with $H_r\ne0$,
which exists since $H_1=1$. Find a monic $Q$ of degree $r$
with $(Q(S)c)_i=0$ for $0\le i<r$, where $S$ is forward shift.
If the first subsequent nonzero entry occurs at $l\ge r$, use
rows $z^u$ for $u<r$ and $z^{u-r}Q(z)$ for $r\le u\le l$
in $H_{l+1}$. The lower left block is zero and the lower
right block is anti-triangular with the nonzero entry on its
anti-diagonal. This contradicts maximality. Hence the recurrence
holds on the whole nonnegative half.

## 5. A period bound uniform over the possible limits

Divide the recurrence at position $i$ by $c_i$. The first
$r-1$ ratios there determine the next ratio since $Q$ is monic
and there are only the two choices $3^{-p},3^{1-p}$. Thus on
the positive tail the word of ratios is eventually periodic.
Over a repeated period the product of ratios must be one by
(4). In particular $p$ is rational, and $c$ is periodic on a
positive tail. It is periodic everywhere: the difference with its
translate by that period still has a gap and is supported on a
left half-line of indices. Such a sequence is zero. Indeed after
a shift and reflection its Fourier distribution has only
nonnegative modes. Its Cauchy transform, obtained by pairing
with $(1-ze^{-it})^{-1}$, extends across the gap, vanishes
outside the disk by expansion there, and inside is the original
power series. This proves the assertion.

There is an integer $P_0$ depending only on $p,I$ which is
a period for **all** these limits. To see this write $p=b/d_0$
in lowest terms. All $c_j$ lie in the fixed field
$K=\mathbb Q(3^{1/d_0})$. For a periodic sequence its Fourier
distribution is supported at roots of unity and every nonzero
Fourier coefficient stays nonzero under cyclotomic automorphisms
fixing $K$. In detail, for a frequency of order $l$, the
coefficient is a sum over one period with powers of that root.
Its conjugates include its orbit under the subgroup $G$ of
$(\mathbb Z/l)^\times$ given by restriction from $K(\zeta_l)/K$,
of index at most $[K:\mathbb Q]$. This orbit meets the gap for
all sufficiently large $l$. Indeed for every fixed nonzero
integer $a$, and every coset $B$ of $G$, Parseval gives
$$
       \left|\sum_{u\in B} e^{2\pi i a u/l}\right|
                      \le\sqrt{l\gcd(a,l)} .
$$
The sum is unchanged on multiplying $a$ by $G$, giving at
least $|G|/\gcd(a,l)$ equal coefficients among coefficients
of total squared size $l|G|$. Since $|G|\gg_{d_0}\varphi(l)$
and $\varphi(l)\gg l^{3/4}$ (use the Euler product prime by
prime), the normalized sums tend to zero. Trigonometric
approximation of a continuous bump in the gap proves the claim.
Thus only bounded orders occur. Their common multiple gives $P_0$.

## 6. A peak among defects

Apply §2 once using the unrestricted maximum. Hence $p$ is
rational and we have the uniform $P_0$ of §5. If necessary
multiply $P_0$ by the denominator of $p$. Call a date defective
if either
$$
              e_n\ne e_{n+P_0}
         \qquad\text{or}\qquad Q_{n+P_0}-Q_n\ne pP_0 .
$$
If only finitely many dates are defective, the word is eventually
periodic. Otherwise the coefficients $b_l$ on any interval
of nondefective dates, including the next date at its right end,
are comparable within a fixed factor. Indeed break each segment
into complete $P_0$-blocks and a remainder, and use the uniform
upper and positive lower bounds on $A_l$. Passing over one
additional defective step also costs only a fixed factor.

There are defective $N\to\infty$ with $\log b_N=o(N)$.
For any near-maximal sequence of growth
$\log b_j=o(j)$, take the first defective date $N\ge j$.
The comparison just proved gives $\log b_N=\log b_j+O(1)$.
Now maximize as in §2 over **only defective dates**, giving
a defective $n=N+o(N)$ with $\log b_n=o(N)$. For any other
date $l$ go toward $N$ to the first defective date (allowing
$l$ itself). Its coefficient is comparable with $b_l$ and its
Gaussian penalty is no greater. Consequently (2) holds on the
whole half-line with a fixed constant. Apply §2 again. Passing
to a limiting word preserves the defect at the origin, which
is witnessed on a fixed finite interval. But its normalized
sequence must be $P_0$-periodic by §§3–5 and its $P_0$-step
weight has to be $pP_0$. This contradiction proves B2.

## 7. What remains for Collatz

The continuation of $H_x$ through any one point of its own
circle would exclude escape from $x$. Even for one prescribed
large launch we do not have an independent way to show such
continuation. A periodic sequence other than the standard cycle
also has a rational series. The argument separates escape from
all cycles, leaving exclusion of additional cycles as its own
problem.

## 8. A shorter test for linear differential equations

On an escape even a nonzero linear differential equation with
polynomial coefficients for $H_x$ is impossible. Taking its
coefficients gives a nontrivial recurrence
$\sum_{j=0}^r P_j(n)x_{n+j}=0$ eventually with polynomial
coefficients. Divide by $n^D x_n$, $D=\max_j\deg P_j$. As
$x_n\to\infty$, $x_{n+j}/x_n=2^{-j}3^{Q_{n+j}-Q_n}+o(1)$
uniformly over this finite list. If $p_j$ are the coefficients
of degree $D$, then
$$
              \sum_j p_j 2^{-j}3^{Q_{n+j}-Q_n}=o(1).
$$
A finite set of values occurs so the equality to zero is exact
eventually. At the last nonzero $p_j$ the preceding word
determines the next bit (or the sum is a nonzero singleton).
Thus the parity word is eventually periodic, a contradiction.
This argument alone yields nonrationality without any gap theorem.

[bell]: https://arxiv.org/pdf/1408.6884#page=14
[bs]: https://arxiv.org/abs/1002.0823
