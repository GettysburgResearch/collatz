# What finite successful clocks recover about all other components

**Explore · PROPOSED, source-qualified.** This applies
[Copies (2)](Copies.md) and [Mean](../Mean.md), including
their research inputs. One finite histogram gives separate
limiting tests for nontrivial cycles and escapes. It also gives
the distribution of heights on escaping components, up to
error small on the square-root scale in the sense below.
This does not bound either unknown mass by zero.

## 1. Three windows

Use the notation and successive limits of Copies. Let $p=p_1$
and let $c,e$ be the natural densities of positive integers
eventually entering a nontrivial cycle and of positive integers
escaping, respectively. An orbit escapes if it never repeats.
For $X=(2^m+1)Z$ use only first visits to one by date $9m$.
Put $h=\lfloor m^{2/3}\rfloor$,
$t_*=(1+1/\mu)m-h$, and abbreviate $\tau=\tau_1(X)$.
Then
$$
 \boxed{\begin{aligned}
       \Pr(\tau\le5m)&\longrightarrow p^2,\\
       \Pr(5m<\tau<t_*)&\longrightarrow pc,\\
       \Pr(t_*<\tau\le9m)&\longrightarrow pe .
 \end{aligned}}                                                    \tag{1}
$$
Each of the last two limits is positive if and only if the
corresponding obstruction exists, including when both exist.
The split requires only integer arithmetic. For $d=\tau+h-m>0$,
the test $\tau<t_*$ means $4^d<3^d4^m$ by the definition of
$\mu$. Equality is impossible. For $d\le0$ the test is automatic.

### Proof

Components here consist of orbits sharing a state at possibly
different dates. By Mean the starting component has a limiting
law in total variation with positive masses $d_C$ summing to one.
The same holds in an octave by subtraction. Thus we may keep
finitely many components first at arbitrarily small upper
limiting error cost.

Write $J=Q_m(Z)$ and $L=n+\gamma J$. By Copies (2) the hit
mass of $X$ restricted to any one launch component of $Z$
tends to $p d_C$. The centered clock
$\tau-m-L/\mu$ on hits is tight at scale $\sqrt m$ in the
unconditional exceptional-probability sense.

On a cyclic component with period $P$ and odd fraction
$\lambda$, the first visit from $Z$ to a fixed cycle member
occurs by $O(n)$ outside vanishing probability by the arrival
bound of [Renewal §3][renew]. Hence $J/m\to\lambda$ on that
component. Always $\lambda<1/\gamma$, since $3^{\lambda P}2^{-P}$
is strictly below one on a positive return with a nonzero
additive correction. On any nontrivial cycle
$\lambda\ge1/\log(10/3)$ by the bound on the odd multiplier.
Therefore the first two windows separate these cyclic cases
outside vanishing probability as in Copies §2.

On escape all states $Z_i=T^i Z$ are distinct, so
$$
 \begin{aligned}
       L &=m+\log Z_m+O(1+\log m),\\
  0\le \sum_{\substack{0\le i<m\\Z_i\ {\rm odd}}}
          \log(1+1/(3Z_i))
       &\le (\log_2 e_{\rm nat})\sum_{i=1}^m\frac1{3i}.
 \end{aligned}                                                    \tag{2}
$$
Here $e_{\rm nat}$ is the base of natural logarithms. The
first identity follows by multiplying the exact ratios and
using $n\le\log Z<n+1$. In particular $L\ge m-O(1+\log m)$.
The slack $h$ dominates both this logarithmic error and
$\sqrt m$. Thus the third window counts the escapes on hits
up to vanishing probability, using also the upper cutoff
from Copies (1). This proves (1).

The same proof resolves cyclic mass by its odd fraction.
For every interval whose closure is below $1/\gamma$ and
whose endpoints carry zero cyclic mass, the limiting mass
of visits by $9m$ with
$$
            \frac{\mu(\tau-m)}{\gamma m}
$$
in the interval is $p$ times the sum of $d_C$ over cycles
with $\lambda$ there. In particular irrational endpoints
work. No uniqueness of a cycle at a fixed fraction is needed.

## 2. Reading heights at a prescribed date

Here allow any large integer date $k$. Choose $n=\lfloor k/M\rfloor$
and $m=k+\lfloor n/\mu\rfloor$, so $m-\lfloor n/\mu\rfloor=k$
exactly. Use successive limits $k\to\infty$ at fixed $M$ and
then $M\to\infty$. This is a harmless variant of Copies since
$m/n\to M+1/\mu$ at each fixed $M$. Its proofs use only that
fixed ratio and then its growth. In particular (1) holds here
too.

In each escaping component $C$ fix one positive representative
$x_C$ once and for all. Set
$$
      a_C(k)=\log T^k x_C,\qquad
      b_C=\sqrt{m+a_C(k)}-\sqrt m,\qquad
      \nu_{k,M}=\sum_{C\ \mathrm{escaping}} d_C\delta_{b_C}.
$$
Form a **finite** subprobability measure $B_{k,M}$ by putting
mass $2^{-n}$ at the point
$$
              \sqrt{\mu(\tau-m)}-\sqrt m
