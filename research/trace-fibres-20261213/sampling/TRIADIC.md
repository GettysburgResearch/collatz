# A short band of grades at a single random triadic point

**PROPOSED written theorem, source-qualified.** Use the stationary
real density f and circle densities $D_k$ of [TORSION](TORSION.md)
and [OVERLAP (4)](OVERLAP.md). The map is
$T(x)=(3^e x+e)/2$ according to parity e, also on rationals
of odd denominator. Write S for its next-odd map on odd
inputs and $L_k$ for the elapsed shortcut time through k
applications of S. At the positive odd integers put
$$
                \pi(y)=2f(y),\qquad
                \pi_*=\tfrac32\pi-\tfrac12 S_*\pi .
$$
We use the inputs of [LAW](../angle/LAW.md), and the
left-continuous density input of TORSION. The identification
of the compact landing law with $2f(y)$ also follows from
[PR 234, CROSSING §6][C] under the latter input, as recalled
in §2. All probability laws on trit units are uniform unless
specified otherwise. We take $d\to\infty$ and allow **any**
integer $h=h(d)$ with $h/\sqrt d\to\infty$.

**Theorem.** For $a\bmod3^d$ a trit unit,
$$
 \boxed{\left\|\frac1h\sum_{j=1}^h D_{d+j}(a/3^d)
       -\sum_{y>0\ {\rm odd}}\pi_*(y)\frac{L_h(y)}{2h}
            \right\|_{L^2(a)}\ \longrightarrow\ 0 .}               \tag{1}
$$
The digit depth may greatly exceed the observation length,
for example $h=\lceil\sqrt d\log\log d\rceil$ for large d.
One point is used for the whole band. The result holds also
with the individual integer labels retained, in the strong
sense of (4) below. This is different from the almost-everywhere
assertion in [SHIFT](SHIFT.md), where the point is sampled
from the continuum and the grades begin at one.

If every positive integer reaches 1, the sampled average in
(1) tends to one in mean square. If any positive integer
fails, there is a fixed $c>0$ such that the sampled average
is at most $1-c$ with probability tending to one. Indeed
$$
        L_h(y)=h\log_2 3+\log_2(y/S^h y)
            +\sum_{i<h}\log_2(1+1/(3 S^i y)).
$$
This is at most $2h+\log_2 y$, with the coefficient two
improved to $\log_2(10/3)<2$ on failures. If y reaches 1
its ratio $L_h(y)/h$ tends to two. The law $\pi_*$
has finite log moment and gives the same mass as $\pi$
to the failure set, by invariance. This proves the dichotomy.
A lower bound close to one **on a positive fraction of these
triadic points** would suffice. We have not proved that bound.

## 1. The exact observation at a point

Write $X_d=\{m/3^d:m>0\ {\rm odd}\}$ with the displayed
depth even if the numerator cancels. Use
$X_d(u)=\{m/3^d\in X_d:m\equiv u\bmod3^d\}$.
For $x\in X_d$ let $Y(x)=S^d x$, a positive odd integer.
We claim
$$
 \sum_{j=1}^h D_{d+j}(a/3^d)=
 \sum_{t\ge1}\ \sum_{x\in X_d(2^t a)}
     f(x)1_{\{L_d(x)<t\le L_d(x)+L_h(Y(x))\}}.                    \tag{2}
$$
In OVERLAP (4), sum over the signed integer endpoints and
over these grades. The odd signed start p in that formula
becomes $x=p+2^t a/3^d$. This change is bijective onto
the indicated positive grid after discarding nonpositive
x, where f is zero. The first t parities of x and p agree
since their difference is divisible by $2^t$ in the binary
integers. The grades in the specified band occur precisely
on the dates displayed. This proves (2) by nonnegative
summation.

Let $W_{d,h}(a,y)$ be the contribution to the right of
(2) from $Y(x)=y$, divided by h. In fact for each y,
$$
          \mathbb E_a W_{d,h}(a,y)
                 =\pi_*(y)\frac{L_h(y)}{2h},                      \tag{3}
