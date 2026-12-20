# The joint frequency scale and rotation resonance of an orbit label

**PROPOSED.** Use the written inputs of [Rotation](ROTATION.md), including the qualitative small-band bound [PR 248, Angular (1)][angular]. The limiting **joint** distribution below follows by a Fourier argument. We use natural density for the ordinary orbit label. No uniformity over varying labels is assumed.

## 1. The law

Let $f$ be a Boolean mark with ordinary mean $p$, invariant under the shortcut map above a fixed cutoff. Define
$$
 \gamma=\log_2 3,\qquad c=(1-\gamma/2)^{3/2},\quad
 F_n(v)=f(\lfloor2^{n+v}\rfloor)-p,\quad 0\le v<1 .
$$
Use Fourier coefficients on the circle with characters $\exp(2\pi i\ell v)$. Give each **nonzero** frequency $\ell$ mass $|\widehat F_n(\ell)|^2$ at the point
$$
        (u,y)=\left(\frac{\log_2|\ell|}{n},
                          \sqrt n\,\langle\ell\gamma\rangle\right),
$$
with signed remainder in $[-1/2,1/2)$. As finite measures on $[0,\infty)\times\mathbb R$ these converge weakly to
$$
 \boxed{\displaystyle
     p(1-p)\,\mathbf1_{0<u<1}\,
      {1\over c\sqrt{\pi u}}\exp\left(-{\pi^2(1-u)y^2\over c^2}\right)
                                             \,du\,dy.}             \tag{1}
$$
In particular the frequency exponent has the arcsine distribution scaled by the variance. Given exponent $u$ in the limiting probability law, the signed resonance has a centered normal distribution of variance $c^2/(2\pi^2(1-u))$. An octave mark of positive variance puts asymptotically half its energy at frequencies up to $2^{n/2}$.

The normalization is important for the Collatz question. Take $f$ to indicate a visit to 1, and fix any $0<a<b<1$ and any interval $J$ of nonzero finite length in the signed resonance coordinate, however far from the origin. The energy in $(a,b)\times J$ has a limit. A **zero liminf in any one such box** implies the full conjecture, by positivity in [PR 248, Renewal §7][renew]. Conversely if every start reaches 1 it vanishes identically. The same equivalence holds for finite-deadline tables agreeing on all but $o(1)$ of the octave, for instance testing a visit through $5n$ steps under [Renewal (1)][renew]. Indeed the real phase measure of erroneous inputs is $o(1)$ by the bounded density change, so Parseval and Cauchy–Schwarz give $o(1)$ total variation change of the spectral measures. The box condition itself is open. For targets such as 5 with both visiting and missing sets of positive density the universal law has a nonzero coefficient.

## 2. Angular marginal

Write $\eta_n$ for the marginal on $y$ and $V=p(1-p)$. Its mass tends to $V$ by ordinary density and partial summation. The zero mode of $F_n$ tends to zero. We may assume $V>0$ in the proof. Let $R v=\{v+\gamma\}$. By Parseval the integral in Rotation (1), up to the vanishing zero mode and a harmless choice of sign, is
$$
              \int e^{2\pi i(d/\sqrt n)y}\,d\eta_n(y).
$$
The measures $\eta_n$ are tight. Indeed average the real part over $0\le d<K=\lfloor\epsilon\sqrt n\rfloor$. By the sequential convergence in Rotation the limiting average deficit from $V$ is $O(\epsilon)$ for $0<\epsilon<1$. At $|y|\ge 4/\epsilon$ the geometric mean of the characters has modulus at most $\sqrt n/(2K|y|)\le1/2$ for large $n$, using $|y|\le\sqrt n/2$. Thus the mass there is $O(\epsilon)$ in limsup.

Tightness allows arbitrary real arguments $s$ in the characteristic function by rounding $s\sqrt n$ to $d$. Every limiting measure has transform $V\operatorname{erfc}(c|s|)$ and hence equals
$$
              V D(y)\,dy,\qquad
       D(y)=\int_0^1\frac{e^{-\pi^2(1-u)y^2/c^2}}{c\sqrt{\pi u}}\,du.
                                                                    \tag{2}
$$
For verification integrate the Gaussian first. The transform of $D$ is
$\int_0^1 e^{-c^2s^2/(1-u)}du/(\pi\sqrt{u(1-u)})$. Substitute $r=\sqrt{u/(1-u)}$, obtaining
$(2/\pi)\int_0^\infty e^{-c^2s^2(1+r^2)}dr/(1+r^2)$.
Its value at zero is one and its derivative for $s>0$ is $-2c e^{-c^2s^2}/\sqrt\pi$. This proves (2).

## 3. Frequency cutoffs

