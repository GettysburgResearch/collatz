# An exact Hausdorff gauge for natural terminal phases

**PROPOSED, conditional.** For small $r>0$ put
$$
          h(r)=r\sqrt{\log(1/r)\,\log\log\log(1/r)} .            \tag{1}
$$
All logs in this gauge are natural. Extend $h$ monotonically away
from zero, with $h(0)=0$. For a positive-density orbit minimum $z$,
write $\eta_z$ for the **normalized** natural law of a clock phase
in [Weaver 175](https://rstation.ai/problems/collatz/papers/175).
Either period $P=\log_2 3$ or $P=\log_2 6$ may be used. Write
$p_z$ for the natural density of that cell.

There are absolute $0<c<C<\infty$ and Borel carriers $E_z$ of
$\eta_z$ such that for every Borel set $A$ in the phase circle,
$$
       \boxed{\quad
       c\,\mathcal H^h(A\cap E_z)\le p_z\eta_z(A)
                     \le C\,\mathcal H^h(A\cap E_z).\quad}       \tag{2}
$$
Here $\mathcal H^h$ is Hausdorff measure with costs $h$ of diameters.
The carriers can be made pairwise disjoint, so the same comparison
holds on their union for the mixture $\sum_z p_z\eta_z$, with its
usual all-integer interpretation under the natural minimum law.
In particular the carriers have zero Hausdorff measure at every
gauge $o(h)$, including $r\sqrt{\log(1/r)}$. For any gauge whose
ratio to $h$ tends to infinity, every set of positive phase probability
has infinite measure at that gauge.

Weaver 175 gives exact dimension one and a null carrier for
$r(\log(1/r))^s$ for $s<1/2$. The extra factor in (1) arises from
unusually large groups of merging starts occurring infinitely often.
The support need not equal the carrier. We do not prove that there
is only one positive-density minimum.

### Inputs

* [Center](CENTER.md) supplies the common-landing construction and
  terminal identification from Weaver 175 §8. We use also the
  summable link failure bound $O(N_i^{-c_0})$ for some $c_0>0$
  there, from the cited timed relative passage comparison.
* [Fresh](FRESH.md) uses (J) and the one-block, extended-precision
  comparison of [paper 355, C1355](https://rstation.ai/problems/collatz/papers/355).
* [Packets](PACKETS.md) uses the counted pair estimate in
  [Aliases](ALIASES.md). [Short](SHORT.md) retains the real
  intercept bound in [Wren 10 v3 §4](https://rstation.ai/problems/collatz/papers/10/v3).
* [Phase](PHASE.md) supplies mutual singularity for choosing disjoint
  carriers. This step is unnecessary for the single-cell assertion.

We take the external statements and dependencies as hypotheses
without independent verification. No assertion of unconditional
validity is intended.

## 1. Upper mass from a source octave

Retain the notation of Center, in particular $\alpha=1.001$,
$L_i=L_0\alpha^i$, $N_i=\alpha L_i$, the odd-uniform source $W_i$
in $[e^{N_i},2e^{N_i})$, and its first odd landing $P_i$ below
or at $e^{L_i}$. Write $d=\log 2-\frac12\log 3$. On the event of
eventual membership in the cell of $z$, let $X_s$ be its inverse
ray, $s_i$ the depth of $P_i$ and $t_i$ the shortcut time from $W_i$
to $P_i$. In this coupling $p_z\eta_z$ is the unconditioned phase
measure on that event. The phase is $-\log_2 U\bmod P$ with $U$
from Center.

Almost surely on this event, eventually the first-minimum shortcut
time $\tau_i$ of $W_i$ and its odd count $q_i$ satisfy
$$
     |\tau_i-N_i/d|+|q_i-\tau_i/2|
                               \le C_1\sqrt{N_i\log i} .         \tag{3}
$$
Here $C_1$ is absolute. Indeed through $N_i/4$ bits the maximum
absolute centered partial count is at most $C_2\sqrt{N_i\log i}$
eventually. Use the maximal Hoeffding bound with $C_2$ large, so
failure probabilities are summable over $i$, and the parity bijection
as in Center §2. Differences of partial counts give the same order
on every subinterval. The crossing argument there now gives this
error in the two crossing times from each source. For the short
coast to an odd date one can also use the bound on subintervals,
since an entirely even interval has discrepancy half its length.
Sum geometrically along the nested segments. The finite initial
error is absorbed eventually in an absolute constant. This proves
(3) since $\tau_i=s_i+t_i$.

At that minimum the real contribution from the finite start is
$U_i=3^{q_i}2^{-\tau_i}W_i$. By Center §2
$$
             \frac{U_i}{U}
                =\frac{P_i-C_{t_i}(W_i)}{P_i-V_{s_i}}
                =1+O(e^{-0.9 N_i})                               \tag{4}
$$
eventually, using $\log P_i=L_i+O(N_i^{0.51})$ and the polynomial
bounds on the errors. The phase computed with $U_i$ is
$\tau_i-\log_2 W_i$ for the shortcut period, and
$\tau_i+q_i-\log_2 W_i$ for the ordinary period, in each case
modulo its period.

Restrict the coupling to eventual membership and the estimates
(3)–(4) at every $i\ge i_0$, with fixed absolute constants. These
submeasures increase to the desired measure as $i_0$ increases.
For an arc of length $r$ use the first index with $N_i\ge2\log(1/r)$.
On the restricted event there are $O(\sqrt{N_i\log i})$ possible
integer clocks by (3), for either clock. At each such clock the
probability cost of the enlarged arc from (4) is $O(r+e^{-N_i})$
under odd-uniform $W_i$, by counting the integers in the octave.
For all sufficiently small $r$ depending on $i_0$ this gives an
upper bound $C h(r)$ with absolute $C$. Any set of small diameter on
the circle is contained in an arc of at most twice that diameter.
Cover, then let $i_0$ grow, to obtain
$$
                       p_z\eta_z(A)\le C\mathcal H^h(A).         \tag{5}
$$

## 2. Events defined at a first landing

Use the following parameters at scale $i$, with $N=N_i$:
$$
       t=\lfloor0.008 N\rfloor,\qquad m=\lfloor N/1000\rfloor,
          \qquad D=\lceil\kappa\sqrt{m\log i}\rceil .
$$
Choose a fixed $\kappa>0$ small enough for the lower bound (1)
of Packets to be at least $c_3 i^{-1/2}$ for large $i$. Its range
$\sqrt m\le D\le m^{0.6}$ then holds eventually.

Define a test $A_i$ on an arbitrary positive start by looking at its
first odd landing $P_i$ at or below $e^{L_i}$. A missing landing
fails the test. The test succeeds if for some integer
$0.0005N\le u\le0.002N$, putting $X=T^u P_i$, all the following
conditions hold.

* $e^{0.98N}\le X\le e^{1.01N}$ and $C_u(P_i)\le N^6$.
* There are distinct positive odd integers $Y$ prime to three, each
  assigned a level $D/4\le j\le3D/4$ and satisfying
  $$
        |Y-3^j(X-C_u(P_i))|\le 2\cdot 3^j .
  $$
  With initial levels $0,j$ each has a counted merger with $X$ by
  $2m$. Their total $\sum_Y 1/Y$ is at least $D/(100X)$.

These are finite conditions at the landing. The indicator is unchanged
by a shortcut step starting above $e^{L_i}$. This includes a possible
failure to land.

For the particular source $W_i$, use $X=T^t W_i$ and let $F_i$ be
counted merging of $X,3^D X$ by $m$ with levels $0,D$. This event
is determined by the first $t+m\le0.009N$ bits, by the cancellation
of slopes in Aliases. Its probability is at least $c_4 i^{-1/2}$.
Indeed after the first $t$ bits, those of $X$ through $2m$ differ
from uniform by exponentially small total variation, since each
binary prefix gives an odd slope in the remaining quotient.

We claim for some absolute $c_5>0$ that
$$
                    \Pr(F_i,\ A_i(W_i)^c)\ll N^{-c_5}.          \tag{6}
$$
With the stated error the crossing time $t_i$ satisfies
$t_i=(N-L_i)/d+O(N^{0.51})$ and the affine estimates of Center §2
hold on the needed initial segment. These probability estimates
use just one ordinary octave. Hence $u=t-t_i$ is in the required
range, since $(1-1/\alpha)/d$ lies between $0.0069$ and $0.0070$.
The size bounds on $X,C_u$ follow as well. The intercept $C_t(W_i)$
is at most $N^5\le m^6$ eventually and differs from $C_u(P_i)$ by
at most one because the intervening multiplier is exponentially
small. Apply Packets with $C_0=C_t(W_i)$ conditional only on the
first $t$ bits, testing $C_0\le m^6$ there. On $F_i$ its estimate
(5) fails with probability $O(m^{-0.4})$ in the unconditional
intersection sense. Equations (5)–(6) of that note produce the
required starts. In detail, at least $3^j/4$ of the $3^j$ offsets
are odd units and $Y\le 2\cdot3^j X$. Discarding at most $D/100$
in the normalized count leaves more than $D/(100X)$ in reciprocal
weight. The allowed offset width in the test accounts for the
change of intercept. This proves (6).

## 3. Why the rare events recur

Use the full source coupling before conditioning on a cell.
At every fixed scale $i$, the test $A_i(W_j)$ stabilizes as
$j\to\infty$ almost surely. Indeed a successful landing link at
level $k\ge i$ gives the same answer for $W_k,W_{k+1}$, since
their shared landing below $e^{L_k}$ precedes or equals the first
landing below $e^{L_i}$ if the latter exists. Write $A_i^\infty$
for its limiting event. Simultaneously for all tests at scales
through $i$, the answers from $W_i$ agree with these limits except
on an event of probability $O(N_i^{-c_0})$, by summing the link
failure probabilities. Finite combinations have limiting probability
equal to the corresponding odd natural mean, by bounded convergence
and the existence of the mean for each fixed eventual label as
in Fresh §1. Odd and unrestricted means agree here, by removing
the even inputs on which the value agrees with that at half the
input except on a bounded initial range.

Take a fixed integer $J$ so large that $L_{i-J}\le10^{-6}N_i$.
Let $B$ be any Boolean combination of tests at scales through
$i-J$, with corresponding limiting event $B^\infty$. Its indicator
is invariant above $e^{L_{i-J}}$. By (1) of Fresh, (6) and the
preceding coupling bound, for some $c_6>0$,
$$
         \Pr(B^\infty\cap A_i^\infty)
             \ge c_7 i^{-1/2}\Pr(B^\infty)-O(N_i^{-c_6}).        \tag{7}
$$
All constants here are independent of the combination. Along a
single progression of indices of step $J$, start arbitrarily late
and take $B$ to be all previous failures on this progression from
that start. The probability of still having no success at step $i$
is at most $1-c_7 i^{-1/2}$ times the preceding probability, plus
a summable error. The bound tends to zero since each fixed error is multiplied
by a product tending to zero and the tail is summable. Using all
starting indices proves infinitely many successes almost surely.
In particular this holds on every positive-probability cell.

## 4. Lower mass at arbitrarily small scales

On eventual membership in the cell of $z$, almost surely the
tests in §3 succeed infinitely often on the actual $P_i$.
At such a scale write $l=s_i-u$, so $X=X_l$ is on the ray.
Its $Q_l$ odd departures remain before the minimum, and
$$
                    |V_l-C_u(P_i)|\le1
$$
eventually, since $V_{s_i}$ is polynomially bounded and the
multiplier over $u$ is exponentially small by Center §2.

The states $X$ and each tested $Y$ stay above $z$ through their
merger by the size bounds and the short deadline. Thus each $Y$
has first minimum $z$ at depth $l$ with $Q_l-j$ odd departures.
Each is nonperiodic for all sufficiently late successes: a periodic
$Y$ reaching $z$ would belong to the one finite cycle containing
$z$, if any. Apply (3) of Short to each $Y$. In its unconditioned
form, before dividing by $p_z$, that proof gives mass at least
$c_8/Y$ in the indicated ray cylinder. The cylinders are disjoint
since $Y$ varies at the same depth $l$.

On each cylinder counted there the real value $U'$ has the form
$3^{Q_l-j}2^{-l}(Y-R)$ for $0\le R\le B_*$, with $B_*$ here
denoting the absolute bound of Short. At our original ray
$U=3^{Q_l}2^{-l}(X-V_l)$. Therefore
$$
     |U'/U-1|\le\frac{2+B_*+1}{X-V_l}\le C_9/X
$$
eventually. The phase distance is at most $C_{10}/X$ for an
absolute constant. The test lower bound now yields
$$
       p_z\eta_z\big(B(\Psi,C_{10}/X)\big)
                              \ge c_{11}D/X .                    \tag{8}
$$
Since $\log X\asymp N_i$ and $\log\log N_i=\log i+O(1)$,
the right side is bounded below by an absolute positive constant
times $h(C_{10}/X)$. This is a lower mass estimate on an infinite
sequence of shrinking radii at almost every phase.

Let $E_z$ be the full-measure Borel set where this upper density
of $p_z\eta_z$ relative to $h$ has a fixed positive lower bound,
decreasing that bound by a factor two if needed. For any Borel
subset of $E_z$ and any open neighborhood of it, use the balls
in (8), or any sufficiently small balls realizing half the density
bound, contained in that neighborhood. The five-times covering
lemma selects disjoint such balls whose fivefold enlargements
cover the set. Since $h(10r)\ll h(r)$, the Hausdorff cost is at
most a constant times $p_z\eta_z$ of the neighborhood. Outer
regularity gives the first inequality of (2). The second follows
by applying (5) on $E_z$. Pairwise mutual singularity from Phase
allows restriction to disjoint Borel carriers without changing
these inequalities. This proves the stated comparison.


[check_gauge.py](check_gauge.py) checks the finite mismatch probabilities,
contacts of the intermediate arms, inverse intercept identities and
the geometric spacing of the constants. It does not certify the
external inputs or the limiting assertions.
