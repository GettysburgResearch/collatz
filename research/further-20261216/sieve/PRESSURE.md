# Primitive Fourier lifts for expanding blocks of unbounded length

**PROPOSED written theorem, source-qualified.** We use the
relative entropy and infinite-measure arguments of PR 231,
especially [Finite][F] and [Clocked][C], as specified in
§§4–5, and the Subspace Theorem in the form used by
[Cuts §1][U]. We adapt [Pressure][P], [Clocks][K] and the
powers in [Masks][M]. A fixed length and a finite alphabet
are not assumed for the blocks.

The case needed here admits a **first moment over clocks**.
This simplifies passage to the limit at sparse jumps. There
is no need to estimate a second contribution to the divergence
from how clock strings are selected by the jump dates.

## 1. The statement

Use exactly the clock, path and probability hypotheses in
[Gaps §1](GAPS.md), and put $M_t=2^{k(t)}$, $Q_t=3^{q(t)}$.
For each symbol $t$ take an integer digit list $\mathcal D_t$
of size $d_t$, distinct modulo $M_t$, with digits of absolute
value at most $e^{C k(t)}$. Take $\{0\}$ at grade zero.
Let $0<\alpha\le1$ and take continuous functions $s_t$ on
the circle with values in $[0,1]$ and $s_t(0)=1$. For at
least one symbol suppose $s_t(x)=1$ implies $2^j x=0\bmod1$
for some fixed $j\ge0$. Put
$$
       f_t(x)=\left|d_t^{-1}\sum_{D\in\mathcal D_t}e(Dx)\right|^2,
          \qquad w_t=(f_t s_t)^\alpha,\qquad e(u)=e^{2\pi i u}.
$$
Assume
$$
   \sum_t \pi_t Q_t d_t^{-\alpha}<1,\qquad
   \sup_x\sum_{Q_t y=x\bmod1}w_t(y)
               \ \le\ C\pi_t^{-1+\delta}\quad(\delta>0).         \tag{1}
$$
We can decrease $\delta$ so that $\delta<1$.

Under the product law of $n$ clocks define
$$
 Z_n=\sum_{(x_i)}\prod_{i=0}^{n-1}w_{t_i}(z_i)
$$
over lifts with $x_0=0,\ x_1\ne0,\ Q_{t_i}x_{i+1}=M_{t_i}x_i
\bmod1$. Use representatives in $(-1/2,1/2]$. The digit phase $z_i$ is the unique circle element satisfying
$$
                 Q_{t_i}z_i=x_i,\qquad M_{t_i}z_i=x_{i+1}
                        \pmod1 .
$$
These equations are compatible by the lift relation and
uniqueness follows by coprimality. In particular, the weight
is evaluated before multiplying by $M_{t_i}$. This convention
keeps the same clock on both sides of the lift equation for
variable durations. The conclusion is
$$
             \boxed{\mathbb E_{\pi^n} Z_n\ll_A(1+n)^{-A}
                             \quad\text{for every }A>0.}          \tag{2}
$$
Section 3 of [Regeneration](REGEN.md) verifies (1) in the
application.

## 2. The variational bound

As in [Gaps](GAPS.md) let $\mathbb E$ with no subscript refer
to any finitely supported joint law on clocks and admissible
lifts. Use $l_i$ for the integer labels, $J$ for the number of
nonzero labels, $B=\mathbb E J$ and $K$ for the sum of causal
clock divergences given both pasts. Write $\mu$ for the clock
marginal. Consider the functional
$$
 \mathcal V=H(\text{labels}\mid\text{clocks})
       +\mathbb E\sum_i\log w_{t_i}(z_i)
       -D(\mu\Vert\pi^n).
$$
We permit $-\infty$ when a weight vanishes. By the entropy chain
rule in the order clock then label,
$$
 \mathcal V=\sum_i\mathbb E L_i,\qquad
 L_i=\sum_{t,l} p_{t,l}\log\frac{\pi_t w_t(y_{t,l})}{p_{t,l}},
                                                                    \tag{3}
$$
where the probabilities are conditional on both pasts,
$y_{t,l}$ is the corresponding digit phase for
$x_{i+1}=(M_t x_i+l)/Q_t$ and only legal choices are used.
It depends continuously as a circle element on the two phases
for fixed clock, by Bézout's identity.
Equivalently $L_i$ is the conditional label entropy given the
current clock, minus the conditional clock divergence, plus
the conditional mean log weight. The supremum of $\mathcal V$
is $\log\mathbb E_{\pi^n}Z_n$ by the finite Gibbs identity
and approximation by finite subsets, also under a restriction
to any subset of the paths. The expectation is finite since
$\sum_t\pi_t^\delta<\infty$ and (1) bounds a single step.

