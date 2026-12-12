# Moving displacements and the dates of count excursions

**Proposed written theorem, source-qualified.** For Haar binary x and
an integer $h\ne0$ use the shortcut $T(2z)=z$, $T(2z+1)=3z+2$ and
the odd count $Q_i$. Write
$$
 \begin{split}
 D_i&=Q_i(x+h)-Q_i(x),\\
 \sigma&=\inf\{i:D_i=0,\ T^i(x+h)=T^ix\},\\
 a_i(h)&=\Pr(D_i=0,\ D_{i+1}\ne0),\qquad
 H(h)=\lim_i\mathbb E|D_i|=\sum_{i\ge0}a_i(h).
 \end{split}
$$
Thus $a_i$ measures the launches of positive excursions of the
absolute gap. The last identity follows by the conditional drift
of the absolute gap. In particular $H(h)\ge1$ by the first mixed
departure at date $v_2(h)$. We use
[SPECTRUM §1](SPECTRUM.md), including its bounds on H,
and [PR 231, PAIR](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/PAIR.md)
and [CLOCK](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/CLOCK.md).
See also [RANGE §1](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/RANGE.md)
for the coupling after a first tie.

Put $\lambda=\log2-\tfrac12\log3$ with natural logarithms.
For $0<\eta<\lambda$ fixed take
$m=\lfloor(1-\eta/(2\lambda))n\rfloor$. Then uniformly over
$0<|h|\le\exp((\lambda-\eta)n)$ we have
$$
 \boxed{\quad
 \Pr(\sigma>n)=(1+o(1))\frac2{\sqrt\pi}
                    \sum_{0\le i<m}\frac{a_i(h)}{\sqrt{n-i}}
              \asymp_\eta \frac{H(h)}{\sqrt n}.
 \quad}                                                          \tag{1}
$$
Also $\sum_{i\ge m}a_i(h)=o(H(h))$. If $\log(2+|h|)=o(n)$,
$$
 \Pr(\sigma>n)\sim \frac{2H(h)}{\sqrt{\pi n}},\qquad
 \mathcal L(|D_n|/\sqrt n\mid \sigma>n)
                  \Longrightarrow 2z e^{-z^2}1_{z>0}\,dz.       \tag{2}
$$
These relative conclusions allow $H(h)$ far smaller than
$\sqrt{\log(2+|h|)}$. For larger displacements in (1) the mixing
parameter in the Rayleigh law is the remaining fraction of time
since launch. The same dates appear in the spectral projection of
[DYADIC_SPECTRUM](DYADIC_SPECTRUM.md).

## 1. The gap during a single excursion

Start the counted pair of PAIR at gap one with an arbitrary
integral offset, and kill its gap Y at the first return to zero.
Uniformly in that offset,
$$
 \sqrt j\,\mathbb E[1_{Y_j>0}f(Y_j/\sqrt j)]
       \longrightarrow
       \frac4{\sqrt\pi}\int_0^\infty f(z)z e^{-z^2}\,dz              \tag{3}
$$
for any continuous f of at most polynomial growth. This remains
true along sequences of functions converging locally uniformly
with a common polynomial bound.

