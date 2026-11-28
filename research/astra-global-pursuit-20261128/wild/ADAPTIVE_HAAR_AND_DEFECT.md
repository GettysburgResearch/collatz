# Bounded-error adaptive Haar asymptotics and the positive terminal defect

Use the odd-input version of the [sign barrier](ADAPTIVE_SIGN_BARRIER.md).
The positive integer barrier is $H$, $\kappa$ is the first odd departure
making $K\ge H$, $D=D_\kappa$ is the raw time after completing its
gap, and $J$ is the least positive odd terminal representative. Write
$R=F_D(0)$ and $d=\log(4/3)$.
With absolute implied constants, the conclusions are

$$
 \mathbb E\kappa=\frac{\log H}{d}+O(1),\qquad
 \mathbb E\frac{3^\kappa}{J}
       =\frac{\log3}{2}\,\mathbb E\kappa+O(1),                         \tag{1}
$$

$$
 \mathbb E\left[\frac{3^\kappa}{J-R}-\frac{3^\kappa}{J}\right]
       =\sum_{\substack{v\le H\ \mathrm{positive\ odd}\\
                     v\ \mathrm{eventually\ periodic}}}\frac1v+O(1).   \tag{2}
$$

The upper half of the Haar comparison and the two-sided clock estimate
are elementary. The lower comparison and terminal-defect statements use
[Weaver 12, Theorem 11](https://rstation.ai/problems/collatz/papers/12)
as a written input for failed first passages and individual first-landing
probabilities, uniformly over ordinary odd starting octaves. For (2) we
also use the published uniform reciprocal packing bound on simple
Collatz orbit segments, as in the [cycle residue note](CYCLE_MELLIN_RESIDUE.md).
The full periodic harmonic count in (2) includes every positive cycle
basin. No value for its density is assumed.

## Mean clock to bounded error

Let $a=\log H$, $S_t=\log(1/A_t)$, and let $\sigma_b$ be its first
crossing of level $b$, starting at zero and taking $\sigma_b=0$ if
$b\le0$. Initially the first decision is odd; all later increments are
independent, bounded and have mean $d/2$. The fixed initial increment
only changes absolute constants. The elementary upper bound from the
sign-barrier note is $\mathbb E\tau\le 2a/d+O(1)$ for the raw
first crossing $\tau$ of $K\ge H$. We show
$\mathbb E[(\sigma_a-\tau)_+]=O(1)$.

The expected number of times the positive-drift walk spends in any fixed
unit strip is bounded uniformly over its position. To see this, from a
visit there take a fixed number of consecutive positive increments,
reaching a fixed distance above the strip. The subsequent walk has
positive probability never to return that far down, by positive drift
and the almost sure finiteness of its overall negative excursion.
The success probability is uniform. Count visits in trials separated
by at least this fixed number of steps and apply the strong Markov
property. The deterministic first increment costs at most one extra
visit. In particular,

$$
             \mathbb E\sum_{j<\sigma_b} e^{S_j}\ll e^b
                    \qquad (b>0).                                     \tag{3}
$$

Indeed sum over the consecutive unit strips below $b$. For
$\ell\ge0$ and $b=a-\ell>0$, if $\tau<\sigma_b$ then the sum
in (3) is at least $3H$. The probability is $O(e^{-\ell})$.
The event is empty for $b\le0$. Partition $\tau<\sigma_a$
according to whether $\max_{j\le\tau} S_j$ lies in
$[a-\ell-1,a-\ell)$, $\ell=0,1,\ldots$. On this event
$\sigma_{a-\ell-1}\le\tau<\sigma_{a-\ell}$. The $L^2$
norm of $\sigma_a-\sigma_{a-\ell-1}$ is $O(\ell+1)$.
This follows by restarting at the lower passage and using the
bounded-increment Chernoff tail for passage over a distance at most
$\ell+1$; when the lower passage is zero the same bound applies from
the start. Cauchy--Schwarz and $\sum(\ell+1)e^{-\ell/2}<\infty$
prove the assertion. Wald with bounded upper overshoot gives
$\mathbb E\sigma_a=2a/d+O(1)$. Since
$\mathbb E\kappa=(\mathbb E\tau+1)/2$, this proves the first
part of (1).

## No mass at moving binary representatives

The stopped input depth is $\gamma=D+1$. For either $r=-H$ or $r=0$,
the finite-cutoff unresolved mass is exactly

$$
 \mathbb E[X_M(r);\gamma>M]
   =\sum_{\substack{r<v\le r+2^M\ \mathrm{odd}\\\gamma(v)>M}}
                           \frac1{v-r}.                                \tag{4}
$$

Here $X_M(r)=2^{M-1}/(V_M(r)-r)$, and the positive representative
at a completed stop is the same for both shifts. At fixed $H$, the
large positive $v$ in (4) have a uniformly summable tail over $M$.
For $v\in[2^m,2^{m+1})$ occurring there one has $m\le M$.
The octave contains one full system of odd residues modulo $2^m$.
With probability $1-O(e^{-cm})$ at $m\ge C(1+\log H)$ the walk
has $S_{\lfloor m/3\rfloor}\ge\log(3H)$, then at least one odd
decision in each of the next two thirds before bit $m$. Use Chernoff
for the first event and the independent geometric tails for the
other two; moving the endpoints by two bits handles rounding. If the
barrier has not yet been crossed at the first date, the next odd
departure crosses it because all intervening steps are even. Another
odd arrival completes the input stop by bit $m$. Accordingly the
harmonic sum from the octave in (4) is $O(e^{-cm})$. The last
incomplete octave can be enlarged to the complete one for this upper
bound. Taking $M\to\infty$ now leaves exactly the fixed ordinary
sources that never stop.

Every positive ordinary trajectory has infinitely many odd departures.
Its increasing $K_t(v)$ has a limit $K_\infty(v)\in(0,\infty]$.
Equality $K_\infty=H$ still means no crossing because there are
infinitely many strict positive increments. Thus the entire unresolved
positive term is
$P_H(r)=\sum_{v>0\ {\rm odd}:K_\infty(v)\le H}1/(v-r)$.
For $r=-H$ the negative term is $\tfrac12\log H+O(1)$; for
$r=0$ it is zero.

## Uniform positive and overshoot bounds

For positive ordinary $v$ the exact relation on a prefix is
$K_t(v)/v=\prod_{j<t:b_j=1}(1+1/(3T^jv))-1$. In particular each
odd departure from $y$ enforces $K_{j+1}(v)\ge v/(3y)$. A survivor
in the octave $[H2^j,2H2^j)$ therefore never enters the odd states
below $M_j=\lfloor2^j/4\rfloor$. The cited failed-passage input
bounds its fraction by $O_A((1+j)^{-A})$ for $j$ large. Summing the
octave harmonic masses and bounding $v\le H$ directly gives

$$
  P_H(-H)=O(1),\qquad
  \sum_{v>H\ {\rm odd}:K_\infty(v)\le H}\frac1v=O(1).               \tag{5}
$$

At the crossing let $x$ be the preceding ordinary odd source and
$Y=(3x+1)/2$ its raw output. The raw negative-seed overshoot $r_*$
lies in $[0,1/2)$. Its ratio to $Y$ is also
$F_D(-H)/J$, because the remaining divisions by two are common. Hence
the difference between $\mathbb E X_\gamma(-H)$ and
$\mathbb E[3^\kappa/J]$ is the sum over stopped positive
representatives $v$ of $(r_*/Y)/(v+H)$. Each $v$ occurs at most
once, since its stop depends on its own trajectory. The terms with
$v\le H$ total $O(1)$. In octave $j$ above $H$, if $x>(1+j)^2$
the ratio is $O((1+j)^{-2})$. Otherwise, for all sufficiently large
$j$, $x\le(1+j)^2<M_j$ and all earlier odd departures exceed $M_j$
by the pre-crossing bound $K<H$. The first ordinary odd landing at
most $M_j$ is one of at most $(1+j)^2$ specified states. Equation
(35) of the cited Theorem 11 bounds the entire fraction in this
octave by $O_A((1+j)^{2-A})$. Both series are summable, so

$$
 0\le\mathbb E X_\gamma(-H)-\mathbb E[3^\kappa/J]\ll1.                \tag{6}
$$

The bounded Poisson correction from the sign-barrier note, applied
at $\gamma\wedge M$ and then using (4)--(5), yields
$\mathbb E X_\gamma(-H)=(\log2)\mathbb E\kappa
-\frac12\log H+O(1)$. Equations (6) and the clock estimate give (1).

## The ordinary positive mass seen at zero real shift

On a simple ordinary trajectory the packing bound gives
$\sum_{j:b_j=1}\log(1+1/(3T^jv))\le B$ for an absolute $B$.
Thus every escaping positive $v$ has $K_\infty(v)\le(e^B-1)v$;
every eventually periodic $v$ has $K_\infty(v)=\infty$ by repeated
positive correction. It follows from (5), discarding only a bounded-ratio
interval at the top, that

$$
             P_H(0)=\sum_{v\le H\ {\rm odd,\ escaping}}\frac1v+O(1). \tag{7}
$$

Now $X_\gamma(0)=3^\kappa/(J-R)$ exactly. Its stopped expectation
is $(\log2)\mathbb E\kappa-P_H(0)+O(1)$ by (4). Subtract the
expression from (6), and use the elementary total odd harmonic
asymptotic through $H$ to obtain (2). On dividing (2) by $\log H$
one obtains half the relative odd natural periodic density when that
density is identified as in the cycle residue note.

The bounded error in (1) continues to hold if escape exists: the shifted
positive terminal term in (5) is bounded. The corresponding unshifted
term (7) can have logarithmic size. This is an explicit source of the
difference between the adaptive comparison and the fixed-conductor one.

## A bounded extra waiting time can remove a logarithmic source-gap mass

This statement concerns $3^\kappa/(J-R)=2^D/V$, not the pure ternary
observable $3^\kappa/J$. Let $\kappa'$ be the first completed odd
gap at which the same real trajectory from $-H$ is at least one.
Until the sign stop its values are negative. At the completed sign
stop its value is in $[0,1/2)$. Two subsequent gaps equal to one take
any nonnegative real input to at least $5/4$, so independent pairs of
gaps give $\mathbb E(\kappa'-\kappa)=O(1)$ uniformly in $H$.
At this stop use the positive representative $V'$, the endpoint $J'$,
the real value $R'=F_{D'}(0)$, and $D'=D_{\kappa'}$.
The first crossing of one has real value in $[1,2)$, so the sign
argument still identifies $V'$ at both shifts and $J'$ as the least
positive odd representative. In particular $J'\ne1$.