For the label entropy at fixed clock plus the conditional log
weight use a comparison code. Put mass $(1+R_i)^{-2}$ on the
nonzero labels, distributed proportionally to $w_{t_i}$,
and the rest on zero, allowing unused mass. Here $R_i$ is the
depth of [Gaps](GAPS.md). By (1), (3), and Gaps (4),
$$
 \mathcal V\le -K+O(B)+
       \mathbb E\sum_{\rm jumps}
           (2\log(1+R_i)+(1-\delta)c(t_i)).
$$
Apply Gaps (7) with $\lambda$ sufficiently close to one and
then Gaps (1) with small $\epsilon$. For constants $c,C>0$
this gives
$$
          \mathcal V\le C(B+\log(n+1))-c K.                      \tag{4}
$$
The claim needed for (2) is
$$
          B\ge C'\log(n+1)\quad\Longrightarrow\quad
                       \mathcal V\le -c' B                       \tag{5}
$$
for some $c',C'>0$. If false take a sequence with
$\log(n+1)=o(B)$ and $\mathcal V\ge-o(B)$. Then $K=O(B)$
by (4).

## 3. Passing to the jump limit

An item is a jump with the following zero steps up to the next
jump or the horizon. Average the two-sided lists of items seen
at each jump and divide by $B$, padding missing items arbitrarily.
Record the clocks, phases and labels at each step. The end effects
on any fixed window of items have probability $O(1/B)$ with
a window-dependent constant. The expected duration of the
jump step and the expected log of one plus the following gap
duration are bounded by [Gaps (1)](GAPS.md). This gives tightness
on the disjoint union over finite item lengths, durations and
symbol strings, since phases can be recorded in $[-1/2,1/2]$.
It gives tightness of each fixed shift of the items by counting
over the same jumps. Extract a limit on two-sided item sequences.
It is invariant by telescoping. The lift equations and consistency
of phases persist, as do the moment bounds by truncation.

Form a tower of height the **number of clock steps** in each
item, with measure $m$ counting those steps over the limiting
item probability space. It is invariant under the single-step
shift, with jump cross section $E$ of measure one. Every path
visits $E$ in both directions infinitely often. The resulting
system is conservative by recurrence on the item base. Half-
integer phases are null. A visit to one would put all later
phases at denominators powers of three, so another such visit
is impossible. Use as age the number of steps since the most
recent jump strictly before the present date. Every level set
has finite measure. Integrals of continuous finite-window tests
restricted to a fixed age are limits of expected path sums
divided by $B$. Charge a date of this age to its preceding
jump, with the requirement that its item lasts at least this
many steps. This uses finitely many items for a fixed window.
A bounded number of end dates is harmless. This is the tower
construction of [Pressure §2][P].

Take $\mathcal P_i$ to contain the strict past of clocks, labels
and phases and the present phase, with age included. Let $h_i$
be the conditional entropy of the current label given
$\mathcal P_i,t_i$, and $d_i^*$ the conditional divergence of
the current clock law from $\pi$ given $\mathcal P_i$. All
such conditional entropies and divergences are integrated
against the tower measure. We claim
$$
   \int h_0\,dm<\infty,\qquad \int d_0^*\,dm<\infty,\qquad
   0\le\int (h_0-d_0^*+\log w_{t_0}(z_0))\,dm .                   \tag{6}
$$

Here are details covering the unbounded symbols. The age hazard
calculation of [Noise §1][N] gives finite conditional jump-
indicator entropy. The return time to $E$ has finite log moment,
since it is at most one plus the gap duration. The entropy of
a nonzero integer label adds at most $O(1+k_0)$ per jump, for
instance by a self-delimiting code for the integer of absolute
value at most $2^{k_0}$. This is integrable by the first bound
of Gaps (1) and truncation. For the divergence use finite past
partitions on bounded ages, finite partitions of the clock
alphabet, and the uniform bound $K/B=O(1)$. Coarsening the
past or the clock can only decrease the integrated divergence.
Pass first on fixed partitions and then refine and increase
the age cutoff, giving integrability by monotone convergence
of the integrated relative entropies. Partitions of the phases
can always be chosen with null boundaries on the relevant finite
slices.