$$
and the strengthening of (1) is
$$
       \left\|\sum_y\big|W_{d,h}(a,y)-
                      \mathbb E_a W_{d,h}(a,y)\big|\right\|_2
                    \ \longrightarrow\ 0 .                       \tag{4}
$$
The centering is exact even for $h=1$. We do not assert
concentration on a single grade.

## 2. Stationarity and an elapsed-time bound

Give $X_i$ the measure $\mu_i(x)=2 f(x)/3^i$. These are
probabilities and $S_*\mu_i=\mu_{i-1}$ for $i\ge1$.
Indeed the pointwise gap equation
$$
               f(y)=\tfrac13\sum_{g\ge1}f((2^g y-1)/3)
$$
follows by iterating the fair stationary equation, using
left continuity and quadratic decay. On the odd grids
each positive reverse term has the exact gap by parity.
Hence the masses are equal, tending to one by Riemann
summation. The compact interval limit in LAW agrees
with $\mu_0$ by approximation of f with step functions
on fixed compact intervals and the uniform quadratic
tail, using the interval comparison of SIGNED. In
particular the normalization here is the one in LAW.

The trit-unit restriction removes a third of the initial
mass, distributed as $\mu_{d-1}$ at its true lower
displayed depth. At the d-th odd step it has therefore
given the law $S_*\pi$. It follows that $\pi_*$ is the
exact law of Y under $\mu_d$ conditional on units. When
a is uniform, $2^t a$ is uniform at each date t, so
the inner sum weighted by f in (2) averages to half
the corresponding integral under this conditioned
law. For each x the number of dates is $L_h(Y(x))$.
This proves (3).

We need, for each fixed $q\ge1$,
$$
                  \|L_d-2d\|_{L^q(\mu_d)}\ll_q\sqrt d .             \tag{5}
$$
First a single gap at every positive depth i has tail
$O(2^{-u})$ at $G\ge u$. If $2^u\le 2\cdot3^i$ use
one numerator residue class modulo $2^u$ and sum
the quadratic envelope. Otherwise $m+3^{i-1}$ is a
positive multiple of $2^u$, so $m\gg 2^u$ times that
multiple's positive index, giving $O(3^i2^{-2u})$.
This estimate also applies to the marginal gaps of
$L_i$ by stationarity of the grid laws.

For $i$ large let $l=\lfloor i/8\rfloor$. The first i
binary digits of the start under $\mu_i$ have law
dominated by a constant times fair bits conditioned
on initial oddness. Indeed fix a residue and sum the
quadratic envelope over its progression, using
$2^i\le 3^i$. The parity dictionary has the same property.
Hence the part of $L_l$ determined before date i
has its centered q-th moment bounded by a constant
times that for l independent geometric gaps, which
is $O_q(l^{q/2})$ by exponential deviations. The event
$L_l\ge i$ has exponentially small probability by the
binomial bound. Its contribution is negligible by
Cauchy–Schwarz and the crude $O_q(l)$ bound for the
$2q$ norm from the individual gaps. Repeat at depth
$i-l$ using stationarity. The triangle inequality and
a geometric sum down to bounded depth prove (5).
Conditioning initially on units changes the bound
by at most a fixed factor.

## 3. Averages along repeated multiplication by two

For each fixed positive odd y set
$$
  A_d(u,y)=\sum_{x\in X_d(u)} f(x)1_{Y(x)=y},\qquad
  F_d(u)=\sum_{x\in X_d(u)} f(x).
$$
Both are uniformly bounded by the quadratic envelope.
For $m/\sqrt d\to\infty$ and **any** integer starting
index b we have
$$
       \left\|\frac1m\sum_{t=b+1}^{b+m}A_d(2^t a,y)
                         -\tfrac12\pi_*(y)\right\|_2\to0 .         \tag{6}
$$
To prove this let $H_d$ be the field in LAW with mark
$1_{\{y\}}$. Then
$$
                   \|A_d(\cdot,y)-F_d H_d\|_2\to0.
