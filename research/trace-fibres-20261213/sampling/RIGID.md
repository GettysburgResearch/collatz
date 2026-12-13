# Every nonconstant invariant mark forces resonant harmonics

**PROPOSED written theorem, source-qualified.** Use
[PACKETS](PACKETS.md), [HARMONICS](HARMONICS.md),
[NOMINAL](NOMINAL.md) and [PR 237, TAO (2)][T], with their
inputs. We give a converse for the nominal trit statistic,
even if its limiting periodic profile has mean zero.
No bound proving that the profile is zero is claimed.

Write $T(2x)=x$, $T(2x+1)=3x+2$ and
$\gamma=\log_2 3$, $\mu=1-\gamma/2>0$. Take any complex
invariant mark $F(Tx)=F(x)$ on the positive integers,
$|F|\le 1$. Write p for its natural mean, V for the natural
mean of $|F-p|^2$, and $P_F$ for its one-periodic profile
in HARMONICS. With $\theta_n=\|n\gamma\|_{\mathbb R/\mathbb Z}$
and $z_n=2\pi i n/\ln2$, we have
$$
 \boxed{\displaystyle
 \lim_{\delta\downarrow0}\liminf_{M\to\infty}
 \frac1M\sum_{\substack{1\le|n|<2^M\\ \theta_n<\delta}}
    \frac{|1-z_n|^2}{\sin^2(\pi n\gamma)}
       |\widehat P_F(n)|^2\ \ge\ \frac{V}{\mu}.}                  \tag{1}
$$
Here M ranges over positive integers, Fourier transforms
use the positive sign, and the left hand side may be
infinite. In particular the map sending F to the **nonzero**
harmonics of its profile is injective modulo constants.
Even restricting to $\theta_n<\delta$ for any fixed
$\delta>0$, then deleting any finite set, retains this
injectivity. The bound on the size of F is a normalization.

For the ordinary positive Collatz conjecture use the finite
tests $D_{d,h}(N)$ of NOMINAL, taking h uniformly through
$[d,2d)\cap\mathbb Z$. Then
$$
 \boxed{\displaystyle
  \text{all positive starts reach 1}\quad\Longleftrightarrow\quad
   \sqrt d\ \operatorname{osc}_{0\le u\le1}
    \left(\frac1d\sum_{h=d}^{2d-1}D_{d,h}(2d+u)\right)
                         \longrightarrow0.}                      \tag{2}
$$
Here the oscillation is the supremum minus the infimum.
The limit on the right always exists as a finite real number.

Indeed V exists by [LOCAL](LOCAL.md) applied to the invariant
mark $|F-p|^2$. If $F(x)\ne p$ for even one x, there is a
target $y\ge3$ prime to three with $F(y)=F(x)$. Take a
forward odd step from the odd part of x, including removal
of powers of two. If this gives 1, take 5, which reaches 1.
Every preimage of y has this same value, and the lower
logarithmic density bound of TAO (2) therefore gives
$V\gg |F(x)-p|^2/y>0$, since a bounded sequence with natural
mean has the same logarithmic mean. Thus (1) gives the
stated injectivity by applying it to a scaled difference.
For (2) the uniform expansion [NOMINAL (1)](NOMINAL.md)
gives the limit $\sqrt{2}\phi(0)\operatorname{osc}P_F$ for
the eventual success mark. The factor from the initial
term in NOMINAL costs $O(d^{-1/2})$ after scaling by
telescoping. A constant continuous profile has zero
nonzero harmonics, and a constant success mark must be one
since 1 succeeds. This proves (2) from (1).

## 1. Reading off the samples

Use $A,B,E,R,b$ of [PACKETS (1)](PACKETS.md). For
$n\ne0$, put $z=z_n$. We claim
$$
   \widehat A(n)=\frac{2(1-z)}{3^z-1}\widehat P_F(n)
                               -\frac{b-p}{z\ln2}.               \tag{3}
$$
To verify the transforms at an ordinary sharp cutoff,
the integral of $A(t)e(nt)$ converges as $t\to+\infty$.
In fact for B smooth cuts converge by PACKETS §2, and the
last bounded interval with a sharp cut costs $o(1)$ by
the ordinary natural mean on odd sites, partial summation
and the compact smoothing in B. For E use PACKETS (6),
and the negative tail is absolutely convergent.

From [RESIDUAL (1)](RESIDUAL.md) one has
$$
  \lim_{H\to\infty}\left[
  2\sum_{0<y\le H,\ y\ {\rm odd}} F(y) J_z(y)-pH^z/z\right]
              =\ln2\,\widehat A(n)+(b-p)/z.
$$
Indeed insert that formula and use $s=2^t$ in the integrals.
The region $s<1$ allows removal of the y cutoff by the
summable Dini errors of RESIDUAL (4). For $1\le s\le H$
the omitted f tail from $y>H$ is $O(1/(1+H-s))$ by the
inverse-square bound, costing $O(\log H/H)$ after
integration with $ds/s$. The subtractions on $s\ge1$
use $\int_1^H s^{z-1}\,ds=(H^z-1)/z$. Now
[HARMONICS (1)](HARMONICS.md) gives (3).

## 2. The renewal multiplier between consecutive half-integers

Write $e(u)=\exp(2\pi i u)$. On the real line we have
$$
 \widehat R(\xi)=D(\xi)\widehat B(\xi),\qquad
 D(\xi)=1-\tfrac12 e(\xi)-\tfrac12 e((1-\gamma)\xi).
