# Pointwise decay for every ordinary clock twist at once

**Explore · PROPOSED · source-qualified.** We give a uniform bound
for the individual residual coefficients in
[PR 239, TWIST][twist], complementing its averaged local law.
The proof uses [Curvature §§2–3](Curvature.md), in particular
its inputs Ordinary (O6) and PR 237 TAO (1). The local law
and its additional inputs are used only in §3.

## 1. Statement

Write $\gamma=\log_2 3$, $\lambda=1-\gamma/2$ and
$e(z)=\exp(2\pi i z)$. For arbitrary positive integer b,
use first visits under the ordinary shortcut T. Let
$q_b(x)$ count odd departures up to, and excluding, the
first visit to b. For $a\in\mathbb R/\mathbb Z$ set
$$
 \begin{split}
  G_a(x)&={\bf1}_{x\to b}\,e(a q_b(x)),\\
  B_a(t)&={\bf1}_{t\ge0}\,G_a(\lfloor2^t\rfloor),\\
  R_a(t)&=B_a(t)-\tfrac12 B_a(t-1)-\tfrac12 e(a)B_a(t-1+\gamma),\\
  C_a(\xi)&=\int_{\mathbb R}R_a(t)e(\xi t)\,dt .
 \end{split}
$$
Use zero when a term is out of domain. Integrals over the
positive tail are improper. For every integer $j\ge0$ and A,
$$
   \boxed{\displaystyle
   \sup_{b,a}|\partial_\xi^j C_a(\xi)|
             \ll_{j,A} (1+\log(2+|\xi|))^{-A}.}                  \tag{H1}
$$
This includes the resonant samples
$C_{n\gamma}(n)=\lambda d_b\,\widehat\eta_b(n)$ of TWIST (1)
for odd units b, where $d_b$ is natural hitting density and
$\eta_b$ the limiting law of
$\{\log_2 x+\gamma q_b(x)\}$ conditional on hitting b.
On the paths reaching b that phase equals
$\{\log_2 b+\log_2 U(x)\}$ by the identity in Curvature §3,
so this special case follows also from (K1).

## 2. Proof

Let $W=2+|\xi|$. Start with the signed interval estimate,
for any interval $J\subset[2,\infty)$ of length L,
$$
       \left|\int_J R_a(\log_2 x)\,dx\right|
             \ll_D (1+L)(1+\log(1+L))^{-D}                       \tag{H2}
$$
for every D. On whole integers the even part is the sum
of $G_a$ on $J/2$, the odd part is $e(a)$ times the sum
on $3J/2$ restricted to class 2 modulo 3. Endpoint changes
and the possible exception at b cost $O(1)$ because
$G_a(y)=e(a(y\bmod2))G_a(Ty)$ off b.
These sums cancel the integrals of the two translates up
to $O(1)$ and the signed trit sum on $3J/2$. For M consecutive
integers in that interval, take $r=\lfloor(\log_2 M)/4\rfloor$
when $M\ge1$. Except on at most $\sum_{i<r}2^i$ inputs we
may use $e(a Q_r(y))G_a(T^r y)$ in place of $G_a(y)$
because only early hits matter. The latter is a bounded
test of grade and state. Use [TAO (1)][tao] and absorb the
$O(M^{1/4})$ exception. This proves (H2) uniformly in b.

Insert $(2\pi i t)^j$ into the integral in §1.
For $t\ge5\log_2 W$, on each octave $X\le x=2^t<2X$
divide into $\lceil W\rceil$ pieces of length comparable
to $X/W$. The signed integral on **every subinterval**
of one piece is at most $O_D((X/W)(1+\log X)^{-D})$
by (H2) and $X/W\ge X^{.8}$. On that piece the remaining
factor $e(\xi\log_2 x)(2\pi i\log_2 x)^j/(x\log2)$ has
supremum plus variation $O_j((1+\log X)^j/X)$. Integrate
by parts and sum pieces. The octave cost is
$O_{D,j}((1+\log X)^{j-D})$, also on a partial octave.
Taking D large proves locally uniform convergence at every
derivative order and bounds this tail as in (H1).

