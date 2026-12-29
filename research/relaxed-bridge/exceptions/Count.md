# A closed form for the expected number of survivors

**Explore · PROPOSED.** We calculate the mean of the count law in
[Choices](Choices.md). Once that limit is granted the calculation is
purely Brownian. It uses noncrossing in a lattice construction, then
a first-collision integral for three motions. In particular we do
not assume that births in distinct time intervals give independent
terminal choices.

## 1. Result

Let $0<b<1$ be the editable fraction of the observation time.
Let $N(b)$ count the surviving labels in the limit of Choices (1),
including the base. Then
$$
 \boxed{\displaystyle
  \mathbb E N(b)=1+\frac1\pi\left[
       \arcsin\sqrt b+\sqrt{b(1-b)}
       -\arcsin\frac{\sqrt b}2-\sqrt{b(4-b)}
       +3\sqrt3\,\operatorname{arsinh}
                         \sqrt{\frac{3b}{4(1-b)}}\right].}          \tag{1}
$$
For example the mean is about $2.1688$ at $b=1/2$. At the ends,
$$
 \begin{aligned}
   \mathbb E(N(b)-2)_+&=\frac{9}{4\pi}b^{3/2}+O(b^{5/2})
                                                   &&(b\downarrow0),\\
   \mathbb E N(b)&=\frac{3\sqrt3}{2\pi}\log\frac1{1-b}+O(1)
                                                   &&(b\uparrow1).
 \end{aligned}
$$
For the first formula subtract $1+\Pr(N(b)>1)$ using Choices (2)
and expand. These are successive limits. In particular (1) by itself
does not estimate the count with no uneditable interval.

## 2. Replacing the reset construction by repeated births

Use Brownian motions of variance rate $1/4$ throughout. Write
$0<H<T$, $b=H/T$, $\tau=T-H$. On the base path insert two new
particles at distances $+\delta$ and $-\delta$ from its current
position at times $\Delta,2\Delta,\ldots,H$. Run all positions
jointly by the coalescing Brownian transitions, with no new
particles after $H$. Take
$$
       d=H/q,\quad \Delta=d/J,\quad \delta=\sqrt d\,J^{-1/4}.
$$
The expected count of distinct positions at $T$ tends to
$\mathbb E N(b)$ as $J\to\infty$ and then $q\to\infty$.

To verify this, in each block of length $d$ track only the uppermost
and lowermost position from births in that block, including the base,
through the end of the block. By order, each evolves by ordinary
coalescing motion with the base between insertions, followed by a
maximum or minimum with the new particle. The marginal evolution
of tracked positions is unaffected by forgotten particles by
consistency of coalescing motions. Thus the tracked pair retained
at the end of the block and run to $T$ is the pair of Choices §1
with the small inflation $J^{-2}\sqrt d$ omitted. This omission
costs vanishing error in expected tracked count at fixed $q$.
Indeed couple both lists by the common coalescing transitions.
The expected absolute distance of two positions is preserved
between resets by order and the martingale property. At each reset
the distance between corresponding tracked positions increases
by at most the inflation since the base is the same. Their
expected distance at the end of their block is at most $\sqrt d/J$.
Each pair then fails to meet by $T$ with probability at most
$C\sqrt d/(J\sqrt\tau)$ by reflection and linearity of the bound.

Here is a uniform bound on what was forgotten. At the end of one
block let $D$ be the span of its births and the base. Then
$\mathbb E D^3\le C d^{3/2}$. For example, the uppermost distance
from the base evolves between insertions as Brownian motion of
variance rate $1/2$ stopped at zero. At insertions it is raised
to $\delta$ if below that. The sum of the Brownian changes is a
continuous martingale with bracket at most $d/2$ over the block.
The total raising is bounded by $\delta$ minus its running minimum,
by the last raise. This gives the stated moment and in fact
subgaussian tails by the exponential martingale inequality. The
lower side is the same. Given the family at the end of the block,
an adjacent gap $g$ survives a further time $t$ with probability
$$
                G_t(g)=\operatorname{erf}(g/\sqrt t).
$$
The expected number missed within the block's family by retaining
the extremes is exactly
$\sum_{\rm adjacent}G_t(g)-G_t(D)$ by order. This is at most
$C D^3/\tau^{3/2}$ for $t\ge\tau$, by the error-function bound
in Choices §3. Summing over blocks gives an error at most
$C(H/\tau)^{3/2}/\sqrt q$ in the expected count. This proves
the replacement, including for the mean.

## 3. Empty intervals and a three-particle race

