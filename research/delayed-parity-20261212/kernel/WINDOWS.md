# Profile energy and grade correlations in short ranges

**PROPOSED written theorem.** Use [SHARP](SHARP.md) and
its inputs. Write $B_\theta^*$ for the profile with grade
weights $e^{i\theta r}$ in [NORMAL](NORMAL.md),
$\mathcal H_m$ for the primitive octave in [OCTAVES](OCTAVES.md),
and $u_m=4^{-m}\binom{2m}m$. Uniformly in real $\theta$
and integers $1\le K\le M$,
$$
 \boxed{\displaystyle
  \sum_{M<m\le M+K}\sum_{c\in\mathcal H_m}|B_\theta^*(c)|^2
            =\sum_{M<m\le M+K}u_m+
                 O_\epsilon(M^\epsilon\sqrt{K/M}).}               \tag{1}
$$
In particular this gives an asymptotic on **any**
$K\ge M^\delta$ consecutive octaves in this range for
every fixed $\delta>0$. At $\theta=0$ the profile is $G_c$.
Averaging in $\theta$ replaces each square by
$\sum_r|B_{-r}(c)|^2$.

Here is a version with the grade fluctuation. Let
$Y=(N+S R)/\sqrt2$ for independent standard normal N,
fair sign S and Rayleigh R with density $x e^{-x^2/2}$
on $x>0$, and $g_\xi(v)=\mathbb E e^{i\xi\sqrt vY}$.
Use either definition
$$
 A_m(z)=\begin{cases}
   \displaystyle e^{-imz}\sum_{c\in\mathcal H_m}
            B_{\theta+z}^*(c)\overline{B_{\theta-z}^*(c)},\\
   \displaystyle\sum_{c\in\mathcal H_m,r}
               |B_{-r}(c)|^2e^{iz(2r-m)}.
 \end{cases}
$$
For $z=\xi/\sqrt M$ with bounded real $\xi$,
$$
  \boxed{\displaystyle
    \sum_{M<m\le M+K} A_m(z)=
          \sum_{M<m\le M+K}u_m\,g_\xi(m/M)
           +O_{\epsilon,\xi}(M^\epsilon\sqrt{K/M}).}              \tag{2}
$$
Thus in the second law for $M^\delta\le K=o(M)$ the
conditional distribution of $(2r-m)/\sqrt M$ in that
range tends to Y. The first law computes correlations
between profiles at two nearby grade phases.

In either sampling experiment of NORMAL §1, write
$m=\lfloor\log_2|c|\rfloor$ at the actual frequency
$h=3^dc$. We also obtain the Kolmogorov estimate
$$
  \boxed{\displaystyle
   \sup_{0\le x\le1}
   \left|\Pr(m/n\le x)-\frac2\pi\arcsin\sqrt x\right|
                    \ll_\epsilon n^{-1/2+\epsilon}.}              \tag{3}
$$
The sum over the spectrum in SHARP is essential here.
Taking differences of its cumulative estimate alone
would lose a factor of order $\sqrt{M/K}$ in (1).

## 1. Exact binomial transform and the finite error

Let $K_t(z)=\sum_d\pi_t(d)^2 e^{iz(2d-t)}$. For either
definition of $A_m$, all real $z,\theta$ and every $n\ge0$,
$$
      \sum_{m=0}^n A_m(z)K_{n-m}(z)=(\cos z)^n+e_n,\qquad
        |e_n|\ll_\epsilon(1+n)^{-1/2+\epsilon}.                   \tag{4}
$$
Indeed take the inner product on the entire finite Fourier
side of the parity signs with grade phases $\theta+z$
and $\theta-z$, multiplying by $e^{-inz}$. Parseval gives
the displayed main term by the fair binomial marginal of
the grade. Use SHARP §3 on the product. For clarity, on
$t\le n^\eta$ take Cauchy–Schwarz on both true and model
products using the small total masses there. For larger t
the cross terms between orders zero and $i\ge1$ at
**different** phases have exactly the same norm bounds as
at one phase, because each estimate of that section is
uniform in the weights. The same holds for the other
terms. Allow the omitted model indices by NORMAL §1 and
Cauchy–Schwarz. The resulting product has the factor
$e^{iz(2d-n)}$, giving the first definition in (4).
Average in $\theta$ for the second. At $n=0$ the bounded
error suffices.

In formal series with variable s we have
$$
 \sum_{t\ge0} K_t(z)s^t=
          \frac1{\sqrt{(1-\alpha s)(1-\beta s)}},\qquad
        \alpha=\cos^2(z/2),\qquad\beta=-\sin^2(z/2).
$$
Indeed $K_t(z)$ is the constant Fourier coefficient in v
of $((\cos z+\cos v)/2)^t$ by binomial expansion. Sum the
geometric series and integrate over v, or expand the
powers of $\cos v$ whose even moments are $u_j$.
Consequently
$$
  \sum_{m\ge0}A_m(z)s^m
    =\sqrt{1-\alpha s}\sqrt{1-\beta s}
         \left(\frac1{1-s\cos z}+\sum_{k\ge0}e_k s^k\right).       \tag{5}
