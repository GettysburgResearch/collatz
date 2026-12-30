# The straight cutoff and the cost of removing the odd correction

**Explore · PROPOSED · source-qualified.** On the shortcut
$T(2u)=u$, $T(2u+1)=3u+2$ write $Q_t$ for the number of odd
departures. Fix a nonempty union F of components disjoint from
the basin of 1. Thus $x\in F$ if and only if $Tx\in F$.
Write $M=\min F$, $d(x)=3\mathbf1_{x\equiv2\bmod3}-1$,
$Z_F(s)=\sum_{x\in F}x^{-s}$ and $\nu=\log(2/\sqrt3)$.
Use ordinary increasing order at exponent one.

The following estimate is uniform in F **and** in $0<h\le1$.
The implied constant depends on the estimates of [PR 237, Tao §4][tao].
$$
 \boxed{\quad\frac{Z_F(2+h)}{Z_F(1+h)}\ll \frac hM .\quad}       \tag{1}
$$
This improves the trivial $1/M$ by the factor h, even when
F and M vary with h. There is a corresponding estimate for the
unweighted trit under the tilted probability $x^{-s}/Z_F(s)$.
For $s=1+h$ put $b_s=3^{s-1}2^{-s}$, $c_s=2^{-s}+b_s$.
Then
$$
 0\le \frac{1-c_s}{b_s}
       -\frac{\sum_{x\in F}d(x)x^{-s}}{Z_F(s)}
       \ll h/M .                                                \tag{2}
$$
In particular the main term is $2\nu h+O(h^2)$ at zero.
This is a *relative* estimate near the harmonic exponent.
At fixed exponents compare [PR 253, Pressure][pressure].

Let $p_F$ be logarithmic density. The exact uncorrected value
at exponent one is
$$
 D_F=\sum_{x\in F}\frac{d(x)}x
   =2\nu p_F-2\sum_{x\in F,\ x\ {\rm odd}}\frac1{x(3x+1)}
   =2\nu p_F\big(1-O(1/M)\big).                                \tag{3}
$$
Thus the sign is positive on every such union with sufficiently
large minimum, uniformly even for arbitrarily small densities.
Our argument supplies **no numerical verification** that the
known floor for failures exceeds the threshold in this statement.

## 1. Record cones at varying exponents

Use the strict cones of [PR 237, Tao §4][tao] with integer score
$D_t(x)=11t-20Q_t(x)$. The disjoint partition and bounded overlap
below follow [PR 231, Record cones §6][cones] and
[PR 237, Fibres §2][fibres]. We detail the uniform dependence
on the exponent. Put
$$
 K=\{z\in F:\ D_j(z)\le0\ \text{for every }j\ge1\}.
$$
For $x\in F$, all states are at least 3 and hence the multiplier
of an odd departure is at most $(10/3)/2$. Consequently
$\liminf Q_t(x)/t\ge\log2/\log(10/3)>11/20$ and $D_t(x)\to-\infty$.
Cut at the first global maximum of $D_t$, including time zero.
Then $z=T^t x\in K$ and the score on each nonempty suffix
of this prefix is strictly positive. Conversely every such path
to a point in K realizes the first maximum. This proof works for
cycles as well as for escape.

Write $r=3^{11/20}/2<.915$, $C=1/(2(1-r))<6$. For a path of
length t into z with the strict suffix condition and odd count j
put $R=2^t/3^j\ge r^{-t}$. Then
$$
                   R(z-C)\le x\le Rz .
$$
In fact every odd step contributes an additive $1/2$ times the
multiplier of the remaining suffix, bounded by half the
corresponding power of r. At each t,j there are at most $7R$
choices of x. Since $M>12$ by direct iteration, $x\ge Rz/2$.
For $1<s\le2$ we obtain
$$
 Z_F(1+s)\le 56\sum_{t\ge0}(t+1)r^t
          \sum_{z\in K}z^{-1-s}
       < 7800 M^{-1}\sum_{z\in K}z^{-s}.                         \tag{4}
$$

Every z in K is odd. Its successor $u=Tz$ is a unit modulo 3,
$u\le2z$, and the score starting from u never exceeds 9. The
strict cones ending at these u, including the length-zero paths,
are contained in F and overlap at most ten times. Indeed for
a fixed start the selected end dates are strict score records.
After the first selected date their integer scores increase by
at most nine in total. Also $z\mapsto u$ is injective here.

By the uniform convergence and positivity in [Tao §4][tao] there
are absolute $a>0$ and $t_0$ such that at every such u, every
$t\ge t_0$, the strict row has $\sum 1/R\ge a$ over its inputs.
In that row $x\le Ru\le 2^t u$, so
$$
 10Z_F(1+h)\ge
       a\sum_{z\in K}(Tz)^{-1-h}\sum_{t\ge t_0}2^{-ht}
      \gg h^{-1}\sum_{z\in K} z^{-1-h}.                          \tag{5}
$$
The constant can lose $2^{-t_0}$ but is independent of h and F.
Together (4) and (5) give (1).

## 2. The trit and the limit of the finite sum

Count parents with their actual weights. Exactly,
$$
 b_s\sum_{x\in F}d(x)x^{-s}
  =(1-c_s)Z_F(s)-\sum_{x\in F,\ x\ {\rm odd}}
                      [x^{-s}-(x+1/3)^{-s}].
$$
Each bracket lies between zero and $(s/3)x^{-1-s}$.
This proves (2). [PR 237, Current §§2–3][current] gives the
ordered convergence and existence of positive $p_F$ as well
as the first equality for $D_F$ in (3). Alternatively pass
to $h\downarrow0$ using Abel convergence of the trit sum and
$h Z_F(1+h)\to p_F$ by partial summation on the log scale.
Inequality (1) gives $Z_F(2)\ll p_F/M$, proving the error estimate.

Take for F the full failure set if nonempty. Then
$$
 \lim_{t\to\infty}\ \sum_{\substack{1\le x\le2^t\\ Q_t(x)\ge.63t}}
                      d(x)/x=D_F.                               \tag{6}
$$
For empty F the limit is zero. This is the uniform tail estimate
[Binary (12)](../counts/Binary.md) and eventual agreement on
every fixed x, as in [Split §1](../counts/Split.md). The same
argument applies to each of the three separate regions of Split
and the corresponding F, taking the region as the entire test.
In particular, along a sequence of nonempty such regions with
minima tending to infinity the ratio of the limiting value to
$2\nu p_F$ tends to one.

Neither (2) nor (6) implies the required upper on the trit.
A one-date sign rule already fails for the straight cutoff in (6).
At $t=4$ the selected inputs are $7,9,11,14,15$, giving $2/495$.
The checks in [check_mass.py](check_mass.py) concern only finite identities.

[tao]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/TAO.md
[cones]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md
[fibres]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/FIBRES.md
[current]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/CURRENT.md
[pressure]: https://github.com/GettysburgResearch/collatz/blob/770dc7a3deeadf5bb3620dec50860d8a7e45462f/research/hankel-disagreement-20261221/PRESSURE.md