At $H$ write $0<r_1<\cdots<r_m$ for the distinct positive
distances from the base, in increasing order, and put $r_0=0$.
By order and reflection the conditional expected number of upper
positions strictly above the base at $T$ is
$\sum_{i=1}^m G_\tau(r_i-r_{i-1})$. For every $a>0$, the measure
of $x>0$ such that $(x,x+a)$ contains one of the $r_i$ is
$\sum_i\min(a,r_i-r_{i-1})$. Since
$G_\tau(g)=\int_0^\infty(-G_\tau''(a))\min(a,g)\,da$, the expected
number is
$$
 \int_0^\infty\frac{4a e^{-a^2/\tau}}{\sqrt\pi\,\tau^{3/2}}
          \int_0^\infty Q_{\delta,\Delta}(x,a,H)\,dx\,da ,         \tag{2}
$$
where $Q_{\delta,\Delta}$ is the probability of such an occupied
interval. The global maximum above the base through $H$ has
subgaussian tails on scale $\sqrt H$ by the same raising argument
as in §2. This gives an integrable bound for (2), uniformly in
the meshes.

We claim that for $x,a>0$, as $J\to\infty$ at each fixed $q$,
$$
     Q_{\delta,\Delta}(x,a,H)\ \longrightarrow\ Q(x,a,H),
                                                                    \tag{3}
$$
where $Q$ is the probability that among three independent Brownian
motions started at $0,x,x+a$, the first collision is between
the left two and occurs by time $H$. Here is a proof that needs
the backward paths only up to their first contact.

First hold the finite insertion mesh and $\delta$ fixed. Approximate
by a lattice with spacing $e$ and time step $4e^2$. On sites with
space and time indices of the same parity, place independent fair
arrows to the two neighbors at the next time. All forward paths
follow these arrows. Round times to lattice dates and insertions
to even multiples of $e$ relative to the base. As $e\to0$ this
gives the required finite coalescing system. Indeed for a fixed
finite list use the ordinary walk limit until first collision,
which occurs at the first zero gap since walks cannot cross
without meeting. Brownian first passage from a positive gap is
continuous here almost surely by immediate crossing. Simultaneous
first collisions have probability zero. Restart from the remaining
distinct positions and insert at the finitely many prescribed
times. Starts converging to the same point give coalescing limits
by the vanishing nonmeeting probability at positive times. At the
terminal date $H$ round the interval boundaries to odd lattice
multiples relative to the base. The occupied-interval probability
converges provided neither positive endpoint equals $\delta$,
since earlier particles have no atom at a prescribed positive
distance. This proviso holds eventually as $J$ grows.

From the two boundary sites run backward paths on the opposite
parity lattice. From spatial site $y$ at time index $k+1$, use
the opposite of the forward arrow at site $y$ and time index $k$
to move to time $k$. These paths do not cross forward paths:
in the only adjacent comparison the chosen arrow moves the
backward site to the side keeping the order. Two backward paths
coalesce on meeting. Thus an insertion has its terminal descendant
strictly between the boundaries exactly when its insertion position
is strictly between the backward paths at that date.

Reveal the base arrows. All off-base arrows remain independent.
Until the lower backward path is within one lattice step of the
base, or the two backward paths meet, their sampled arrow sites
are off the base and distinct. In relative coordinates the base
read backwards from $H$ has independent fair increments before
conditioning on it. The law up to this stop is therefore that
of three independent walks started at relative positions
$0,x,x+a$ up to rounding. In particular, reaching a lower gap
at most the rounded $\delta$ before the other pair meets and by
time $H$ is necessary for success. Take $e\to0$ and then
$\delta\downarrow0$ for the claimed upper bound by first passage.

For the converse, in backward time require the left gap to reach
$\delta/2$ before the other pair meets, before $H-2\Delta$, and
with the upper backward position more than $2\delta$ above the
base. Also require all three positions to move by less than
$\delta/8$ over the next $2\Delta$. For small enough $e$ the left
gap stays strictly positive and below the insertion distance
during this last interval and the upper gap to the base remains
larger than that distance. A grid date of insertion occurs there,
giving success. More precisely one may stop the walks on first
crossing $\delta/2$, with rounding error at most $2e$; the above
strict Brownian conditions give the walk lower bound in the limit
by path convergence and first passage. The probability lost in the
movement test is at most $C\exp(-c\delta^2/\Delta)$ by the strong
Markov property, tending to zero. As $J\to\infty$ the remaining
test captures every left-first Brownian collision strictly before
$H$ outside vanishing error: the third position is distinct there
almost surely. This follows also by conditioning on the left
pair's first meeting and using the independent third motion.
There is no atom at $H$. This proves (3).

Thus (2) with $Q$ in place of $Q_{\delta,\Delta}$ equals
$(\mathbb E N(b)-1)/2$, by dominated convergence, symmetry and §2.

## 4. The collision integral

