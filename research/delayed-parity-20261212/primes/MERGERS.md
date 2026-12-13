# State agreement of consecutive squares at every date

**PROPOSED written theorem.** Sample v uniformly through X
either in the integers or among primes. Use the shortcut
map $T(2w)=w,\ T(2w+1)=3w+2$, and write $Q_n(x)$ for
the number of odd departures in n steps. A component consists
of starts whose trajectories intersect, allowing different
dates. Write $d_C$ for its ordinary density, $p_C$ for
the least period if periodic. Put
$$
   D_2=\sum_{C\text{ periodic}}d_C^2/p_C,\quad
   \gamma=\log_2 3,\quad \mu=1-\gamma/2,\quad \nu=\mu\log 2.
$$
For $x=v^2,\ y=(v+1)^2$ the following are limiting
probabilities. Agreement means $T^n x=T^n y$, and counted
agreement requires **also** $Q_n(x)=Q_n(y)$.

| n | counted agreement | agreement | maximum agreement |
| --- | --- | --- | --- |
| $\lfloor(4/3)\log X/\nu\rfloor$ | $1/3$ | $1/3$ | $1/3$ |
| $\lfloor2\log X/\nu\rfloor$ | $1/2$ | $1/2+D_2/12$ | $13/24$ |
| $\lceil14\log X\rceil$ | $1/2$ | $1/2+D_2/2$ | $3/4$ |

In **either** of the last two rows the maximum is attained
if and only if all positive starts reach 1. Indeed the only
cycle of length at most two is $(1,2)$ and every nonempty
component has strictly positive density, with sum one, by
[APPLICATIONS](../slopes/APPLICATIONS.md) and
[AFFINE](../meetings/AFFINE.md). These bounds do not give the
required lower bound on agreement. In the second row an
equivalent test asks for the frequency of agreement with
**different** odd counts to tend to $1/24$.

The inputs are [NEAR_POWERS](NEAR_POWERS.md), including
its PR 230 dependencies, [SLOPES](../meetings/SLOPES.md)
for phase matching and [SPECTRUM](../meetings/SPECTRUM.md)
for the angular estimate there. We also use ordinary
fixed-target tightness as specified below. We prove both
the critical law and the earlier fusion probabilities. Weak
convergence of normalized counts alone would leave the
exact-joining question unresolved.

## 1. Formula for all n

Use any pair $x=P_1(v),y=P_2(v)$ in NEAR_POWERS with
common degree D and difference degree E, $1\le E<D$.
The result holds also on fixed compact proportional
intervals $v\in XI$ inside the positive real axis.
Set
$$
 L=\log X,\quad s=E/\nu,\quad \tau=D/\nu,\quad
 m=\tau L,\quad \sigma=\gamma\sqrt m/(2\mu).
$$
Define
$$
 B(t)=\begin{cases}
  0&t\le s,\\
  (2/\pi)\arccos\sqrt{s/\min(t,\tau)}&t>s.
 \end{cases}
$$
For independent standard normal $Z_1,Z_2,G$ let
$$
 J(z)=\Pr\left(
 Z_1,Z_2\le z,\quad |G|<
   \sqrt{\frac{s}{\tau-s}}\frac{|Z_1-Z_2|}{\sqrt2}
                        \right).
$$
Uniformly over all integers $n\ge0$,
$$
 \begin{aligned}
 \Pr(\text{counted agreement})&=B(n/L)+o(1),\\
 \Pr(\text{agreement})&=B(n/L)+D_2 J((n-m)/\sigma)+o(1).
 \end{aligned}                                                     \tag{1}
$$
The same asymptotics hold with X replaced by v in the
date choices in the table. This follows by sandwiching
on compact proportional intervals, then restoring a small
initial fraction. Both events are increasing in n.

Here $B(t)$ is the collision probability by time
$\min(t,\tau)$ in the two-particle model of NEAR_POWERS.
Its distinct-position sublaw at time $\tau$, with both
coordinates divided by $\sqrt\tau/2$, is the law of
$(Z_1,Z_2)$ **restricted** by the displayed condition on G.
Indeed run two independent motions and retain exactly the paths
whose difference has no zero on $[s,\tau]$. Given the endpoints,
the conditional probability of survival depends only on the
standardized difference $d=(Z_1-Z_2)/\sqrt2$. For positive d
it is the conditional probability that the difference at s
is positive minus that it is negative. This is reflection
on the segment from s to the endpoint, using the symmetric
law at s. The difference at s in the same units is normal
of mean $(s/\tau)d$ and variance $s(\tau-s)/\tau^2$.
Reversing both signs for negative d proves the assertion.
In particular $J(+\infty)=1-B(\tau)$.