To exclude loss of **positive** terms of (3) outside bounded
ages, the total weight of zero-label choices is at most one
and that of all nonzero choices is bounded by (1). Thus, if
$r_i$ is the conditional chance of a jump,
$$
 L_i\le H_{\rm bin}(r_i)+C r_i,\qquad
 L_i\le C(1+R_i)^{-2}
                  +r_i(C+2\log(1+R_i)).                           \tag{7}
$$
The second follows by the same comparison code now for the
jump indicator, after summing the clock weights. On $R_i>H$
use Gaps (2), (4) to obtain negligible positive contribution
as $H\to\infty$. On $R_i\le H$ there are $O_H(J)$ dates by
Gaps (4). The expected number of jumps at age greater than
$U$ is $O(B/\log(1+U))$ by Gaps (1), counting also a possible
initial endpoint separately. Both restrictions are measurable
from the past. Concavity in the first bound of (7) gives
negligible cost as $U\to\infty$ at fixed $H$.

On bounded ages the choices of duration $k>D$ in (3) contribute
at most
$$
      e^{-1} C\sum_{t:\,k(t)>D}\pi_t^\delta
$$
per date, by $r\log(q/r)\le q/e$ and (1). For the remaining
finite choices coarsen the past to finite partitions including
age and increasingly many past symbols and partitioned phases.
Use concavity for the entropy terms and truncate log weights
below by a finite constant for passage to the limit. Boundedly
many initial and final dates cost $o(B)$ in the upper bound
by (7). On finite slices refine the partitions by martingale
convergence and remove the lower truncation by monotone
convergence. Then increase $D$. The omitted positive terms
are summable by the displayed bound, and negative terms can
be taken by monotone convergence. Equivalently on these
slices the clock entropy is finite by finite integrated
divergence and the exponential duration moment, which also
give finite integrated mean duration. The usual conditional
entropy chain rule therefore identifies the limit with the
integrand in (6). Taking all ages using (7) proves (6).

## 4. Finite components

Decompose the item probability ergodically, then count steps
on each component. The resulting tower components are ergodic
and normalized to give $E$ mass one. The component is determined
by the past by backward averages of finite tests on complete
items. Consequently the conditional laws in (6) are also the
conditional laws on almost every component, by disintegrating
on finite age slices. All integrability assertions used below
hold on almost every such component.

On a finite-mass component normalize to probability, and let
$\rho$ be the stationary one-clock marginal. By (6) its
divergence from $\pi$ is finite, so
$\mathbb E_\rho k<\infty$ by the exponential duration moment.
We use the comparison of [Clocks §4][K] in the form
$$
 \int(h_0-d_0^*+\alpha\log f_{t_0}(z_0))
        \le (\mathbb E_\rho\log Q-
                         \alpha\mathbb E_\rho\log d)_+
                       -D(\rho\Vert\pi),                         \tag{8}
$$
where the integral is normalized.

To see it, condition on the past and the next $j$ clocks.
The chain rule identifies $j\int(h_0-d_0^*)$ with the
conditional entropy of the $j$ labels given those data minus
the mean conditional divergence of the $j$ clocks from $\pi^j$
given the past. The latter is at least $jD(\rho\Vert\pi)$
by the chain rule and convexity. Independently retain each
digit list with probability $\alpha$, replacing it otherwise
by the singleton zero, as in [Masks §2][M]. For each such
choice, the conditional entropy of the labels plus the
expected sum of the **retained** log masks $f$ is bounded by
the log of the all-lift mask sum at phase zero, by the
variational inequality. Indeed this sum is maximal at zero
by the nonnegative Fourier coefficients of each squared
mask. More precisely, starting from the last step, the operation
$h\mapsto\sum_{Q_t z=x} f_t(z)h(M_t z)$ preserves nonnegative
Fourier coefficients by summing a character over the $Q_t$ lifts. Averaging over the independent choices multiplies
the log $f$ contribution by $\alpha$.

For completeness we detail the changes to [Finite][F] needed
for the upper bound on these sums. For stationary ergodic
clocks, including the independent retention marks, put
$\tilde d$ for the retained or modified size. Then the upper
limit of the mean log all-lift sum at zero per step is at most
$$
               (\mathbb E_\rho\log Q-\mathbb E\log\tilde d)_+ .
                                                                    \tag{9}
