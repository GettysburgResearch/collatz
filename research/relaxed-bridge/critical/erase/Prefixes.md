# An almost sure law for the nested binary prefixes of one real number

**Explore · PROPOSED, source-qualified.** The inputs are the
quantitative mean and fixed irrationality estimate of
[PR 248, Renewal][renew], and specifically the band estimates
(7), (11), (12) and the last band argument of
[PR 248, Angular][angular]. We use more than its final qualitative
angular estimate. The remaining analytic ingredients are Fourier
analysis and the ordinary pointwise ergodic theorem for an
irrational rotation.

## 1. Result

For $1\le u<2$ take the nested integers $X_n=\lfloor2^n u\rfloor$.
Let $|f|\le1$ be any fixed label satisfying $f(Tx)=f(x)$
above a fixed cutoff for $T(2z)=z,\ T(2z+1)=3z+2$.
Write $p_f$ for its natural mean. Then for Lebesgue almost
every $u$,
$$
             \boxed{\quad
       \frac1N\sum_{n=1}^N f(X_n)\longrightarrow p_f .
                    \quad}                                      \tag{1}
$$
For example, take membership in the basin of any fixed target.
One sample $u$ works for **all** positive integer targets at
once. With the component density result of [Mean](../Mean.md),
for almost every $u$ the empirical component law along these
prefixes converges in total variation to the ordinary component
law. Indeed test the countable collection of component indicators
and then truncate to a finite set carrying arbitrarily high
limiting mass.

More strongly, **one full-measure set works for every bounded
eventually invariant label**, even a label selected after
seeing $u$. Indeed for any fixed integer cutoff $K$, remove
the edges $x\to Tx$ with $x\le K$ and take connected
components of the remaining undirected graph. Their indicators
are invariant above $K$. Each original component splits into
finitely many parts, so the ordinary means of the new indicators
still sum to one. The same countable intersection and total
variation argument now works for each $K$ simultaneously.
Every admissible label is constant on the parts for some $K$.

In particular, if a failure exists then almost every binary
expansion supplies a positive limiting fraction of failing
prefixes. The proof does not identify any one prescribed
expansion to which this almost sure conclusion applies.

## 2. Inputs in frequency coordinates

Write $\gamma=\log_2 3$, $\mu=1-\gamma/2$, $e(t)=\exp(2\pi i t)$,
and $Rv=\{v+\gamma\}$ on the unit circle. Use Haar measure
there and set $F_n(v)=f(\lfloor2^{n+v}\rfloor)-p_f$.

The centering has no effect on the zero-integral bands of
Angular. For $m\ge1$ let $I_m$ be $2^m\le|\ell|<2^{m+1}$
in frequency, $\theta_\ell\in[-1/2,1/2)$ the centered residue
of $\ell\gamma$, and $s_m=m+m^\delta$, with the fixed small
$\delta<1/100$ in Angular. Its band convolution $\Delta_m$
has Fourier multiplier $b_{m,\ell}$ bounded away from zero
on $I_m$. For the functions $G_m$ with the stopping weight
in Angular §3 put
$$
       g_\ell=b_{m,\ell}^{-1}e(-\ell s_m)\widehat G_m(\ell)
                   \qquad(\ell\in I_m).
$$
We use only sufficiently large $m$, assigning zero below
that cutoff. These numbers are independent of $n$. Define
$$
 \begin{aligned}
     a&=2-\gamma,\qquad T_D=D/\mu,\\
     p_D(q)&=\sqrt{2/(\pi T_D)}
            \exp(-(aq-D)^2/(2T_D)),\\
     P_D(\theta)&=\sum_{q\in\mathbb Z}p_D(q)e(q\theta)
                        \qquad(D\ge2).
 \end{aligned}