For consecutive squares $s=\tau/2$. To compute $J(0)$ write
$A=(Z_1+Z_2)/\sqrt2$ and $H=(Z_1-Z_2)/\sqrt2$.
The three variables A,H,G are independent standard normals.
We need $A<0$ and $|A|>|H|>|G|$, with probability
$(1/2)(1/6)=1/12$. This gives the exact critical value in
the table. The first row uses $\arccos\sqrt{3/4}=\pi/6$.

## 2. Before the critical window

Write $n_t=\lfloor tL\rfloor$. For fixed $0<t<\tau$
the joint limit of
$$
    (Q_{n_t}(P_i(v))-n_t/2)/\sqrt L,\qquad i=1,2
$$
is the two-particle model at time t. This is the path
argument of NEAR_POWERS §§2–3 stopped at t. In detail,
use the compact horizons of [COARSE §2](COARSE.md)
above t on each arm. The unconditional joint grids on
any fixed retained portions are obtained by [COARSE §4](COARSE.md)
with the auxiliary cell exponent sufficiently small for
these portions. For raw weights one may directly use (2)
there on a cover by H-intervals, choosing the auxiliary
exponent smaller than the positive margins in (8) divided
by $2A$ in that notation. The same short-total-duration
argument gives the maps of NEAR_POWERS §2. Restore the
deleted intervals with the brackets in §3 there. Here
only weak convergence is needed, so the expected widths
tending to zero suffice even when there is no late piece.
Approaching a deleted endpoint uses marginal tightness.

On the same event of high probability, linear predictions
of both states have size $X^{D-\nu t+o(1)}$ with absolute
errors at most a fixed power of L, by COARSE §2. Since
$x/y\to1$, equality of the two states forces equality of
the grades there. Thus the limiting upper bound for both
probabilities is the limiting mass on the diagonal, $B(t)$.

For the lower bound assume $s<t$ and choose $s<a<u<t$
with $t-a$ sufficiently small. For $P_*$ the common part
of degrees above E, use the single short grid of COARSE
§2 over $[a,t]$. With arbitrarily high probability both
states at $n_a$ belong to
$$
   \lfloor3^g2^{-n_a}P_*(v)\rfloor+c,\qquad
        |g-n_a/2|\le K\sqrt L,\qquad |c|\le L^F,                  \tag{2}
$$
with g their actual odd counts, for F fixed sufficiently
large and K large. This uses $E-\nu a<0$. Under the
uniform grid comparison all prospective arms have form
$3^{g-g_0}w+\lfloor3^{g-g_0}\theta_0\rfloor+c$ with
common binary tape w and trits $\theta_0$ as in COARSE.
The tape is uniform through $n_t-n_a$ bits conditional
on those trits. These bits suffice for all comparisons
of affine functions and grades. We use a simultaneous
statement for (2) to allow the actual selection to
depend on the entire tape.

At date $n_u$ the number of distinct surviving labels,
each an affine function of the unread tail together with
its effective grade, has bounded expectation in this ideal
grid, with bound depending on K and the dates. Indeed use
the packing proof of
[PR 222 (1)](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md)
at center $\theta_0$ and exponent $1/2$, as in
[PR 230, FLOW §3](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md).
The initial residual weight is polynomial, so after
$O_F(\log L)$ dates the sum of neighboring costs in grade
order has expectation $O_K(\sqrt L)$. With $\asymp L$
remaining dates to $n_u$, the scalar tails give bounded
expected number of these neighboring pairs not yet fused.
The survivor count is at most one plus that number.

Discard more than R survivors at cost $O_K(1/R)$ for
the fixed dates. Conditional on the prefix through $n_u$,
a survivor pair at grade distance $j\le\epsilon\sqrt L$
has states $y',3^j y'+c'$ for an odd affine function
$y'$ of the unread tail and a prefix-determined integer
$c'$. On the simultaneous residual event of FLOW §3,
$$
                     |c'|\le(1+3^j)L^{F'}
$$
for fixed $F'$, since the two residuals use a common
real baseline at their respective grades. Apply PR 222
(1) to every pair **observed** to satisfy these numeric
bounds, with no conditioning on future success. The
failure of counted fusion by $n_t$ costs in total
$O_{u,t}(R^2(\epsilon+(\log L)/\sqrt L))$. The residual
event itself fails with probability $o(1)$. The uniform
grid comparison transfers this assertion to the raw sample.

