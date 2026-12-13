# The conditional law of the valuation and its joint fluctuations

**PROPOSED written theorem.** Use [GLOBAL](GLOBAL.md) with
its inputs. Write $h=3^dc$ in centered representatives,
$c$ prime to six, $m=\lfloor\log_2|c|\rfloor$ and $t=n-m$.
Take any real $\theta$, possibly varying with n, and
$B_\theta^*(c)=\sum_{r\in\mathbb Z}e^{i\theta r}B_{-r}(c)$.
For every $\epsilon>0$,
$$
 \boxed{\displaystyle
   \sum_{\substack{0<|c|<2^{M+1}\\(c,6)=1}}
           |B_\theta^*(c)|^2
     =2\sqrt{M/\pi}+O_\epsilon((1+M)^{3/8+\epsilon})}             \tag{1}
$$
uniformly in $\theta$ for integral $M\ge0$. The same
estimate holds replacing $|B_\theta^*(c)|^2$ by
$\sum_r |B_{-r}(c)|^2$. At zero phase this gives a power
error in the cumulative asymptotic of
[PROFILE_ENERGY](../trace/PROFILE_ENERGY.md).
The argument below derives it from Parseval on finite
parity signs.

For stronger rates using the full expansion see
[SHARP](SHARP.md).

## 1. A sampling law in sum norm

Consider either of the following probability laws.

* Give h mass $|\widehat F_{n,b}(h)|^2$ with
  $b_q=e^{i\theta q}$. In particular at zero phase this is
  the ordinary terminal parity spectrum.
* Give $(h,q)$ mass $|\widehat{\mathbf1_{Q_n=q}E_n}(h)|^2$.

In the second experiment also record $r=q-d$.
Allow zero masses on all indices outside the actual range.
In **sum of absolute errors** up to
$O_\epsilon(n^{-1/8+\epsilon})$, the two laws in these
coordinates are
$$
  \boxed{\displaystyle
   \pi_t(d)^2 |B_\theta^*(c)|^2,\qquad
   \pi_t(d)^2 |B_{-r}(c)|^2 ,
          \quad 0\le m\le n,\quad d\ge0,\quad r\in\mathbb Z.}      \tag{2}
$$
They are displayed before normalization. In particular,
sample c, and also r if recorded, with weights proportional
to $u_t$ times the respective profile squares, where
$u_t=4^{-t}\binom{2t}t$. Then conditionally on those data
take the hypergeometric law
$$
           \Pr(d=j\mid c,r)=\binom tj^2/\binom{2t}t.              \tag{3}
$$
This procedure approximates the **joint** law, with the same
error after normalization. It gives no uniform relative error
at a rare prescribed cofactor.

Indeed for the first law apply GLOBAL (1) and Cauchy–Schwarz
as there. For the second, average its squared coefficient
errors over $\theta$ with $b_q=e^{i\theta q}$. Orthogonality
identifies the sum over r of squared differences of the
corresponding grade coefficients, with $q=d+r$ and zero
extension of the actual entries. The series are absolutely
convergent by SIGNED. Apply Cauchy–Schwarz again.

The model terms outside the centered range have total
$O_\epsilon(n^{-1/2+\epsilon})$. For fixed m, the omitted
indices have $d\ge(t-1)/\gamma$, where $\gamma=\log_2 3<2$.
Their total binomial squared weight is $O(e^{-c_0t})$
by the fair upper tail. Use OCTAVES (1), also averaged
over $\theta$ in the second case, and sum over m.
Finally $\sum_j\pi_t(j)^2=u_t$ by Vandermonde. This proves
(2)–(3).

## 2. The cumulative sum is determined by total mass

Let $a_m$ be the sum in (1) restricted to the m-th octave.
The total mass identity (2) says
$$
                \sum_{m=0}^n a_m u_{n-m}
                      =1+O_\epsilon((1+n)^{-1/8+\epsilon}).
$$
The generating function of $u_j$ is $(1-z)^{-1/2}$, so
convolving with $u_j$ again replaces the kernel on the
left by the constant sequence one. The right becomes
$$
         \sum_{j=0}^M u_j+O_\epsilon((1+M)^{3/8+\epsilon})
           =(2M+1)u_M+O_\epsilon((1+M)^{3/8+\epsilon}),
$$
using $u_j\ll(1+j)^{-1/2}$ in the error. Stirling proves
(1) with both choices of $a_m$.

## 3. A Gaussian about the common arcsine parameter

Write $T_n=t/n$ and $X_n=(2d-t)/\sqrt n$. In either
experiment, uniformly in the phase where applicable,
$$
       \boxed{\displaystyle
         (T_n,X_n)\Longrightarrow (T,\sqrt{T/2}\,N_1),}          \tag{4}
$$
where T has the arcsine density
$1/(\pi\sqrt{T(1-T)})$ on $(0,1)$ and $N_1$ is an
independent standard normal. In particular with $U,V$
as in SPECTRUM (1),
$$
          \sqrt n\,(V-U)\ \Longrightarrow\
                                  \frac{\sqrt{T/2}}{\mu}\,N_1,
                     \qquad \mu=1-\gamma/2.
