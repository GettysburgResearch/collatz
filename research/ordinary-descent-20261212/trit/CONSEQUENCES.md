# Constants following from the inverse entropy ceiling

The following conclusions use the proposed written proof in
[INVERSE](INVERSE.md), with its main input
[STATIONARY](STATIONARY.md). We separate those that also
use outside transfer results. Put
\[
  \lambda=\log_2 3,\qquad H_2(\theta_*)=\lambda\theta_*,
  \qquad 1/2<\theta_*<1/\lambda,\qquad
  a=\frac{(1-\lambda/2)\theta_*}{1-\lambda\theta_*}.
\]
Numerically \(\theta_*\simeq0.609089768\), \(a\simeq3.65146637\).

## 1. The limit for an entire block

For a Haar binary anchor, let \(T_D\) be the simultaneous
counted fusion time of D consecutive starts, and put
\(k=\lceil\log_2D\rceil\). Then uniformly in real \(t>0\),
\[
  \boxed{\displaystyle
    \Pr(T_D>t)=(1+o(1))\,
              \mathrm{erf}\!\left(\frac{ak}{\sqrt t}\right).}    \tag{1}
\]
Indeed [EXTREMES (1)](../synchronization/EXTREMES.md) now gives
\(R_D/k\to a\) in probability and in every finite positive
moment by boundedness. By concavity on the nonnegative axis,
\[
     \left|\frac{\mathrm{erf}(u R_D/k)}{\mathrm{erf}(u a)}-1\right|
                   \le |R_D/(k a)-1|
                    \qquad(u>0).
\]
Apply [RANGE (1)](../synchronization/RANGE.md). Thus
\(T_D/k^2\) tends to a Brownian first-hitting law with density
\(a s^{-3/2}e^{-a^2/s}/\sqrt\pi\) on \(s>0\).
Every median divided by \(k^2\) tends to
\((a/\mathrm{erf}^{-1}(1/2))^2\). For \(0<p<1/2\),
\[
   \mathbb E T_D^p\sim
        \Gamma(1/2-p)(ak)^{2p}/\sqrt\pi .
\]
The upper and lower limits of \(\sqrt t\,\Pr(T_D>t)\)
as t grows, taken **first** at fixed D, are both
asymptotic to \(2ak/\sqrt\pi\simeq4.12023859\,k\)
as D grows. This includes the capacity where its existence
is imported. The same law transfers through a fixed horizon
to any full binary period of ordinary anchors, by BLOCKS §4.

## 2. Best and worst root costs

By [Weaver 127, Theorem 11](https://rstation.ai/problems/collatz/papers/127)
the optimal finite-window odd rewards increase to \(\theta_*\).
The mean minimum cost of n inverse odd arrivals from Haar units
in either initial class, divided by n, tends to \(1/\theta_*\).
For the individual class conclusion use the upper bound by
the maximum of the two means in that theorem, and the lower
bound from the counting argument of INVERSE §4 and Fatou.

Using the worst-root transfer of
[Lean Assurance Lab 229](https://rstation.ai/problems/collatz/papers/229),
the minimum over all ternary unit roots of their maximum odd
count through t physical steps, divided by t, tends to
\(\theta_*\) as well. The worst prefix visitor constant
there becomes
\[
                    (1/\theta_*-1)/\log_2(3/2)
                         \simeq 1.0971543 .
\]
These deductions use those papers' written transfers, without
any finite numerical window or regeneration of their code.

## 3. Slow terminating positive integers

By [Weaver 127, Corollary 12](https://rstation.ai/problems/collatz/papers/127),
for every fixed
\[
            0<c<\frac1{\log 2-\theta_*\log3}
                       \simeq 41.67765
\]
there is an \(\eta>0\) such that every sufficiently large
octave \([X,2X)\) contains at least \(X^\eta\) positive integers
m that reach 1 and have shortcut total stopping time greater
than \(c\log m\), with natural logarithms. This result uses
the externally supplied transfer. It is a **lower** bound
on how long some terminating examples take. There is no
upper bound here on the time to 1 for arbitrary inputs.