$$
This is the distributional translation identity between
smooth transforms. The only real zero of D is 0, by
irrationality. On $C_n=[n-1/2,n+1/2]$, $n\ne0$, write
$\xi=n+u$ and use the signed centered residue
$\epsilon$ of $n\gamma$, so $|\epsilon|=\theta_n$. Then
$$
 D(n+u)=1-\exp\big(\pi i((2-\gamma)u-\epsilon)\big)
                              \cos(\pi(\gamma u+\epsilon)).
$$
For $u,\epsilon$ sufficiently small,
$$
 |D(n+u)|\asymp |(2-\gamma)u-\epsilon|+\epsilon^2 .              \tag{4}
$$
Indeed the imaginary part controls the linear term and
the real part controls $(\gamma u+\epsilon)^2$ there.
The two linear forms are independent, giving the lower
bound. The opposite bound follows by Taylor expansion.
Away from this neighborhood the modulus is bounded below
uniformly on the compact square since equality of the two
phases to 1 requires $u=\epsilon=0$. Consequently
$$
 \sup_{n\ne0}\int_{C_n}\frac{|\xi-n|^2}{|D(\xi)|^2}\,d\xi<\infty,
 \qquad
 a_n:=\int_{C_n}\frac{|D(n)|^2}{|D(\xi)|^2}\,d\xi
                     \ \longrightarrow\ \mu
                     \quad(\theta_n\to0).                       \tag{5}
$$
For the first assertion write $u=(u-u_*)+u_*$ with
$u_*=\epsilon/(2-\gamma)$ and integrate (4). For the
second, substitute $u=u_*+\epsilon^2 v$ and use
$|D(n)|^2=\sin^2(\pi\epsilon)$. After division by
$\epsilon^2$ the denominator before squaring tends to
$$
                \frac{2\pi^2}{(2-\gamma)^2}
                              -\pi i(2-\gamma)v .
$$
The scaled integrands are dominated by $O((1+v^2)^{-1})$
by (4) and the compact complement bound. The limiting
integral is $\pi^2$ times the integral of the inverse
squared modulus of this display, which equals
$(2-\gamma)/2$ after including the factor $\pi^2$.

## 3. Continuous band energy forces sampled energy

For $2^m\le |n|<2^{m+1}$ set
$r_m(\xi)=e(-m\xi)\widehat R(\xi)$. On $C_n$ compare
$e(-m\xi)\widehat B(\xi)$ with $r_m(n)/D(\xi)$.
The sum of squared $L^2$ errors over these cells is
$$
 \ll \sum_{2^m\le |n|<2^{m+1}}\sup_{C_n}|r_m'|^2=o(1)
                        \qquad(m\to\infty)
$$
by the first part of (5), one-dimensional Sobolev on the
cells, and [PACKETS (2)](PACKETS.md). In cells with
$\theta_n\ge\delta$ the actual squared norm also sums to
$o_\delta(1)$ by the uniform lower bound for D there.
For the remaining cells the comparison has squared norm
$a_n |\widehat B(n)|^2$ on each cell.

Write $H_M$ for the $L^2$ norm of $\widehat B$ over the
union of cells $1\le|n|<2^M$, and $W_{M,\delta}$ for the
sum in (1) before division by M. Write
$a(\delta)=\sup_{0<\theta_n<\delta}a_n$.
By the triangle inequality, (3) and
$\widehat B(n)=\widehat A(n)-\widehat E(n)$,
$$
 H_M\le \sqrt{a(\delta)}\sqrt{W_{M,\delta}}
       +\sqrt{a(\delta)}
          \left(\sum_{\substack{1\le|n|<2^M\\\theta_n<\delta}}
                         |\widehat E(n)|^2\right)^{1/2}
       +O(1)+o_\delta(\sqrt M).                                  \tag{6}
$$
Here $|2/(3^z-1)|=1/|\sin(\pi n\gamma)|$, and the final
term of (3) costs bounded norm by square summability.
For the band errors use Cesàro averaging of the squared
norms. By [PACKETS (3)](PACKETS.md), after dividing (6)
by $\sqrt M$ the second term has limsup tending to zero
as $\delta\downarrow0$.

Finally $\liminf H_M/\sqrt M\ge\sqrt V$. To see this
take a Schwartz function $\psi$ with smooth transform
supported on $[-1,1]$, bounded in modulus by one and
equal to one at zero. Write
$\psi_a(t)=a^{-1}\psi(t/a)$ with $a=2^{1-M}$.
By Plancherel,
$$
 H_M^2+O(1)\ \ge\ \int_1^M|(\psi_a*B)(t)|^2\,dt .
$$
The omitted central cell has bounded energy. On $[1,M]$
the difference between this convolution and B has bounded
$L^2$ norm uniformly in M. On displacements of magnitude
at most $1/2$ use $|B'(t)|\ll 2^t$ for $t\ge1/2$, giving
pointwise cost $O(a2^t)$, and otherwise use the rapidly
decreasing convolution tail and boundedness.
By [PACKETS (5)](PACKETS.md) and the natural mean of
$|F-p|^2$,
$\int_1^M |B(t)|^2\,dt=MV+o(M)$, proving the lower bound.

Take the lower limit in M in (6) after normalization,
then send $\delta\downarrow0$ using (5). This proves (1).
Only a lower bound on continuous energy was used. The
argument does not bound the contribution from $t>M$ by a
vanishing fraction of M.

[T]: https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/harmonic/TAO.md
