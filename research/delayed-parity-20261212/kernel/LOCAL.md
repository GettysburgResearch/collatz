# A single ternary valuation, in the bulk and at the edge

**PROPOSED written theorem.** Use [WINDOWS](WINDOWS.md)
and its inputs. Use either probability law of
[NORMAL §1](NORMAL.md). Write $D=v_3(h)$ at the centered
frequency h, $c=h/3^D$, $m=\lfloor\log_2|c|\rfloor$
and in the grade-retaining law $r=q-D$. Put
$Y=(N+S R)/\sqrt2$ as in WINDOWS and let X be an
independent standard normal. In the phase law simply
omit the second coordinate from tests below, with all
limits uniform in the phase.

Let $d\ge n^\delta$ be a single integer valuation,
for any fixed $\delta>0$, and write $M=n-2d$. For bounded
continuous F we obtain the following local limits.

* If $M/\sqrt d\to+\infty$, then
$$
 \boxed{\displaystyle
  \sqrt{Md}\ \mathbb E\left[\mathbf1_{D=d}
      F\left(\frac{m-M}{\sqrt d},\frac{2r-m}{\sqrt M}\right)\right]
          \longrightarrow \frac{\sqrt2}\pi\mathbb E F(X,Y).}      \tag{1}
$$
* If $M/\sqrt d\to b\in\mathbb R$, then
$$
 \boxed{\displaystyle
 d^{3/4}\mathbb E\left[\mathbf1_{D=d}
      F\left(\frac m{\sqrt d},\frac{2r-m}{d^{1/4}}\right)\right]
     \longrightarrow\frac1{\pi^{3/2}}
     \int_0^\infty e^{-(v-b)^2/2}
           \mathbb E F(v,\sqrt vY)\frac{dv}{\sqrt v}.}             \tag{2}
$$
  If $M/\sqrt d\to-\infty$, the left side of (2)
  tends to zero.

Thus in particular (2) resolves the grade fluctuation
on the smaller $n^{1/4}$ scale at a **single** valuation
$d=n/2+O(\sqrt n)$. The transition in
[SPECTRUM (2)](SPECTRUM.md) uses ranges of width $\sqrt n$
and the grade on scale $\sqrt n$. The present proof
uses the complex approximation and binomial transforms
without the correlation limit of SPECTRUM.

One may also prescribe a short cofactor range.
Take integers $j,K$ with $K\ge n^\delta$,
$K=o(\min(j,\sqrt d))$ and $|j-M|=O(\sqrt d)$. Then
$$
 \boxed{\displaystyle
       \Pr(D=d,\ j<m\le j+K)
                   \sim \frac{K}{\sqrt{\pi j}}\pi_{n-j}(d)^2.}    \tag{3}
$$
Conditionally on that event in the grade-retaining law,
$(2r-m)/\sqrt j$ tends in distribution to Y.

## 1. A local estimate before taking limits

For $l\ge0$, $t=n-l$, use $A_l(z)$ of WINDOWS, second
version in the grade-retaining law. For the phase law
use the first version at zero argument and put $z=0$
throughout. Then for $t\ge d\ge1$,
$$
 \begin{split}
 \mathbb E[\mathbf1_{D=d,m=l} e^{iz(2r-l)}]
       & = \pi_t(d)^2 A_l(z)+R_l,\\
 |R_l|&\ll_{\epsilon,A,B}
  (1+l)^{-1/2+\epsilon}d^{-3/2}
      (1+|l-M|/\sqrt d)^{-A}+d^{-B}
 \end{split}                                                       \tag{4}
$$
for all fixed $A,B>0$. All terms vanish for $t<d$,
since a centered frequency requires $3^d 2^l<2^n$.

Indeed take [EXPANSION (2)](EXPANSION.md) through a fixed
order sufficiently large in terms of B, and apply
[SHARP (1)](SHARP.md). Here the norm over c can also
include a quadratic norm over grade by taking the
norm over phase and applying Parseval, as in SHARP §3.
For order $i\ge0$ one has
$$
    |\nabla^i\pi_t(d)|\ll_{i,A}
       d^{-(1+i)/2}(1+|l-M|/\sqrt d)^{-A}.
$$
To see this use the Gaussian estimate for fair binomial
probabilities and
$\nabla\pi_s(k)=2(2k/(s+1)-1)\pi_{s+1}(k)$.
Split t into $i+1$ comparable lengths and put one
difference on each of the first i factors. On at least
one factor the deviation from its center is at least
$|2d-t|/(2(i+1))$, so the same Gaussian saving with a
smaller exponent survives convolution. Use sum norms
on the first i factors and the maximum on the last.
This gives the displayed estimate first with t in
place of d, and at $t>4d$ the exponential tail absorbs
any fixed power of t. Small t is harmless.

