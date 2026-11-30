# A single mean raw parity fraction on the earlier side of the critical date

**Source-qualified written theorem.** Write \(L=\log X\), \(\nu=\log2-\tfrac12\log3\), \(\mu=1/\nu\), and let \(w\) be uniform in \([X,2X]\cap\mathbb N\). Fix any real \(a\) and any \(b>0\) with \(a+b/2\le0\). Put
\[
 N=\lfloor\mu L+a\sqrt L\rfloor,\quad h=\lfloor b\sqrt L\rfloor,
 \qquad A_X=\frac1h\mathbb E[Q_{N+h}(w)-Q_N(w)].
\]
Let \(\pi_{\rm bad}\) be the ordinary density of the sources missing one, and let \(\sigma=(\log3)\sqrt\mu/(2\nu)\). For the standard Gaussian distribution function \(\Phi\), set
\[
 B_{a,b}=\frac1b\int_a^{a+b}\Phi(t/\sigma)\,dt>0,\qquad
 \gamma=\frac{\log2}{\log(10/3)}-\tfrac12>0 .
\]
Then
\[
                    \liminf_{X\to\infty} A_X
                     \ge \tfrac12+\gamma\,\pi_{\rm bad}B_{a,b}.         \tag{1}
\]
If every positive integer converges, \(A_X\to1/2\). Consequently **full convergence is equivalent to \(\liminf A_X\le1/2\)**, including for the concrete interval from \(\mu L-2\sqrt L\) to \(\mu L-\sqrt L\) up to rounding. This test uses one ordinary mean of finitely many actual raw parities; it neither finds a minimum nor counts carry pairs. An independent upper bound for that mean is open.

