# The exponent at an equal split

**Explore · PROPOSED.** This note uses the count law in
[Choices](Choices.md). We compare a lattice version of that law
to the survival of a tagged wall in a two-color process. It gives
an exact interior value in [Rate (2)](Rate.md):
$$
                        \boxed{\psi(\log 2)=1/2.}                  \tag{1}
$$
More explicitly, for $0<b<1$ and $0<\theta<1$,
$$
    c_\theta(1-b)^{1/(2(1-\theta))}
         \le \mathbb E\,2^{1-N(b)} \le \sqrt{1-b},                 \tag{2}
$$
where $c_\theta>0$ is independent of $b$. This does not assume
there is a particular Collatz visit density equal to $1/2$.

The equal-diffusion tagged-wall exponent $1/2$ is classical. See
[Monthus (1.8)](https://arxiv.org/abs/cond-mat/9607030) and the
discussion around (4.3) in [*Survival Probability of a Mobile
Particle in a Fluctuating Field*](https://arxiv.org/abs/cond-mat/9707344).
The point requiring a proof for our law is the effect of the
**uneditable final interval**. We use the wall identity with that
interval included and compare the resulting conditioned walkers
with the unconditioned ones.

## 1. An auxiliary lattice count

Use integer time and integer sites of the appropriate alternating
parity, with independent fair arrows to the two adjacent sites at
the next date. Walks using the same arrows coalesce on meeting.
Fix a total duration $n$ and an insertion duration $h=\lfloor bn\rfloor$,
leaving $m=n-h$. Start with a single base walk. At each of the
first $h$ steps after its move by $\eta=\pm1$, independently with
probability $1/2$ insert a walk at the new base position **minus**
$2\eta$. All walks use the coalescing system. Write $X$ for the
number of distinct positions at time $n$ minus one.

We claim $X+1\Rightarrow N(b)$. Here are the details establishing
the match to Choices. The gap between two ordered walks in units
of two moves as a lazy symmetric walk with increment probabilities
$1/4,1/2,1/4$ until hitting zero. The survival probability through
$m$ steps from $d\ge1$ is
$$
         h_m(d)=\sum_{j=1-d}^{d} w_m(j),\qquad
         w_m(j)=4^{-m}\binom{2m}{m+j},\qquad h_m(0)=0.              \tag{3}
$$
Use zero outside the binomial range. Indeed the free transition is
$w_m$, and reflection subtracts the mass from a start at $-d$ in
the positive half-line. In particular
$h_m(1)\sim 2/\sqrt{\pi m}$ and $h_m(d)\le C d/\sqrt{m+1}$.
Also
$$
             0\le 2d w_m(0)-h_m(d)\le C d^3/(m+1)^{3/2}.          \tag{4}
$$
This follows by summing $w_m(0)-w_m(j)\le C j^2/(m+1)^{3/2}$
using the ratio of successive binomial coefficients.

Divide the insertion interval into $q$ equal pieces up to rounding.
In one piece take just the births there and the base. Their
uppermost gap above the base, in units of two, is exactly the
lazy walk with negative attempts from zero suppressed. At a positive
gap the new insertion cannot increase the ordinary uppermost gap:
an upper insertion requires the base to step left, when a positive
gap cannot decrease. At zero there is a $1/4$ chance of jumping to
one. The lower gap has the same marginal description. Thus each
gap after a piece of length $l$, divided by $\sqrt l$, has limiting
distribution function $\operatorname{erf}$ on the positive half-line
by reflection of the free walk at its running minimum. Both have
subgaussian maximal tails at that scale. The two gaps need not
be independent.

Retain the extrema from each piece at its end. By order the
conditional expected excess of the whole piece's terminal count
over the two selections is $\sum_i h_t(d_i)-h_t(\sum_i d_i)$,
where $d_i$ are adjacent gaps at the end of the piece and $t\ge m$
the time left. By (4) and the third moment of the span, the
limiting upper expected total missed count is at most
$C(b/(1-b))^{3/2}q^{-1/2}$.

To identify the selected law, for each piece of length $l$ implement
the inner comparisons of Choices §1 in units of two, using gaps
$\lceil J^{-1/4}\sqrt l\rceil$ and inflations
$\lceil J^{-2}\sqrt l\rceil$ at the prescribed grid resets.
Use the same arrows for the old comparisons, new comparisons,
true insertions and base. Ordinary paths cannot cross. At each
reset all births of the preceding mesh interval are below the
new upper comparison and above the new lower one, outside total
error per piece $C J\exp(-c\sqrt J)$ in the limit by the reflected
maximal bounds. The reset comparisons therefore dominate the true
extrema outward up to that error. For fixed $q,J$, scaling positions
by $1/(2\sqrt n)$ gives precisely the finite coalescing Brownian
construction of Choices in the limit. Indeed finitely many walks
converge by the walk limit up to first collision, restarting with
the reduced list. They cannot cross without meeting, and (3)
handles starts whose scaled distance tends to zero, including
partition convergence after positive time.

The marginal scaled gaps of the comparisons at the ends of their
pieces tend to the same laws as the true extrema when $J\to\infty$.
In the Brownian construction an ordinary gap between resets starts
at least $J^{-1/4}$ in units of the square root of the piece length.
A collision within the next mesh interval costs at most
$C\exp(-c\sqrt J)$. Until collision the gap is Brownian of variance
rate $1/2$. The running minimum reflection on the mesh thus gives
the claimed folded normal limit, since the reset height, total
inflation and first mesh duration vanish. Domination with identical
limiting marginal laws implies that the scaled distances between
the artificial and actual selections go to zero in probability,
as in Optimal §3. By (3) they merge exactly by time $n$ outside
vanishing error in these successive limits. This gives the count
law of Choices first letting $J$ and then $q$ grow, proving the
claim.

## 2. A tagged wall and a conditioned count

Give the sites at terminal time $n$ independent fair binary
colors, transported backwards along the forward arrows. A wall at
date $t$ occupies a site $y$ of the opposite parity where the two
neighbors $y-1,y+1$ have different colors. A wall at $y$ moves
one step back in time to $y-\eta$ if the forward arrow at site
$y$ on the preceding date points by $\eta$. When two walls move
to the same site they annihilate. Indeed the two neighboring
earlier colors are the two outer colors after following the two
arrows, so their difference modulo two is the parity of the
intervening walls. At most two can have arrived. The wall density
per eligible site after $a$ backward steps is
$\rho_a=h_a(1)/2$ by (3) and the fair colors.

From a specified potential wall site at time $h$ follow its
backward path to zero, ignoring annihilation in drawing the path.
The probability that it is a wall and survives all the way is
$\rho_n$. Every wall at zero has exactly one surviving ancestor
at time $h$, so sum over displacements and use spatial translation
invariance. Write the path in forward time as $y_t$, $0\le t\le h$.
The survival event is exactly that all left neighbors $y_t-1$
have one color and all right neighbors $y_t+1$ have the opposite
color. At any step at least one neighbor's color is inherited
along the forced arrow. If the site is a wall at both dates,
the other color must therefore agree on its side as well.

Follow all these neighbor sites forward to time $h$ and then
to time $n$. The path separates the two sides up to $h$ by the
noncrossing rule of Count §3. At $h$ their two innermost positions
are $y_h-1,y_h+1$. If these two meet in the last $m$ steps,
survival is impossible. Otherwise the descendants on the two
sides are disjoint. If $C$ is the total number of distinct
descendants, the required terminal color probability is $2^{1-C}$.
The conditioning event of nonmeeting has probability $h_m(1)$
given everything through $h$. Thus, writing $Y=C-2$ **under this
conditioning**, we have the exact identity
$$
        \mathbb E 2^{-Y}=\frac{h_n(1)}{h_m(1)}
                                 \longrightarrow\sqrt{1-b}.         \tag{5}
$$

To see the connection to §1, through date $h$ shift all left
positions by $+1$ and all right positions by $-1$. Their two
innermost positions now coincide with $y_t$. The increments of
$y_t$ in forward order are independent fair signs by reversal,
and conditional on them every unused arrow is fresh. In relative
coordinates the shifted configuration evolves exactly by §1.
For example if $y_{t+1}=y_t+1$ the right neighbor has its arrow
forced to the right. The left neighbor has a free arrow which,
with probability $1/2$, leaves a detached particle two sites
left of the new center. All existing off-center particles step
ordinarily. The case of a leftward step reverses the sides.
New neighbor sites at every date supply the center even if
one old neighbor detached. The fixed terminal site of the
backward path affects only a common translation of this description.

## 3. Comparing the final intervals

Use the same shifted configuration at $h$ for both experiments
and translate its center to zero. For $X$ run an ordinary center
walk $C_t$ for $m$ steps. For $Y$ run two center walks originally
at $-1,+1$ conditioned not to meet through $m$, shifting the
left one by $+1$ and the right one by $-1$ to get $L_t,R_t$,
both starting at zero. In shifted coordinates $L_t\le R_t$.
The conditioned pair has this law independently of the incoming
configuration.

We can couple the centers so that
$$
                         L_t\le C_t\le R_t
$$
at every step. If the original half-gap is $d$, the conditional
probability of a proposed pair of steps is its free probability
times $h_{a-1}(d')/h_a(d)$, with $a$ steps left and $d'$ the
new half-gap. By monotonicity in (3) the lower step is stochastically
at most fair and the upper at least fair. If $C_t$ touches just
one boundary, couple its fair sign monotonically with that
boundary's sign. If both touch, the two boundary signs are
ordered since closing is forbidden, and the two equal-sign
possibilities have equal probability. Use that common sign if
equal and a fresh fair sign otherwise. In the interior use a
fresh fair sign. This gives a fair walk in the joint filtration,
and no crossing can occur from a strictly positive even gap.

Independently generate coalescing free trajectories on each
side, using independent systems for the two sides. Use the same
side trajectories for both experiments, absorbing at the first
contact with the relevant center trajectory. This implements the
correct laws: off the centers the arrows are fresh, and a particle
after first contact stays with its center. The side particles
contributing a distinct exterior position are exactly the free
terminal positions of paths avoiding their center. Contacts
earlier on another path reaching that same free endpoint cause
no problem, since an absorbed path ceases to use free arrows.
Because the conditioned centers lie farther out, every free path
avoiding its side center in $Y$ avoids $C_t$ as well. Thus
$$
                               0\le Y\le X.                         \tag{6}
$$

We next prove
$$
                 \sup_{n,h:\,m\ge1}\mathbb E e^{s(X-Y)}<\infty
                          \qquad(s>0).                              \tag{7}
$$
The argument is uniform over the whole incoming configuration.

**Center tails.** All three centers have maximal displacement with
subgaussian tails on scale $\sqrt m$. For the conditioned pair,
the original half-gap starts at one and is the lazy walk conditioned
to survive. The unconditioned probability of reaching $k\sqrt m$
before absorption and by time $m$ is at most
$C(k\sqrt m)^{-1}e^{-c k^2}$ for $k\ge4$. Stop first at half the
desired height rounded down. Reaching it before zero costs the
reciprocal height by gambler's ruin. Moving the remaining distance
in at most $m$ steps costs the exponential factor by the maximal
inequality. Divide by $h_m(1)\ge c'/\sqrt m$. The midpoint of
the two walks moves by fair signs on the holding steps of the
half-gap, conditionally on that whole gap path. Its maximum thus
has the required tail too.

**Free counts.** For an arbitrary ordered finite list on one side,
let $V$ be the free terminal count after $m$ steps. If the
initial span is at most $C_0 k\sqrt m$ in lattice distance, then
$$
                       \mathbb E e^{s V}\le C_s e^{C_s k}
                                                                    \tag{8}
$$
with constants depending also on fixed $C_0$. As in Rate §2,
the joint survival probabilities for any subset of adjacent
gaps are at most the product of their separate probabilities.
For a discrete proof, on each step consider the product of the
conditional survival functions $h_{a-1}$ of the updated gaps,
with $a$ steps remaining. Absorbed selected gaps give zero.
Each fresh arrow of a distinct occupied site occurs in at most
two of the remaining factors, once with each monotonicity.
Replacing a shared sign by independent signs in those two
factors can only increase the expectation: condition on all
other signs and use the nonpositive covariance of an increasing
and a decreasing function of one variable. Repeat for all shared
signs. The expectation is now the product of the old $h_a$ values.
This proves the product bound by iteration. Expand the generating
function for $V-1$ as in Rate §2 and use (3) to obtain (8).
An empty list satisfies (8) trivially.

**Localizing possible losses.** For each integer $k\ge4$ insert
auxiliary free walks on each side at distance $3k\sqrt m$ rounded
outward to even sites, using the same free arrows. Test whether
the centers stay within $k\sqrt m$ and the auxiliary walks stay
on their sides beyond distance $2k\sqrt m$. Failure probability
is at most $C e^{-c k^2}$ by the center tails and the free walk
maximal bound. On success every free trajectory starting farther
out than the auxiliary on its side avoids all centers by order.
Thus $X-Y$ is bounded by the sum of the two free counts from
the starting interval between the auxiliaries. With $k$ the
first successful integer, apply Cauchy–Schwarz for each possible
value using (8) at twice the parameter and the failure probability
for $k-1$ when $k>4$. The resulting sum is finite since
$\sum_k e^{C_s k-c k^2}<\infty$. This proves (7).

## 4. The equal-split bound

By (6) and Hölder, for any $0<\theta<1$,
$$
   \mathbb E 2^{-X}\le\mathbb E 2^{-Y}
       \le (\mathbb E 2^{-X})^{1-\theta}
                   (\mathbb E 2^{(X-Y)/\theta})^\theta.
$$
Use (7), then let $n\to\infty$ at fixed $b$. Formula (5) and §1
give (2). Put $1-b=e^{-L}$ and send $L\to\infty$ followed by
$\theta\downarrow0$ to obtain (1). In particular concavity of
the exponent in Rate gives the additional bounds
$\psi(s)\ge s/(2\log 2)$ for $0\le s\le\log 2$ and
$\psi(s)\le s/(2\log 2)$ for $s\ge\log 2$.

Run `python -B check_half.py` for small exact checks. It enumerates
the shifted insertion process, splits the two sides apart for the
wall calculation and verifies (5) before taking the limit, as well
as the finite inequality between the two generating functions.