Fix $0<\lambda<1$, $B=\lfloor\lambda n\rfloor$. The triangular smoothing in Rotation (4) multiplies the $\ell$th coefficient by $\operatorname{sinc}^2(\pi\ell\,2^{-B-n^{2/3}})$ with $\operatorname{sinc}(z)=\sin(z)/z$, extended by one at zero. Its effect on spectral mass is the fourth power. The $L^2$ comparison there identifies the smoothed angular measure up to $o(1)$ total variation with the angular measure of $F_B$, using the scale $\sqrt n$ here, multiplied by
$$
         \left|\mathbb E e^{2\pi i W\langle\ell\gamma\rangle}\right|^2,
   \qquad W=\lfloor (n-B)/(2\rho)+N(0,(n-B)/(4c^2))\rfloor,
        \quad \rho=1-\gamma/2 .
$$
On compact $y$-sets the rounding error is $O(|y|/\sqrt n)$ and the squared modulus tends uniformly to $\exp(-\pi^2(1-\lambda)y^2/c^2)$. The rescaled angular measures are tight by §2 at $B$. Consequently the smoothed angular limit has density
$$
 V\sqrt\lambda\,D(\sqrt\lambda\,y)e^{-\pi^2(1-\lambda)y^2/c^2}
      = V \int_0^\lambda\frac{e^{-\pi^2(1-u)y^2/c^2}}
                               {c\sqrt{\pi u}}\,du.                 \tag{3}
$$
This comparison is also valid at $y=0$. A floor in a *rapidly changing* unmodulated Fourier phase would have mattered. Here the random grade is an integer, so only the signed remainder enters before dropping the floor.

For bounded continuous nonnegative angular tests squeeze the sharp cutoff $|\ell|\le2^{\lambda n}$ between smoothings with parameters $\lambda-\epsilon$ and $\lambda+\epsilon$ up to $o(1)$ error. The former multiplier is uniformly negligible outside the cutoff and the latter uniformly close to one inside. Send $\epsilon$ to zero by (3). The total mass of (3) tends to zero as $\lambda\downarrow0$ and to $V$ as $\lambda\uparrow1$. Thus no endpoint or higher-frequency mass is omitted. This gives the joint convergence (1).

## 4. The original input in ordinary linear order

A consequence that uses no frequency language is a short-interval posterior formula. Choose a random log phase and observe its dyadic cell of length $2^{-\lfloor\lambda n\rfloor}$. Conditional on that cell, let $P_n$ be the probability of a visit. For every fixed $0<\lambda<1$,
$$
         \mathbb E(P_n-p)^2
                  \longrightarrow V\,{2\over\pi}\arcsin\sqrt\lambda.
                                                                    \tag{4}
$$
This holds for any origins of the equal-length cells. Indeed frequencies below $2^{(\lambda-\epsilon)n}$ are preserved up to $o(1)$ in norm by cell averaging, by the interval derivative inequality. For frequencies above $K=2^{(\lambda+\epsilon)n}$ the projection norm is $o(1)$ uniformly. To see this, the tail of any unit-norm cell-constant function beyond $K$ has squared norm $O(M/K)$ with $M=2^{\lfloor\lambda n\rfloor}$ cells. Its Fourier coefficients are the discrete coefficients on residue classes modulo $M$ times a phase and $\operatorname{sinc}(\pi\ell/M)$, and the sum of squared discrete coefficients is one. Use duality for the projection. The intervening band has vanishing limiting mass as $\epsilon\downarrow0$ by (1). This proves (4). For a uniform ordinary integer and its leading bits, the corresponding conclusion follows directly by the same cell conditioning and count rounding of Rotation on the ordinary interval with the corresponding cell length, or by the weighted argument below.

For precision on that last change, a continuous nonnegative weight $w(v)$ multiplies the limit of the squared conditional mean on phase cells by $\int w$. In the proof of Rotation (1), the same fixed weight is allowed: the diagonal term uses ordinary density after rotation uniformly in the moving interval origin by interval approximation, and the off-diagonal bounds use the supremum of the weight. For the squared smoothing in Rotation (4), expand the square of the two independent shifted copies on its right. Their difference of shifts divided by $\sqrt B$ has a Gaussian limit, and the same weighted rotation conclusion holds uniformly in the other shift by compactness of translates in $L^1$. Thus the weighted squared norm of the smoothing has the same factor $\int w$. This extends to a bounded piecewise continuous weight by approximation. Smoothing and sharp low-pass truncation differ by $o(1)$ in norm by (1) and the cutoff sandwich. For leading bits of uniform ordinary inputs, the log cells have lengths between two positive constants times $1/M$. The low-frequency approximation is unchanged. For the high-frequency estimate on irregular cells, a unit-norm cell-constant function changes by squared $L^2$ distance $O(M|h|)$ on translating by $|h|\le1/K$, since only two adjacent values occur across each boundary and each cell has length $\gg1/M$. Average over $h\in[0,1/K]$ and apply Parseval, which bounds the tail beyond $K$ by $O(M/K)$. Finally use $w(v)=(\log 2)2^v$, approximated uniformly by cellwise constants on the half-open interval. This changes cell conditional expectations by $o(1)$. The linear cells align with integer endpoints for the leading bits. Thus (4) also holds for that experiment.

[angular]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/ANGULAR.md
[renew]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/RENEWAL.md