[An earlier signed first-moment theorem](https://github.com/GettysburgResearch/collatz/blob/aea80e35b6fc23cc909252a23e1ef5c945e1ca7e/research/astra-full-proof-20261128/mass/MODERATE_PARITY_AT_ONE.md) already detects positive bad mass in the mean total grade at a single late deadline. It uses a shift growing faster than the square root of log source size times log log source size. The observable here is the grade increment on a fixed diffusive window.

The earlier [PR225 postminimum grade theorem](https://github.com/GettysburgResearch/collatz/blob/def68702d650c69f778c8e043defcf243273691f/research/astra-open-range-20261130/explorer_b/ORDINARY_POSTMINIMUM_GRADE.md) detects individual basin membership in probability on a strip whose length divided by \(\sqrt L\) tends to infinity, including factor comparisons. Here the strip has a fixed diffusive width and can lie entirely on the precritical side. Such a strip cannot generally classify every individual source; weak Gaussian passage and the decreasing integration weight produce the *unconditioned mean* lower bound instead.

## The random first minimum and its deterministic continuation

Use the [stopped one-source path law and its verification scope](../../astra-unbounded-20261130/explorer_b/TIME_WEIGHTED_NATIVE_MELLIN_TRANSFER.md), PR226 `659b2cd58306ef98ba78571a73402f7da55d4107`, and its underlying [Leen v2](https://doi.org/10.5281/zenodo.23269488). If \(m=m(w)\) is the first attained global minimum and \(\tau\) its first date, the minimum is tight with limiting probabilities \(\pi_m\); the stopped centered grade process has a continuous Brownian limit on the scale \(i/L\), independently of \(m\), and \(\tau/L\to\mu\) in probability. In particular \((Q_\tau-\tau/2)/\sqrt L\) tends to a centered Gaussian of variance \(\mu/4\) independently of the limiting minimum. The exact multiplicative identity at the minimum gives
\[
    \nu\tau-\log w=(Q_\tau-\tau/2)\log3-\log m+O(1+\log(1+\tau)).
\]
The error follows by sorting distinct positive preminimum inputs in the sum of \(\log(1+1/(3x))\) over odd departures. Thus \(Z_X=(\tau-\mu L)/\sqrt L\) tends to \(Z\sim N(0,\sigma^2)\) independently of \(m\). This uses weak ordinary convergence at the critical scale, not a lattice local limit. We have not rebuilt or independently proved this outside path law.

The portion of the centered grade increment before \(\tau\), divided by \(h\), tends to zero in probability: its two raw dates differ by at most \(h\), hence by \(O(L^{-1/2})\) in the stopped path's time coordinate. Tightness in the continuous path space gives a vanishing oscillation after division by \(\sqrt L\). Its normalized magnitude is at most one, so its expectation tends to zero. This step includes paths whose minimum precedes or intersects the window.

For a fixed minimum label \(m\), write \(F_{m,L}(s)\) for the linearly interpolated \((Q_t(m)-t/2)/\sqrt L\) at \(s=t/\sqrt L\), \(s\ge0\). These functions vanish at zero and are uniformly \(1/2\)-Lipschitz. Along every octave sequence, take a single further subsequence where all countably many converge on compact intervals to Lipschitz functions \(F_m\). For \(m=1\), \(F_1=0\). For every supported \(m>1\) its future stays at least \(m\) by definition of the global minimum. In particular \(m\ge3\): a minimum of two would lead to one on the next tick. At each odd departure the positive multiplier is at most \((3+1/m)/2\). Hence for every integer \(t\ge0\),
\[
       Q_t(m)\ge t\log2/\log(3+1/m),\qquad F_m(s)\ge\gamma s.         \tag{2}
\]
This is a bound on prefix counts from \(m\), and need not hold on arbitrary later subintervals of an escaping orbit.

After splitting the observed interval at \(\tau\), its centered contribution from the postminimum part tends in mean along the selected subsequence to
\[
 \frac1b\sum_m\pi_m\,\mathbb E\left[
    F_m((a+b-Z)_+)-F_m((a-Z)_+)\right].                              \tag{3}
\]
To justify this limit first restrict to finitely many \(m\) and bounded \(|Z_X|\), paying their omitted probability times the bounded normalized interval increment. The uniform convergence of the interpolants on the remaining compact sets and weak joint convergence of \(m,Z_X\) give the claim there. Remove the truncations by tightness. The integer floors cost \(O(1/\sqrt L)\). In particular the proof does not average a moving lattice-scale function against a weak limit.

## The sign which allows one unconditioned mean

By absolute continuity of \(F_m\), its expected difference in (3), including the factor \(1/b\), is
\[
      \int_0^\infty F_m'(u)K(u)\,du,\qquad
      K(u)=\frac{\Phi((a+b-u)/\sigma)-\Phi((a-u)/\sigma)}{b}.
\]
The Gaussian density is even and decreases away from zero. Therefore \(K'(u)\le0\) for \(u\ge0\) when \(a+b/2\le0\). Integrate by parts, using \(F_m(0)=0\), the linear growth bound and the Gaussian tail at infinity. For \(m>1\) the result is at least \(\gamma\int_0^\infty u(-K'(u))\,du=\gamma\int_0^\infty K(u)\,du\) by (2). Finally
\[
       \int_0^\infty K(u)\,du
         =\frac1b\int_a^{a+b}\Pr(Z<t)\,dt=B_{a,b}.
\]
Thus every subsequential limit of the mean satisfies (1), since \(\sum_{m>1}\pi_m=\pi_{\rm bad}\). Under full convergence only the zero function \(F_1\) is sampled and the preminimum oscillation vanishes, giving the opposite assertion. If any positive source misses one, the [ordinary precursor density floor](https://github.com/GettysburgResearch/collatz/blob/def68702d650c69f778c8e043defcf243273691f/research/astra-open-range-20261130/explorer_a/LARGE_SMOOTH_PROGRESSION_RESTARTS.md) on one ternary-unit state gives \(\pi_{\rm bad}>0\). This completes the equivalence.

Without the midpoint sign, a threshold test still works for every \(a\in\mathbb R,b>0\). If \(\pi_m>0\) at a bad label, independence of \(Z\) gives positive probability that its first arrival lies in \([N-\epsilon h,N]\) for every fixed \(\epsilon>0\). On that event subtract at most \(\epsilon h+O(1)\) earlier odd departures from the prefix bound (2) to obtain an odd fraction at least \(1/2+\gamma-(1/2-\gamma)\epsilon-o(1)\) inside the window. Under full convergence the fraction instead tends to \(1/2\) in probability. This last argument alone would not prove (1), since other increments could have the opposite sign.
