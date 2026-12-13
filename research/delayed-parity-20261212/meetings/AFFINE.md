# Agreement at one date for starts determined by one integer

**PROPOSED written theorem.** For each $X$ choose just one integer
$x$ uniformly from $1,\ldots,X$. Either of the pairs
$$
                   (x,5x),\qquad (x,X+1-x)
$$
has the same asymptotic simultaneous meeting law as two
independent starts at every date. More generally, the joint laws
of the actual periodic phases and first visits in the two arms
are asymptotically independent in the sense below. For the
shortcut map $T(2u)=u,\ T(2u+1)=3u+2$, set
$$
    \gamma=\log_2 3,\qquad \mu=1-\gamma/2,\qquad
    t_*=\log_2 X/\mu,\qquad s_*=\gamma\sqrt{t_*}/(2\mu).
$$
For either pair $(x,y)$,
$$
   \boxed{\displaystyle
    \Pr(T^n x=T^n y)
     =D_2\,\Phi\big((n-t_*)/s_*\big)^2+o(1),\qquad
    D_2=\sum_{C\ {\rm periodic}}\frac{d_C^2}{p_C}.}               \tag{1}
$$
Here $\Phi$ is the standard Gaussian distribution function.
A component C consists of starts whose orbits meet with arbitrary
clock offsets, $d_C$ is its natural density, and $p_C$ is the least
period of its cycle if it has one. The error is uniform over **all**
$n\ge0$. At $n=\lfloor t_*\rfloor$ the limit is at most $1/8$.
If $d$ is the density missing 1 then, writing M for this limit,
$$
       \frac d{24}\ \le\ \frac d4-\frac{5d^2}{24}
            \ \le\ \frac18-M\ \le\ \frac d4-\frac{d^2}8 .        \tag{2}