$$
The joint clock process with the marks is ergodic by weak
mixing of the independent shift. If mean grade is zero the
sum is one. Otherwise use the following version of [Finite
(3)][F]. In any stationary ergodic joint process of these
clocks and supported digits, let $h,c$ be their digit entropy
rates given the full clock environment and digit past,
respectively without and with the initial ternary series.
Then $c=(h-\mathbb E_\rho\log Q)_+$.

The reduction to one trit per step is as in [Finite §1][F].
Group each positive-grade step with the preceding zero-grade
steps, multiplying their denominators. Use its effective
map $(D+3^q z)/2^K$ as one map $(D+3z)/2^K$ and $q-1$
maps $z\mapsto3z$ in that order. Here $K$ is the total
duration of this group. Use the induced ergodic probability
at positive-grade dates, then the tower counting each trit.
The two entropies are divided by $\mathbb E_\rho q$ since
only the first trit of a group has any choice. At that trit
the source differs from the positive-date source by a known
unit. The new mean log denominator and mean of the log of one
plus absolute digit are finite, by counting the contributing
durations in the tower. Thus the digit has finite entropy,
by comparison with probabilities proportional to
$(1+|D|)^{-2}$.

Now the proof of [Finite §1][F] via [Ergodic §§1–4][E] uses
only the following modifications. The information comparisons
and martingale convergence hold for finite one-symbol entropy
by alphabet truncation, also with full environment known.
In the integer translation of [Finite §1][F] use at trit
step $i$ its known power-of-two denominator $M_i$, possibly
one. The translation is
$$
          V=\frac{\sum_{i<j}3^i D_i\prod_{i<l<j} M_l
                          -Z\prod_{i<j}M_i}{3^j},
$$
where here $Z$ is the least residue of the source modulo $3^j$.
Given $Z$ and the environment, $V$ determines the word by
recovering the last digit modulo its denominator, successively.
Its log size is $O(j+\sum_{i<j}\log M_i)$ since each digit has
log size at most a fixed multiple of the corresponding log
denominator plus a constant. Reduction modulo $3^{Cj}$ for
large fixed $C$ therefore loses $o(j)$ entropy by the ergodic
theorem and uniform integrability of the averages of these
integrable log denominators. In detail, give the quotient
of $V$ on overflow with a self-delimiting integer code of
length $O(1+\log(2+|V|))$, using a flag otherwise.
The two conditional mutual information errors for future
against past in [Ergodic (6)][E] are still sublinear by the
finite one-letter entropy chain rule. All trit block tests
and the strict concavity argument there are on finite groups
with the environment included in every conditioning. This
gives the asserted relative identity.

The maximum-count argument of [Finite §2][F] now applies
to an almost sure sequence of clock strings. Use also
convergence of the time averages of $k\mathbf1_{k>D}$ at
each fixed $D$, by integrability and ergodicity. This gives
tightness of the shift-averaged maximizing word laws on the
countable alphabet since every bounded duration permits
only finitely many symbols. It gives convergence of the
fixed-window conditional entropies there by truncation.
Indeed the clock window is given, and the cost of the
current digit on a discarded current clock is at most
$k\log2$. For bounded current duration the conditional digit
alphabet has fixed finite size, so tightness suffices on
the other conditioning coordinates. The loss of a fixed
number of final digits is $o(j)$ since the individual final
durations divided by $j$ tend to zero. The same argument
for the reversed ergodic clock yields an upper limit for
the log maximum count per step of at most
$(\mathbb E\log\tilde d-\mathbb E_\rho\log Q)_+$ by the
relative identity on the ergodic components of the limiting
word law. Its clock marginal remains the prescribed ergodic
one.

Finally the lift enumeration of [Finite §3][F] uses
$\prod_{r<i}M_r$ in place of the fixed powers $M^i$.
The all-lift sum at zero is $\prod_i Q_i$ times the collision
probability modulo that product for the **reversed** digit
word. This probability is at most its maximum count divided
by $\prod_i\tilde d_i$. This gives (9) almost surely.
Expectation follows by uniform integrability since the
normalized log all-lift sum lies between zero and the average
of $\log Q_i$. These steps establish (8).