$$
Indeed $V=T_n+X_n/\sqrt n$ and
$U=T_n-\gamma X_n/(2\mu\sqrt n)+O(1/n)$.
This records the fluctuations on the scale that is lost
in the diagonal convergence of SPECTRUM (1).

To see (4), first observe $T_n\Rightarrow T$ by (2)
and (1). On compact subintervals of $(0,1)$ use partial
summation with $u_t\sim1/\sqrt{\pi t}$ to obtain the
indicated density. It has integral one and the total
masses tend to one, so no endpoint terms remain.
In (3) the law of $(2d-t)/\sqrt t$ tends to normal
of variance $1/2$ by Stirling on compact central ranges
and the Gaussian binomial tails. This proves (4).
The conditional normal approximation still holds against
arbitrary bounded marks on c and, if recorded, r in the
sense of integrated error. Restrict first to $t\ge\eta n$
and then take $\eta\downarrow0$.

## 4. The location of the terminal grade

In the grade-retaining case put $Y_n=(2r-m)/\sqrt n$.
With $N_2$ another independent standard normal, S an
independent fair sign and R an independent Rayleigh variable
of density $v e^{-v^2/2}$ on $v>0$, all independent of
$T,N_1$, we have
$$
 \boxed{\displaystyle
    (T_n,X_n,Y_n)\ \Longrightarrow\
       \left(T,\sqrt{T/2}\,N_1,
                  \sqrt{(1-T)/2}\,(N_2+S R)\right).}             \tag{5}
$$
In particular the full standardized grade
$(2q-n)/\sqrt n=X_n+Y_n$ has the joint Brownian last-meeting
law of [PR 232, TERMINAL_ARCSINE](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/capacity/TERMINAL_ARCSINE.md)
with the coarse parameter. The extra variable $X_n$
records which part of the grade fluctuation is also
read by the valuation and size of the frequency.

Here is a direct derivation from (2) without a path limit.
Fix real $\xi$ and define
$$
  A_m(z)=\sum_{c\in\mathcal H_m,r}|B_{-r}(c)|^2
                                             e^{iz(2r-m)},\qquad
  K_t(z)=\sum_d \pi_t(d)^2 e^{iz(2d-t)}.
$$
Use the exact binomial marginal of q by Parseval at **each**
length k, obtained by counting fair parity words.
With $z=\xi/\sqrt n$ and $0\le k\le n$, (2) gives
$$
       \sum_{m=0}^k A_m(z) K_{k-m}(z)
                     =(\cos z)^k+O((1+k)^{-1/16}).                \tag{6}
$$
Put $\alpha=\xi^2/4$. Uniformly for $0\le t\le n$,
$K_t(z)=u_t(e^{-\alpha t/n}+o(1))$. For $t\to\infty$
use the normal approximation from (3) at bounded arguments,
and for bounded t use $z\to0$. This replacement in (6)
costs $o(1)$ uniformly by $|A_m(z)|\le A_m(0)$ and the
bounded total in §2. Also $(\cos z)^k=e^{-2\alpha k/n}+o(1)$.
Multiply by $e^{\alpha k/n}$ and convolve again with u.
For $0\le s\le1$ we get
$$
 \frac1{\sqrt n}\sum_{m\le ns} A_m(z)e^{\alpha m/n}
    \longrightarrow
     \frac1{\sqrt\pi}\int_0^s \frac{e^{-\alpha v}}{\sqrt{s-v}}\,dv .
$$
Indeed the convolved power errors are $o(\sqrt n)$, and
the integral follows by ordinary Riemann summation with
the integrable square-root bound.

Differentiate the right side using $s-v$ as integration
variable. Remove the factor $e^{\alpha s}$ from the limiting
measure. Relative to the result for $\xi=0$ at $s>0$, the
density is now multiplied by
$$
     e^{-\alpha s}\left(1-\alpha\sqrt s
                  \int_0^s \frac{e^{-\alpha v}}{\sqrt{s-v}}\,dv
                  \right)
             =e^{-\alpha s}\mathbb E\cos(\xi\sqrt{s/2}\,R).
$$
For the equality integrate the Rayleigh density by parts
and use
$\int_0^\infty e^{-v^2/2}\sin(av)\,dv
   =a\int_0^1 e^{-a^2(1-y^2)/2}\,dy$.
To prove the latter, differentiate both sides in a and
observe that each satisfies $I'(a)=1-aI(a)$ with $I(0)=0$.

On any compact subinterval of $0<s<1$, multiply the
measures by $\sqrt n\,u_{n-m}\to1/\sqrt{\pi(1-s)}$
to restore the sampling weights in (2). This is justified
for the signed transforms by domination by the corresponding
positive measures at $\xi=0$, which also controls deletion
of both endpoints by §3. The resulting law has $s=1-T$
and the indicated conditional transform of $Y_n$.
Finally (3) adds the independent conditional normal for
$X_n$ by the integrated convergence noted in §3.
This proves (5) by convergence of joint characteristic
functions.
