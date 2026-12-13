# A local law on the two integer clocks at a moving floor

**PROPOSED written theorem.** Draw x uniformly on $1,\ldots,X$.
Use the shortcut Collatz map $T(2v)=v,\ T(2v+1)=3v+2$.
Record the first date t with $T^tx\le Y$, including date
zero, and the number q of odd departures until then. Use
one extra label for failure to hit. Assume
$$
    Y\to\infty,\qquad B=\log_2(X/Y)\to\infty,\qquad
    \gamma=\log_2 3,\quad\mu=1-\gamma/2,\quad
                      \sigma=\gamma/(2\mu^{3/2}).
$$
No relative size condition on the two diverging parameters
is required. The two clocks can equally well be taken as
shortcut time t and ordinary time $t+q$, an invertible
integer change of variables. We compare **the full joint
law on the integer grid** with the following density sampled
on an oblique lattice.

Take a fair walk $S_l=l-\gamma Q_l$ from zero, $Q_l$ the
number of ones in l fair bits. Put
$$
    \lambda=\left(\inf_{l\ge1}S_l\right)_+,\qquad
    w(z,u)=\min(1,2^z)-\min(1,2^{z-u}),\qquad
    g(z)=\frac{\mathbb E w(z,\lambda)}{\mu}.
$$
For $\phi_\sigma$ the centered normal density of variance
$\sigma^2$ we claim, with $P(t,q)$ the actual clock masses,
$$
 \boxed{\displaystyle
   \sum_{t,q\in\mathbb Z}
    \left|P(t,q)-\frac{\gamma}{\sqrt B}
        \phi_\sigma\left(\frac{t-B/\mu}{\sqrt B}\right)
                             g(t-\gamma q-B)\right|=o(1).}       \tag{1}
$$
Failure to hit has probability $o(1)$. The function g is a
continuous probability density with **no real Fourier zero**.
Thus the two real coordinates in (1) tend jointly to the
product law with these densities. The second coordinate
has a fixed width even as the first clock spreads over
$\asymp\sqrt B$ values.

[QUOTIENT](QUOTIENT.md) uses (1) to decide exactly which
varying finite quotients of the clock pair become uniform.
This includes reading the arrival date alone modulo a
growing integer.