If the expression in the positive part in (8) is positive,
the right hand side is at most $\log\sum_t\pi_t Q_t/d_t^\alpha<0$.
Otherwise it is negative unless $\rho=\pi$. In the latter
case the special clock for $s$ has positive frequency. If
$\log s_{t_0}(z_0)$ vanished almost everywhere, at each of
these occurrences the digit phase and hence the next phase would be dyadic. Pulling
back from arbitrarily late occurrences shows all phases are
dyadic. Since every $Q_i$ is odd and $M_i$ a positive power of
two, their dyadic orders must decrease until all subsequent
phases and labels are zero. This contradicts recurrence to
jumps. Thus the full expression in (6) has strictly negative
integral on every finite component under consideration.

## 5. Infinite components

On an infinite-mass component we use the sparse recovery
argument of [Clocked][C], with the following reduction to
bounded symbols. Split each step of duration $k$ and grade $q$
into $k$ unit steps, with cumulative grade
$\lceil i q/k\rceil$ through unit $i$. Given the phases at
the original boundaries, the intermediate phase modulo one
is unique. Indeed at unit boundary $i$ its multiples by
$3^{\lceil i q/k\rceil}$ and by $2^{k-i}$ are prescribed
modulo one, and the two requirements are compatible by the
original lift equation. Relatively prime multipliers give a
unique solution. These solutions satisfy the unit-step lift
relations by the same uniqueness. Use half-open representatives.
For an original zero label all the unit labels vanish, since
each suffix has grade at most its length times $q/k$, and
interpolation backwards from the end is a contraction.
Every original nonzero label gives at least one unit jump.

Keep the original boundaries and clocks marked in the unit
clock sequence. A finite alphabet suffices by coding the
polynomially many choices at duration $k$ in a word of length
$k$, with an extra boundary flag and the unit grade. Count
the unit steps in each original step to form an ergodic tower
over the infinite component. Its unit-jump set has positive
finite measure because the duration at original jumps has
finite integral by §3. Its return time has finite log moment.
Within the units of a single original jump, the sum of the
logs of one plus the intervening return lengths is at most
the duration. Between two original jumps one additionally
pays the log of one plus the sum of the two jump durations
and the zero-gap duration. This is integrable by the bounds
in §3 and invariance under successive original jumps.

For the new clock sequence, every interval of $r$ units
has log expansion at least $\gamma r-2b$ by the rounded
grade schedule. Thus the proof of [Clocked][C] applies
without needing a specified limiting mean in its (2).
Indeed in its §1 take $0<d<\gamma$. The correction
$U_i=\sup_{j\ge0}(dj-\sum_{s=i}^{i+j-1}b_s)$ is bounded
by $2b$, where $b_s$ is unit log expansion. Thus both
requirements there, finiteness and $U_n/n\to0$, hold
uniformly. The resulting corrected expansions are bounded
above and below by positive constants. The precision bands
and grid argument of its §§2–3 use precisely those bounds
and $U_n/n\to0$. The unit correspondence uses $M=2$,
$Q\in\{1,3\}$ and the extra clock marks stay in the full
clock conditioning.

It follows that the first unit label is determined almost
surely by the entire clock schedule, the unit-label past
and present phase. Restricted to a block boundary, this
past is known from the original past with the entire clock
schedule. Iterating through the block therefore gives
$$
       H(l_0\mid\mathcal P_0,\text{all clocks})=0 .               \tag{10}
$$
Apply the integrated chain rule as in [Pressure §5][P].
For each positive integer $r$,
$$
 r\int(h_0-d_0^*)\le
          H(l_{[0,r)}\mid\mathcal P_0,t_{[0,r)}).
$$
The difference is the integrated nonnegative divergence of
the conditional law of those $r$ clocks given the past from
$\pi^r$. This formulation uses relative entropies, so no
infinite unconditioned clock entropy is subtracted. It
follows by disintegration and the chain rule, with finite
integrated label entropy and causal divergence by (6).
Dividing by $r$ the right hand side is the Cesàro average
of $H(l_0\mid\mathcal P_0,t_{[0,j)})$ for $1\le j\le r$
by invariance. These tend to zero by (10) and conditional
entropy convergence on finite age slices, with tails bounded
by the integrable entropy in §3. Thus $\int(h_0-d_0^*)\le0$.

There are infinitely many future occurrences of the special
clock almost everywhere. Here is a justification useful on
infinite components. The time averages of the integrable
$d_0^*$ tend to zero. This follows by grouping rewards at
successive jumps and using the ergodic theorem there, since
the mean number of steps per item is infinite. The last
partial reward is bounded by its complete nonnegative item
reward. Pinsker's inequality and Cauchy–Schwarz then show
the conditional probabilities of the specified clock have
time average $\pi_t$. The actual indicators have the same
average by the strong law for bounded martingale differences,
applied on each normalized finite initial age slice, an event
already known to all forward pasts. The same dyadic argument
as in §4 now makes the log $s$ contribution strictly negative.
This contradicts (6) after ergodic decomposition, since all
components give strictly negative integrals. It proves (5).