Define an odd source to be newly unresolved if it reaches the sign
barrier but never reaches real level one. Such a source must belong
to the ordinary basin of one. Every positive cycle other than one
has all its odd states at least three. On entering it the gain
$A_{D_i}$ tends to zero by the strict lap correction, so the real
shadow $U^i(v)-A_{D_i}(v+H)$ eventually exceeds one. For a positive
escape that crosses the sign barrier, $K_\infty(v)>H$, and
$A_{D_i}=U^i(v)/(v+K_{D_i}(v))\to\infty$ by the finite correction
bound. Thus $F_{D_i}(-H)=A_{D_i}(K_{D_i}(v)-H)\to\infty$ in this
case also.

Conversely every $v$ reaching one with $v\le cH$, for an absolute
$c>0$, is newly unresolved. Choose $c$ small enough that the simple
initial trajectory up to its first hit satisfies $K_{D_i}(v)<H$,
using $K_{D_i}(v)\le(e^B-1)v$ on that segment. At and after the
first hit the real shadow is strictly below the native odd state one.
Nevertheless $K_{D_i}(v)\to\infty$, so it crosses the sign barrier.

The unresolved-mass argument (4) applies also to $\kappa'$ at fixed
$H$: the fair input octave test can reserve a final third of its bits
for a run of three consecutive odd decisions after the sign crossing.
Such a run completes two consecutive unit gaps if the preceding bit
is already odd and in all cases includes three consecutive odd
arrivals. Reserving a fourth odd bit, or a later odd arrival, also
reveals the terminal input bit. The probability of lacking a required
fixed run is exponentially small by independent disjoint blocks.
Therefore the two source-gap expectations differ by the harmonic sum
of the newly unresolved positive sources, up to $O(1)$ from the
bounded Poisson corrections and the bounded extra expected clock:

$$
 \mathbb E\frac{3^\kappa}{J-R}-\mathbb E\frac{3^{\kappa'}}{J'-R'}
    \ \ge\!\sum_{v\le cH\ {\rm odd}:\,v\to1}\frac1v-O(1).           \tag{8}
$$

The right side has leading coefficient $d_1/2$ against $\log H$, by
the ordinary relative odd natural basin density. A bounded perturbation
of the mean fair clock thus suffices for a positive logarithmic change
in the source-gap moment, even from the known cycle alone. Formula
(8) makes no such assertion about the pure ternary moment in (1).