Here is a derivation from CLOCK §3. Couple with a simple symmetric
walk X from one, killed on hitting zero, using the signs at the
mixed departures, and continued with fresh signs if needed. For
fixed $0<\epsilon<1/4$, outside probability $O_A(j^{-A})$ for
each A, the number of jumps up to the earlier of death and j
differs from half that elapsed time by at most $\epsilon j$.
In particular
$$
       1_{X_{j_+}>0}\le1_{Y_j>0}\le1_{X_{j_-}>0},\qquad
       j_\pm=\left\{\begin{array}{ll}
       \lceil(1/2+\epsilon)j\rceil &(+),\\
       \lfloor(1/2-\epsilon)j\rfloor &(-).
       \end{array}\right.
$$
On survival Y is the walk at some index between those bounds.
The difference of the two walk survival probabilities is
$O(\epsilon/\sqrt j)+o(j^{-1/2})$ by reflection. Given survival
at $j_-$ the expected maximum fluctuation of the killed walk
from its value there up to $j_+$ is $O(\sqrt{1+\epsilon j})$
by the martingale maximal inequality. Thus for bounded Lipschitz
f one may use the walk at $\lfloor j/2\rfloor$ instead of Y
in (3), at cost $O_f(\sqrt\epsilon)+o(1)$ after scaling,
by bounding both fluctuations on the event of survival at $j_-$.
Send $\epsilon$ to zero.

For $k=\lfloor j/2\rfloor$, the walk mass at integer $v>0$ by
reflection is
$$
 p_k(v-1)-p_k(v+1)=\frac{2v}{k+v+1}p_k(v-1)
$$
where $p_k$ is the mass function of a free walk from zero.
Stirling on the parity lattice of spacing two gives precisely (3)
on compact intervals. For tails, the probability of reaching
height $u\ge2$ by j is at most
$C u^{-1}\exp(-c_1 u^2/j)$ for either killed process.
Indeed optional sampling at $\lceil u/2\rceil$ costs at most
$2/u$ and the remaining distance is controlled by the maximal
Azuma inequality for bounded martingale increments, with a change
of constants for $u<4$. The same argument for the absolute gap
of the original pair uses its submartingale bound $H(h)$ in
the first step and the signed martingale thereafter:
$$
 \Pr\{\max_{i\le j}|D_i|\ge u\}\ll
              (H(h)/u)\exp(-c_1 u^2/j)\qquad(u\ge1).              \tag{4}
$$
These tails justify truncation, polynomial growth and approximation
in (3). In particular
$\mathbb E |D_j|^p\ll_p H(h)j^{(p-1)/2}$ for $p>1$.

## 2. A formula at every displacement

For continuous f with $|f(z)|\le C z^2$ and any integer $h\ne0$,
uniformly as $j\to\infty$,
$$
 \begin{split}
 \sqrt j\,\mathbb E f(|D_j|/\sqrt j)
    &=\sum_{i<j}a_i(h) K_f(1-i/j)+o(H(h)),\\
 K_f(v)&=\frac4{\sqrt{\pi v}}
          \int_0^\infty f(\sqrt v\,z)z e^{-z^2}\,dz
                              \qquad (0<v\le1).
 \end{split}                                                      \tag{5}
$$
Indeed each nonzero gap at date j belongs to a unique excursion
launched at some $i<j$. Conditional on the prefix through that
departure the lower-grade arm is fresh Haar and the gap until
return is as in (3), with an offset fixed on the prefix. For
$1-i/j\ge\epsilon>0$ apply (3) at age $j-i-1$, uniformly by
subsequences. For the remaining terms the probability-weighted
cost **per unit launch mass** is $O(\sqrt{1-i/j})$ on both sides,
by the killed second moment bound from §1 and direct integration.
Sum and let $\epsilon$ decrease.

## 3. After sufficient time the remaining launches cost little

Put $P_j=\Pr(\sigma>j)$, $H=H(h)$. For every fixed
$0<\beta<\lambda$ and all $0<|h|\le e^{(\lambda-\beta)j}$,
$$
        P_j\ll_\beta H/\sqrt j,\qquad
        0\le H-\mathbb E|D_j|\ll_\beta \sqrt H\,j^{-1/4}.         \tag{6}
$$
To see this, at a prefix of length i write the two states in
increasing grade order as $y,3^k y+b$ and put $U_i=|b|/3^k$.
The lower state y is fresh Haar conditionally. The affine expressions
of SPECTRUM §1 give
$$
           U_i\le |h|\,3^{Q_{\rm low}}2^{-i}+E_{1,i}+E_{2,i},
$$
where $Q_{\rm low}$ is the lower grade and the E's are the
nonnegative affine intercepts. For some $0<p<1/2$ depending
only on $\beta$ we have $\mathbb E U_i^p\ll_\beta1$ whenever
$(1-\beta/(2\lambda))j\le i\le j$. Indeed $Q_{\rm low}$ is
bounded above by the grade of the first arm, so the contribution
of the first term to the p-moment is bounded by
$$
      \exp(p(\lambda-\beta)j)
      \left(2^{-p}\frac{1+3^p}{2}\right)^i .
$$
The logarithm of the base is $-p\lambda+O(p^2)$.
The intercepts have uniformly bounded square-root moments.

At $i=\lceil(1-\beta/(2\lambda))j\rceil$ apply PAIR (1) with
exponent p conditional on the prefix. As $\mathbb E k\le H$
this gives the first bound in (6). At date j the expected future
increase of the absolute gap is conditionally at most
$C_\beta(1+U_j^{p/2})$ and vanishes on fusion. For $k>0$ indeed
there is no conditional drift up to the next grade tie. At the
tie with integral offset b' the expected remaining cost is at
most $H(b')\ll_\beta1+|b'|^{p/2}$. The expectation of $|b'|^{p/2}$
is bounded by PAIR (4) with exponent $p/2$. For $k=0$ use the
same bound directly. Apply these estimates at a finite cutoff
and pass to the limit. Cauchy–Schwarz on the live event now proves
the second line of (6).

## 4. The late survival law

At m in (1) the conclusions of (6) and the moment bound for
$U_m$ hold with $\beta=\eta/3$ for all large n. In particular
the total launch mass at or after m is $o(H)$. Let $\tau$ be
the first grade tie at or after m, including m if tied.
For $l\ge m$,
$$
    \Pr(\tau>l)=
          (1+o(1))\frac2{\sqrt\pi}\sum_{i<m}
                         \frac{a_i(h)}{\sqrt{l-i}}               \tag{7}
$$
uniformly for $l-m\gg_\eta n$ and $l\le n$. This event requires
a single excursion launched before m to survive through l.
Use CLOCK (1) at gap one and age $l-i-1$, equivalently (3)
with constant test.

On $\{\sigma>m\}$ the conditional tail of the delay from
$\tau$ to fusion past any $u\ge1$ is bounded by
$C_\eta(1+U_m^{p/2})/\sqrt u$, by PAIR (4) followed by PAIR (1)
with exponent $p/2$. For a fixed $0<\epsilon<\eta/(4\lambda)$
and $u=\lfloor\epsilon n\rfloor$,
$$
 \Pr(\tau>n)\le\Pr(\sigma>n)\le
       \Pr(\tau>n-u)+O_\eta(\sqrt{P_m/u}).
$$
The error is $o_\epsilon(H/\sqrt n)$ by (6) and $H\ge1$.
The main sums in (7) differ by a relative $O_\eta(\epsilon)$.
Let $\epsilon$ decrease to prove (1). In particular the event
$\{\sigma>n,\ \tau\le n\}$ has probability $o(H/\sqrt n)$.

Thus for bounded continuous f one also gets
$$
  \sqrt n\,\mathbb E[1_{\sigma>n}f(|D_n|/\sqrt n)]
     =\sum_{i<m} a_i(h) K_f(1-i/n)+o(H)                           \tag{8}
$$
by (3) on those same excursions, now with the remaining fraction
bounded below. If $\log(2+|h|)=o(n)$, (6) shows that the
fraction of launch mass after $\epsilon n$ tends to zero for
every fixed $\epsilon>0$. Equations (1) and (8) give (2).
In this case the survival order and the constant require only
$H(h)$, including at displacements whose launch dates are sparse.

These statements control binary Haar pairs. They do not bound
the fusion time of each ordinary pair individually.