$$
for each tested $Z$ with $t_*<\tau\le9m$. For finite measures
let $\mathrm d_{\rm BL}$ be the supremum of the absolute
integral of their difference against real functions bounded
by one with Lipschitz constant at most one. With
$\sigma=\gamma/(4\sqrt\mu)$,
$$
   \boxed{\quad
       \mathrm d_{\rm BL}\left(
           B_{k,M},\ p\,\nu_{k,M}*\mathcal N(0,\sigma^2)
                         \right)\longrightarrow0.
         \quad}                                                   \tag{3}
$$

There is no assumed limit for the heights. The comparison is
to the heights at the tested date, even if these vary erratically.

### Matching an arbitrary orbit in its component

For $Z$ in a fixed escaping component $C$, we claim
$$
                  \log Z_m=a_C(k)+O_{\Pr}(\sqrt n) .             \tag{4}
$$
The implicit tightness bound is independent of large $M$.
Indeed by Renewal §§3–3.1, outside arbitrarily small upper
limiting probability, $Z$ first reaches some $w$ in a fixed
finite set at time $n/\mu+O(\sqrt n)$. If $Z\in C$ then $w$
is in $C$, so it merges with $x_C$ with a finite clock
difference. For a fixed finite set these meeting dates and
differences are bounded. The log height changes by at most
one per step, since $x/2\le Tx\le2x$ for $x>0$. This gives
(4), with no regularity assumption on subsequent heights.

By (2) and (4),
$$
            \sqrt L-\sqrt{m+a_C(k)}\longrightarrow0
$$
in probability on that component, since $\sqrt{n/m}\to0$
in the successive limits. On hits,
$$
  \sqrt{\mu(\tau-m)}-\sqrt L
     =\frac{\mu}{2}\frac{\tau-m-L/\mu}{\sqrt L}+o_{\Pr}(1)
$$
by tightness and $L\gg m$. Copies (2), tested against the
indicator of component $C$ in the retained pair, gives the
normal law with variance $\sigma^2$ for this last expression
and mass $p d_C$. Convergence here holds in the bounded
Lipschitz metric, by first truncating the centered fluctuations
using tightness and then approximating the unit class of tests
on the compact interval by a finite net. Translation by $b_C$
preserves this metric even for moving centers. Summing after
finite truncation and using the window identification of §1
proves (3).

## 3. Removing the Gaussian blur

Set
$$
        \rho_k=\sum_{C\ \mathrm{escaping}} d_C
                          \delta_{a_C(k)/\sqrt k}.
$$
There is a test of the finite histogram for every prescribed
accuracy $\epsilon>0$ which estimates the integrals of
$\rho_k$ against **all** unit bounded Lipschitz tests, up to
upper limiting error $\epsilon$ in the successive limits.
This is an asymptotic statement. It has no effective threshold
for $k,M$.

Indeed let
$$
   A(b)=\frac{2\sqrt m\,r+r^2}{\sqrt k},
       \qquad r=\min(\sqrt m,\max(0,b)).
$$
This map has bounded Lipschitz constant uniformly for large
$k,M$. For each fixed $C$, $a_C(k)\le k+\log x_C$, so for
large $k$ we have $A(b_C)=a_C(k)/\sqrt k$. Thus $A$ sends
$\nu_{k,M}$ to $\rho_k$ up to vanishing variation error by
finite truncation.

Take a real even smooth compactly supported function $\chi$
equal to one at zero. With the Fourier transform convention
$\widehat g(t)=\int g(x)\exp(-itx)\,dx$, let $K_\delta$ be
the inverse transform of
$$
                  \chi(\delta t)\exp(\sigma^2 t^2/2).
$$
At each fixed $\delta>0$ this is a Schwartz function.
Convolving it with the centered normal kernel of variance
$\sigma^2$ gives $\delta^{-1}\check\chi(\cdot/\delta)$, of
integral one and absolute first moment $O(\delta)$. Let
$\widehat p$ be the square root of the first observed window
mass in (1), tending to $p>0$. For any unit bounded Lipschitz
test $f$ use
$$
       \frac1{\widehat p}
               \int \big[(f\circ A)*K_\delta\big](b)\,
                                 dB_{k,M}(b) .                    \tag{5}
$$

Use zero if the denominator vanishes. The norm and Lipschitz
constant of the integrand are bounded uniformly in $k,M,f$
for fixed $\delta$ by the $L^1$ bound on the kernel. Thus
(3) applies and cancels the Gaussian, with remaining error
$O(\delta)$ by the absolute first moment. Choosing $\delta$
small enough proves the assertion. The norms can grow very
rapidly as $\delta\downarrow0$.

For example, if a uniform upper limit of zero could be proved
for the recovered integrals of $f(s)=\min(1,\max(0,s))$
as the tolerance tends to zero, then **every** escaping orbit
would have $\log T^k x=o(\sqrt k)$. Conversely such a growth
bound gives this vanishing by dominated convergence. This
uses positivity of each $d_C$ and the bounded phase shift
between any two representatives of a component. It would
still leave slower escapes open. The total mass test in
(1) addresses those too.

[renew]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/RENEWAL.md
