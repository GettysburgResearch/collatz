# Brownian motion as the averaging width changes

**PROPOSED written theorem.** In the notation of
[SHIFTS](SHIFTS.md) put
$$
      A_n(Y;L)=\frac1L\sum_{l=0}^{L-1}A_n(Y+l),\qquad L\in\mathbb N.
$$
This tests agreement of the two parities when the translation
is uniform on a whole interval starting at the random Y.
Use a real width by linear interpolation in L. Put
$$
     L_n(t)=2^{n+1}3^{-(n+t\sqrt n)/2},\qquad
     D_n(t)=n^{3/4} A_n(Y;L_n(t)).
$$
Clamp the width to $[1,2^{n+1}]$ at the two extremes, giving
a continuous process on the compactified line $[-\infty,\infty]$.
In the uniform topology on this interval,
$$
 \boxed{\displaystyle
    D_n \ \Rightarrow\ \big(\sqrt V\,B(\Phi(2t))\big)_{-\infty\le t\le\infty}.} \tag{1}
$$
Here B is standard Brownian motion starting at zero, $\Phi$
is the standard normal distribution function and
$V=b_4\sum_{c\in\mathcal C}|G_c|^4$ as in SHIFTS.
In particular the central width $2^{n+1}3^{-n/2}$ retains
asymptotically half the variance. This result concerns the
**fourth** Fourier powers through a translation correlation,
whereas the input parity averaged directly in a random
interval involves the second powers.

The proof for (1) uses only the one-date Gaussian argument.
It does not require a unit equation theorem beyond the
arithmetic inputs to [MOMENTS](MOMENTS.md).

## 1. Removing all but a fixed rectangle

Let $D_n^{(C)}$ be the same process with $A_n$ replaced by the
rectangle truncation $A_n^{(C)}$ of SHIFTS. By the $L^2$
maximal inequality for interval averages,
$$
  \mathbb E\|D_n-D_n^{(C)}\|_\infty^2
      \ll n^{3/2}\mathbb E|A_n-A_n^{(C)}|^2.                      \tag{2}
$$
Indeed use the absolute value of the error periodically
extended over two copies of the cyclic group, set to zero
elsewhere on the integers. For points in the first copy
the discrete Hardy–Littlewood maximal function times an
absolute constant dominates the one-sided averages through
the full period and also their linear interpolants. Its
$\ell^2$ inequality is uniform in the length of the period.
By SHIFTS (3) the right side of (2) tends to zero in upper
limit as C tends to infinity.

## 2. A partial sum in the power of three

For fixed C write
$$
 Z_{n,k}=\sum_{\substack{c\in\mathcal C\\ |c|\le C}}
   n^{3/4}|P_n(c3^k)|^2 e(c3^k Y/2^{n+1}),\qquad
 z_k=(2k-n)/\sqrt n,\qquad |z_k|\le 2C .
$$
Each increment is bounded by $O_C(n^{-1/4})$ by
[TERMINAL](TERMINAL.md). Uniformly in t and Y,
$$
              D_n^{(C)}(t)=\sum_{z_k\le t} Z_{n,k}
                                    +O_C(n^{-1/4}).              \tag{3}
$$
To see this, a frequency of absolute value $\lambda<1/2$
in turns has interval multiplier differing from 1 by
$O(L\lambda)$ and bounded by $O(1/(L\lambda))$ in modulus,
also for interpolated widths $L\ge1$. Before clamping we
have $L\lambda=|c|3^{k-(n+t\sqrt n)/2}$. On the two sides
of the cutoff the errors therefore sum geometrically for
each c. When clamped the full period kills everything and
width one keeps everything, agreeing with the two constant
parts of the step function for large n. This proves (3).

For the finite-dimensional distributions of the partial sums,
apply the lemma of SHIFTS §2 to any real linear combination
at fixed t values. The largest coefficient tends to zero,
and the covariance of the partial sums at $s\le t$ tends to
$$
       \frac12\sum_{\substack{c\in\mathcal C\\|c|\le C}}|G_c|^4
        \int_{[-2C,2C]\cap(-\infty,s]}(2\varphi(z))^4\,dz
                              =: W_C(s),                         \tag{4}
$$
by orthogonality and the rectangle calculation of MOMENTS.
The resulting process is Brownian motion evaluated at $W_C(t)$.

Interpolate the partial sums linearly at the grid points
$z_k$, starting at zero one mesh before the first point and
extending constantly on the two sides. This changes (3) by
$O_C(n^{-1/4})$. An increment between s and t is a sum of
the $Z_{n,k}$ with weights in $[0,1]$ whose sum is at most
$(t-s)\sqrt n/2$. Its sum of squared Fourier coefficients is
$O_C(t-s)$ by the individual coefficient bound. By SHIFTS (4)
its fourth moment is $O_C((t-s)^2)$. This proves tightness by
the Kolmogorov criterion on $[-2C-2,2C+2]$ and hence on the
compactification, using the constant extensions. This proves
process convergence for fixed C.

Finally $W_C(t)$ converges uniformly to $V\Phi(2t)$ by the
summability in MOMENTS, since the normalized fourth power
of the standard normal density has variance $1/4$.
Continuity of Brownian paths and (2) finish (1).

The bound (2) with the full function also gives the
almost-sure conclusion
$$
       \sum_{n\ge1}\sup_{1\le L\le 2^{n+1}}
                                  |A_n(Y;L)|^2<\infty,
$$
since $\sum n^{-3/2}$ converges. This leaves open deterministic
intervals beginning at special translations.
