# A Bessel process for the ordinary hit measure, with sharp critical gauge

**PROPOSED written theorem, source-qualified.** This uses the
joint transport theorem [TRACK](TRACK.md) and its inputs. Compare
the single-scale Maxwell law of [PR 230][M] for the real residual,
and [PR 237, BESSEL][B] and [PROCESS][P] for the stationary affine
point. The observable here is the ordinary phase at a fixed
positive target. We give a tightness proof that requires no
high-moment bounds for the ordinary measure.

## 1. Results

Use the unnormalized measure $\eta$ of [TRACK §1](TRACK.md),
of mass d, and take $Z\sim\eta/d$. Set
$\sigma^2=1/(4\mu^3)$, $\mu=1-(\log_2 3)/2$.
Write $R_s=\sqrt{2}\sigma |W_s|$ for the norm of standard
three-dimensional Brownian motion times $\sqrt2\sigma$, started
at zero. On every compact time interval, with linear interpolation,
$$
      \left(\frac{2^j\eta(I_j(Z))}{\sqrt N}
              \right)_{j=\lfloor Ns\rfloor}
                   \Longrightarrow (R_s)_{s\ge0}.                 \tag{1}
$$
Here $I_j$ uses any one fixed origin of the nested dyadic grids.
The same limit holds on replacing $\eta(I_j(Z))$ by
$\eta(Z+2^{-j}I)/|I|$ for any fixed nondegenerate bounded interval I.
All finitely many versions converge jointly with the **same**
limiting process. In particular the maximal jump on compact times
tends to zero in probability. The density at time one is
$4\mu^{9/2}u^2\exp(-\mu^3u^2)/\sqrt\pi$ on $u>0$.

At $\eta$-almost every point Z of the circle,
$$
 \liminf_{r\downarrow0}\frac{\eta(B(Z,r))}{g(r)}=0,\qquad
 \limsup_{r\downarrow0}\frac{\eta(B(Z,r))}{g(r)}=\infty,
 \qquad g(r)=r\sqrt{\log(1/r)}.                                   \tag{2}
$$
Consequently a full-measure set has zero g-Hausdorff measure,
and **every** positive-measure Borel set has infinite g-packing
measure.

## 2. The size-biased law

First take $0<s_1<\dots<s_r$ and use one fixed nested grid.
In [TRACK (1)](TRACK.md), restrict the atoms to $[0,1]$ and use
the mass of the last coordinate to weight any bounded continuous
test of their mass vectors. The expected sum divided by d, up to
the factor $\#([0,\sqrt N]\cap\mathbb Z)/\sqrt N$, gives
precisely the test expectation for (1). Indeed translate v by
$j\gamma$ for each term, then use that all the earlier dyadic
observations are constant on the finest cell. The same weighted
expectation passes to the limit. The sum of the last-coordinate
masses converges in law and in expectation by TRACK, giving
uniform integrability. The weighted test sum is continuous in
the matching metric at each finite limit list, by uniform
continuity on bounded sets of mass vectors and the negligible
unmatched mass.