On the remaining t range treat the three translates of
$B_a$ separately. On $t\le .6\log_2 W$ all together they
have $O(W^{.6})$ constant pieces above their lower support
end. Integration by parts against $e(\xi t)$ costs
$O_j(W^{-.4}(1+\log W)^j)$ for W large.

In the middle range absorb the shift $\tau$ in each term
$B_a(t+\tau)$ by setting $2^{t+\tau}=x+v$ with integral x
and $0\le v<1$. Split the x sum into octaves
$N\le x<2N$, with $W^{.6}\ll N\ll W^5$. For each v it
suffices, up to polynomial factors in $\log W$, to bound
$$
         \frac1N \sum_{x\in I} G_a(x)h_v(x)
                    e(\xi\log_2(x+v))                           \tag{H3}
$$
for any subinterval I of the octave, where $h_v$ has bounded
supremum and variation. Indeed the amplitude from $dt$
and the derivative is proportional to
$N(\log_2(x+v)-\tau)^j/(x+v)$ before removing that polynomial
factor. Integrate the resulting bound over v.

Use Curvature §3 with $\kappa=.01$. Discard the same negligible
mass of bad sequences and early visits. On each retained
sequence with final grade q, the remaining mark is
$e(aq)G_a(y)$ on the true paths with no early visit, where
$y=\lfloor a_*x\rfloor+z_*$. Use this as a bounded test
on the octave, zero at nonpositive y, and replace the sequence
indicator by P. Each fixed y gives a subinterval. The
analogue of (K5) for the phase
$\xi\log_2(x+v)+\theta x$ and amplitude $h_v$ is
$$
                 \ll W^{-1/2}+\sqrt W/N \ll W^{-.1}.
$$
Indeed consecutive phase increments are monotone, step size
comparable to $W/N^2$, and meet $O(1+W/N)$ unit intervals.
Use the proof of (K5) in each, with boundary width
$\sqrt W/N=o(1)$. Thus after Fourier expansion and summing
over y the cost per sequence, besides the approximation error,
is
$$
       O\big(N^{\kappa/2}(2+N^{.12\kappa})W^{-.1}\big)
                         \ll W^{-.06}.
$$
Summing over the $\exp(O((\log W)^{1/25}))$ retained
sequences leaves (H3) bounded by
$O(\exp(-c(\log W)^{1/25}))$ with some $c>0$
including all errors. Summing octaves proves (H1).

## 3. Consequence for nonzero spectral mass

Use [TWIST (2)][twist] and all its hypotheses and inputs
here. Fix one odd unit b and one a. Put
$m_n=\lfloor\log_2 |n|\rfloor$ and let $\epsilon_{n,a}$ be
the centered value of $n\gamma-a$ modulo one. Put
$p_a=d_b\widehat\eta_b(r)$ when $a=r\gamma\bmod1$
for an integer r, and zero otherwise. If
$V_a=d_b-|p_a|^2>0$ then for any fixed box
$[x_1,x_2]\times[z_1,z_2]$ of positive area with $x_1>0$,
$$
     \sum_{\substack{x_1 M\le m_n\le x_2 M\\
               z_1\le\sqrt M\,\epsilon_{n,a}\le z_2}}
                         |C_a(n)|^2
       \ \longrightarrow\
       2 V_a\sqrt{\lambda/\pi}\,(\sqrt{x_2}-\sqrt{x_1})(z_2-z_1).
$$
Use continuous approximation at the zero-mass boundaries.
By (H1) this limit survives deletion of **any polynomial
number of indices in M**, even chosen after seeing all the
values. In particular a set carrying a fixed positive amount
of this mass must grow faster than every power of M.
At $a=0,b=1$ the premise is $0<d_1<1$. Thus any attempt
to detect an exceptional component here via a few exceptional
large samples misses its predicted contribution. We have no
effective upper bound on the number of contributing samples
that contradicts this consequence.

[tao]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/TAO.md
[twist]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/TWIST.md