Write $K_s(u,v)$ for the joint density of the two consecutive
gap increments in the independent triple at time $s$. Its covariance
matrix has diagonal $s/2$ and off-diagonal $-s/4$, so
$$
 K_s(u,v)=\frac{2}{\sqrt3\pi s}
                   \exp\!\left(-\frac{4(u^2+uv+v^2)}{3s}\right).
$$
The density $p_s(u,v)$ before collision in $u,v>0$ is the alternating
sum of $K_s(u-g,v-r)$ over the six permutations of the starting
positions $0,x,x+a$, with $g,r$ their signed consecutive gaps.
Indeed on paths meeting, swap the colliding initial segments at
the first collision to cancel terms of opposite sign. Only the
ordered start can contribute without collision.

The left exit density in time and remaining gap is
$\tfrac14\partial_u p_s(0,v)$. To check the factor, apply the
stopped Brownian formula for a smooth compactly supported test
function on the closed quadrant away from the corner. The generator
is $(\partial_{uu}+\partial_{vv}-\partial_{uv})/4$.
Inside the domain $p_s$ solves this heat equation. Subtract the
integral over surviving paths and integrate by parts in space.
Since $p_s$ and its tangential derivative vanish on each side,
the boundary term on $u=0$ is exactly the indicated inward
derivative times the test function. The corner has zero exit mass.
One may integrate first from a positive time and send it down to
zero since the start is interior.

Pair the images swapping the first two positions. On $u=0$ the
two kernel values coincide and the difference of their inward
derivatives is $4g/s$ times that value when $g>0$. Thus
$$
 \partial_s Q(x,a,s)=
   \sum_{(g,r)}\!\pm\,\frac{g}{2\sqrt\pi\,s^{3/2}} e^{-g^2/s}
                  \operatorname{erfc}\left(-\frac{g+2r}{\sqrt{3s}}\right),
                                                                    \tag{4}
$$
with the three signed entries $(x,a)$ positive, $(x+a,-a)$ negative
and $(a,-x-a)$ positive. This integrates the remaining gap over
$v>0$.

Writing $A=a/\sqrt s$ and integrating (4) over $x>0$ gives
$$
 \frac{1}{4\sqrt{\pi s}}\left[
  \operatorname{erfc}(-2A/\sqrt3)
  -(1+A^2)e^{-A^2}\operatorname{erfc}(A/\sqrt3)
  +\sqrt{3/\pi}\,A e^{-4A^2/3}\right].                             \tag{5}
$$
For the first two terms of (4) integrate $w e^{-w^2}$ by parts
with $w=g/\sqrt s$. The remaining integrals cancel by shifting
the second variable by $A$, since
$w^2+(w+2A)^2/3=(w+A)^2+(w-A)^2/3$.
For the third term use
$\int_z^\infty\operatorname{erfc}(v)\,dv
=e^{-z^2}/\sqrt\pi-z\operatorname{erfc}(z)$.

Insert (5) into (2), integrating $s$ from zero to $H$, and
substitute $z=s/\tau$, $a=A\sqrt s$. At fixed $z$ the integral
of $A e^{-zA^2}$ times the square bracket in (5) is
$$
        \frac{1}{2z(1+z)^2}
       +\frac{9z^2+15z+4}{4\sqrt{4+3z}\,z(1+z)^2}.
$$
This follows by differentiating the identity
$$
 \int_0^\infty A e^{-r A^2}\operatorname{erfc}(pA)\,dA
           =\frac{1-p/\sqrt{r+p^2}}{2r},\qquad r>0,
$$
obtained by integration by parts. The remaining multiplier is
$\sqrt z\,dz/\pi$. With $u=\sqrt z$ the upper-side mean is therefore
$$
 \frac1\pi\int_0^{\sqrt{H/\tau}}\!
 \left[\frac{1}{(1+u^2)^2}
     +\frac{9-3/(1+u^2)-2/(1+u^2)^2}{2\sqrt{4+3u^2}}\right]du .
$$
The first term integrates to
$(\arctan u+u/(1+u^2))/2$. In the second term the last two
fractions use $v=u/\sqrt{4+3u^2}$, giving the whole second
primitive
$(3\sqrt3\,\operatorname{arsinh}(\sqrt3 u/2)
 -\arctan v-4v/(1+v^2))/2$.
At the upper endpoint $u=\sqrt{b/(1-b)}$, $v=\sqrt{b/(4-b)}$.
Double for the two sides and add the base. This gives (1).

For a numerical check run `python -B check_count.py`. This compares
(1) with quadrature using (2) and (4) directly, before the integrations
in (5) and afterwards. It checks the calculus constants and supplies
no rigorous error bound or test of the scaling limit.