**Inputs and context.** We use [TAO (1)](../harmonic/TAO.md)
with its published input, Tao's Proposition 7.3. Compare
the two-clock concentration estimates in
[Paper 191](https://rstation.ai/problems/collatz/papers/191),
the moving thresholds discussed in
[Paper 7](https://rstation.ai/problems/collatz/papers/7),
and the smooth comparison and real source coordinate of
[Paper 18](https://rstation.ai/problems/collatz/papers/18).
[Paper 175](https://rstation.ai/problems/collatz/papers/175)
studies phases at fixed orbit minima. Here the moving floor
lets us preserve the two clocks while making the final
finite stretch a fair approximation.

## 1. Transfer up to a last short stretch

In sum norm the actual clocks are within
$O_A((\log Y)^{-A})$ for every A of the first passage of
the fair walk at
$$
                       S_t\ge B+\log_2 U,                        \tag{2}
$$
where U is uniform on $(0,1]$ and independent of the walk.
Use date zero if already above the level. We prove this
uniformly even when $0\le B<\infty$ is arbitrary.

Test the clocks by any function of modulus at most one,
also defined at failure. A state z after i steps and d
odd departures is evaluated by the test of its own first
passage with these two additions. For $z>Y$ one genuine
step gives the same evaluation with updated additions.
Write W for a current synthetic width, starting at X.
Set $R=(\log_2 Y)/100$. Until $W\le Y2^R$ use one step
of the two-branch transfer in [WEYL §1](WEYL.md), without
an oscillatory weight. More explicitly, the average with
weight $1/W$ on $1\le z\le W$ can be replaced by the
two such averages on widths $W/2,3W/2$ with equal weights,
updating the clock additions by $(1,0),(1,1)$, respectively.
For $s=\log_2(W/Y)>R$ the error is $O_A(s^{-A})$ for
every A.

Indeed small inputs $z\le Y$ cost $O(2^{-s})$. In the odd
image the boundary shift costs $O(1/W)$ and one must
remove the restriction to $2\bmod3$ with its multiplier
three. Apply TAO (1) on consecutive pieces of length
$\lfloor2^{s/2}\rfloor$ at depth $m=\lfloor s/4\rfloor$.
The test on an image point v is readable from
$(Q_m(v),T^m v)$ except for $v\le2^m Y$, since no
earlier crossing can then have occurred on the other
points. The exceptional points and last incomplete
piece have relative mass $O(2^{-s/2})$. This proves
the one-step assertion, including arbitrary additions.

In the synthetic recursion $W=X2^{-S_i}$ and d is the
grade $Q_i$. Stop at the indicated first short width.
The expected visits to each unit strip of s are bounded
as in WEYL §1. The accumulated error is therefore
$O_A(R^{-A})$ after increasing the exponent, independently
of X. One can truncate the recursion first at a finite
date and then let that date grow by almost sure stopping.
For (2) use the same synthetic prefix. The chance that
the real crossing was already made at a date strictly
before stopping is at most the expected sum of $Y/W$
at such dates, hence $O(2^{-R})$. This follows by the
union bound over the independent U. Apart from this
error the remaining real test is exactly a fresh fair
walk from real start WU with the same additions. This
also covers stopping immediately.

At the stopping width $Y\le W\le Y2^R$ evaluate the next
$l=\lceil 12R\rceil$ steps. Except at cost $O(2^l/W)$
we can couple the integer input with WU to within $2^l$
and have its l parities be iid fair, independent of U.
Partition $(0,W]$ into complete blocks of length $2^l$
and an incomplete remainder. In the block selected by
WU choose an integer independently and uniformly among
the $2^l$ integers there. The parity bijection gives the
assertion on the complete blocks. The remainder and
rounding of total mass give the indicated error, with
fresh independent bits there for the real model.

At each of these dates the integer state differs from
the corresponding homogeneous real state $WU2^{-S_i}$
using the fresh walk by at most $2^{2l+2}$, by the
one-step multiplier bound and additive term at most
$1/2$. Given the bits, the probability of a real state
within that distance of Y is $O(2^{2l+2}/Y)$ since
the state is uniform on an interval from zero, and
this probability is zero unless the interval reaches
at least $Y/2$. The union over all dates through l costs
an inverse power of Y. Finally $S_l>R$ except with
probability exponentially small in R by bounded
increments and $12\mu>1$. On this event a real passage
has occurred. This proves the comparison with (2),
including the bound on failure.

## 2. Exact fair weights

Given the first t bits, $t\ge1$, put
$z=S_t-B$ and
$$
        \lambda_t^*=\left(\min_{1\le l\le t}
                                 (S_t-S_{t-l})\right)_+ .
$$
In (2) first crossing precisely at t has probability
$w(z,\lambda_t^*)$ over U. Indeed the level must exceed
every previous value, including zero, and be at most
$S_t$. Its distribution function is $\min(1,2^{v-B})$
at v. Thus on each grade q the exact weight at t is
$$
        \pi_t(q)\,\mathbb E[w(t-\gamma q-B,\lambda_t^*)
                                           \mid Q_t=q].           \tag{3}
$$
It vanishes for $z\ge1$ and is at most $\pi_t(q)2^z$
for $z<0$.

We give the tightness details for summing a local limit.
The probability of date zero is $2^{-B}$. The date in
(2) is tight on the scale $(t-B/\mu)/\sqrt B$.
For an upper tail evaluate $S_t$ at
$\lceil B/\mu+D\sqrt B\rceil$ and use concentration.
For a lower tail one can drop $\log_2 U<-\sqrt B$
and use the maximal inequality on $S_j-\mu j$ through
$\lfloor B/\mu-D\sqrt B\rfloor$. The upper limits of
both tails tend to zero as D grows. In that window,
$z<-E$ costs $O_D(2^{-E})$ by summing (3) geometrically
over q and using $\max_q\pi_t(q)\ll B^{-1/2}$.

On fixed compact windows of both scaled time and z we
have $q/t=1/2+O_D(B^{-1/2})$ with E fixed. The last
fixed number of bits, reversed and conditioned on q,
tend uniformly to iid fair bits by sampling without
replacement. The probability that any longer suffix,
of length $l\ge m$, has score at most one is
$O(e^{-cm})$ for m large, uniformly in these windows,
by the hypergeometric Hoeffding bound and summation.
The same holds unconditionally. Since the first reversed
step bounds the positive minimum by one, we may thus
replace the conditional expectation in (3) by
$\mathbb E w(z,\lambda)$ with uniform $o(1)$ error.
Stirling's formula gives, on these same windows,
$$
 \pi_t(q)=\frac{\gamma}{\mu\sqrt B}
             \phi_\sigma((t-B/\mu)/\sqrt B)+o(B^{-1/2}).
$$
There are $O_{D,E}(\sqrt B)$ sites there. The proposed
weights outside are tight by the Gaussian and geometric
tails, since g vanishes above one and is $O(2^z)$ below
zero. This proves (1).

## 3. The continuous law and its characters

For the unrestricted reversed walk the law of $\lambda_t^*$
is that of the positive minimum through t, decreasing under
a common coupling to $\lambda$. Also $\lambda_t^*$ is the
increment of the running maximum of $S_i$. Summing and
dividing by t gives $\mathbb E\lambda=\mu$ by bounded
convergence and the strong law for the running maximum
divided by t. Write $E_0=\log_2 U$. Then $w(z,u)$ is the
density of $E_0$ convolved with Lebesgue measure restricted
to $[0,u]$. This proves that g is a continuous probability
density. In particular its Fourier transform in positive
sign at a real frequency $v\ne0$ is
$$
     \frac{\log 2}{\log 2+2\pi i v}\,
                   \frac{\mathbb E[e(v\lambda)-1]}{2\pi i v\mu},
                      \qquad e(s)=e^{2\pi i s}.                  \tag{4}
$$
It never vanishes. Indeed $\lambda$ takes both values
1 and $2-\gamma$ with positive probability. Prescribe
the first step as $+1$ in the first case, and the first
two steps as $+1,1-\gamma$ in the second. From either
minimum the walk has a positive chance of never falling
below it, by taking sufficiently many initial $+1$ steps
and using positive drift. The two values cannot both
map to one at a nonzero frequency.

Finally sums of the weights in (1) times a bounded
continuous test of the two real coordinates tend to the
corresponding integral. Truncate the tails first with
continuous cutoffs. At a fixed t the z grid is
$t-B+\gamma\mathbb Z$. Summing a compactly supported
continuous function over this grid gives a continuous
periodic function of the offset and a continuous function
of scaled time. Divide the time window into blocks of
$\lfloor B^{1/4}\rfloor$ consecutive dates, freezing its
scaled coordinate on each. Irrational rotation by
$1/\gamma$ equidistributes the offset uniformly in the
starting phase, uniformly for this compact family by
uniform approximation. Averaging over one period gives
the z integral divided by $\gamma$. The remaining time
sum is a Riemann sum. This proves the product limit.