$$
For $D=n-s_m\ge2$ Angular (11) gives on $I_m$
$$
       \widehat F_n(\ell)
              =P_D(\theta_\ell)g_\ell + e_{n,\ell},\qquad
 \left(\sum_{\ell\in I_m}|e_{n,\ell}|^2\right)^{1/2}
       \ll_P m^{-P}+m^{-1/4+\delta/2}D^{-1/2}\log^C(2+D).        \tag{2}
$$
Here its translation $U_D$ is exactly rotation by $-s_m$
because $n$ is integral. Angular (7) gives
$$
                 \sum_{\ell\in I_m}|g_\ell|^2
                            \ll m^{-1/2+\delta}.                  \tag{3}
$$

We record two further bounds. First, there is $c>0$ such
that for every large dyadic $r$,
$$
 \sum_{r\le m<2r}\;
   \sum_{\substack{\ell\in I_m\\|\theta_\ell|\le m^{-5/8}}}
                            |g_\ell|^2\ll r^{-c}.                 \tag{4}
$$
Indeed take $H=\lfloor r^{5/8}/10\rfloor$ in Angular (12),
which is in its specified range. The rotation average of
length $H$ has multiplier bounded away from zero throughout
the indicated sets. Its total squared norm on those $G_m$
is $O(r^{1/2}/H+r^{-c_0})$, as needed.

Second, by the last band argument in Angular §4,
$$
 \sum_{\substack{m\ \mathrm{large}\\n-s_m<2}}
                   \sum_{\ell\in I_m}|\widehat F_n(\ell)|^2
                              \ll n^{-1/2+\delta}.                \tag{5}
$$
Indeed those frequencies have size at least
$2^{n-n^\delta-2}$. Smoothing over a circle interval of
width $2^{-n+3n^\delta}$ changes the mark in squared norm by
$O(n^{-1/2+\delta})$, by the joining estimate in the cited
argument and boundedness. The smoothing multiplier has modulus
less than $1/2$ on this frequency range for large $n$.

Finally [Renewal (2), §5][renew] gives constants $c_1,C_1>0$
such that
$$
 |\widehat F_n(\ell)|\ll_f(1+|\ell|)n^{-c_1},
 \qquad |\theta_\ell|\gg|\ell|^{-C_1}\quad(\ell\ne0),            \tag{6}
$$
with the first inequality also at zero. For that inequality
change variables to $x=2^{n+v}$ in the integral. The
unweighted centered partial integrals on the octave are
$O_f(2^n n^{-c_1})$ by the ordinary quantitative mean, so
integration by parts against the Jacobian times the character
gives the bound.

## 3. Averaging the stopping kernel

Fix $0<\beta\le1$ and use the interval
$\mathcal I=[N,(1+\beta)N)\cap\mathbb Z$. Divide sums over
this interval by $N$. For every real $s\ge0$ put
$$
    K_{N,s}(\theta)=\frac1N\sum_{\substack{n\in\mathcal I\\n-s\ge2}}
                                      P_{n-s}(\theta).
$$
For $0<|\theta|\le1/2$ we have the uniform estimate
$$
                  |K_{N,s}(\theta)|
                        \ll\min(1,1/(N|\theta|)).                 \tag{7}
$$
Indeed Poisson summation for the Gaussian gives
$$
 P_D(\theta)=\frac2a e(D\theta/a)
                 \exp(-2\pi^2D\theta^2/(\mu a^2))+O(\exp(-cD)),
$$
where the last exponential uses the natural base. Every omitted
frequency has absolute argument at least $1/2$. The main terms
are geometric in $n$. One minus their ratio has modulus
$\gg|\theta|$ near zero by the linear phase, and is bounded
away from zero elsewhere by the damping. This proves (7).

For small $s$ we also have, uniformly in $\theta$,
$$
 K_{N,s}(\theta)=
   \frac{2}{N}\sum_{N/a\le q<(1+\beta)N/a} e(q\theta)
                    + O(N^{-1/4})
                       \qquad(0\le s\le 2N^{1/8}).               \tag{8}