$$
Indeed the inputs in the sum differ from the initial
representative in $(0,2)$ by nonnegative even integers.
The tail of translates above a fixed cutoff is uniformly
small. For each fixed translate use the two arms of
[DETAIL (4)](../angle/DETAIL.md) after the common first
odd bit. The representative's low $\lfloor d/3\rfloor$
binary digits are exponentially close to uniform conditional
on oddness by counting. In the two arms the common fresh
binary input has odd slope, with bounded integer relative
offset. They join before that date with probability tending
to one. Equality of the marks follows because the grades
at a join agree, with fewer than d odds used.

By LAW the mean of $H_d$ tends to $\pi_*(y)$ and its
centered average over m consecutive rotations tends to
zero in norm. Indeed the averaging multiplier is bounded
by $\min(1,C/(m|\lambda_\chi|))$ and the limiting energy
measure in the $\sqrt d$ angle coordinate has no atom at
zero. If the limiting variance is zero this is immediate.
Also $\|H_d(2^i\,\cdot)-H_d\|_2\to0$ for every fixed i.

To remove $F_d$ from the product, fix a short block
length l and average the product over the l possible
additional shifts. This changes the original average by
$O(l/m)$ in supremum norm. Within that extra average
freeze $H_d$ at the original position at $o(1)$ cost
in norm. For the representative $x_0\in(0,2)$ the
coordinate $v=(x_0-1)/2\bmod1$ transforms under
multiplication of u by two exactly by doubling modulo one.
Indeed the new odd numerator differs from twice the
old by an odd multiple of $3^d$. Its v coordinate is
uniform on trit units divided by $3^d$. The function
$F_d$ in these coordinates is the fixed periodic
sum $\sum_{z\ {\rm odd}}f(z+2v)$, of mean $1/2$.
It is bounded and Riemann integrable by the density
input. Thus the squared norm of its centered l-shift
average tends as d increases to the corresponding
Lebesgue integral by Riemann summation. That integral
tends to zero as l increases by ergodicity of doubling.
Cauchy–Schwarz, or contraction of the outer average and
boundedness of $H_d$, now proves (6).

## 4. Replacing two moving endpoints

Fix y. In its contribution to (2) move the two endpoints
to $2d$ and $2d+L_h(y)$. The cost in norm **before**
division by h is $O(\sqrt d)$. Indeed at distance u from
either new endpoint an error requires $|L_d-2d|\ge u$.
The inner sum at one date is bounded by a constant, so
its squared norm on those inputs is at most a constant
times the probability just estimated under the conditioned
grid law. By (5) with $q=6$ its norm is
$O(\min(1,d^{3/2}/u^3))$. Sum this bound over the two
sets of distances. Since $h\le L_h(y)\le 2h+\log_2 y$,
(6) now proves the assertion of (4) for each fixed y.

For the tail over $y>Y$ use the original positive
terms. Through the window $2d<t\le 2d+2h$ their
sum divided by h has norm $O(\sqrt{\pi_*(y>Y)})$ by
the same single-date bound. Before the window pay
$O(\sqrt d/h)$ by (5). At distance u after it, a
term requires either $L_d-2d\ge u/2$ or
$\log_2 Y(x)\ge u/2$. The latter has exponentially
small tail under the conditioned grid law since
$\pi_*(y)\le\tfrac32\pi(y)\ll y^{-2}$. The total cost
there is $O((1+\sqrt d)/h)$. This proves (4) on first
letting d increase and then Y increase, with the
same control on the tail of the expectations.

[C]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/translates/CROSSING.md

## Finite verification

[Triadic.lean](Triadic.lean) imports
[Landing](../edge/Landing.lean). For the signed change of
variables in (2) it proves uniqueness of the signed lift,
oddness of the numerator and the equivalence of the two
tests on t given the two odd endpoint grades. These are
finite identities. The convergence and the analytic
inputs in this note are written arguments.