$$
Thus $M=1/8$ exactly if all positive starts reach one. The
lower bound on M that would imply this is **open**. Each
nonempty component has positive density by the inputs of
[MEET](../trace/MEET.md). For (2), the standard component gives
$(1-d)^2/8$ and all others together give at most $d^2/12$.
There is no positive fixed point and a two-cycle must alternate
odd and even with odd member satisfying $3u+1=4u$.
This is the bound in the [PR 237 description](https://github.com/GettysburgResearch/collatz/pull/237)
for independent starts. For a least failure m it gives
$1/8-M\gg 1/m$ by [GAP §3](../local/GAP.md).

The inputs are [SLOPES](SLOPES.md), including the extension of
PR 230 to two clock phases and to negative slopes, and [TARGET
§3](../trace/TARGET.md) for the one-start normal law. The
ordinary component densities also have a direct derivation from
[WEYL](../trace/WEYL.md) and [TERMINALS §5](../local/TERMINALS.md).
The latter work uses Tao's Proposition 7.3. These are written
dependencies. Finite checks cannot determine the densities.

## 1. First visits and phase independence

For $r\ge2$ use r inputs $x_i(v)$ satisfying [SLOPES (1)–(2)](SLOPES.md).
In this version take $X=aV$ in the two normalizations.
Allow arbitrary fixed positive integer targets $z_i$.
On an eventual hit let $t_i$ be the first visit time to $z_i$
and let $q_i$ count the odd departures up to that visit. Write
$\delta_{z_i}$ for the natural density of the hitting set.
Take any fixed finite quotient $G_i$ of $\mathbb Z^2$. Then
$$
 \bigg(\frac{t_i-t_*}{s_*},\ (t_i,q_i)\bmod G_i\bigg)_{1\le i\le r}
$$
with a separate nonarrival symbol on each arm converges to the
following product law. With probability $1-\delta_{z_i}$ use
the nonarrival symbol on arm i. Otherwise take a standard normal
and an independent uniform element of $G_i$.
This statement also holds for any subfamily or just one input.
It concerns first visits at fixed targets, not the law of a
random starting integer independent across arms.

Indeed testing arrivals on any subfamily with real frequencies
for the normalized times and characters of the $G_i$ gives (3)
in SLOPES with $Y=\max z_i$, using zero off the hitting sets.
The character of the quotient contributes fixed rational
frequencies $(c_i^0,b_i^0)$, and the normalized time adds
$\xi_i/s_*$ to $c_i^0$ and a constant centering phase to the
function. If any of these quotient characters is nontrivial
then $((\ell+c_i^0)\gamma+b_i^0)$ is not integral for any fixed
integer $\ell$ on that arm. Hence the joint mean tends to zero
by SLOPES, using subsequence extraction if needed.
With only trivial characters the retained modes have $\ell_i=0$,
$u_i=\xi_i/s_*$. The factors $e(u_i\log_2 y_i(v))$ differ
uniformly from $e(u_i\log_2 X)$ by $o(1)$. They cancel the
weights in the separate averages of SLOPES (4) to $o(1)$.
Those averages of the centered hitting-time characters tend to
$\delta_{z_i}\exp(-2\pi^2\xi_i^2)$ by TARGET (4) on $[1,2X]$
and $[1,X]$, subtracting. Targets divisible by three have
density zero since all their predecessors are obtained by
doublings. Fourier inversion on the fixed groups, continuity
of the Gaussian characteristic function and inclusion-exclusion
on the nonarrivals prove the assertion.

For (1) restrict first to $\epsilon X\le x\le(1-\epsilon)X$.
Both pairs satisfy (1)–(2) of SLOPES there with $a=1$ and
$V\asymp_\epsilon X$. The fixed ratio change of X leaves
the clock normalization asymptotically unchanged. Finally let
$\epsilon\downarrow0$. The same argument works for any fixed
number of nonmatching forms when one can discard vanishing
endpoint fractions this way.

## 2. A countable union on an escaping orbit

For a nonperiodic target z write $H_z$ for its hitting set and
$f_z$ for its indicator. If $z_j=T^j z_0$ escapes in component C,
$$
                     \delta_{z_j}\ \uparrow\ d_C.                 \tag{3}
$$
We justify this since natural density need not commute with
increasing unions. Set
$$
  b(x)=\frac{3\mathbf1_{x\equiv2\bmod3}}{2x-1}-\frac1{2x},
                 \qquad \nu=\mu\log 2 .
$$
For any nonperiodic z, $\sum_x b(x) f_z(x)$ has a uniform
$O_A((\log M)^{-A})$ tail above M for every A. On a dyadic
octave $[2^i,2^{i+1})$ replace $f_z$ by
$f_z\circ T^{\lfloor i/4\rfloor}$. The lost terms have hit z
at some earlier date, hence number less than $2^{\lfloor i/4\rfloor}$
by the two-predecessor bound. Apply [CURRENT §2](../harmonic/CURRENT.md)
to the resulting test. More explicitly, use [TAO (1)](../harmonic/TAO.md)
on each subinterval of length at least $2^{i/2}$, then partial
summation as in CURRENT.
Also
$$
               \sum_x b(x) f_z(x)=\nu\delta_z-1/z.               \tag{4}
$$
For a cutoff M the left side is exactly
$\sum_{Tx\le M} f_z(Tx)/x-\sum_{x\le M}f_z(x)/x$.
Use $f_z(Tx)=f_z(x)-\mathbf1_{x=z}$. The even part of the
difference with $f_z(x)$ is the reciprocal mass on $M<x\le 2M$
restricted to evens. It tends to $\delta_z(\log2)/2$ since
$f_z(2x)=f_z(x)$ off at most one point. The odd part subtracts
the analogous odd mass on $2M/3+O(1)<x\le M$, tending to
$\delta_z(\log(3/2))/2$ in magnitude. This proves (4).
Now $H_{z_j}$ increases pointwise to C. Pass to the limit in
(4) by the uniform tail, using $z_j\to\infty$ and
[CURRENT (6)](../harmonic/CURRENT.md) on C to get (3).

## 3. Simultaneous agreement

Let $n_1,\ldots,n_r$ be **any** nonnegative integer dates,
allowed to vary, and $D_r=\sum_{C\ {\rm periodic}} d_C^r p_C^{1-r}$.
The general formula is
$$
       \Pr(T^{n_1}x_1=\cdots=T^{n_r}x_r)=
          D_r\prod_{i=1}^r\Phi((n_i-t_*)/s_*)+o(1).               \tag{5}
$$
A first meeting with fixed initial delays is obtained by adding
the elapsed time to each delay, since agreement then persists.

First work on a single periodic component C. Use as common
target any one point on its cycle. By §1 the probabilities of
all arriving by the assigned dates, with $n_i-t_i$ equal modulo
$p_C$, yield the term for C. The convergence is uniform in
the cutoffs by monotonicity and continuity of the limiting
multivariate normal distribution, including its tails.
If one $t_i>n_i$ but it is within $p_C$ steps of $n_i$,
the probability tends uniformly to zero by the same result.
In all other cases with agreement but some $t_i>n_i$, the
common state must be off-cycle. The remaining times to the
first visit must then be identical, giving the exact equality
$t_1-t_2=n_1-n_2$. It has probability $o(1)$ uniformly by §1,
since the scaled difference on hits tends to a continuous law.
This also proves the periodic formula when some dates are
arbitrarily early or late.

On any escaping component C first restrict to starts hitting
$z_j$ as in §2, with fixed j. Agreement implies
$t_1-t_2=n_1-n_2$ irrespective of whether either date is after
its hit. Indeed advance both states until both are on the
reference path and use absence of repeats there. This again
has probability $o(1)$ uniformly. The cost on each arm of
requiring this hit instead of just component C tends to
$d_C-\delta_{z_j}$ by SLOPES with zero frequencies, and is
arbitrarily small by (3). Finally truncate to finitely many
components at a time, using the single-arm component probabilities
and $\sum_C d_C=1$. This proves (5), including (1).

For clocks chosen freely **after seeing** each trajectory,
a shared state exists exactly when all components coincide.
The limiting probability is then $\sum_C d_C^r$, by SLOPES
on the component indicators and the same truncation.
The distinction includes the possible escaping components.

## 4. Additional families

Under the extra hypotheses in [SLOPES §4](SLOPES.md),
all the conclusions of §§1–3 hold also for those curve families,
with X the scale of [CURVES](../slopes/CURVES.md). For instance
in that four-input example, with x uniform on $1,\ldots,X-1$
and ignoring the $o(X)$ cases $\lfloor x^2/X\rfloor=0$, all four
agree at the critical date with limiting probability
$D_4/16$. Equivalently one can keep every x and replace that
third input by $\max(1,\lfloor x^2/X\rfloor)$. Restrict to a
fixed closed subinterval as in §1 then remove the restriction.
The maximum $1/128$ holds precisely under positive Collatz.
The component-only statement for the first two inputs is
already in [APPLICATIONS](../slopes/APPLICATIONS.md).