Thus an actual grade distance less than $\epsilon\sqrt L$
at $n_u$ suffices apart from the stated costs. Its lower
limiting probability is at least $B(u)$ by the open-set
bound. Let X grow, then $\epsilon$ decrease to zero,
R and K increase, and $u\uparrow t$. This proves both
limits for fixed $0<t<\tau$.

## 3. At and after the critical window

Pass along a sequence with $n/L\to t\ge\tau$, allowing
infinity, and $(n-m)/\sigma\to z$ in the extended reals.
Use the conditional landing proof of NEAR_POWERS §§3–4
for each of the two positive cell laws separately. We
give the details needed to retain the collision partition
and both physical clocks. All limiting errors below use
that proof's order of limits, with $\kappa\downarrow0$
last.

Let W be the vector of terminal Brownian positions
at time $\tau$ and put $U_i=2W_i/\sqrt\tau$. We can
adjoin this vector, independent of the sampled H-cell,
with the following properties up to errors tending
to zero in the successive limits.

1. On $U_1=U_2$ there is counted agreement by n.
2. On $U_1\ne U_2$, conditional in the limiting law
   on these positions, fixed component labels are
   independent draws with probabilities $d_C$. For
   a fixed periodic C choose one cycle point b as
   target. On both arms having this label, write
   $l_i,r_i$ for the time and odd count to first
   hitting b. Then
   $$
    \frac{l_i-m}{\sigma}=U_i+o_{\Pr}(1),\qquad
    \frac{r_i-m/2}{\sqrt m/(2\mu)}=U_i+o_{\Pr}(1).                \tag{3}
   $$
   The $l_i\bmod p_C$ are independent uniform residues,
   also independent of the positions in this limiting
   sublaw.
3. On distinct positions and both labels equal to a
   fixed escaping C, equality at a common date has
   vanishing probability.

Here is the construction and proof. Use
$N=\lfloor\kappa L/\log2\rfloor$ for the height exponent.
Match the finite vector of actual landing bins to those of
$$
                  q_*+\sqrt L\,W_i/\mu,\qquad
                  q_*=(D L-N\log2)/(2\nu)
$$
by maximal coupling conditional on the cell, then sample
W within its bins. This is allowed by NEAR_POWERS §§3–4,
including total variation convergence on each limiting
partition stratum. Fixed null boundaries permit integer
rounding and a terminal box truncation. The error bound
for replacing the actual bins by these ideal bins is
uniform in the fixed grid in the stated order of limits.

For each arm and selected bin, except on bad cells of
probability $O(\eta/\sqrt\kappa)+o(1)$ for bin width
$\eta$, all candidates in that cell and bin join with
**the same absolute time and effective grade** by date
$$
          t_{\max}+\lfloor N/3\rfloor
          \le (D-\kappa)L/\nu+N/3+O(\sqrt L+1)<n.                 \tag{4}
$$
The constants may depend on the bounded box. This is
the stronger joining event in [SLOPES §2](../meetings/SLOPES.md)
and [PR 230, COALESCENCE §2](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md)
used in NEAR_POWERS §4. Use a common family with both
polynomials and the common nominal $P_*$. The projected
differences from the nominal are $o(1)$, and either
adjacent crossing date at a seam is included. As in
SLOPES the count adjustment adds exactly the original
crossing grade, and time adjustment adds the elapsed
crossing date. No candidate has visited a fixed b before
the join along the compared segment. The actual prefixes
were also above b through landing with high probability.
The bad-cell bound is paid with its ideal bin probability,
summing to the same bound plus the coupling cost. On
equal positions the ideal bins coincide, proving 1.

To check (3), take a nominal representative in each bin,
given by the first grade q and first cell location $v_0$.
It starts with grade q at absolute date
$$
 j=\lfloor\log_2 P_*(v_0)+\gamma q-N\rfloor+1
$$
and state $\lfloor 3^q2^{-j}P_*(v_0)\rfloor$. Its law over
cells, for any fixed q, is dominated by a bounded multiple
of uniform on $[2^{N-1},2^N)$, uniformly in the grade.
Indeed each inverse image has boundedly many intervals
of length $O(X2^{-N})$ and each cell has mass $O(H/X)$
where $H=o(X2^{-N})$. On hits, the remaining time and
count are therefore
$$
       N/\mu+O_{\Pr}(\sqrt N),\qquad
       N/(2\mu)+O_{\Pr}(\sqrt N),