In the limit of TRACK, fix a positive-mass output of the first
map and let its preimage interval at one observation have length
u. At the next observation a fresh independent coalescing map,
run for time h, takes the inverse image of this interval.
The new length V has the law of scalar Brownian motion from u
of variance rate $2\sigma^2$, absorbed at zero. In detail, for
an interval $(c,d')$ the chance that both $a\le b'$ belong to
its new inverse image is
$$
     \int_{x<a,\ y>b'}\!
        \left[\phi_h(x-c)\phi_h(y-d')-
              \phi_h(x-d')\phi_h(y-c)\right]dx\,dy               \tag{3}
$$
where $\phi_h$ is the normal density of variance $\sigma^2h$.
Indeed subtract the two exterior marginal probabilities from
one and add the probability that the two images are respectively
below c and above $d'$. The latter uses the two-particle killed
Gaussian determinant by reflection. This gives (3), as in
[BESSEL (5)][B]. It identifies the nonempty random interval
up to endpoints with the two ends diffusing independently and
killed on collision. One can use rational $a,b'$ to determine
the joint endpoint distribution. Any ambiguity at endpoints
has length zero. This proves the length law and in particular
$\mathbb E V=u$.

For the initial weights, with test g bounded, the expected sum
over **unmarked** outputs y in $[0,1]$ of $w_1(y)g(w_1(y))$ is
$\mathbb E g(U)$ with U the length of the cluster of the input
zero. Indeed integrate over all input points x, then use spatial
translation invariance. Conditional on the displacement and
cluster length at zero, the x with displaced point in $[0,1]$
have total length one. To see the law of U directly, let its
left and right extents be L and R. For $a,b\ge0$,
$$
        \Pr(L>a,R>b)=
               \operatorname{erfc}\left(\frac{a+b}{2\sigma\sqrt{s_1}}\right)
$$
by the meeting criterion on the two extremes. Both extents are
positive a.s. The mixed derivative gives their joint density,
and integrating along $a+b=u$ gives the density of $R_{s_1}$
in (1).

The hit mark contributes a single independent factor d,
cancelling normalization. Weight by the last length by first
weighting by the initial length and then multiplying successive
length transitions by the ratio $v/u$. This is justified by
the mean identity, taking the transformed transitions only
for positive u. The ratio times the killed scalar kernel is
exactly the transition density of the radius of three-dimensional
Brownian motion of coordinate variance rate $2\sigma^2$.
This follows by integrating its Gaussian kernel in polar
coordinates around the original origin. This proves the
finite-dimensional law.

For finitely many fixed grid origins, or levels $j+b$ with
fixed integer b at the same macroscopic scale, the observations
at a fixed positive time differ by $o_{\Pr}(1)$ under the tag.
Here are details accounting for different cell boundaries.
At $j=\lfloor Ns\rfloor$ all their **unscaled** densities
differ from the same $C_m$ in Haar $L^1$ by TRACK §2,
using the same m, since fixed factors in the smoothing length
only change constants. For a grid and any of its cells,
the number of cells of any other grid in the finite list
meeting it is bounded by a fixed constant. Their lengths are
comparable. Alternatively use the following common refinement
argument, which avoids small intersections. With $\epsilon>0$
fixed, discard all points within $\epsilon 2^{-j}$ of any
boundary. The $\eta$-mass lost is $O(\epsilon)+o(1)$ by
the boundary-strip argument of TRACK. On each remaining
refinement cell that contains such a point, its whole
length is at least $\epsilon 2^{-j}$. The union E of whole
refinement cells where any pair differs by more than
$\delta\sqrt N$ has Haar measure $o(1/\sqrt N)$ by the
$L^1$ bound. Thus this union restricted to the long cells
can be covered by cells of one fixed participating grid of
total Haar length $o_\epsilon(1/\sqrt N)$. Its $\eta$-mass
tends to zero by first restricting the density at the covering
grid to $\le K\sqrt N$, then using tightness under the tag
just proved and sending K to infinity. Now let $\epsilon$
decrease. This proves the joint assertion at fixed times.

## 3. Tightness without quadratic energy

Write $P=\eta/d$, let H be Haar probability,
$Z_j=2^j\eta(I_j(\cdot))$, $Y_j=Z_j/\sqrt N$.
Under H the $Z_j$ are a nonnegative martingale, and the
density of P on the jth field is $Z_j/d$.

For $v=\lfloor N\epsilon\rfloor$ and fixed $a>0$,
$$
          P(\max_{0\le j\le v}Y_j\ge a)\le 2P(Y_v\ge a/2).       \tag{4}
$$
Indeed on the first crossing event the part with final value
below $a/2$ has at most half its P-mass by changing density
at the two dates. The right side is small as first N grows
and then $\epsilon$ decreases.

Away from zero fix $0<c<C$, $0<a<c$, and dates
$u=\lfloor Ns\rfloor$, $v=\lfloor N(s+h)\rfloor$.
Put $E=\{c\le Y_u\le C\}$,
$A=\{\max_{u\le j\le v}|Y_j-Y_u|\ge a\}$ and
$dQ=Z_u\,dH/d$. Under Q the process from u remains a
martingale. By stopping at the first displacement of at
least a and conditioning there,
$$
  \tfrac a2 Q(A\cap E)\le
        \mathbb E_Q[1_E |Y_v-Y_u|\,
                              1_{|Y_v-Y_u|>a/2}].                \tag{5}
$$
Indeed the conditional mean absolute displacement at v is
at least a on the crossing, of which at most $a/2$ is lost.
The upper tail on the right costs at most
$C P(E,Y_v>Y_u+a/2)$ after changing density. The lower tail
costs at most
$$
      C Q(E,Y_v<Y_u-a/2)=
       C\left[P(E)-\mathbb E_P\left(
            1_E1_{Y_v\ge Y_u-a/2}\frac{Y_u}{Y_v}\right)\right].
                                                                    \tag{6}
$$
The ratio on the restricted event is bounded, with the
integrand defined to be zero off that event. Both expressions
pass to the finite-dimensional limit. The upper one is
$O_C(\exp(-c_1 a^2/h))$ by the Gaussian increment bound.
In (6) the ratio cancels the Bessel transition weighting.
The limiting difference therefore uses the scalar motion
absorbed at zero, started in $[c,C]$, finishing below the
starting point minus $a/2$. This too is
$O_C(\exp(-c_1 a^2/h))$ by reflection, for some $c_1>0$.
Finally $P(A\cap E)$ is at most
$2Q(A\cap E)+P(E,Y_v>Y_u+a/2)$ by the bounded density ratio
off the latter event. This gives an exponentially small
limsup for fixed $a,c,C$ as $h\downarrow0$.

On a uniform mesh of a fixed compact interval away from zero,
first let N grow. The probability that some mesh value is
outside $[c,C]$ in the limit is bounded by the probability
that the limiting Bessel path leaves that range. This can be
made arbitrarily small uniformly in the mesh by its continuity
and avoidance of zero at positive times. For example from
radius x the chance to reach radius $c<x$ is at most $c/x$
by the harmonic function reciprocal radius. With these c,C
choose a smaller than c and the requested oscillation tolerance.
Sum the bound from (5) over $O(1/h)$ intervals and send h to
zero. Together with (4) this proves tightness with continuous
limits. It proves joint convergence for the finitely many
grids and level offsets by §2.

## 4. From nested observations to local intervals and gauges

For clarity we detail how to transfer from the nested grids,
following [PROCESS §3][P]. Rescale the measures about Z by
$M_{N,j}(I)=2^j\eta(Z+2^{-j}I)/\sqrt N$, using the periodic
extension on the line. At fixed grid origin $a/d'$ with
$d'$ odd and $0\le a<d'$, take level $j-b$ for each fixed
integer b. In the rescaled coordinate the cells containing
zero have length $L=2^b$, with the relative positions of
zero spaced by $1/d'$ as a varies. Their masses differ
from $L Y_j$ by a quantity tending to zero in probability
uniformly on compact positive time intervals, by the joint
convergence just proved.

It follows there that, uniformly in j and all intervals I
in a fixed compact set, $M_{N,j}(I)-Y_j|I|\to0$ in
probability. Otherwise select samples and violating dates
along a subsequence with $Y_j\to A$ finite, satisfying
all the countably many fixed grid comparisons in the limit
by diagonal selection. The local masses are bounded on
compacts by using large L and a cell with zero near its
middle. Pass to a vague limit M. Letting odd $d'$ increase
gives $M((-p,L-p))=LA$ for $0<p<L$ at endpoints with
no M-mass, by squeezing with the available cell positions.
Subtracting at pairs of continuity points shows that M on
$(-L,0)$ translates by L to M on $(0,L)$. There is no atom
at zero by shrinking L. Letting p tend to either endpoint
therefore gives mass LA on each of these two open half
intervals. The translation identity at $2L$ then copies
them to the adjacent intervals and shows that $\pm L$ are
atomless. Repeating at successive doubles gives mass LA on
every grid cell of length L, with no endpoint atoms. Let L
decrease to get $M=A\,dx$. This implies uniform convergence
on compact subintervals by a finite grid, a contradiction.
Near time zero use three origins $0,1/3,2/3$ with a fixed
sufficiently large length factor to cover the test interval
and center together, then use (4). The bounded initial
levels excluded by the fixed offset contribute $O(N^{-1/2})$.
This proves the interval version of (1).

For (2) take the fixed interval $(-1,1)$ and times
$1,2,4,\ldots,2^k$. The limiting normalized vectors
$W_{2^i}/\sqrt{2^i}$ have a stationary Gaussian law with
cross-correlations $2^{-|i-j|/2}$ in each coordinate.
For every fixed open ball about zero and every fixed
exterior of a ball, the probability of never visiting it
through k tends to zero. Indeed each event has positive
probability, and the variance of its time average tends to
zero by decorrelation of the two-time Gaussian laws.
The finite-dimensional limit therefore rules out any
eventual positive lower or finite upper bound on the
normalized densities along all dyadic radii. This proves (2)
using countably many thresholds.

Finally, on the full set with infinite upper density take
arbitrarily small centered balls with $\eta(B(Z,r))>K g(10r)$.
The disjoint-ball covering lemma gives a cover by fivefold
dilates of disjoint balls of total gauge cost at most $d/K$.
Let K grow. On a positive-measure set with zero lower density
use instead arbitrarily small balls with
$\eta(B(Z,5r))<g(2r)/K$. The same selection gives disjoint
packings of total cost at least K times the outer measure
of the set, at every small scale. This bound persists on
taking countable covers in the definition of packing measure.
Intersect with the full-measure set of (2) and send K to
infinity.

[M]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/fiber/MAXWELL.md
[B]: https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/local/BESSEL.md
[P]: https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/local/PROCESS.md