$$
To see this, first take $|\theta|\ge N^{-3/4}$ with
$|\theta|\le1/2$. Use (7) and the elementary geometric bound
for the right side. At smaller arguments the damping may be
removed with error $O(N\theta^2)$, the shift $-s$ costs
$O(s|\theta|)$, and replacing the average by its integral
costs $O(|\theta|+1/N)$.

The resulting integral, after the change of variable
$q=n/a$, is within $O(|\theta|+1/N)$ of the displayed sum.
Periodicity in $\theta$ gives the full assertion.

## 4. One fixed rotation average and a summable error

Define a function $G$ on the circle by its Fourier coefficients
$$
 \widehat G(\ell)=
   \begin{cases}
     g_\ell & \ell\in I_m,\ |\theta_\ell|\le m^{-5/8},\\
     0 & \text{otherwise}.
   \end{cases}
$$
By (4) this is **one fixed mean-zero $L^2$ function**. Its
squared norm on the bands $m\ge B$ is $O(B^{-c})$ after
decreasing $c$ if necessary. Put
$$
 A_N=\frac1N\sum_{n\in\mathcal I} F_n,\qquad
 B_NG=\frac2N\sum_{N/a\le q<(1+\beta)N/a} G\circ R^q .
$$
We claim for some $c_2>0$ that
$$
                \|A_N-B_NG\|_2^2
                   \ll_f (\log N)^{-3}+N^{-c_2}.                 \tag{9}
$$

Take $m_0=\lfloor\epsilon\log_2 N\rfloor$, with $\epsilon$
small compared to $c_1$ and $1/C_1$. Below $I_{m_0}$ the
squared norm of $A_N$ is $O_f(N^{3\epsilon-2c_1})$ by (6).
There $B_NG$ has squared norm $O(N^{-2+2C_1\epsilon})$
by (6) and the geometric bound, with no constant term.

Above this cutoff, use (2), setting the model to zero when
$n-s_m<2$. The squared error is, uniformly for
$n\in\mathcal I$,
$$
        O_P\left(m_0^{1-2P}
                     +N^{-1/2+\delta}\log^{2C+1}(2+N)\right).
$$

This follows by (5) and splitting the squared errors in (2)
at $m=n/2$. In the second range the successive $D$ differ
by at least one. The same bound up to constants holds after
averaging by Cauchy–Schwarz. Take $P=2$. Thus it remains
to compare the Fourier coefficients
$K_{N,s_m}(\theta_\ell)g_\ell$ with those of $B_NG$.

* For $|\theta_\ell|>m^{-5/8}$ there is no contribution from
  $G$. By (7) and (3), the other squared norm on these
  frequencies is
  $$
            \ll N^{-2}\sum_{m\le2N}m^{5/4}m^{-1/2+\delta}
                        \ll N^{-1/4+\delta}.
  $$
* For $|\theta_\ell|\le m^{-5/8}$ with $m>N^{1/8}$, both
  multipliers are bounded. Use the polynomial squared tail
  of $G$. For the remaining terms use (8), with total
  squared cost $O(N^{-1/2}\|G\|_2^2)$.

This proves (9). It is useful to keep the entire fixed function
in (9) because a tail starting around $\log N$ in (4) by
itself may have insufficient decay for summation along the
dyadic scales.

## 5. Almost sure convergence

The pointwise ergodic theorem for the irrational rotation
$R$ gives $B_NG\to0$ almost surely, by differencing two
initial averages of the same mean-zero function. By (9)
the squared errors are summable at $N=2^j$. Hence $A_{2^j}$
tends almost surely to zero. Do this simultaneously for
all rational $\beta$ in $(0,1]$ by countability.
The partial block averages then tend to zero uniformly over
$\beta\in[0,1]$ by finite meshes and boundedness of $F_n$.
Summing the complete dyadic blocks and the last partial
block proves the full centered limit. The change of variable
$u=2^v$ preserves null sets, yielding (1).

[angular]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/ANGULAR.md
[renew]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/RENEWAL.md