Take the cross products with the zero-th term and
the products between corrections, using Cauchy–Schwarz
in the indicated norm. In the grade-retaining law the
inserted factor $e^{iz(2r-l)}$ has modulus one.
This proves (4) on centered indices. If any model
terms are outside the centered range then
$d\ge(t-1)/\log_2 3$, so the whole leading weight is
exponentially small in t. This justifies unrestricted
$A_l$ in (4).

## 2. Central ranges

For $|l-M|\le C\sqrt d$ with C fixed,
$$
      \pi_{n-l}(d)^2
            =\frac1{\pi d}
                     \left(e^{-(l-M)^2/(2d)}+o(1)\right)
$$
uniformly by Stirling. On the range of (3) this weight
is asymptotic to $\pi_{n-j}(d)^2$ uniformly. Apply
WINDOWS (2) with $z=\xi/\sqrt j$ for each fixed real
$\xi$. Since $|A_l(z)|\le A_l(0)$ in the grade version,
the uniform change in the weight is harmless.
After division by $K\pi_{n-j}(d)^2/\sqrt{\pi j}$ the
errors from WINDOWS and (4) are
$O_\epsilon(n^\epsilon/\sqrt K+n^\epsilon/\sqrt d)+o(1)$
on taking B large in terms of $\delta$. The limiting
transform is $g_\xi(1)=\mathbb E e^{i\xi Y}$.
This proves (3) and its conditional statement.

For (1) take $z=\xi/\sqrt M$. On any fixed interval of
$x=(l-M)/\sqrt d$ of positive length the sum of $A_l(z)$
is asymptotic in the additive sense to the width in x
times $\sqrt d\,g_\xi(1)/\sqrt{\pi M}$, with error
$o(\sqrt{d/M})$. Indeed apply WINDOWS (2) at the first
octave minus one, adjusting $\xi$ by a factor tending
to one. Its error relative to the stated scale is
$O_\epsilon(n^\epsilon d^{-1/4})$. The uniformity there
for bounded $\xi$ follows from its proof. The sum of
errors (4) in the range is $o(1/\sqrt{Md})$.
Using the Gaussian weights by approximation on intervals
now gives the limiting measure
$$
       \pi^{-3/2}e^{-x^2/2}\,dx\,g_\xi(1)
$$
in this transform, precisely (1) on bounded x ranges.

For (2) take $z=\xi/d^{1/4}$ and $v=l/\sqrt d$. On
compact subintervals of $v>0$, WINDOWS (2) now gives
$$
       d^{-1/4}\sum_l A_l(z)\longrightarrow
                    \int \frac{g_\xi(v)}{\sqrt{\pi v}}\,dv
$$
with the same interval on both sides. Split into finitely
many intervals of ratio at most two, adjusting the
argument of $g_\xi$ as in that result. The errors from
(4) after the normalization of (2) again tend to zero.
The Gaussian weight gives the indicated limit on these
compacts. The range $0\le l\le a\sqrt d$ costs
$O(\sqrt a)+o(1)$ in normalized mass for $0<a<1$
by the cumulative bound in SHARP and (4).

## 3. Tail bounds

Only $d\le n$ need be considered. Write $H=\sqrt d$.
For blocks $pH\le l<(p+1)H$, $p\ge0$ integral, $l\le n$,
$$
        \sum_l A_l(0)\ll \frac{\sqrt H}{\sqrt{1+p}} .
$$
Use SHARP (3) on the first two blocks and WINDOWS (1)
thereafter, enlarging incomplete blocks and choosing
$\epsilon<\delta/4$ since $H\ge n^{\delta/2}$.
The same bound is elementary with $(1+l)^{-1/2}$ in
place of $A_l(0)$. By the binomial bound and (4) the
actual mass for each block with $D=d$ is at most
$$
   C_{\delta,A}\,d^{-3/4}(1+p)^{-1/2}
                  (1+|p-M/H|)^{-A}+O_B(n d^{-B}).
$$
Take B sufficiently large. At bounded $M/H$ this gives
the required tail bound, and when $M/H\to-\infty$
it gives a vanishing limit on the scale of (2).
When $M/H\to+\infty$, multiply by $\sqrt{Md}$ and
use $(M/H)/(1+p)\le1+|p-M/H|$ to sum over blocks
outside any fixed x range. Thus the limiting transforms
on compact ranges give the stated weak limits after
including the tails, by the continuity theorem for
characteristic functions.
