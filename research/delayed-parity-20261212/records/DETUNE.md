# Exactly how moving the odd-count coefficient can erase the test

**PROPOSED written theorem.** In [SHARP](SHARP.md), the record
is measured by $2^t y$ with $t=t_n(x)$ and $y=T^t x$.
Insert a factor $2^{\lambda q_t(x)}$ with $\lambda\ge0$.
An irrational fixed coefficient now gives **convergence
whether or not Collatz holds**. A rational fixed coefficient
still detects every failure. The transition occurs already
at distance of order the inverse square root of the log
radius from a fixed rational. This gives a limitation on
attempts to prove the criterion by continuity in that
parameter.

## 1. A local measure and its limits

Let $R\to\infty$ be real, $n-\lfloor R\rfloor\to\infty$
and $0\le\lambda\le K$ with K fixed. Set
$$
     c=1+\lambda/2,\quad
     \Lambda_{R,\lambda}=\sum_{x\ge1}\frac1x
       \delta_{\,t+\lambda q_t(x)+\log_2 y-R}.
$$
Here n is implicit. The mass on a compact interval is a
finite sum since $2^t y\ge x$. Write
$W=\nu d_E=\sum_{y\in\mathcal R}B(y)/y$ as in SHARP.
Convergence below is against continuous compactly
supported functions, and $du$ is Lebesgue measure.

* If $\sqrt R\,\|a\lambda\|\to\infty$ for every integer
  $a\ge1$, with distance to the nearest integer, then
  $$
                c\,\Lambda_{R,\lambda}\longrightarrow W\,du.       \tag{1}
  $$
* Suppose for a fixed reduced rational $p/d\ge0$,
  $$
    \sqrt R(\lambda-p/d)\to b\in\mathbb R,\qquad
        R-(\lambda-p/d)R/(2c)\to\tau\bmod 1 .
  $$
  Write $c_0=1+p/(2d)$ and let $G_\sigma$ be the centered
  Gaussian law with $\sigma=|b|/(2c_0^{3/2})$, taking a
  point mass at zero for $\sigma=0$. Then
  $$
     \boxed{\displaystyle
      c\,\Lambda_{R,\lambda}\longrightarrow
       G_\sigma *\sum_{y\in\mathcal R}\frac{B(y)}{dy}
                 \sum_{j\in\mathbb Z}
                     \delta_{\log_2 y-\tau+j/d}.}                  \tag{2}
  $$
  Here $dy$ in the denominator denotes the **product** of
  d and y. Under a failure this is never constant Lebesgue
  density, even for arbitrarily large fixed $|b|$. Indeed
  the atomic periodization before Gaussian convolution is
  not constant, and all the Gaussian Fourier factors are
  nonzero.

In particular if a failure exists, the condition in (1)
is necessary for that conclusion. If it fails for one a,
take a subsequence approaching one of the finitely many
relevant rationals with bounded scaled difference, then
extract both limits in (2).

For a fixed $\lambda$, take $R=m\log_2 3$ and the mass
on $[0,\log_2 3)$. For irrational $\lambda$ the answer
always tends to $W(\log_2 3)/c$. For rational $\lambda=p/d$
the answer converges **if and only if** all positive starts
reach one. In case of a failure take subsequences with
different limiting phases $\tau$ and endpoints avoiding
the atoms of (2). The mass as a function of phase is
nonconstant even up to null sets, since integrating over
an interval of irrational length kills no nonzero Fourier
mode of the periodic measure. It has at most countably
many discontinuities and phases are dense. The zero
measure case follows from (1) or (2) by subsequences.

## 2. Reducing to a fair binomial renewal

We use only the inputs of SHARP. At fixed $y\ge3$ write
$B_{t,q}(y)$ for its $B_t(y)$ restricted to grade q.
The prepending proof there gives the exact representation
$$
     B_{t,q}(y)=\sum_{a\le t}\sum_{b\le a}
                    e_{a,b}(y)\pi_{t-a}(q-b),\qquad
      \sum_b |e_{a,b}(y)|\ll_D(1+a)^{-D}                           \tag{3}
$$
for all D, with nonnegative indices and fair binomial
mass $\pi_t(q)=2^{-t}\binom tq$ taken as zero outside
range. In fact take $e_{0,0}=1$ and for $a>0$ subtract
the two half-translates of the preceding row. The proof
in SHARP §1 applied before summing grades gives absolute
summability by date, since the signed bound after partial
summation holds at each grade and there are at most $a+1$
grades. In particular $\sum_{a,b}e_{a,b}(y)=B(y)$.

At the measured date t impose the remaining root test
$y\in\mathcal R_{n-t}$, as in SHARP (7). On any fixed
compact observation interval we have
$t\le R-\log_2 y+O(1)$, so $y=1,2$ make no contribution
for large R. On $2^j\le y<2^{j+1}$ the remaining test has
length at least j. For each y the total harmonic cost in
the interval is $O(1/y)$ uniformly by (3). Indeed the
binomial renewal at $t+\lambda q$ has mass at most $2+|I|$
on any interval I since each individual path advances at
least one per step. This also handles each shifted renewal.
Thus the whole j range costs $O(2^{-0.007j})$ by RADIAL
(3). Truncate first to finitely many y. For each retained y
the remaining test is eventually exactly membership in the
infinite root set, since $n-t\to\infty$ uniformly. Now
truncate (3) to finitely many shifts by the same renewal bound.

## 3. The lattice calculation

For a continuous compactly supported f it remains to compute
$$
              \sum_{t,q\ge0}\pi_t(q)f(t+\lambda q-R+A)
$$
for $A=\log_2 y+a+\lambda b'$ with fixed $a,b'$ as in (3).
For each q the sum over t has a bounded number of possible
terms. On this support $t\asymp R$ for terms of positive
binomial mass because $0\le q\le t$ and $\lambda\le K$.
The binomial Gaussian upper bound makes the part outside
$|q-R/(2c)|\le D\sqrt R$ arbitrarily small as D grows.
Indeed $q-t/2=c(q-R/(2c))+O(1)$.
By Stirling, on that range
$$
     \pi_t(q)=\frac{2\sqrt c}{\sqrt{2\pi R}}
        \exp\left(-\frac{2c^3}{R}(q-R/(2c))^2\right)
                    +o_D(R^{-1/2}).
$$
Extend the approximating sum to all integer q and t at
the same limiting cost. For t the sum now simply
periodizes f at $\lambda q-R+A$. Approximate this
continuous periodization uniformly by trigonometric
polynomials, using the bounded Gaussian mass.

In mode k, with $e(v)=\exp(2\pi i v)$, the multiplier
after multiplying the sum by c is, by Gaussian Poisson
summation,
$$
 e(k(A-R))
      \sum_{j\in\mathbb Z}
        \exp\!\left(-\frac{\pi^2R(k\lambda-j)^2}{2c^3}\right)
                e((k\lambda-j)R/(2c)).
$$
Only zero mode survives in (1). In (2) only $d\mid k$
survives with $j=kp/d$. Its limit is
$e(k(\log_2 y-\tau))\exp(-2\pi^2\sigma^2 k^2)$,
independent of the two renewal shifts. These are exactly
the multipliers for sampling the periodized function on
the uniformly weighted d-point grid shifted by
$\log_2 y-\tau$ and the Gaussian. Undo the two truncations
to finish the proof.

Thus an estimate valid at each fixed nonresonant coefficient
might give no information at the coefficient zero needed by
SHARP. For example $\lambda=R^{-1/3}$ already gives (1).
Approaching zero at rate $R^{-1/2}$ can preserve the entire
nonconstant profile, smoothed by a fixed Gaussian.