## 6. From jump loss to (2)

Combining (4) and (5), by a small positive weight on (4)
when $B$ is above the threshold and (4) alone otherwise,
gives fixed $c,C>0$ with
$$
                  \mathcal V\le -c(B+K)+C\log(n+1).              \tag{11}
$$
We detail the frequency separation needed for this last
logarithm. Write $\kappa=\mathbb E_\pi k$, $\rho=\mathbb E_\pi q$.
For product clocks, except on probability $O(e^{-c_1 n^{1/8}})$,
$$
 \max_{i<n} k_i\le n^{1/8},\qquad
 \sum_{i<s}(k_i,q_i)=(\kappa,\rho)s+O(s n^{-1/10})
                      \quad(\sqrt n\le s\le n).                  \tag{12}
$$
This follows from the exponential tails by Chernoff and a
union bound. On these strings the minimum possible $J/\log(n+1)$
tends to infinity. We give the adaptation of [Cuts §1][U].

Otherwise take a sequence of such paths with $J=O(\log n)$.
Write $S_i=\sum_{j<i} k_j$, $P_i=\prod_{j<i}3^{q_j}$ and
$Y_i=P_i x_i$, an integer nonzero for every $i\ge1$.
Fix an integer $R>1$ with $(1-1/R)\kappa a>\rho b$, possible
by positive drift. Among the disjoint intervals
$[u,v)=[R^j,R^{j+1})$ in $[\sqrt n,n]$, one has boundedly
many jumps. Expand
$$
       Y_v=2^{S_v-S_u}Y_u+
                   \sum_{u\le i<v}2^{S_v-S_{i+1}}P_i l_i .
$$
Pass to a subsequence fixing the number of terms and the
limits of $i/v$ for the jumps. Group by these limits. The
first group, including the initial term and any jumps at
limiting ratio $1/R$, is $A_0=2^{S_v-S_d}Y_d$ with
$d=u+o(v)$ just past the last such jump or equal to $u$.
It is nonzero. For each other group of limiting ratio
$\theta>1/R$ discard a zero sum and pass to a subsequence
fixing the remaining groups.

Every surviving group $A_j$ of ratio $\theta>1/R$ is
divisible by
$$
       2^{(\kappa(1-\theta)+o(1))v}
           3^{(\rho\theta+o(1))v}
$$
with integral exponents given by the minima in that group.
Its magnitude is at most this times $e^{o(v)}$ by (12)
and $|l_i|\le2^{k_i}$. Hence its product of absolute values
at infinity, two and three is at most $e^{o(v)}$, and its
two-order divided by $v$ tends to $\kappa(1-\theta)$.
The corresponding lower limit at $A_0$ is at least
$\kappa(1-1/R)$. If only $A_0$ survives its size already
contradicts $|Y_v|\le P_v$.

Otherwise apply the rational Subspace Theorem in the form
of [Cuts §1][U]. Use coordinate forms at two and three,
and replace the first real coordinate form by the sum. The
product of form values is bounded by
$$
       |Y_v|\,2^{-(S_v-S_d)}e^{o(v)}
             \le \exp((\rho b-(1-1/R)\kappa a+o(1))v).
$$
The height is at most exponential in $v$. The theorem gives a
fixed nontrivial rational dependence along a subsequence,
impossible because the last group participating has uniquely
smallest two-order even after applying the fixed coefficients.
This proves the minimum-jump assertion.

On the exceptional strings excluded by (12), the conditional
clock cost satisfies $K\ge D(\mu\Vert\pi^n)\gg n^{1/8}$
for any law supported there, by the entropy inequality for
an event. On the remaining strings $B/\log(n+1)$ tends to
infinity uniformly. Apply (11) and the variational formula
of §2 separately on the two restrictions. Their sum gives (2).

[F]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/FINITE.md
[C]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/CLOCKED.md
[N]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/NOISE.md
[E]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/ERGODIC.md
[U]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/CUTS.md
[P]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/PRESSURE.md
[K]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trits/CLOCKS.md
[M]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/global/MASKS.md