$$
by [COALESCENCE §3](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md)
or [TARGET (4)](../trace/TARGET.md) and its simple-path
correction bound. These fixed-site estimates apply to
cycle points, all coprime to 3. The same estimates hold
for the selected representative by independence of the
ideal bins and cells. The join transfers the totals
exactly, so adding j and q proves (3), with normalized
errors of order $O_{\Pr}(\sqrt\kappa)+O(\eta)+o(1)$
outside the discarded events.

For the residue assertion, apply the product-mixture
argument of NEAR_POWERS §4 **on the distinct positions
stratum**. An arbitrary fixed measurable restriction
on these positions just restricts the integrable
density being approximated. For rational c mod one, set
$f(x)=\mathbf1_C(x)e(c\,l(x))$ for the first visit time
to b on C and zero elsewhere, with $e(t)=\exp(2\pi i t)$.
It satisfies $f(x)=e(c)f(Tx)$ above b. At each ideal
rounded grade q its profile includes the factor
$e(cj)$, using the corresponding nominal elapsed date j.
By (4) this correctly tests the total phase. For a
nonzero c mod one, [SPECTRUM §3](../meetings/SPECTRUM.md)
applied as in SLOPES §3 has no retained harmonic since
$(k+c)\gamma\notin\mathbb Z$ for every integer k.
Every fixed positive Gaussian width times $\sqrt L$
used in the mixture satisfies the required variation
bound. The circle estimates give vanishing mean under
either law as in COARSE §5. Indeed the phase-adjusted
step profile has total variation $O(2^N)$ in v, with
only boundedly many wraps or date changes per q. With
trivial phase the limit is $d_C$ by NEAR_POWERS.
Multiplication of the bounded profiles and finite
Fourier inversion prove 2.

For an escaping component assign an integer h on C
with $h(Tx)=h(x)+1$. To construct it, choose a reference
forward trajectory, number it from zero and subtract
the joining time from the joining index. There is no
repeat, so this is well-defined. Use the same profile
argument for $\mathbf1_C(x)e(c\,h(x))$ with the sign
of c in the elapsed phase reversed. On distinct
positions the two residues of h modulo any fixed M
are independent and uniform given the two labels C.
Agreement entails equality of these residues. Letting
M grow proves 3.

## 4. Reading agreement on distinct positions

On distinct positions and both labels C periodic, if
both first visits have occurred by n, agreement is
equivalent to $l_1\equiv l_2\bmod p_C$. If some visit
has yet to occur but the common state is on the cycle,
that visit is within $p_C$ steps, a negligible event
by (3) and continuity. If the common state is off the
cycle then $l_1=l_2$ is necessary, also negligible on
the distinct stratum by (3). Thus 2 gives the term
$d_C^2 J(z)/p_C$.

On both visits having occurred, let a be the number
of odd departures around the cycle. Then
$$
     Q_n(x)-Q_n(y)=r_1-r_2-(a/p_C)(l_1-l_2)+O_C(1).
$$
The slope around this positive cycle is strictly less
than one by its positive affine correction. Therefore
$1-\gamma a/p_C>0$. Dividing the last display by
$\sqrt m/(2\mu)$ gives a nonzero limiting difference
$(1-\gamma a/p_C)(U_1-U_2)$ almost surely on this
stratum. Counted agreement contributes zero there.

Use 3 for escaping components, then truncate by total
component mass, as in NEAR_POWERS. This proves the
limits separately for both cell laws. The final
events depend only on v and X, so [COARSE (6)](COARSE.md)
subtracts the background and transfers the conclusions
to the original sample. The auxiliary W is no longer
needed for this subtraction.

Finally, if $n/L\to t<\tau$, monotonicity, §2 and
continuity of B suffice, including $t=0$ by an upper
bound at a small positive t. Every date sequence has
a subsequence in one of these regimes with the two
scaled dates converging in the extended reals. This
proves uniformity and (1).
## 5. Finite illustration

[check_squares.py](check_squares.py) checks block iteration
against direct iteration, then selects 512 deterministic
hash-based integer indices v in each $[2^{k-1},2^k)$.
It uses exact integer comparisons for the first and
second dates in the table, with $X=2^k$. Its last date
is $14k$, another choice in the late regime of (1).
For example at the second date it gives the following
counts out of 512.

| k | date | counted agreement | state agreement |
| --- | --- | --- | --- |
| 16 | 154 | 47 | 127 |
| 64 | 616 | 84 | 134 |
| 256 | 2467 | 128 | 173 |
| 1024 | 9868 | 177 | 208 |

Even the largest of these probes gives a counted
fraction far below the proposed limit $1/2$. The
theorem has no quantitative rate here. The data
do not estimate the limiting density of failures.
