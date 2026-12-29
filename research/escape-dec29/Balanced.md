# Sampling the joint real and ternary law at comparable resolutions

**Explore · PROPOSED, source-qualified.** A sampling theorem for the
ordinary positive shortcut Collatz map. The analytic inputs are the barrier comparison and its interval
bound in [PR #246, Transfer §§2,4][transfer].
The argument uses both the real and ternary marks in that estimate.
See [Trit](Trit.md) for its scalar version and the reciprocal packing
argument. The torus samples in [Dynamics][dynamics] use the same joint
law and another observable. Here a fixed smooth test can detect every
escaping component, including one with arbitrarily slow growth.
Cycles make no contribution to the limiting excess. The required upper
bound for ruling out escape remains open.

## 1. Sampling rule

Use independent fair bits to compose $v\mapsto(3^e v+e)/2$,
first bit outermost. Starting at zero, take the limit in the reals
and the ternary integers, denoted by $(R,Z)$. Equivalently, with
independent gaps $\Pr(G_i=g)=2^{-g}$ on $g\ge1$, write
$$
 A_i=G_1+\cdots+G_i,\qquad
 Z_j=\sum_{i=1}^j3^{i-1}2^{-A_i}.
$$
Use $Z_j$ in both completions. Convergence follows from the strong
law and from growing powers of three. Also $\mathbb E\sqrt R<\infty$
by summing the square roots of the terms, since
$\mathbb E\sqrt{3\cdot2^{-G_1}}=\sqrt3/(2^{3/2}-1)<1$.

Put $\eta=\log_2 3$, $\delta=1-\eta/2$. Fix a Lipschitz function
$f(y,r)$ with compact support in the open half-plane $r<y$.
Use
$$
 \begin{aligned}
 I(f)&=\int_{\mathbb R}\mathbb E f(y,R)\,dy,\\
 D_{j,k}(f)&=2^{-k}\!\sum_{y\in2^{-k}\mathbb Z}
             3^j\mathbb E[\mathbf1_{Z\equiv y\ (3^j)} f(y,R)]-I(f),\\
 j_N(k)&=N+\lfloor k/\eta\rfloor,\qquad
 L_N(f)=\sum_{k\ge0} D_{j_N(k),k}(f).
 \end{aligned}                                                     \tag{1}
$$
Here $N$ is a positive integer. The two resolutions are in a fixed
ratio range at **all** sampling dates $k$,
$$
                3^{N-1}<3^{j_N(k)}2^{-k}\le3^N.
$$
The series in (1) converges absolutely for all sufficiently large
$N$ depending on the support. We prove
$$
 \boxed{\displaystyle
  \lim_{N\to\infty}\frac{L_N(f)}{N}
  =\frac{\eta}{\delta\log 2}
    \int_{(0,1]}\!\int_0^\infty
       \mathbb E f(R+v,R+(1-\kappa)v)\,dv\,d\nu(\kappa).}            \tag{2}
$$
The finite positive measure $\nu$, independent of $f$, is given in §2.
Its mass is the sum of the component masses $a_C$ in Trit (6).
It is zero precisely in the absence of positive integer escapes.

In fact every escape gives positive mass arbitrarily close to $1$ in
$\nu$. One possible **single** test for the conjectured bound
$\liminf L_N(f)/N\le0$ is any nonnegative smooth bump supported in
$r<y$ and strictly positive on $[1,2]\times[0,1/2]$. Indeed $R$ has
positive probability of being below $1/4$ by prescribing sufficiently
many initial zero bits. Then $1\le v\le 3/2$, $\kappa>5/6$ suffice.

For such smooth tests no discontinuous sampling kernel is necessary.
For instance write $f(y,r)=h(y-r)g(r)$ with both factors smooth
and compactly supported, $h$ supported strictly to the right of zero.
Use $e(u)=\exp(2\pi i u)$ and $\widehat h(t)=\int h(s)e(-ts)\,ds$.
At each $j,k$ the discrepancy is exactly
$$
 D_{j,k}(f)=\sum_{m\ne0}\widehat h(2^k m/3^j)\,
  \mathbb E\!\left[g(R)\,
    e\!\left(\frac{m[2^k Z]_{3^j}}{3^j}-\frac{2^k m R}{3^j}\right)\right].
                                                                    \tag{3}
$$
Brackets denote least residues. This is ordinary Poisson summation on
one progression with spacing $3^j 2^{-k}$. The series over $m$ is
absolutely convergent at each date. The test above can have this form.
The real frequency at fixed numerator $m$ stays comparable to
$|m|/3^N$ even as $k$ becomes arbitrarily large.

## 2. Ordinary sources

Take $T(x)=(3^e x+e)/2$ with $e=x\bmod 2$. For positive odd $x$
write $Y_t=T^t x$, $Q_t=\sum_{i<t}(Y_i\bmod2)$, and
$$
 B_0=0,\quad B_j=\min\{t:Q_t=j+1\}-1\quad (j\ge1),\qquad
 w_t=\frac{3^{Q_t}x}{2^tY_t},\quad w=\lim_{t\to\infty}w_t .
$$
Thus $B_{d-1}<t\le B_d$ exactly when $Q_t=d$.
The $w_t$ decrease weakly, multiplying by $3Y_i/(3Y_i+1)$
at odd departures. They tend to zero on eventually periodic paths.
On a simple path the reciprocal sum is finite by the packing argument
in [Trit §2](Trit.md), so $w>0$. We call such an injective path an
escape. In particular $w(Y_t)\to1$ on escape through odd states.

Use $\sigma=7/4$. Let $\mathcal T(x)$ consist of $t\ge1$ satisfying
$$
 t<\sigma Q_t,\qquad B_i<\sigma i\quad(1\le i<Q_t).
$$
It is an initial interval of dates. Call $x$ an origin when this
interval is infinite. Let
$$
 \Lambda_l(z,du)=3^l\Pr\big(R\in du,\ Z\equiv z\pmod {3^l},\
                     A_i\ge\sigma i\ (1\le i\le l)\big).
$$
For $l=0$ this is the full real law of $R$.
Uniformly for $z\in\mathbb Z_3$, $\Lambda_l(z,\cdot)$ converges to
a bounded positive measure $\Lambda(z,\cdot)$, in the sense that
on tests of supremum norm and Lipschitz constant at most one
the error is $O_b((1+l)^{-b})$ for every $b>0$.

Indeed [Transfer (4)][transfer], summed over the total clock,
gives this bound for the successive differences with real mark
$Z_l$ on all intervals. On the barrier the latter mark is supported
in $[0,C_0]$, $C_0=\sum_{i\ge1}3^{i-1}2^{-\sigma i}<\infty$.
Integration by parts gives the bounded Lipschitz assertion, with
existence of the limit by compactness. Changing the real mark to
$R$ costs exponentially little by the independent tail
$3^l2^{-A_l}R'$ and the square root moment above. The mass is the
same in the two versions and the limiting mass is $H(z)$ in Trit.
It is bounded below uniformly on units by [Trit §2](Trit.md).
For a positive odd integer $x$ the limit is supported in $[0,x)$
up to a null set. In fact $Z_l<x$ in the legal prefix, since
inverting the congruences from $x$ leaves positive odd integers at
each step. To discard the endpoint use the interval estimate
[Transfer §4 (7)][transfer].

For each escaping origin $x$ push $\Lambda(x,du)$ forward by
$$
                 u\mapsto\kappa=w(x)(1-u/x).
$$
Multiply by $w(x)/x$ and sum over those $x$ to define $\nu$.
Its total mass is $\sum_C a_C$ by [Trit (6)](Trit.md).
For summability, on $2^q\le x<2^{q+1}$ the first $q$ shortcut
parities are exactly uniform. The event $t\in\mathcal T(x)$
implies an odd fraction at least $1/\sigma>1/2$ through every
positive date up to $t$. Thus for every $c>0$
$$
 \sum_{x\ {\rm odd}}\frac{1+\log x}{x}
     \mathbf1_{\exists t\in\mathcal T(x):\ t\ge c\log x}<\infty       \tag{4}
$$
by a binomial tail. On every escaping path
$B_i-\sigma i\to-\infty$, by $w>0$ and $Y_{B_i}\to\infty$.
Last maximizers on successive tails supply arbitrarily late origins,
all units after the first odd step. They have $w(x)\to1$, so
$\Lambda(x,[0,C_0])\gg1$ proves the assertion about mass near one.

## 3. A random walk estimate

For independent fair bits in the random affine composition let
$r_k$ be the number of ones, and write the composition
$$
                b_k+a_k t,\qquad a_k=2^{-s_k},\qquad
                          s_k=k-\eta r_k .
$$
The expected visit measure $U=\sum_{k\ge0}\mathcal L(s_k)$
is bounded on all unit intervals, and its mass on $(-\infty,-L]$
is exponentially small in $L\ge0$. The negative tail follows by
$\mathbb E2^{-s_k/2}=((1+\sqrt3)/(2\sqrt2))^k$.
We will use
$$
 \sum_k \mathbb E\left[
   v_k f(b_k+v_k,b_k+c v_k)\right]
 \longrightarrow \frac{1}{\delta\log2}
           \int_0^\infty\mathbb E f(R+v,R+c v)\,dv,
 \quad v_k=2^{-s_k}Y,\quad Y\to\infty                               \tag{5}
$$
for each fixed $c\ge0$.

Here are details of the renewal estimate. The mass of $s_k$ at any
one of its lattice points $u$ is at most
$C k^{-1/2}\exp(-c_1(u-\delta k)^2/k)$ for $k\ge1$ by Stirling
in the central half of the binomial and exponential tails outside.
This gives the unit interval bound by summing over $k$.
As $h\to\infty$, $U(h+du)$ tends vaguely to $du/\delta$.
Indeed for a continuous compact test $G$ retain
$|k-h/\delta|\le L\sqrt h$, with vanishing tail as $L\to\infty$.
By Stirling each point of the translated lattice in the support
has mass
$$
 \frac{2}{\sqrt{2\pi k}}
       \exp\left(-\frac{2(h-\delta k)^2}{\eta^2 k}\right)
                 +o_L(h^{-1/2})
$$
uniformly. The sum of $G$ on $k-h+\eta\mathbb Z$ averages to
$\eta^{-1}\int G$ by irrational rotation. This averaging is uniform
in the initial phase by trigonometric polynomial approximation,
and applies with the displayed slow weights by partitioning the
retained range into blocks of length $\lfloor h^{1/4}\rfloor$.
The Gaussian sum tends to $\eta/\delta$ as $L$ then tends to infinity.

Freeze the first $l$ bits, replace $b_k$ by $b_l$ for $k\ge l$
and apply this limit to the fresh walk with $h=\log_2 Y-s_l$.
The test after $v=2^{-u}$ has an integrable exponential tail,
handled by the unit interval bound. Earlier dates contribute zero
eventually. To justify the replacement, both tests vanish unless
$v_k\le M$ for a fixed $M$ larger than the first-coordinate support.
The pointwise error is bounded by
$$
 C v_k\mathbf1_{v_k\le M}\sum_{l\le i<k} 2^{-s_i/2}.
$$
For each $i$ condition through that date. Summing the first two
factors over $k>i$ in conditional expectation costs $O_M(1)$
by the unit interval bound. Thus the total error tends to zero
with $l$ by the square root moment. Taking $l\to\infty$ proves (5).
The same argument or dominated convergence allows varying $c$
in a bounded set when $c$ has a limit.

## 4. Which part of the sampled density survives?

Fix $N$ so large that $3^{N-1}>M$. At date $k$ condition through
the first $k$ bits of the random composition and abbreviate
$a=a_k$, $b=b_k$, $s=s_k$, $j=j_N(k)$. The remaining trit depth is
$$
                   m=j-r_k=N+\lfloor s/\eta\rfloor.
$$
If $m\le0$, the sampled part in (1) vanishes. Indeed the trit
condition forces $y-b$ to be a multiple of $3^j2^{-k}$ and the
test requires $b<y\le M$. Otherwise write $y=b+aY$. Exactly the
positive integers $Y$ occur before the remaining trit test,
which is $Z'\equiv Y\pmod{3^m}$ for the fresh tail. Conditional on
the prefix the sample becomes
$$
 a\sum_{Y\ge1}3^m\mathbb E\left[
  \mathbf1_{Z'\equiv Y\ (3^m)} f(b+aY,b+aR')\right].             \tag{6}
$$
Always subtract the conditional reference integral
$\int\mathbb E f(y,b+aR')\,dy$. Its unconditional expectation is
$I(f)$.

Cut the inverse gaps of the fresh tail at the **first** minimum
of $A_i-\sigma i$, $0\le i\le m$, say $d$. For $d>0$ the first $d$
gaps inverted from $Y$ give an odd positive integer $x$, whose
ordinary trajectory to $Y$ has length $t=A_d$, grade $Q_t=d$,
and $t\in\mathcal T(x)$. This holds also for an even $Y$.
The last raw segment after the final odd departure can stop before
reaching the next odd state. The converse is exact by reversing
these segments. The prefix weight in (6) is $a3^d2^{-t}$ and the
remaining real mark is distributed with the unnormalized measure
$\Lambda_{m-d}(x,du)$. In particular the whole term for $x,t$ is
$$
 \frac{w_t}x v
   \int f\left(b+v,b+v(1-w_t+w_tu/x)\right)
                            \Lambda_{m-d}(x,du),\qquad v=aY_t .    \tag{7}
$$
For $d=0$ just use $\Lambda_m(Y,du)$ in (6).

To separate the background put $l=\lfloor s_+/(4\eta)\rfloor$.
Retain as long terms (7) those with $d>l/2$. The rest of the
sample minus the conditional reference integral has total expected
absolute value $O_f(1)$ summed over $k$, uniformly in $N$.

Here is a proof. For $s$ bounded above the claim follows by the
visit bound and negative tail in §3. Only bounded $d,t$ appear
in the short part, and $a\#\{Y\ge1:aY\le M\}\le M$.
For large $s$ compare the short part with the identical cut at
trit depth $l$ in place of $m$. At depth $l$ formula (6) differs
from the conditional reference by $O_f(a3^l)$, by a Riemann sum
on one progression for each tail. Its removed part $d>l/2$
costs $O_f(e^{-c_2 l})$, since on this event some $A_d<\sigma d$
with $d>l/2$. The ordinary gap probability is exponentially small
and the Riemann sum of the absolute test is uniformly bounded.

At $d\le l/2$ only $\Lambda_{m-d}$ changes to $\Lambda_{l-d}$.
For each fixed prefix before inversion compare the two on the
test in (6) as a function of the last real mark. Its Lipschitz
constant is at most $\operatorname{Lip}(f)a3^d2^{-t}\le
\operatorname{Lip}(f)$. The legal $Y$ form one class modulo $3^d$,
so the cost at this prefix after summing $Y$ is at most
$$
       C_f(1+l)^{-4} 2^{-t}(M+a3^d).
$$
The same estimate applies at $d=0$. Sum $2^{-t}$ over prefixes at
one depth for at most one, and then sum over $d\le l/2$.
All errors are summable by the unit interval bound. This proves
the asserted $O_f(1)$ estimate for the discarded background.

## 5. The time cutoff

For a retained term there are three necessary inequalities
$$
    s\ge\eta(d-N),\qquad s\ge\log_2(Y_t/M),\qquad s<8\eta(d+1).
$$
The last one follows from $d>l/2$. Since $Y_t\ge2^{-t}x$ and
$d\le t$, they imply $t\ge c\log x$ for large enough $x$
with an absolute $c>0$. By the unit interval bound, summing the
absolute expectation of (7) over $k$ for fixed $x,t$ costs at most
$$
     C_f\frac{w_t}x\min(1,Y_t2^{-\eta(d-N)})
        \le C_f\min(1/x,2^{\eta N-t}).                           \tag{8}
$$
Sum over $t$ and use (4) for large $x$. This proves absolute
convergence for (1) and gives a summable majorant after division
by $N$.

For each fixed $x$ the contribution beyond $t=\eta N$ is $O_f(1)$.
Starts with finite $\mathcal T(x)$ disappear in the normalized
limit. The same is true on a periodic tail by the first bound in
(8) and $w_t\to0$. Now take an escaping origin and let both
$t$ and $\eta N-t$ tend to infinity. In (7) restrict
$\epsilon\le v\le M$. The cost of the other values summed over
$k$ is $O_f(\epsilon/x)$ by the visit bound. On the retained range
$$
             m-d=N+\left\lfloor
                 \frac{\log_2(x/w_t)-t-\log_2 v}{\eta}
                       \right\rfloor\longrightarrow\infty.      \tag{9}
$$
This is where the ratio of resolutions in (1) is used. The cutoff
is on **raw shortcut time**, with no assumption on the speed of
the escape. Also $d>l/2$ holds eventually since
$s=\log_2(x/w_t)+\eta d-t-\log_2 v$.
By §2 replace $\Lambda_{m-d}$ by $\Lambda$, then $w_t$ by $w$.
Both errors tend to zero after summation over $k$ by the visit bound.
Restore the small values of $v$ at the same cost and let
$\epsilon\downarrow0$. Apply (5) with $Y=Y_t\to\infty$ and
$c=1-w+wu/x$. The limit at one such date $t$ is
$$
 \frac{w(x)}{x\delta\log 2}
  \int\!\int_0^\infty
    \mathbb E f(R+v,R+(1-w+wu/x)v)\,dv\,\Lambda(x,du).
$$
The uniform bound (8) lets us average this two-sided interior
limit over $1\le t\le\eta N$. Sum over $x$ by (4) to obtain (2).

**Open step.** An $o(N)$ upper bound in (1) for one positive test
as in §1 would exclude every escape. The proof gives only $O(N)$.
In (3) decay at individual numerators would still leave a sum over
order $3^N$ frequencies in a bounded real-frequency interval.

## Bounded replay

Run `python -X utf8 -B research/escape-dec29/check_balanced.py`.
It compares the trit progression in (1) with positive ordinary steps
and the barrier in (6)–(7), separately for each possible first minimum.
It also checks (9) after exponentiation. The finite experiment uses
$N=3,4$, $0\le k\le5$, truncates each remaining gap to
$1,2,3$ with the original weights, and sets the tail after those gaps
to $1/11$ in both coordinates. These are algebraic checks on finite
prefixes. They do not test convergence or the imported estimates.

[transfer]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/TRANSFER.md
[dynamics]: https://github.com/GettysburgResearch/collatz/blob/6f6fdfc792ac1f60a637e336feb496280e5c83a9/research/pointwise-20261212/grid/DYNAMICS_SOLENOID.md