$$

## 2. The error on a short range

Put $b_j=u_j-u_{j-1}$, $u_{-1}=0$. These are the coefficients
of $\sqrt{1-s}$. For $j\ge1$, $b_j<0$ and
$|b_j|\ll j^{-3/2}$. When $z=\xi/\sqrt M$,
$|\beta|+|1-\alpha|\ll_\xi M^{-1}$.
In (5) multiply the parentheses by $\sqrt{1-\beta s}$
and write the result as $(1-s\cos z)^{-1}+\sum_k e'_k s^k$.
For $k\le2M$ we still have
$|e'_k|\ll_{\xi,\epsilon}(1+k)^{-1/2+\epsilon}$.
In fact for large M the nonconstant terms of this multiplier
have absolute sum $O_\xi(M^{-1})$, and the original
coefficients are bounded.

For $k\le M$, putting $r=M+1-k$, the contribution
of $e'_k$ to the sum on $M<m\le M+K$ uses the factor
$$
   \left|\sum_{j=r}^{r+K-1}\alpha^j b_j\right|
      \ll\min(r^{-1/2},K r^{-3/2}).
$$
The sum over $k\le M/2$ costs $O_{\xi,\epsilon}(K M^{-1+\epsilon})$.
For $M/2<k\le M$ use the $O(\sqrt K)$ sum of these factors.
For $M<k\le M+K$, putting $l=M+K-k$, the factor is
$$
 \left|\sum_{j=0}^l\alpha^j b_j\right|\le u_l+
           \sum_{j\ge1}(1-\alpha^j)|b_j|
                   \ll_\xi (1+l)^{-1/2}+M^{-1/2}.
$$
Sum this over l to obtain $O_\xi(\sqrt K)$ again. This
proves the error bound in (2).

## 3. Reading the main term

Write $\chi=\cos z/\alpha$ and $a=\xi^2/4$. For large M
the remaining coefficient in (5) is exactly
$$
   [s^m]\frac{\sqrt{1-\alpha s}}{1-s\cos z}
     =\alpha^m\left(u_m+(\chi-1)
                              \sum_{j=0}^{m-1}u_j\chi^{m-1-j}\right).
$$
This equals $u_m$ at $z=0$, proving (1). In general,
$\alpha=1-a/M+O_\xi(M^{-2})$ and
$\chi=1-a/M+O_\xi(M^{-2})$. At $v=m/M\in[1,2]$
the coefficient is
$$
     u_m e^{-av}\left(1-a\sqrt v
             \int_0^v\frac{e^{-ay}}{\sqrt{v-y}}\,dy\right)
                             +O_\xi(M^{-1}).
$$
Indeed use $u_j=(\pi j)^{-1/2}+O(j^{-3/2})$ at $j\ge1$.
The sum of approximation errors in the inner sum is
bounded, and replacing the sum of $j^{-1/2}$ times the
smooth exponential by its integral costs $O_\xi(1)$ by
monotonicity of $j^{-1/2}$ and the $O_\xi(1/M)$ derivative
of the exponential. By the Rayleigh identity of NORMAL §4
the expression multiplying $u_m$ is $g_\xi(v)$. The total
error $O_\xi(K/M)$ is admissible, giving (2).

## 4. A uniform distribution function

Take $z=0$ and an integer $0\le l\le n$. By (5),
$$
   \sum_{m\le l}(A_m(0)-u_m)u_{n-m}
       =\sum_{k=0}^l e_k D_k,\qquad
        D_k=\sum_{j=0}^{l-k}b_j u_{n-k-j}.
$$
All $D_k$ are nonnegative. Indeed the complete sum to
$n-k$ is $\mathbf1_{k=n}$ and omitted terms are negative.
Their sum over k is $\sum_{m\le l}u_m u_{n-m}$ by the
telescoping formula for $b_j$, at most
$O(\sqrt{(1+l)/(1+n)})$. Thus the error for $k\ge l/2$
is $O_\epsilon((1+n)^{-1/2+\epsilon})$.
For $k<l/2$ the omitted terms give
$$
    D_k\ll ((1+l)(1+n))^{-1/2}.
$$
For $j\le(n-k)/2$ in that tail use $u_{n-k-j}\ll(1+n)^{-1/2}$
and sum $|b_j|$ from $l-k+1$ onward. For larger j use
$|b_j|\ll(1+n)^{-3/2}$ and sum the u factors.
By (4) summing the early k now costs the same order.
By SHARP this proves the analogous bound on the
difference of the actual distribution function and
$\sum_{m\le l}u_m u_{n-m}$. This last sum differs from
the indicated arcsine integral at $l/n$ by $O(n^{-1/2})$.
Use Stirling on $1\le m<n$, whose errors sum to that
order, and monotone Riemann bounds on each half with
the same cost at both endpoints. Interpolation between
the grid points costs $O(n^{-1/2})$, proving (3).
